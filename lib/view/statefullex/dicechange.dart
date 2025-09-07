import 'dart:math';

import 'package:flutter/material.dart';

class DiceChange extends StatefulWidget {
  const DiceChange({super.key});

  @override
  State<DiceChange> createState() => _DiceChangeState();
}

class _DiceChangeState extends State<DiceChange> {
  String diesimage = "assets/images/dice-six-faces-one.png";
  int randomNumber = 0; // initial number

  void generateRandomNumber() {
    final random = Random();
    setState(() {
      randomNumber = random.nextInt(6);
      // generates number from 0 to 6
      if (randomNumber == 0) {
        diesimage = "assets/images/dice-six-faces-one.png";
      } else if (randomNumber == 1) {
        diesimage = "assets/images/dice-six-faces-two.png";
      } else if (randomNumber == 2) {
        diesimage = "assets/images/dice-six-faces-three.png";
      } else if (randomNumber == 3) {
        diesimage = "assets/images/dice-six-faces-four.png";
      } else if (randomNumber == 4) {
        diesimage = "assets/images/dice-six-faces-five.png";
      } else if (randomNumber == 5) {
        diesimage = "assets/images/dice-six-faces-six.png";
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(diesimage, fit: BoxFit.cover, height: 200, width: 200),
            SizedBox(height: 30),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                // white like dice
                foregroundColor: Colors.black, // black text
                side: const BorderSide(
                  color: Colors.black, // black border
                  width: 3,
                  style: BorderStyle.solid, // looks bold like dice outline
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(
                    12,
                  ), // soft dice-like edges
                ),
                padding: const EdgeInsets.symmetric(
                  horizontal: 30,
                  vertical: 15,
                ),
                elevation: 5, // small shadow for 3D dice effect
              ),
              onPressed: generateRandomNumber,
              child: Text(
                "SPIN",
                style: TextStyle(
                  fontSize: 20,
                  letterSpacing: 2,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
