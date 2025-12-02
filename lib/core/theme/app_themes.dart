import 'package:flutter/material.dart';

class AppThemes {
  // Light Theme Colors
  static const Color _lightPrimary = Color(0xFF6366F1);
  static const Color _lightOnPrimary = Colors.white;
  static const Color _lightSecondary = Color(0xFF818CF8);
  static const Color _lightBackground = Color(0xFFFAFAFA);
  static const Color _lightSurface = Colors.white;
  static const Color _lightOnBackground = Color(0xFF1A1A1A);
  static const Color _lightOnSurface = Color(0xFF1A1A1A);
  static const Color _lightError = Color(0xFFEF4444);
  
  // Dark Theme Colors
  static const Color _darkPrimary = Color(0xFF818CF8);
  static const Color _darkOnPrimary = Color(0xFF1A1A1A);
  static const Color _darkSecondary = Color(0xFF6366F1);
  static const Color _darkBackground = Color(0xFF0F0F0F);
  static const Color _darkSurface = Color(0xFF1A1A1A);
  static const Color _darkOnBackground = Color(0xFFE5E5E5);
  static const Color _darkOnSurface = Color(0xFFE5E5E5);
  static const Color _darkError = Color(0xFFEF4444);

  // Light Theme
  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      colorScheme: const ColorScheme.light(
        primary: _lightPrimary,
        onPrimary: _lightOnPrimary,
        secondary: _lightSecondary,
        background: _lightBackground,
        surface: _lightSurface,
        onBackground: _lightOnBackground,
        onSurface: _lightOnSurface,
        error: _lightError,
      ),
      scaffoldBackgroundColor: _lightBackground,
      appBarTheme: const AppBarTheme(
        backgroundColor: _lightBackground,
        elevation: 0,
        iconTheme: IconThemeData(color: _lightOnBackground),
        titleTextStyle: TextStyle(
          color: _lightOnBackground,
          fontSize: 20,
          fontWeight: FontWeight.bold,
        ),
      ),
      cardTheme: CardThemeData(
        color: _lightSurface,
        elevation: 2,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        shadowColor: Colors.black.withValues(alpha: 0.1),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: _lightPrimary,
          foregroundColor: _lightOnPrimary,
          elevation: 2,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: _lightPrimary,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: _lightSurface,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(color: Colors.grey.shade300),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(color: Colors.grey.shade300),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: _lightPrimary, width: 2),
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      ),
      switchTheme: SwitchThemeData(
        thumbColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return _lightPrimary;
          }
          return Colors.grey;
        }),
        trackColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return _lightPrimary.withValues(alpha: 0.5);
          }
          return Colors.grey.withValues(alpha: 0.3);
        }),
      ),
      iconTheme: const IconThemeData(color: _lightOnSurface),
      textTheme: const TextTheme(
        headlineLarge: TextStyle(color: _lightOnBackground, fontWeight: FontWeight.bold),
        headlineMedium: TextStyle(color: _lightOnBackground, fontWeight: FontWeight.bold),
        headlineSmall: TextStyle(color: _lightOnBackground, fontWeight: FontWeight.bold),
        bodyLarge: TextStyle(color: _lightOnBackground),
        bodyMedium: TextStyle(color: _lightOnBackground),
        bodySmall: TextStyle(color: _lightOnBackground),
        labelLarge: TextStyle(color: _lightOnBackground),
        labelMedium: TextStyle(color: _lightOnBackground),
        labelSmall: TextStyle(color: _lightOnBackground),
      ),
    );
  }

  // Dark Theme
  static ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      colorScheme: const ColorScheme.dark(
        primary: _darkPrimary,
        onPrimary: _darkOnPrimary,
        secondary: _darkSecondary,
        background: _darkBackground,
        surface: _darkSurface,
        onBackground: _darkOnBackground,
        onSurface: _darkOnSurface,
        error: _darkError,
      ),
      scaffoldBackgroundColor: _darkBackground,
      appBarTheme: const AppBarTheme(
        backgroundColor: _darkBackground,
        elevation: 0,
        iconTheme: IconThemeData(color: _darkOnBackground),
        titleTextStyle: TextStyle(
          color: _darkOnBackground,
          fontSize: 20,
          fontWeight: FontWeight.bold,
        ),
      ),
      cardTheme: CardThemeData(
        color: _darkSurface,
        elevation: 4,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        shadowColor: Colors.black.withValues(alpha: 0.3),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: _darkPrimary,
          foregroundColor: _darkOnPrimary,
          elevation: 2,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: _darkPrimary,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: _darkSurface,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(color: Colors.grey.shade700),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(color: Colors.grey.shade700),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: _darkPrimary, width: 2),
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      ),
      switchTheme: SwitchThemeData(
        thumbColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return _darkPrimary;
          }
          return Colors.grey;
        }),
        trackColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return _darkPrimary.withValues(alpha: 0.5);
          }
          return Colors.grey.withValues(alpha: 0.3);
        }),
      ),
      iconTheme: const IconThemeData(color: _darkOnSurface),
      textTheme: const TextTheme(
        headlineLarge: TextStyle(color: _darkOnBackground, fontWeight: FontWeight.bold),
        headlineMedium: TextStyle(color: _darkOnBackground, fontWeight: FontWeight.bold),
        headlineSmall: TextStyle(color: _darkOnBackground, fontWeight: FontWeight.bold),
        bodyLarge: TextStyle(color: _darkOnBackground),
        bodyMedium: TextStyle(color: _darkOnBackground),
        bodySmall: TextStyle(color: _darkOnBackground),
        labelLarge: TextStyle(color: _darkOnBackground),
        labelMedium: TextStyle(color: _darkOnBackground),
        labelSmall: TextStyle(color: _darkOnBackground),
      ),
    );
  }
}