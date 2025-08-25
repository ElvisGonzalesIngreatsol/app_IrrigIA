import 'package:flutter/material.dart';

class AppTheme {
  // Colores basados en la aplicación web
  static const Color primaryGreen = Color(0xFF1C352D); // Dark forest green
  static const Color lightCream = Color(0xFFF9F6F3); // Light cream
  static const Color sageGreen = Color(0xFFA6B28B); // Sage green
  static const Color warmPeach = Color(0xFFF5C9B0); // Warm peach
  static const Color blueAccent = Color(0xFF2563EB); // Blue for water/irrigation

  static ThemeData lightTheme = ThemeData(
    primarySwatch: MaterialColor(0xFF1C352D, {
      50: Color(0xFFE8F5E8),
      100: Color(0xFFC8E6C9),
      200: Color(0xFFA5D6A7),
      300: Color(0xFF81C784),
      400: Color(0xFF66BB6A),
      500: primaryGreen,
      600: Color(0xFF2E7D32),
      700: Color(0xFF388E3C),
      800: Color(0xFF43A047),
      900: Color(0xFF4CAF50),
    }),
    scaffoldBackgroundColor: lightCream,
    appBarTheme: AppBarTheme(
      backgroundColor: primaryGreen,
      foregroundColor: lightCream,
      elevation: 0,
      centerTitle: true,
      titleTextStyle: TextStyle(
        color: lightCream,
        fontSize: 20,
        fontWeight: FontWeight.w600,
      ),
    ),
    cardTheme: CardTheme(
      color: Colors.white,
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: primaryGreen,
        foregroundColor: lightCream,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
        padding: EdgeInsets.symmetric(horizontal: 24, vertical: 12),
      ),
    ),
    textTheme: TextTheme(
      headlineLarge: TextStyle(
        color: primaryGreen,
        fontSize: 28,
        fontWeight: FontWeight.bold,
      ),
      headlineMedium: TextStyle(
        color: primaryGreen,
        fontSize: 24,
        fontWeight: FontWeight.w600,
      ),
      bodyLarge: TextStyle(
        color: primaryGreen,
        fontSize: 16,
      ),
      bodyMedium: TextStyle(
        color: primaryGreen,
        fontSize: 14,
      ),
    ),
    colorScheme: ColorScheme.light(
      primary: primaryGreen,
      secondary: sageGreen,
      surface: Colors.white,
      background: lightCream,
      onPrimary: lightCream,
      onSecondary: primaryGreen,
      onSurface: primaryGreen,
      onBackground: primaryGreen,
    ),
  );
}
