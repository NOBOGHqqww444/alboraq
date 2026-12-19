import 'package:go_router/go_router.dart';

import '../../core/router/app_routes.dart';
import '../../core/widgets/placeholder_screen.dart';

final List<RouteBase> bookingRoutes = [
  GoRoute(
    path: AppRoutes.myBookings,
    builder: (context, state) => const PlaceholderScreen(title: 'حجوزاتي'),
  ),
];
