import 'package:architecture_ex/view/sample_ui_screens/first_screen.dart';
import 'package:architecture_ex/view/sample_ui_screens/grid_display.dart';
import 'package:architecture_ex/view/sample_ui_screens/home_page.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: FirstScreen());
  }
}

// BottomNavBarScreen()
