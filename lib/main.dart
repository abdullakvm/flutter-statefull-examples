import 'package:architecture_ex/view/validation_example/sarting_screen.dart';
import 'package:architecture_ex/view/validation_example/splash_screen.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home:SplashScreenEx ());
  }
}
//FirstScreen 
// BottomNavBarScreen()
