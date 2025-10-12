import 'package:flutter/material.dart';
import 'config/app_flavor.dart';
import 'config/flavor_themes.dart';
import 'pages/my_home_page.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  const flavor = String.fromEnvironment('FLAVOR', defaultValue: 'willys');

  if (flavor == 'willys') {
    FlavorConfig(
      flavor: Flavor.willys,
      appName: 'Willys Groceries',
      lightTheme: WillysTheme.lightTheme,
      darkTheme: WillysTheme.darkTheme,
    );
  } else if (flavor == 'coop') {
    FlavorConfig(
      flavor: Flavor.coop,
      appName: 'Coop Groceries',
      lightTheme: CoopTheme.lightTheme,
      darkTheme: CoopTheme.darkTheme,
    );
  }

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: FlavorConfig.instance.appName,
      theme: FlavorConfig.instance.lightTheme,
      darkTheme: FlavorConfig.instance.darkTheme,
      themeMode: ThemeMode.system,
      home: const MyHomePage(),
    );
  }
}
