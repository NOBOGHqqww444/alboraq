-- ============ Enums ============
create type public.user_role      as enum ('customer', 'staff', 'admin');
create type public.booking_status as enum ('pending', 'confirmed', 'rejected', 'cancelled');
create type public.trip_status    as enum ('draft', 'active', 'closed');
create type public.seat_class     as enum ('standard', 'vip');

-- ============ profiles ============
create table public.profiles (
  id          uuid primary key references auth.users(id) on delete cascade,
  full_name   text        not null default '',
  phone       text,
  avatar_url  text,
  role        public.user_role not null default 'customer',
  is_active   boolean     not null default true,
  created_at  timestamptz not null default now(),
  updated_at  timestamptz not null default now()
);

-- ============ دوال مساعدة (يستخدمها الجميع في RLS) ============
create or replace function public.is_admin()
returns boolean
language sql stable security definer set search_path = ''
as $$
  select exists (
    select 1 from public.profiles
    where id = auth.uid() and role = 'admin' and is_active
  );
$$;

create or replace function public.is_staff_or_admin()
returns boolean
language sql stable security definer set search_path = ''
as $$
  select exists (
    select 1 from public.profiles
    where id = auth.uid() and role in ('staff', 'admin') and is_active
  );
$$;

-- ============ إنشاء profile عند التسجيل ============
create or replace function public.handle_new_user()
returns trigger
language plpgsql security definer set search_path = ''
as $$
begin
  insert into public.profiles (id, full_name, phone)
  values (
    new.id,
    coalesce(new.raw_user_meta_data ->> 'full_name', ''),
    new.raw_user_meta_data ->> 'phone'
  );
  return new;
end;
$$;

create trigger on_auth_user_created
  after insert on auth.users
  for each row execute function public.handle_new_user();

-- ============ تحديث updated_at ============
create or replace function public.set_updated_at()
returns trigger language plpgsql as $$
begin
  new.updated_at = now();
  return new;
end;
$$;

create trigger profiles_set_updated_at
  before update on public.profiles
  for each row execute function public.set_updated_at();

-- ============ حماية عمودي role و is_active ============
-- ليست security definer: current_user هنا هو دور الجلسة الفعلي.
create or replace function public.protect_profile_columns()
returns trigger language plpgsql as $$
begin
  if (new.role is distinct from old.role
      or new.is_active is distinct from old.is_active)
     and current_user in ('authenticated', 'anon')
     and not public.is_admin() then
    raise exception 'غير مسموح بتغيير الدور أو حالة الحساب';
  end if;
  return new;
end;
$$;

create trigger profiles_protect_columns
  before update on public.profiles
  for each row execute function public.protect_profile_columns();

-- ============ تعيين الدور (للمدير فقط) ============
create or replace function public.set_user_role(target_user uuid, new_role public.user_role)
returns void
language plpgsql security definer set search_path = ''
as $$
begin
  if not public.is_admin() then
    raise exception 'هذه العملية للمدير فقط';
  end if;
  if target_user = auth.uid() then
    raise exception 'لا يمكنك تغيير دورك بنفسك';
  end if;
  update public.profiles set role = new_role where id = target_user;
end;
$$;

revoke all on function public.set_user_role(uuid, public.user_role) from public, anon;
grant execute on function public.set_user_role(uuid, public.user_role) to authenticated;

-- ============ RLS ============
alter table public.profiles enable row level security;

create policy profiles_select_own_or_staff on public.profiles
  for select to authenticated
  using (id = auth.uid() or public.is_staff_or_admin());

create policy profiles_update_own on public.profiles
  for update to authenticated
  using (id = auth.uid())
  with check (id = auth.uid());

create policy profiles_update_admin on public.profiles
  for update to authenticated
  using (public.is_admin())
  with check (public.is_admin());
-- لا توجد سياسة insert/delete: الإنشاء يتم فقط عبر الـ trigger.