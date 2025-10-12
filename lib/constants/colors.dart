import 'package:flutter/material.dart';
import '../config/app_flavor.dart';

class AppColors {
  static Color get primary => FlavorConfig.isWillys() ? WillysColors.primary : CoopColors.primary;

  static Color getBackground(BuildContext context) =>
      FlavorConfig.isWillys() ? WillysColors.background : CoopColors.background;

  static Color getSurface(BuildContext context) =>
      FlavorConfig.isWillys() ? WillysColors.surface : CoopColors.surface;

  static Color getTextPrimary(BuildContext context) =>
      FlavorConfig.isWillys() ? WillysColors.text : CoopColors.text;

  static Color get lines => FlavorConfig.isWillys() ? WillysColors.lines : CoopColors.lines;

  static Color get splash => FlavorConfig.isWillys() ? WillysColors.splash : CoopColors.splash;

  static const Color error = Colors.red;
  static const Color onError = Colors.white;
  static const Color onPrimary = Colors.white;
  static const Color onSecondary = Colors.white;
}

class WillysColors {
  // Willys brand colors from https://www.willys.se/
  static const Color primary = Color(0xFFE30613); // red
  static const Color splash = Color(0xFFCC0511);
  static const Color text = Color(0xFF000000);
  static const Color lines = Color(0xFFE0E0E0);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color background = Color(0xFFFFF8F8);

  static const Color error = Color(0xFFDC3545);
  static const Color onError = Colors.white;
  static const Color onPrimary = Colors.white;
  static const Color onSecondary = Colors.white;
}

class CoopColors {
  // Coop brand colors from https://www.coop.se/handla/
  static const Color primary = Color(0xFF009639); // green
  static const Color splash = Color(0xFF007A2E);
  static const Color text = Color(0xFF000000);
  static const Color lines = Color(0xFFE0E0E0);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color background = Color(0xFFF5FBF7);

  static const Color error = Color(0xFFDC3545);
  static const Color onError = Colors.white;
  static const Color onPrimary = Colors.white;
  static const Color onSecondary = Colors.white;
}
