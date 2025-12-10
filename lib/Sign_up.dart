import 'package:flutter/material.dart';
import 'CustomFiled.dart';
import 'Login.dart';
import 'Home.dart';
import 'Register.dart';
import 'Index.dart';
class Sign_up extends StatelessWidget {
  const Sign_up({super.key});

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


            SizedBox(height: 20,),
            Text("Create Account",style: TextStyle(
                color: Colors.orange,
                fontWeight: FontWeight.bold,
                fontSize: 30
            ),),
            SizedBox(height: 20,),
            Text("Create your account and enjoy be our servces"),
            SizedBox(height: 10,),
            Text("Lets go frined!"),

            Form(child: Column(children: [
              SizedBox(height: 20,),
              CustomFiled(Label: "name"),
              SizedBox(height: 20,),
              CustomFiled(Label: "email"),
              SizedBox(height: 20,),
              CustomFiled(Label: "password"),


              SizedBox(height: 20,),

              MaterialButton(
                padding: EdgeInsets.symmetric(horizontal: 120),
                color: Colors.redAccent,
                textColor: Colors.white,
                onPressed: (){
                  Navigator.push(context,MaterialPageRoute(builder: (context)=>Index()));
                },
                child: Text("Sign up"),
              ),
              SizedBox(height: 10,),


            ],
            )),
            TextButton(onPressed: (){
              Navigator.pushReplacement(context,MaterialPageRoute(builder: (context)=>Login()));
            },
                child: Text("Already have an account"
                    ,textAlign:TextAlign.start
                    ,style: TextStyle(
                        color: Colors.black,
                        fontSize: 13
                    ))),
            SizedBox(height: 10,),
            Text("or conitnue with",style: TextStyle(
              color:Colors.redAccent,
              fontSize: 12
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
