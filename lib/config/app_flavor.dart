import 'package:flutter/material.dart';

enum Flavor {
  willys,
  coop,
}

class FlavorConfig {
  final Flavor flavor;
  final String appName;
  final ThemeData lightTheme;
  final ThemeData darkTheme;

  static FlavorConfig? _instance;

  factory FlavorConfig({
    required Flavor flavor,
    required String appName,
    required ThemeData lightTheme,
    required ThemeData darkTheme,
  }) {
    _instance = FlavorConfig._internal(
      flavor: flavor,
      appName: appName,
      lightTheme: lightTheme,
      darkTheme: darkTheme,
    );
    return _instance!;
  }

  FlavorConfig._internal({
    required this.flavor,
    required this.appName,
    required this.lightTheme,
    required this.darkTheme,
  });

  static FlavorConfig get instance => _instance!;

  static bool isWillys() => _instance?.flavor == Flavor.willys;
  static bool isCoop() => _instance?.flavor == Flavor.coop;
}
