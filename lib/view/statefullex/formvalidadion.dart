import 'package:flutter/material.dart';

class Formvalidation extends StatefulWidget {
  const Formvalidation({super.key});

  @override
  State<Formvalidation> createState() => _FormvalidationState();
}

class _FormvalidationState extends State<Formvalidation> {
  final formkey = GlobalKey<FormState>();
  TextEditingController textcontroller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: IconButton(
        onPressed: () {
          formkey.currentState!.validate();
          setState(() {});
        },
        icon: Icon(Icons.add),
      ),
      body: Form(
        key: formkey,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: TextFormField(
                controller: textcontroller,
                decoration: InputDecoration(border: OutlineInputBorder()),
                validator: (value) {
                  if (value != null &&
                      value.isNotEmpty &&
                      value.contains("@")) {
                    return null;
                  } else {
                    return " Please enter a value";
                  }
                },
              ),
            ),
            SizedBox(height: 20),
            Container(
              height: 100,
              width: double.infinity,
              decoration: BoxDecoration(color: Colors.amber),
              child: Text("data : ${textcontroller.text}"),
            ),
          ],
        ),
      ),
    );
  }
}
