import 'package:flutter/material.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(const CalorieBrApp());
}

class CalorieBrApp extends StatelessWidget {
  const CalorieBrApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'CalorieBR AI',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepOrange),
        useMaterial3: true,
      ),
      home: const HomeScreen(),
    );
  }
}
