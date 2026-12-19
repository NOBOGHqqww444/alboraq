import 'package:go_router/go_router.dart';

import '../../core/router/app_routes.dart';
import '../../core/widgets/placeholder_screen.dart';

final List<RouteBase> adminRoutes = [
  GoRoute(
    path: AppRoutes.adminHome,
    builder: (context, state) => const PlaceholderScreen(title: 'لوحة المدير'),
  ),
];
