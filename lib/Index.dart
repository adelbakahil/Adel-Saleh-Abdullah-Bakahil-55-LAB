import 'package:flutter/material.dart';
import 'Home.dart';
import 'Search.dart';
import 'Inbox.dart';
import 'Offers.dart';
import 'Search.dart';

class Index extends StatefulWidget {
  const Index({super.key});

  @override
  State<Index> createState() => _indexState();
}

class _indexState extends State<Index> {

  int bottomNavBar = 0;

  List <Widget> pages = [
     Home(),
    Search(),
    Inbox(),
    Offers()
  ];

  String getTiral (int index){
    switch (index){
      case 0 :
        return "Home Page";
      case 1 :
        return "Search Page";
      case 2 :
        return "Inbox Page";
      case 3 :
        return "Settings Page";
      default :
        return "Page";
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: pages[bottomNavBar],

      bottomNavigationBar: BottomNavigationBar(

        currentIndex: bottomNavBar,
        type: BottomNavigationBarType.fixed,
        backgroundColor: Colors.orangeAccent,

        selectedItemColor: Colors.black,
        selectedFontSize: 12,
        selectedIconTheme: IconThemeData(size: 22),

        unselectedItemColor:Colors.white,
        unselectedFontSize: 10,
        unselectedIconTheme: IconThemeData(size: 18),


        onTap: (index){
         setState(() {
           bottomNavBar = index ;
         });
        },
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home),label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.search),label: "Search"),
          BottomNavigationBarItem(icon: Icon(Icons.inbox),label: "Inbox"),
          BottomNavigationBarItem(icon: Icon(Icons.local_offer_outlined),label: "Offers"),
        ],
      ),
    );
  }
}
