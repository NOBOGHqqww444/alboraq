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
-- لا أحد من التطبيق (حتى المدير) يغيّرهما مباشرة، فقط عبر الدالتين المخصصتين.
-- داخل دالة security definer يكون current_user مالك الدالة فيمرّ التعديل.
create or replace function public.protect_profile_columns()
returns trigger language plpgsql as $$
begin
  if (new.role is distinct from old.role
      or new.is_active is distinct from old.is_active)
     and current_user in ('authenticated', 'anon') then
    raise exception 'غير مسموح بتغيير الدور أو حالة الحساب مباشرة';
  end if;
  return new;
end;
$$;

create trigger profiles_protect_columns
  before update on public.profiles
  for each row execute function public.protect_profile_columns();

-- ============ تعيين الدور (للمدير فقط، بين عميل وموظف) ============
create or replace function public.set_user_role(target_user uuid, new_role public.user_role)
returns void
language plpgsql security definer set search_path = ''
as $$
declare
  current_role_value public.user_role;
begin
  if not public.is_admin() then
    raise exception 'هذه العملية للمدير فقط';
  end if;
  if new_role = 'admin' then
    raise exception 'لا يمكن تعيين مدير من التطبيق';
  end if;
  if target_user = auth.uid() then
    raise exception 'لا يمكنك تغيير دورك بنفسك';
  end if;

  select role into current_role_value
  from public.profiles where id = target_user;
  if not found then
    raise exception 'المستخدم غير موجود';
  end if;
  if current_role_value = 'admin' then
    raise exception 'لا يمكن تغيير دور مدير';
  end if;

  update public.profiles set role = new_role where id = target_user;
end;
$$;

-- ============ تفعيل/تعطيل حساب (للمدير فقط) ============
create or replace function public.set_user_active(target_user uuid, make_active boolean)
returns void
language plpgsql security definer set search_path = ''
as $$
declare
  target_role public.user_role;
begin
  if not public.is_admin() then
    raise exception 'هذه العملية للمدير فقط';
  end if;
  if target_user = auth.uid() then
    raise exception 'لا يمكنك تغيير حالة حسابك بنفسك';
  end if;

  select role into target_role
  from public.profiles where id = target_user;
  if not found then
    raise exception 'المستخدم غير موجود';
  end if;
  if target_role = 'admin' then
    raise exception 'لا يمكن تغيير حالة حساب مدير';
  end if;

  update public.profiles set is_active = make_active where id = target_user;
end;
$$;

-- ============ صلاحيات الدوال ============
revoke all on function public.set_user_role(uuid, public.user_role) from public, anon;
grant execute on function public.set_user_role(uuid, public.user_role) to authenticated;

revoke all on function public.set_user_active(uuid, boolean) from public, anon;
grant execute on function public.set_user_active(uuid, boolean) to authenticated;

revoke all on function public.handle_new_user() from public, anon, authenticated;
revoke all on function public.protect_profile_columns() from public, anon, authenticated;
revoke all on function public.set_updated_at() from public, anon, authenticated;

-- ============ صلاحيات الجدول ============
revoke all on table public.profiles from anon, authenticated;
grant select on table public.profiles to authenticated;
grant update (full_name, phone, avatar_url) on table public.profiles to authenticated;

-- ============ RLS ============
alter table public.profiles enable row level security;

create policy profiles_select_own_or_staff on public.profiles
  for select to authenticated
  using (id = auth.uid() or public.is_staff_or_admin());

create policy profiles_update_own on public.profiles
  for update to authenticated
  using (id = auth.uid())
  with check (id = auth.uid());
-- لا سياسة insert/delete (الإنشاء عبر الـ trigger)، ولا update للمدير (يعمل عبر الدالتين).