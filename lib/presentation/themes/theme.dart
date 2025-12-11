import 'package:flutter/material.dart';

class AppTheme {
  static ThemeData themeData({
    Color seedColor = const Color.fromARGB(255, 236, 135, 180),
    Color primary = const Color.fromARGB(255, 182, 74, 123),
    Color secondary = const Color.fromARGB(255, 240, 200, 222),
    // Color background = const Color.fromARGB(255, 150, 144, 146),
    Color error = const Color.fromARGB(223, 216, 63, 71),
    String fontFamily = 'Roboto',
    InputDecorationTheme inputDecorationTheme = const InputDecorationTheme(
      border: OutlineInputBorder(
        borderRadius: BorderRadius.all(Radius.circular(12)),
      ),
    ),
    DropdownMenuThemeData dropdownMenuTheme = const DropdownMenuThemeData(
      inputDecorationTheme: InputDecorationTheme(
        border: OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(12)),
        ),
      ),
    ),
    bool isDark = true,
  }) {
    ColorScheme colorScheme = isDark
        ? ColorScheme.fromSeed(
            seedColor: seedColor,
            primary: primary,
            secondary: secondary,
            // surface: background,
            error: error,
          ).copyWith(brightness: Brightness.dark)
        : ColorScheme.fromSeed(
            seedColor: seedColor,
            primary: primary,
            secondary: secondary,
            // surface: background,
            error: error,
          ).copyWith(brightness: Brightness.light);

    return ThemeData(colorScheme: colorScheme, fontFamily: fontFamily);
  }

  // static const Color primary = Color.fromARGB(255, 238, 135, 0);
  // static const Color secondary = Color(0xFF03DAC6);
  // static const Color background = Color(0xFFFFFFFF);
  // static const Color error = Color(0xFFB00020);
}
