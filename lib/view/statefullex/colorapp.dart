import 'package:flutter/material.dart';

class ColorApp extends StatefulWidget {
  const ColorApp({super.key});

  @override
  State<ColorApp> createState() => _ColorAppState();
}

class _ColorAppState extends State<ColorApp> {
  Color bgcolor = Colors.white;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgcolor,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            ElevatedButton(
              onPressed: () {
                bgcolor = Colors.blue;
                setState(() {});
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue, // Background color
                foregroundColor: Colors.white, // Text color
                fixedSize: const Size(200, 50), // Width and Height
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12), // Rounded corners
                  side: const BorderSide(
                    color: Colors.black, // Border color
                    width: 2, // Border width
                  ),
                ),
              ),
              child: Text(""),
            ),
            ElevatedButton(
              onPressed: () {
                bgcolor = Colors.red;
                setState(() {});
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red, // Background color
                foregroundColor: Colors.white, // Text color
                fixedSize: const Size(200, 50), // Width and Height
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12), // Rounded corners
                  side: const BorderSide(
                    color: Colors.black, // Border color
                    width: 2, // Border width
                  ),
                ),
              ),
              child: Text(""),
            ),
            ElevatedButton(
              onPressed: () {
                bgcolor = Colors.green;
                setState(() {});
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green, // Background color
                foregroundColor: Colors.white, // Text color
                fixedSize: const Size(200, 50), // Width and Height
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12), // Rounded corners
                  side: const BorderSide(
                    color: Colors.black, // Border color
                    width: 2, // Border width
                  ),
                ),
              ),
              child: Text(""),
            ),
            ElevatedButton(
              onPressed: () {
                bgcolor = Colors.yellow;
                setState(() {});
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.yellow, // Background color
                foregroundColor: Colors.white, // Text color
                fixedSize: const Size(200, 50), // Width and Height
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12), // Rounded corners
                  side: const BorderSide(
                    color: Colors.black, // Border color
                    width: 2, // Border width
                  ),
                ),
              ),
              child: Text(""),
            ),
          ],
        ),
      ),
    );
  }
}
