import 'package:flutter/material.dart';
import 'package:kino/screens/detail_screen.dart';
import 'package:kino/screens/home_screen.dart';
import 'package:kino/screens/main_screen.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: HomeScreen()
    );
  }
}
