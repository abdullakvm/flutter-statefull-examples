import 'package:architecture_ex/view/statefullex/colorapp.dart';
import 'package:architecture_ex/view/statefullex/dicechange.dart';
import 'package:flutter/material.dart';

class Tabscreen extends StatefulWidget {
  const Tabscreen({super.key});

  @override
  State<Tabscreen> createState() => _TabscreenState();
}

class _TabscreenState extends State<Tabscreen> {
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: Text("TabBar demo page"),

          backgroundColor: Colors.blue[200],
          bottom: TabBar(
            // tabAlignment: TabAlignment.start,
            // isScrollable: true,
            dividerHeight: 0,
            indicatorSize: TabBarIndicatorSize.tab,
            indicator: BoxDecoration(
              color: Colors.amber,
              borderRadius: BorderRadius.circular(25),
            ),
            tabs: [Text("ColorChande"), Text("DiceChange")],
          ),
        ),
        body: TabBarView(children: [ColorApp(), DiceChange()]),
      ),
    );
  }
}
