import 'package:architecture_ex/view/validation_example/app_data.dart';
import 'package:architecture_ex/view/validation_example/loginscreen.dart';
import 'package:flutter/material.dart';

class Registrationpage extends StatefulWidget {
  const Registrationpage({super.key});

  @override
  State<Registrationpage> createState() => _RegistrationpageState();
}

class _RegistrationpageState extends State<Registrationpage> {
  final formkeyone = GlobalKey<FormState>();
  TextEditingController emailcontroller = TextEditingController();
  TextEditingController passcontroller = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Registration",
          style: TextStyle(
            color: Colors.blue,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      floatingActionButton: ElevatedButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => Loginscreen()),
          );
        },
        child: Icon(Icons.next_plan_outlined),
      ),
      body: Center(
        child: Form(
          key: formkeyone,
          child: Column(
            children: [
              TextFormField(
                controller: emailcontroller,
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
                controller: passcontroller,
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
                  formkeyone.currentState!.validate();
                  Tempvalue.email = emailcontroller.text;
                  Tempvalue.password = passcontroller.text;
                  setState(() {});
                },
                child: Text("SUBMIT"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
