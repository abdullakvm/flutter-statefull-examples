import 'package:architecture_ex/view/validation_example/loginscreen.dart';
import 'package:architecture_ex/view/validation_example/sarting_screen.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Homescreenfile extends StatelessWidget {
  const Homescreenfile({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("home screen"),
        actions: [
          IconButton(
            onPressed: () {
              showDialog(
                context: context,
                builder: (context) => AlertDialog(
                  title: Text("Logout"),
                  content: Text("Do you want to Logout?"),
                  actions: [
                    TextButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      child: Text("Cancel"),
                    ),
                    TextButton(
                      onPressed: () async {
                        SharedPreferences pref =
                            await SharedPreferences.getInstance();

                        await pref.setBool("loggedin", false);

                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text("Logouted From your account"),
                            backgroundColor: Colors.redAccent,
                            duration: Duration(seconds: 1),
                          ),
                        );
                        Navigator.pushAndRemoveUntil(
                          context,
                          MaterialPageRoute(
                            builder: (context) => Startingscreen(),
                          ),
                          (route) => false,
                        );
                      },
                      child: Text("Proceed"),
                    ),
                  ],
                ),
              );
            },
            icon: Icon(Icons.logout),
          ),
        ],
      ),
    );
  }
}
