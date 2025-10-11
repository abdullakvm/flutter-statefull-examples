import 'package:architecture_ex/view/validation_example/loginscreen.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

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
                obscureText: true,
                obscuringCharacter: "*",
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
                onPressed: () async {
                  // add shared preference to store the data

                  if (formkeyone.currentState!.validate()) {
                    SharedPreferences pref =
                        await SharedPreferences.getInstance();

                    await pref.setString("email", emailcontroller.text);
                    await pref.setString("password", passcontroller.text);

                    Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => Loginscreen(),));
                  }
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
