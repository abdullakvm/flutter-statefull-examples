import 'package:architecture_ex/view/statefullex/formvalidadion.dart';
import 'package:architecture_ex/view/validation_example/registrationpage.dart';
import 'package:architecture_ex/view/validation_example/sarting_screen.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home:Startingscreen ());
  }
}
//FirstScreen 
// BottomNavBarScreen()
