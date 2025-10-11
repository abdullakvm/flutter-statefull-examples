import 'dart:async';

import 'package:architecture_ex/view/validation_example/homescreenfile.dart';
import 'package:architecture_ex/view/validation_example/sarting_screen.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SplashScreenEx extends StatefulWidget {
  const SplashScreenEx({super.key});

  @override
  State<SplashScreenEx> createState() => _SplashScreenExState();
}

class _SplashScreenExState extends State<SplashScreenEx> {
  @override
  void initState() {
    Timer(Duration(seconds: 3), () async {
      SharedPreferences pref = await SharedPreferences.getInstance();
      bool? islogged = pref.getBool("loggedin");
      if (islogged == true) {   // if (islogged ?? false) good to use this value = true  ?? -> true ,value = false  ?? -> false  ,value = null  ?? -> fale  basicaly easy for handle null errors
        Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(builder: (context) => Homescreenfile()),
          (route) => false,
        );

      }else{
         Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(builder: (context) => Startingscreen()),
          (route) => false,
        );
      }
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Text(
        "Splashhhhhhh",
        style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
      ),
    );
  }
}
