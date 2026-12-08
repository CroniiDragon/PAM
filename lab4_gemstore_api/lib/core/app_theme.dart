import 'package:flutter/material.dart';

class AppTheme {
  static const ink = Color(0xFF33333B);
  static const muted = Color(0xFF9CA1AA);
  static const accent = Color(0xFFEF6262);

  static ThemeData get light {
    final scheme = ColorScheme.fromSeed(
      seedColor: accent,
      primary: ink,
      secondary: accent,
      surface: Colors.white,
    );
    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      scaffoldBackgroundColor: Colors.white,
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.white,
        foregroundColor: ink,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: true,
      ),
      chipTheme: ChipThemeData(
        selectedColor: ink,
        labelStyle: const TextStyle(color: ink),
        secondaryLabelStyle: const TextStyle(color: Colors.white),
        checkmarkColor: Colors.white,
        side: const BorderSide(color: Color(0xFFE5E7EB)),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      ),
      navigationBarTheme: const NavigationBarThemeData(
        backgroundColor: Colors.white,
        indicatorColor: Color(0xFFEDEEF0),
      ),
    );
  }
}
