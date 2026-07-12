import 'package:flutter/material.dart';

class AppColors {
  static const Color primary = Color(0xFF8B5CF6);
  static const Color primaryDark = Color(0xFF6D28D9);
  static const Color secondary = Color(0xFFFF7AA2);

  static const Color background = Color(0xFF0F1020);
  static const Color surface = Color(0xFF17182B);
  static const Color card = Color(0xFF1F2037);

  static const Color textDark = Color(0xFFF7F7FF);
  static const Color textGrey = Color(0xFFB8B8CC);
  static const Color mutedText = Color(0xFF8F90A6);

  static const Color border = Color(0xFF2E3050);
  static const Color chipBackground = Color(0xFF2A2445);
  static const Color lightPurple = Color(0xFF2D2450);

  static const Color success = Color(0xFF22C55E);
  static const Color warning = Color(0xFFF59E0B);
  static const Color danger = Color(0xFFEF4444);

  static const LinearGradient primaryGradient = LinearGradient(
    colors: [
      Color(0xFF7C4DFF),
      Color(0xFFFF7AA2),
    ],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient darkHeroGradient = LinearGradient(
    colors: [
      Color(0xFF1E1B4B),
      Color(0xFF4C1D95),
      Color(0xFF831843),
    ],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}