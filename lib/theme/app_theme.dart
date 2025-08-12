import 'package:flutter/material.dart';

class AppTheme {
  // Dark Theme
  static ThemeData get darkTheme {
    return ThemeData(
      brightness: Brightness.dark,
      primarySwatch: Colors.grey,
      scaffoldBackgroundColor: Colors.black,
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.black,
        elevation: 0,
        foregroundColor: Colors.white,
      ),
      colorScheme: const ColorScheme.dark(
        primary: Colors.white,
        secondary: Colors.orange,
        surface: Colors.grey,
        onSurface: Colors.white,
        onPrimary: Colors.black,
      ),
    );
  }

  // Light Theme
  static ThemeData get lightTheme {
    return ThemeData(
      brightness: Brightness.light,
      primarySwatch: Colors.grey,
      scaffoldBackgroundColor: Colors.white,
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.white,
        elevation: 0,
        foregroundColor: Colors.black,
      ),
      colorScheme: const ColorScheme.light(
        primary: Colors.black,
        secondary: Colors.orange,
        surface: Colors.grey,
        onSurface: Colors.black,
        onPrimary: Colors.white,
      ),
    );
  }

  // Button Colors for Dark Theme
  static const Color darkNumberButton = Color(0xFF2D2D2D);
  static const Color darkOperatorButton = Color(0xFFFF9500);
  static const Color darkFunctionButton = Color(0xFF505050);
  static const Color darkButtonText = Colors.white;
  static const Color darkOperatorText = Colors.white;

  // Button Colors for Light Theme
  static const Color lightNumberButton = Color(0xFFF0F0F0);
  static const Color lightOperatorButton = Color(0xFFFF9500);
  static const Color lightFunctionButton = Color(0xFFD4D4D2);
  static const Color lightButtonText = Colors.black;
  static const Color lightOperatorText = Colors.white;
}