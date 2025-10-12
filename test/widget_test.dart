// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:grocery_catalog/config/app_flavor.dart';
import 'package:grocery_catalog/config/flavor_themes.dart';
import 'package:grocery_catalog/pages/my_home_page.dart';

void main() {
  setUp(() {
    // Initialize FlavorConfig before each test
    FlavorConfig(
      flavor: Flavor.willys,
      appName: 'Willys Groceries',
      lightTheme: WillysTheme.lightTheme,
      darkTheme: WillysTheme.darkTheme,
    );
  });

  testWidgets('MyHomePage displays app name and welcome message', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(
      MaterialApp(
        home: const MyHomePage(),
        theme: FlavorConfig.instance.lightTheme,
      ),
    );

    // Verify that the app name appears in the app bar
    expect(find.text('Willys Groceries'), findsOneWidget);

    // Verify that the welcome message is displayed
    expect(find.text('Welcome to Willys Groceries'), findsOneWidget);

    // Verify that the tagline is displayed
    expect(find.text('Your green grocery store'), findsOneWidget);
  });

  testWidgets('MyHomePage displays categories section', (WidgetTester tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: const MyHomePage(),
        theme: FlavorConfig.instance.lightTheme,
      ),
    );

    // Verify that the Categories section is present
    expect(find.text('Categories'), findsOneWidget);

    // Verify that category items are displayed
    expect(find.text('Groceries'), findsOneWidget);
    expect(find.text('Meals'), findsOneWidget);
    expect(find.text('Beverages'), findsOneWidget);
  });

  testWidgets('MyHomePage displays featured products', (WidgetTester tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: const MyHomePage(),
        theme: FlavorConfig.instance.lightTheme,
      ),
    );

    // Verify that the Featured Products section is present
    expect(find.text('Featured Products'), findsOneWidget);

    // Verify that product items are displayed
    expect(find.text('Fresh Milk'), findsOneWidget);
    expect(find.text('Organic Bread'), findsOneWidget);
    expect(find.text('Greek Yogurt'), findsOneWidget);
  });

  testWidgets('MyHomePage displays search bar and floating action button',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: const MyHomePage(),
        theme: FlavorConfig.instance.lightTheme,
      ),
    );

    // Verify that the search bar is present
    expect(find.byIcon(Icons.search), findsOneWidget);

    // Verify that the shopping cart icon is present
    expect(find.byIcon(Icons.shopping_cart_outlined), findsOneWidget);

    // Verify that the Shop Now button is present
    expect(find.text('Shop Now'), findsOneWidget);
    expect(find.byIcon(Icons.shopping_bag), findsOneWidget);
  });
}
