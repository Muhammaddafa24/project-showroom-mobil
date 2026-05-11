import 'package:flutter/material.dart';

class AppColors {
  static const Color background = Color(0xFF070B14);
  static const Color surface = Color(0xFF101827);
  static const Color surfaceLight = Color(0xFF172338);
  static const Color primaryBlue = Color(0xFF2F80ED);
  static const Color accentRed = Color(0xFFE63946);
  static const Color success = Color(0xFF20C997);
  static const Color warning = Color(0xFFFFC857);
  static const Color textPrimary = Color(0xFFF7FAFC);
  static const Color textSecondary = Color(0xFFAAB6C8);
  static const Color border = Color(0xFF243247);

  static const LinearGradient premiumGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [primaryBlue, Color(0xFF102A56), accentRed],
  );

  static const LinearGradient cardGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [surfaceLight, surface],
  );
}
