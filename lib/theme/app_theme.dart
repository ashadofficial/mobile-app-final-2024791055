import 'package:flutter/material.dart';
class AppTheme {
  static const primaryColor = Color(0xFF173451);
  static const backgroundColor = Color(0xFFF7F9FC);
  static const secondaryColor = Color(0xFFE5EDF7);
  static final lightTheme = ThemeData(useMaterial3: true,
    scaffoldBackgroundColor: backgroundColor,
    colorScheme: ColorScheme.fromSeed(seedColor: primaryColor),
    appBarTheme: const AppBarTheme(backgroundColor: backgroundColor,
      foregroundColor: primaryColor, elevation: 0));
}
