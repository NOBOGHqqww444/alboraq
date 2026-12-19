import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../supabase/supabase_client.dart';

enum UserRole {
  customer,
  staff,
  admin;

  static UserRole fromDb(String? value) {
    return UserRole.values.firstWhere(
      (role) => role.name == value,
      orElse: () => UserRole.customer,
    );
  }

  String get arabicLabel => switch (this) {
    UserRole.customer => 'عميل',
    UserRole.staff => 'موظف',
    UserRole.admin => 'مدير',
  };

  bool get isStaffOrAdmin => this != UserRole.customer;
}

class AppUser {
  const AppUser({
    required this.id,
    required this.fullName,
    required this.role,
    required this.isActive,
    this.email,
    this.phone,
    this.avatarUrl,
  });

  final String id;
  final String fullName;
  final UserRole role;
  final bool isActive;
  final String? email;
  final String? phone;
  final String? avatarUrl;

  factory AppUser.fromMap(Map<String, dynamic> map, {String? email}) {
    return AppUser(
      id: map['id'] as String,
      fullName: (map['full_name'] as String?) ?? '',
      role: UserRole.fromDb(map['role'] as String?),
      isActive: (map['is_active'] as bool?) ?? true,
      email: email,
      phone: map['phone'] as String?,
      avatarUrl: map['avatar_url'] as String?,
    );
  }
}

final authStateProvider = StreamProvider<AuthState>((ref) {
  return ref.watch(supabaseClientProvider).auth.onAuthStateChange;
});

final currentUserProvider = FutureProvider<AppUser?>((ref) async {
  ref.watch(authStateProvider);
  final client = ref.watch(supabaseClientProvider);
  final authUser = client.auth.currentUser;
  if (authUser == null) return null;

  final row = await client
      .from('profiles')
      .select()
      .eq('id', authUser.id)
      .maybeSingle();
  if (row == null) return null;

  final user = AppUser.fromMap(row, email: authUser.email);
  if (!user.isActive) {
    await client.auth.signOut();
    return null;
  }
  return user;
});

final currentRoleProvider = Provider<UserRole?>((ref) {
  return ref.watch(currentUserProvider).valueOrNull?.role;
});
