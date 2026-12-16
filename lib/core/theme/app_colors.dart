import 'package:flutter/material.dart';

/// Single source of truth for Buraq colors. Change values here only.
abstract class AppColors {
  // Brand
  static const primary = Color(0xFF145A45); // headers, key surfaces
  static const primaryAction = Color(0xFF24785D); // buttons, links
  static const gold = Color(0xFFC9A45C); // icons, stars, indicators (never text)

  // Surfaces
  static const background = Color(0xFFF7F4EC);
  static const surface = Color(0xFFFFFFFF);
  static const surfaceMuted = Color(0xFFECEBE5);

  // Text
  static const textPrimary = Color(0xFF343A36);
  static const textSecondary = Color(0xFF6B6F6C);

  // Booking status badges (text on tinted background)
  static const pendingText = Color(0xFF8A5A00);
  static const pendingBg = Color(0xFFFFF1D0);
  static const confirmedText = Color(0xFF145A45);
  static const confirmedBg = Color(0xFFDDF0E7);
  static const rejectedText = Color(0xFFA6261F);
  static const rejectedBg = Color(0xFFFBE3E1);
  static const cancelledText = Color(0xFF5C605D);
  static const cancelledBg = Color(0xFFECEBE5);
}