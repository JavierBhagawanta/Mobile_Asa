import 'package:flutter/material.dart';
import 'pages/home_page.dart';

void main() => runApp(const FancyWellBeingApp());

class FancyWellBeingApp extends StatelessWidget {
  const FancyWellBeingApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Mood Tracker & Stress Level',
      theme: ThemeData(useMaterial3: true, brightness: Brightness.light),
      home: const FancyHomePage(), // dari modul 2 milikmu
    );
  }
}
