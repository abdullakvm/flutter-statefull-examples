import 'package:architecture_ex/view/validation_example/app_data.dart';
import 'package:architecture_ex/view/validation_example/homescreenfile.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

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
                onPressed: () async {
                  if (formkeytwo.currentState!.validate()) {
                    SharedPreferences pref =
                        await SharedPreferences.getInstance();

                    Tempvalue.email = pref.getString("email");
                    Tempvalue.password = pref.getString("password");

                    if (Tempvalue.email == emailcontrollerone.text &&
                        Tempvalue.password == passcontrollerone.text) {
                      pref.setBool("loggedin", true);
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text("Login Successfull"),
                          backgroundColor: Colors.blueAccent,
                          duration: Duration(seconds: 2),
                        ),
                      );

                      Navigator.pushAndRemoveUntil(
                        context,
                        MaterialPageRoute(
                          builder: (context) => Homescreenfile(),
                        ),
                        (route) => false,
                      );
                    } else {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text("Invalid Credentials"),
                          backgroundColor: Colors.redAccent,
                          margin: EdgeInsets.all(10),
                          behavior: SnackBarBehavior.floating,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadiusGeometry.circular(20),
                          ),
                          action: SnackBarAction(
                            label: "Dismiss",
                            onPressed: () {
                              ScaffoldMessenger.of(context).clearSnackBars();
                            },
                          ),
                        ),
                      );
                    }
                  }
                  setState(() {});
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
