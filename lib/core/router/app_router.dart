import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../features/admin/admin_routes.dart';
import '../../features/booking/booking_routes.dart';
import '../../features/staff/staff_routes.dart';
import '../providers/current_user_provider.dart';
import '../widgets/placeholder_screen.dart';
import 'app_routes.dart';

String? _redirect(AsyncValue<AppUser?> userAsync, String path) {
  final isLoading = userAsync.isLoading && !userAsync.hasValue;
  final user = userAsync.valueOrNull;
  final needsLogin = AppRoutes.requiresLogin(path);

  if (isLoading) return needsLogin ? AppRoutes.splash : null;
  if (user == null) return needsLogin ? AppRoutes.login : null;

  final home = AppRoutes.homeFor(user.role);
  if (AppRoutes.isAuthPage(path)) return home;

  if (AppRoutes.isUnder(path, AppRoutes.adminHome) &&
      user.role != UserRole.admin) {
    return home;
  }
  if (AppRoutes.isUnder(path, AppRoutes.staffHome) &&
      user.role == UserRole.customer) {
    return home;
  }
  if (AppRoutes.isCustomerOnly(path) && user.role != UserRole.customer) {
    return home;
  }
  return null;
}

final routerProvider = Provider<GoRouter>((ref) {
  final refresh = ValueNotifier<int>(0);
  ref.listen<AsyncValue<AppUser?>>(
    currentUserProvider,
    (previous, next) => refresh.value++,
  );
  ref.onDispose(refresh.dispose);

  return GoRouter(
    initialLocation: AppRoutes.splash,
    refreshListenable: refresh,
    redirect: (context, state) {
      return _redirect(ref.read(currentUserProvider), state.uri.path);
    },
    errorBuilder: (context, state) =>
        const PlaceholderScreen(title: 'الصفحة غير موجودة'),
    routes: [
      GoRoute(
        path: AppRoutes.splash,
        builder: (context, state) =>
            const PlaceholderScreen(title: 'شاشة البداية'),
      ),
      GoRoute(
        path: AppRoutes.login,
        builder: (context, state) =>
            const PlaceholderScreen(title: 'تسجيل الدخول'),
      ),
      GoRoute(
        path: AppRoutes.register,
        builder: (context, state) =>
            const PlaceholderScreen(title: 'إنشاء حساب'),
      ),
      GoRoute(
        path: AppRoutes.forgotPassword,
        builder: (context, state) =>
            const PlaceholderScreen(title: 'استعادة كلمة المرور'),
      ),
      GoRoute(
        path: AppRoutes.staffLogin,
        builder: (context, state) =>
            const PlaceholderScreen(title: 'بوابة الموظفين'),
      ),
      GoRoute(
        path: AppRoutes.home,
        builder: (context, state) => const PlaceholderScreen(title: 'الرئيسية'),
      ),
      GoRoute(
        path: AppRoutes.explore,
        builder: (context, state) => const PlaceholderScreen(title: 'استكشف'),
      ),
      GoRoute(
        path: AppRoutes.tripDetailsPattern,
        builder: (context, state) => PlaceholderScreen(
          title: 'تفاصيل الرحلة ${state.pathParameters['id']}',
        ),
      ),
      GoRoute(
        path: AppRoutes.favorites,
        builder: (context, state) => const PlaceholderScreen(title: 'المفضلة'),
      ),
      GoRoute(
        path: AppRoutes.notifications,
        builder: (context, state) =>
            const PlaceholderScreen(title: 'الإشعارات'),
      ),
      GoRoute(
        path: AppRoutes.chatbot,
        builder: (context, state) => const PlaceholderScreen(title: 'المساعد'),
      ),
      GoRoute(
        path: AppRoutes.profile,
        builder: (context, state) => const PlaceholderScreen(title: 'حسابي'),
        routes: [
          GoRoute(
            path: 'edit',
            builder: (context, state) =>
                const PlaceholderScreen(title: 'تعديل الحساب'),
          ),
        ],
      ),
      ...bookingRoutes,
      ...staffRoutes,
      ...adminRoutes,
    ],
  );
});
