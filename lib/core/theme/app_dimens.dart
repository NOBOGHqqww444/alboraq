import 'package:material_ui/material_ui.dart';

import 'app_colors.dart';

abstract final class AppSpacing {
  static const double xs = 4;
  static const double sm = 8;
  static const double md = 12;
  static const double lg = 16;
  static const double xl = 24;
  static const double pageMargin = 20;
  static const double section = 28;
}

abstract final class AppRadius {
  static const double sm = 8;
  static const double md = 12;
  static const double lg = 16;
  static const double xl = 20;
  static const double full = 9999;

  static const smAll = BorderRadius.all(Radius.circular(sm));
  static const mdAll = BorderRadius.all(Radius.circular(md));
  static const lgAll = BorderRadius.all(Radius.circular(lg));
  static const xlAll = BorderRadius.all(Radius.circular(xl));
  static const fullAll = BorderRadius.all(Radius.circular(full));
}

abstract final class AppShadows {
  static const card = [
    BoxShadow(
      color: Color(0x0F0F2942),
      offset: Offset(0, 8),
      blurRadius: 24,
      spreadRadius: -4,
    ),
  ];

  static const nav = [
    BoxShadow(color: Color(0x0D0F2942), offset: Offset(0, -4), blurRadius: 20),
  ];
}

abstract final class AppMotion {
  static const stateChange = Duration(milliseconds: 150);
  static const surfaceEnter = Duration(milliseconds: 250);
  static const stateCurve = Curves.easeOut;
  static const surfaceCurve = Cubic(0.2, 0, 0, 1);
}

abstract final class AppDecorations {
  static BoxDecoration get card => BoxDecoration(
    color: AppColors.surfaceContainerLowest,
    borderRadius: AppRadius.lgAll,
    border: Border.all(color: AppColors.surfaceContainerLow),
    boxShadow: AppShadows.card,
  );
}
