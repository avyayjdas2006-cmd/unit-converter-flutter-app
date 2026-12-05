import 'package:flutter/material.dart';

import 'screens/home_page.dart';

void main() {
  runApp(const UnitConverterApp());
}

/// The root widget for the Unit Converter application.
///
/// It contains only app-wide configuration so future converter screens can be
/// added without changing this file.
class UnitConverterApp extends StatelessWidget {
  const UnitConverterApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Unit Converter',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        useMaterial3: true,
      ),
      home: const HomePage(),
    );
  }
}
