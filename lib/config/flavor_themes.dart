import 'package:flutter/material.dart';
import '../constants/colors.dart';

class WillysTheme {
  static final ThemeData lightTheme = ThemeData(
    primaryColor: WillysColors.primary,
    scaffoldBackgroundColor: WillysColors.background,
    appBarTheme: const AppBarTheme(
      color: WillysColors.surface,
      iconTheme: IconThemeData(color: WillysColors.text),
      titleTextStyle:
          TextStyle(fontSize: 20, fontWeight: FontWeight.w600, color: WillysColors.text),
    ),
    colorScheme: const ColorScheme.light(
      primary: WillysColors.primary,
      onPrimary: WillysColors.onPrimary,
      secondary: WillysColors.primary,
      onSecondary: WillysColors.onSecondary,
      surface: WillysColors.surface,
      onSurface: WillysColors.text,
      error: WillysColors.error,
      onError: WillysColors.onError,
    ),
    textTheme: const TextTheme(
      bodyLarge: TextStyle(fontSize: 16, color: WillysColors.text),
      bodyMedium: TextStyle(fontSize: 14, color: WillysColors.text),
      titleLarge: TextStyle(fontSize: 18, fontWeight: FontWeight.w600, color: WillysColors.text),
    ),
  );

  static final ThemeData darkTheme = ThemeData(
    brightness: Brightness.dark,
    primaryColor: WillysColors.primary,
    scaffoldBackgroundColor: Colors.black,
    colorScheme: const ColorScheme.dark(
      primary: WillysColors.primary,
      onPrimary: WillysColors.onPrimary,
      secondary: WillysColors.primary,
      onSecondary: WillysColors.onSecondary,
      surface: Color(0xFF1E1E1E),
      onSurface: Colors.white,
      error: WillysColors.error,
      onError: WillysColors.onError,
    ),
  );
}

class CoopTheme {
  static final ThemeData lightTheme = ThemeData(
    primaryColor: CoopColors.primary,
    scaffoldBackgroundColor: CoopColors.background,
    appBarTheme: const AppBarTheme(
      color: CoopColors.surface,
      iconTheme: IconThemeData(color: CoopColors.text),
      titleTextStyle: TextStyle(fontSize: 20, fontWeight: FontWeight.w600, color: CoopColors.text),
    ),
    colorScheme: const ColorScheme.light(
      primary: CoopColors.primary,
      onPrimary: CoopColors.onPrimary,
      secondary: CoopColors.primary,
      onSecondary: CoopColors.onSecondary,
      surface: CoopColors.surface,
      onSurface: CoopColors.text,
      error: CoopColors.error,
      onError: CoopColors.onError,
    ),
    textTheme: const TextTheme(
      bodyLarge: TextStyle(fontSize: 16, color: CoopColors.text),
      bodyMedium: TextStyle(fontSize: 14, color: CoopColors.text),
      titleLarge: TextStyle(fontSize: 18, fontWeight: FontWeight.w600, color: CoopColors.text),
    ),
  );

  static final ThemeData darkTheme = ThemeData(
    brightness: Brightness.dark,
    primaryColor: CoopColors.primary,
    scaffoldBackgroundColor: Colors.black,
    colorScheme: const ColorScheme.dark(
      primary: CoopColors.primary,
      onPrimary: CoopColors.onPrimary,
      secondary: CoopColors.primary,
      onSecondary: CoopColors.onSecondary,
      surface: Color(0xFF1E1E1E),
      onSurface: Colors.white,
      error: CoopColors.error,
      onError: CoopColors.onError,
    ),
  );
}
