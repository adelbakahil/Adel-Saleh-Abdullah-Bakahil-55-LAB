import 'package:flutter/material.dart';
import 'Customisliked.dart';
class Inbox extends StatelessWidget {
  const Inbox({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: Text("TechCart Store", style: TextStyle(
              fontWeight: FontWeight.w700,
              color: Colors.white
          ),),
          centerTitle: true,
          backgroundColor: Colors.orange,
          leading: Icon(Icons.message, color: Colors.white,),
        ),
        body: ListView(
            children: [

        Card(
          margin: EdgeInsets.symmetric(horizontal: 10,vertical: 10),
        child: Column(
        children: [
          ListTile(
            title: Text("Mr.Alzuber Alsoudi"),
        subtitle: Text("Sineor mobile applaction devloper",style: TextStyle(
            fontSize: 12
        )),
        leading: Icon(Icons.code, color: Colors.orange,),
        trailing: Customisliked(),

        ),]
    ),),


    Card(
      margin: EdgeInsets.symmetric(horizontal: 10,vertical: 10),
    child: Column(
    children: [
    ListTile(
    title: Text("Adel Saleh Bakahil"),
    subtitle: Text("IT department student his number 55",style: TextStyle(
      fontSize: 12
    ),),
    leading: Icon(Icons.code_rounded,color: Colors.black,),
    trailing: Customisliked(),
    ),
    ]),),


    Card(
      margin: EdgeInsets.symmetric(horizontal: 10,vertical: 10),
    child: Column(
    children: [
    ListTile(
    title: Text("Saleh Atick Omeer"),
    subtitle: Text("IT department student his number 54",style: TextStyle(
        fontSize: 12
    )),
    leading: Icon(Icons.code_off,color: Colors.orange,),
    trailing: Customisliked(),

    ), ]),),



    ],
    )
    );
    }
}