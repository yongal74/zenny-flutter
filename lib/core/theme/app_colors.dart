import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  // Backgrounds
  static const Color bg = Color(0xFF080B14);
  static const Color surface = Color(0xFF0F1320);
  static const Color surface2 = Color(0xFF161B2E);
  static const Color surface3 = Color(0xFF1E2440);
  static const Color border = Color(0xFF2A3050);

  // Brand
  static const Color primary = Color(0xFF7C5CFC);
  static const Color primaryGlow = Color(0x227C5CFC);
  static const Color accent = Color(0xFF00D4C8);
  static const Color gold = Color(0xFFF4C542);
  static const Color success = Color(0xFF4ADE80);
  static const Color danger = Color(0xFFFF6B6B);
  static const Color orange = Color(0xFFF97316);

  // Text
  static const Color textPrimary = Color(0xFFF0F4FF);
  static const Color textSecondary = Color(0xFF8892B0);
  static const Color textTertiary = Color(0xFF5A6489);
  static const Color textInverse = Color(0xFF0F1320);

  // Gradients
  static const LinearGradient primaryGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [primary, accent],
  );

  static const LinearGradient expGradient = LinearGradient(
    colors: [primary, accent],
  );

  static const LinearGradient goldGradient = LinearGradient(
    colors: [gold, orange],
  );

  static const LinearGradient overlayGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Color(0x00000000), Color(0xCC000000)],
  );

  static const RadialGradient characterGlow = RadialGradient(
    colors: [Color(0x557C5CFC), Color(0x00080B14)],
  );
}
