import 'package:architecture_ex/view/statefullex/dicechange.dart';
import 'package:architecture_ex/view/validation_example/app_data.dart';
import 'package:flutter/material.dart';

class Loginscreen extends StatefulWidget {
  const Loginscreen({super.key});

  @override
  State<Loginscreen> createState() => _LoginscreenState();
}

class _LoginscreenState extends State<Loginscreen> {
  final formkeytwo = GlobalKey<FormState>();
  TextEditingController emailcontrollerone = TextEditingController();
  TextEditingController passcontrollerone = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Login",
          style: TextStyle(
            color: Colors.red,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: Center(
        child: Form(
          key: formkeytwo,
          child: Column(
            children: [
              TextFormField(
                controller: emailcontrollerone,
                decoration: InputDecoration(
                  hintText: "Email",
                  border: OutlineInputBorder(),
                ),

                validator: (value) {
                  if (value != null && value.contains("@")) {
                    return null;
                  } else {
                    return "please enter the email correctly";
                  }
                },
              ),
              SizedBox(height: 20),
              TextFormField(
                controller: passcontrollerone,
                decoration: InputDecoration(
                  hintText: "Password",
                  border: OutlineInputBorder(),
                ),

                validator: (value) {
                  if (value != null && value.isNotEmpty) {
                    return null;
                  } else {
                    return "please enter the password";
                  }
                },
              ),
              ElevatedButton(
                onPressed: () {
                  formkeytwo.currentState!.validate();
                  if (Tempvalue.email == emailcontrollerone.text &&
                      Tempvalue.password == passcontrollerone.text) {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (context) => DiceChange()),
                    );
                  }
                },
                child: Text("Enter"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
