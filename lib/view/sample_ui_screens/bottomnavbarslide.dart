import 'package:architecture_ex/view/sample_ui_screens/home_page.dart';
import 'package:architecture_ex/view/statefullex/colorapp.dart';
import 'package:architecture_ex/view/statefullex/counterapp.dart';
import 'package:architecture_ex/view/statefullex/dicechange.dart';
import 'package:flutter/material.dart';

class Bottomnavbarslide extends StatefulWidget {
  const Bottomnavbarslide({super.key});

  @override
  State<Bottomnavbarslide> createState() => _BottomnavbarslideState();
}

class _BottomnavbarslideState extends State<Bottomnavbarslide> {
  List pages = [Homepageofui(),DiceChange(),ColorApp(),CounterApp()];
  int selectedindex = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: pages[selectedindex],
      bottomNavigationBar: BottomNavigationBar(
        selectedItemColor: Colors.black,
        unselectedItemColor: Colors.grey,
        currentIndex: selectedindex,
        onTap: (value) {
          selectedindex = value;
          setState(() {});
        },
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            label: "Home",
            activeIcon: Icon(Icons.home),
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.save_outlined),
            label: "Saved",
            activeIcon: Icon(Icons.save),
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.card_travel_outlined),
            label: "Cart",
            activeIcon: Icon(Icons.card_travel),
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings_outlined),
            label: "Settings",
            activeIcon: Icon(Icons.settings),
          ),
        ],
      ),
    );
  }
}
