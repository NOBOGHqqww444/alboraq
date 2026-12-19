import 'package:go_router/go_router.dart';

import '../../core/router/app_routes.dart';
import '../../core/widgets/placeholder_screen.dart';

final List<RouteBase> staffRoutes = [
  GoRoute(
    path: AppRoutes.staffHome,
    builder: (context, state) => const PlaceholderScreen(title: 'لوحة الموظف'),
  ),
];
