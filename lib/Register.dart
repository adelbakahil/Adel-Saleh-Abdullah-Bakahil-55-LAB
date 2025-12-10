import 'package:flutter/material.dart';
import 'Sign_up.dart';
import 'login.dart';

class Register extends StatelessWidget {
  const Register({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(child:
        Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [

          Image.asset("images/ui.png",fit: BoxFit.cover),


          Text("Welcome You in TechCart",style: TextStyle(
            color: Colors.orangeAccent,
            fontWeight: FontWeight.w900,
            fontSize: 24
          ),),
          SizedBox(height: 10,),
          Text("discover and shopping and enjoy",style: TextStyle(
            color: Colors.orangeAccent,
            fontWeight: FontWeight.bold,
          ),),

          SizedBox(height: 10,),
          Text("This is are good products her ypu are find no thing",style: TextStyle(
            color: Colors.black,
            fontSize: 10,
            fontWeight: FontWeight.w400,
          ),),

          SizedBox(height: 10,),
          Text("Lest go Friend to Enjoy",style: TextStyle(
            color: Colors.black,
            fontSize: 10,
            fontWeight: FontWeight.w400,
          ),),
            SizedBox(width: 30,height: 10,),
         Row(
           mainAxisAlignment: MainAxisAlignment.center,
           children: [

             MaterialButton(
               color: Colors.orangeAccent,
               child: Text("Login"),
               onPressed: (){
                 Navigator.push(context,MaterialPageRoute(builder: (context)=>Login()));
               },
             ),

             SizedBox(width: 20,),

             MaterialButton(
               color: Colors.grey[200],
               child: Text("Sign up"),
               onPressed: (){
                 Navigator.push(context,MaterialPageRoute(builder: (context)=>Sign_up()));
               },
                 )
           ]
         )
        ],),),
    );
  }
}
