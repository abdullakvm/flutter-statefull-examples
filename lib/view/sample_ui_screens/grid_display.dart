import 'package:architecture_ex/view/statefullex/dicechange.dart';
import 'package:flutter/material.dart';

class Gridshow extends StatefulWidget {
  const Gridshow({super.key});

  @override
  State<Gridshow> createState() => _GridshowState();
}

class _GridshowState extends State<Gridshow> {
  List items = [
    "assets/images/dice-six-faces-one.png",
    "assets/images/dice-six-faces-two.png",
    "assets/images/dice-six-faces-three.png",
    "assets/images/dice-six-faces-four.png",
    "assets/images/dice-six-faces-five.png",
    "assets/images/dice-six-faces-six.png",
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: GridView.builder(
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
            childAspectRatio: 1,
          ),
          itemCount: items.length,
          itemBuilder: (context, index) => InkWell(
            borderRadius: BorderRadius.circular(10),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => DiceChange()),
              );
            },
            child: Column(
              children: [
                Stack(
                  children: [
                    Container(
                      height: 150,
                      width: 150,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        image: DecorationImage(image: AssetImage(items[index])),
                      ),
                    ),
                    Positioned(
                      top: 8,
                      right: 8,
                      child: IconButton(
                        onPressed: () {},
                        icon: Icon(Icons.favorite_outline, color: Colors.red),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 8),
                Text(
                  'Title $index',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                Text(
                  'Subtitle $index',
                  style: TextStyle(fontSize: 14, color: Colors.grey[700]),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
