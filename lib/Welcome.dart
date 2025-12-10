import 'package:flutter/material.dart';
import 'Sign_up.dart';
import 'Home.dart';
import 'Register.dart';
class Welcome extends StatefulWidget {
  const Welcome({super.key});

  @override
  State<Welcome> createState() => _WelcomeState();
}

class _WelcomeState extends State<Welcome> {

  @override
  void initState (){
    super.initState();
    Future.delayed(Duration(seconds: 5),(){
      Navigator.pushReplacement(context,MaterialPageRoute(builder: (context)=>Register()));
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            CircleAvatar(
              radius: 45,
              backgroundImage: AssetImage("images/logo.png"),
            )


          ],
        ),
      ),
    );
  }
}
