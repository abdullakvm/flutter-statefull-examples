import 'package:architecture_ex/view/statefullex/colorapp.dart';
import 'package:architecture_ex/view/statefullex/counterapp.dart';
import 'package:architecture_ex/view/statefullex/dicechange.dart';
import 'package:architecture_ex/view/statefullex/tabscreen.dart';
import 'package:flutter/material.dart';

class BottomNavBarScreen extends StatefulWidget {
  const BottomNavBarScreen({super.key});

  @override
  State<BottomNavBarScreen> createState() => _BottomNavBarScreenState();
}

class _BottomNavBarScreenState extends State<BottomNavBarScreen> {
  List pages = [ColorApp(), DiceChange(), CounterApp(), Tabscreen()];
  int selectedintex = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: pages[selectedintex],
      bottomNavigationBar: BottomNavigationBar(
        selectedItemColor: Colors.blue.shade900,
        unselectedItemColor: Colors.blue.shade300,
        type: BottomNavigationBarType.shifting,
        currentIndex: selectedintex,
        onTap: (value) {
          selectedintex = value;
          setState(() {});
        },

        items: [
          BottomNavigationBarItem(
            backgroundColor: Colors.blueGrey,
            icon: Icon(Icons.home_outlined),
            label: "",
            activeIcon: Icon(Icons.home),
          ),
          BottomNavigationBarItem(
            backgroundColor: Colors.lime,
            icon: Icon(Icons.search_outlined),
            label: "",
            activeIcon: Icon(Icons.search),
          ),
          BottomNavigationBarItem(
            backgroundColor: Colors.teal,
            icon: Icon(Icons.person_outline),
            label: "",
            activeIcon: Icon(Icons.person),
          ),
          BottomNavigationBarItem(
            backgroundColor: Colors.purpleAccent,
            icon: Icon(Icons.settings_outlined),
            label: "",
            activeIcon: Icon(Icons.settings),
          ),
        ],
      ),
    );
  }
}
