import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  // Primary palette — violet/indigo inspired by reference UI
  static const Color primary = Color(0xFF6C63FF);
  static const Color primaryLight = Color(0xFF9D97FF);
  static const Color primaryDark = Color(0xFF4B44CC);

  // Accent
  static const Color accent = Color(0xFF00D4AA);
  static const Color accentLight = Color(0xFF5EEBD4);

  // Backgrounds
  static const Color backgroundLight = Color(0xFFF5F4FF);
  static const Color backgroundWhite = Color(0xFFFFFFFF);
  static const Color backgroundDark = Color(0xFF1A1A2E);

  // Text
  static const Color textDark = Color(0xFF1F1D2E);
  static const Color textMedium = Color(0xFF6B6B8D);
  static const Color textLight = Color(0xFFAEAEC6);
  static const Color textWhite = Color(0xFFFFFFFF);

  // Gradient stops
  static const List<Color> primaryGradient = [
    Color(0xFF8B85FF),
    Color(0xFF6C63FF),
    Color(0xFF4B44CC),
  ];

  static const List<Color> splashGradient = [
    Color(0xFFB8B4FF),
    Color(0xFF6C63FF),
    Color(0xFF4340A0),
  ];

  static const List<Color> cardGradient = [
    Color(0xFF9D97FF),
    Color(0xFF6C63FF),
  ];

  // Status
  static const Color success = Color(0xFF00D4AA);
  static const Color warning = Color(0xFFFFB347);
  static const Color error = Color(0xFFFF6B6B);

  // Surface / card
  static const Color surfaceLight = Color(0xFFFFFFFF);
  static const Color surfacePurple = Color(0xFFF0EFFF);
  static const Color divider = Color(0xFFE8E7F5);
}
