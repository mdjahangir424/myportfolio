import 'package:flutter/material.dart';

/// Official portfolio brand palette, shared with the Overtime BD legal website.
abstract final class AppColors {
  static const Color primaryBright = Color(0xFF4B8DFF);
  static const Color primary = Color(0xFF2563EB);
  static const Color primaryDark = Color(0xFF1B3FA8);

  static const Color ink = Color(0xFF111827);
  static const Color muted = Color(0xFF5B6678);
  static const Color background = Color(0xFFF4F7FB);
  static const Color card = Color(0xFFFFFFFF);
  static const Color line = Color(0xFFE2E8F0);
  static const Color tint = Color(0xFFEEF4FF);
  static const Color warning = Color(0xFFFEF3C7);
  static const Color warningInk = Color(0xFF78350F);

  static const Color darkBackground = Color(0xFF0B1120);
  static const Color darkSurface = Color(0xFF111827);
  static const Color darkLine = Color(0xFF334155);

  static const LinearGradient brandGradient = LinearGradient(
    colors: [primaryBright, primary, primaryDark],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}
