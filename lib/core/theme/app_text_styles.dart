import 'package:material_ui/material_ui.dart';
import 'package:google_fonts/google_fonts.dart';

import 'app_colors.dart';

abstract final class AppTextStyles {
  static TextStyle _cairo(double size, FontWeight weight, double lineHeight) {
    return GoogleFonts.cairo(
      fontSize: size,
      fontWeight: weight,
      height: lineHeight / size,
      letterSpacing: 0,
      color: AppColors.onSurface,
    );
  }

  static TextStyle _tajawal(double size, FontWeight weight, double lineHeight) {
    return GoogleFonts.tajawal(
      fontSize: size,
      fontWeight: weight,
      height: lineHeight / size,
      letterSpacing: 0,
      color: AppColors.onSurface,
    );
  }

  static TextTheme get textTheme => TextTheme(
    displayLarge: _cairo(36, FontWeight.w700, 44),
    displayMedium: _cairo(28, FontWeight.w700, 36),
    headlineLarge: _cairo(24, FontWeight.w700, 32),
    headlineMedium: _cairo(20, FontWeight.w700, 28),
    titleLarge: _cairo(18, FontWeight.w700, 26),
    titleMedium: _cairo(16, FontWeight.w600, 24),
    bodyLarge: _tajawal(16, FontWeight.w500, 24),
    bodyMedium: _tajawal(14, FontWeight.w400, 22),
    bodySmall: _tajawal(12, FontWeight.w400, 18),
    labelLarge: _cairo(14, FontWeight.w700, 20),
    labelMedium: _cairo(12, FontWeight.w600, 16),
    labelSmall: _cairo(11, FontWeight.w600, 14),
  );

  static TextStyle get mono => GoogleFonts.ibmPlexMono(
    fontSize: 13,
    fontWeight: FontWeight.w500,
    height: 18 / 13,
    letterSpacing: 0.5,
    color: AppColors.primary,
    fontFeatures: const [FontFeature.tabularFigures()],
  );

  static TextStyle tabular(TextStyle base) {
    return base.copyWith(fontFeatures: const [FontFeature.tabularFigures()]);
  }
}
