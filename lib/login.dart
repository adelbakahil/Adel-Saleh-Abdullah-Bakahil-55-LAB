import 'package:flutter/material.dart';
import 'CustomFiled.dart';
import 'Sign_up.dart';
import 'Index.dart';

class Login extends StatelessWidget {
  const Login({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(child: Container(
        color: Colors.white,
        padding: EdgeInsets.all(30),
        child: Column(
          children: [

            Align(
                alignment: Alignment.topLeft,
                child: Row(children: [
                  IconButton(onPressed: (){
                    Navigator.pop(context);
                  }, icon: Icon(Icons.arrow_back,color: Colors.orangeAccent,))
                ],)),

            SizedBox(height: 30,),
            Text("Login here",style:TextStyle(
              color: Colors.orange,
              fontWeight: FontWeight.bold,
              fontSize: 30,
              fontFamily: "Tajawal"
            ),),
            SizedBox(height: 20,),
            Text("Welcome back you are"),
            SizedBox(height: 10,),
            Text("been maised!"),

            Form(child: Column(children: [
              SizedBox(height: 20,),
              CustomFiled(Label: "username"),
              SizedBox(height: 20,),
              CustomFiled(Label: "password"),
              SizedBox(height: 10,),

              TextButton(onPressed: (){},
                  child: Text("Forget your password?"
                      ,textAlign:TextAlign.start
                      ,style: TextStyle(
                          fontSize: 13,
                    color: Colors.deepOrange
                  ))),

              SizedBox(height: 10,),

              MaterialButton(
                padding: EdgeInsets.symmetric(horizontal: 120),
                color: Colors.redAccent,
                textColor: Colors.white,
                onPressed: (){
                  Navigator.pushReplacement(context,MaterialPageRoute(builder: (context)=>Index()));
                },
                child: Text("Sign in"),
              ),


            ],
            )),
            TextButton(onPressed: (){
              Navigator.pushReplacement(context,MaterialPageRoute(builder: (context)=>Sign_up()));
            },
                child: Text("Create new account"
                    ,textAlign:TextAlign.start
                    ,style: TextStyle(
                        color: Colors.black,
                        fontSize: 13
                    ))),
            SizedBox(height: 10,),
            Text("or conitnue with",style: TextStyle(
              color:Colors.redAccent,
            ),),
            SizedBox(height: 5,),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              spacing: 8,
              children: [
              Container(
                padding: EdgeInsets.symmetric(horizontal: 3,vertical: 3),
                decoration: BoxDecoration(
                    color: Colors.grey[300],
                  borderRadius: BorderRadius.circular(5)
                ),
                child: Icon(Icons.facebook,size: 20,),
              ),

                Container(
                  padding: EdgeInsets.symmetric(horizontal: 3,vertical: 3),
                  decoration: BoxDecoration(
                      color: Colors.grey[300],
                      borderRadius: BorderRadius.circular(5)
                  ),
                  child: Icon(Icons.snapchat_outlined,size: 20,),
                ),

                Container(
                  padding: EdgeInsets.symmetric(horizontal: 3,vertical: 3),
                  decoration: BoxDecoration(
                      color: Colors.grey[300],
                      borderRadius: BorderRadius.circular(5)
                  ),
                  child: Icon(Icons.telegram,size: 20,),
                ),

            ],)
          ],
        ),
      ),),
    );
  }
}
