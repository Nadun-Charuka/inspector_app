import 'package:flutter/material.dart';
import 'package:inspector_app/core/theme/app_theme.dart';
import 'package:inspector_app/features/home/main_screen.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Inspector",
      theme: AppTheme.lightTheme,
      home: MainScreen(),
    );
  }
}
