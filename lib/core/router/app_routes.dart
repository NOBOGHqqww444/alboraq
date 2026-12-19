import '../providers/current_user_provider.dart';

abstract final class AppRoutes {
  static const splash = '/';
  static const login = '/login';
  static const register = '/register';
  static const forgotPassword = '/forgot-password';
  static const staffLogin = '/staff-login';

  static const home = '/home';
  static const explore = '/explore';
  static const tripDetailsPattern = '/trips/:id';
  static String tripDetails(String id) => '/trips/$id';

  static const favorites = '/favorites';
  static const notifications = '/notifications';
  static const chatbot = '/chatbot';
  static const profile = '/profile';
  static const profileEdit = '/profile/edit';

  static const booking = '/booking';
  static const myBookings = '/my-bookings';

  static const staffHome = '/staff';
  static const adminHome = '/admin';

  static const _loginRequiredBases = [
    favorites,
    notifications,
    chatbot,
    profile,
    booking,
    myBookings,
    staffHome,
    adminHome,
  ];

  static bool isUnder(String path, String base) {
    return path == base || path.startsWith('$base/');
  }

  static bool isAuthPage(String path) {
    return const {
      splash,
      login,
      register,
      forgotPassword,
      staffLogin,
    }.contains(path);
  }

  static bool requiresLogin(String path) {
    return _loginRequiredBases.any((base) => isUnder(path, base));
  }

  static bool isCustomerOnly(String path) {
    return isUnder(path, booking) || isUnder(path, myBookings);
  }

  static String homeFor(UserRole role) => switch (role) {
    UserRole.customer => home,
    UserRole.staff => staffHome,
    UserRole.admin => adminHome,
  };
}
