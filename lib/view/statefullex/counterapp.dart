import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class CounterApp extends StatefulWidget {
  const CounterApp({super.key});

  @override
  State<CounterApp> createState() => _CounterAppState();
}

class _CounterAppState extends State<CounterApp> {
  int count = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          count++;
          setState(() {});
        },
        child: Icon(Icons.add),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("You have pressed this button this times"),
            Text("$count", style: TextStyle(fontSize: 20)),
            IconButton(
              onPressed: () {
                count = 0;
                setState(() {});
              },
              icon: Icon(Icons.restart_alt),
            ),
            TextField(
              // enabled: false,
              decoration: InputDecoration(
                suffixIcon: Icon(Icons.search),
                prefixIcon: Icon(Icons.more),
                counterText: "10", //entered text lenght
                filled: true,
                fillColor: Colors.blueGrey, //background color
                hintText: "enter your email",
                label: Text("Email"),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(100),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(100),
                  borderSide: BorderSide(width: 5, color: Colors.yellow),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(100),
                  borderSide: BorderSide(color: CupertinoColors.activeGreen),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
