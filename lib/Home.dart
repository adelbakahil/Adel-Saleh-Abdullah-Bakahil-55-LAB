import 'package:flutter/material.dart';
import 'Details.dart';
import 'login.dart';
import 'Search.dart';
class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  List Categories = [
    {
      "icon_name" : Icons.mobile_screen_share,
      "title" : "Phone" ,
    },
    {
      "icon_name" : Icons.tablet,
      "title" : "Tablet" ,
    },
    {
      "icon_name" : Icons.computer,
      "title" : "Computer" ,
    },
    {
      "icon_name" : Icons.tv,
      "title" : "TV" ,
    },
    {
      "icon_name" : Icons.card_giftcard,
      "title" : "Person" ,
    },
    {
      "icon_name" : Icons.watch,
      "title" : "Watch" ,
    },

  ];

  List Products = [
    {
      "image":"images/computer1.png",
      "title": "Hp Zbook",
      "subtitle":"Description the product",
      "price":"1100\$"
    },
    {
      "image":"images/computer2.png",
      "title": "Lenovo",
      "subtitle":"Description the product",
      "price":"950\$"
    },
    {
      "image":"images/phone1.png",
      "title": "iphone Pro Max",
      "subtitle":"Description the iphone",
      "price":"2000\$"
    },
    {
      "image":"images/screen1.png",
      "title": "Samsunge",
      "subtitle":"Description the Screens of Samsunge",
      "price":"1600\$"
    },
    {
      "image":"images/watch1.png",
      "title": "Roial",
      "subtitle":"Description the Watches",
      "price":"2000\$"
    },
    {
      "image":"images/watch2.png",
      "title": "Marka",
      "subtitle":"Description the Watches",
      "price":"500\$"
    },
    {
      "image":"images/phone2.png",
      "title": "iphone Pro",
      "subtitle":"Description the iphones",
      "price":"1000\$"
    },
    {
      "image":"images/screen2.png",
      "title": "iphone Pro Max",
      "subtitle":"Description the iphone of sony",
      "price":"5000\$"
    }
  ];
int selectedIndex = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
          padding: EdgeInsets.all(10),
          child: ListView(
            children:[
              Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [

                Expanded(
                  child:TextFormField(
                    style: TextStyle(
                      color: Colors.black
                    ),
                    decoration: InputDecoration(
                      hintText: "Search",
                      hintStyle: TextStyle(color: Colors.black),
                      filled: true,
                      border : InputBorder.none,
                      fillColor: Colors.orange.withOpacity(0.2),
                    ),
                  ),
                ),


                PopupMenuButton(
                    icon: Icon(Icons.menu ,color: Colors.orangeAccent,size: 40,),
                    itemBuilder: (context)=> [

                      PopupMenuItem(child: Row(children: [
                        Icon(Icons.login),Text(" Login"),
                      ],),
                      onTap: (){
                        Navigator.push(context,MaterialPageRoute(builder: (context)=> Login()));
                      },
                      ),

                      PopupMenuItem(child: Row(children: [
                        Icon(Icons.search),Text(" Search"),
                      ],),
                        onTap: (){
                          Navigator.push(context,MaterialPageRoute(builder: (context)=> Search()));
                        },
                      ),
                      PopupMenuItem(child: Row(children: [
                        Icon(Icons.contacts),Text(" Conact")
                      ],)),

                      PopupMenuItem(child: Row(children: [
                        Icon(Icons.settings),Text(" Settings")
                      ],)),

                      PopupMenuItem(
                          child: Row(children: [
                        Icon(Icons.info),Text(" About")
                      ],)),

                    ])
              ],
            ),
            SizedBox(height: 20,),
            Text("Categories",style: TextStyle(fontWeight: FontWeight.w800,fontSize: 17)),
              SizedBox(height: 7,),

              // Categories Show
              Container(
                  height: 110,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  // shrinkWrap: true,
                    itemCount: Categories.length ,
                    itemBuilder: (context,i){
                      return  GestureDetector(
                        onTap: (){
                          setState(() {
                            selectedIndex = i;
                          });
                        },
                        child: Container(
                          padding: EdgeInsets.all(10),
                          child:
                          Column(
                            children: [
                              Container(
                                width: 60,
                                height: 60,
                                decoration: BoxDecoration(
                                    color: selectedIndex == i? Colors.orange[200]: Colors.grey[200],
                                    borderRadius: BorderRadius.circular(50)
                                ),
                                child: Icon(Categories[i]["icon_name"]),
                              ),
                              SizedBox(height: 8,),
                              Text(Categories[i]["title"],style: TextStyle(fontWeight: FontWeight.w600,fontSize: 14),),
                            ],
                          ),
                        ),
                      );
                    }

                )
              ),


              // Products
              SizedBox(height: 10,),
              Text("Products",style: TextStyle(fontWeight: FontWeight.w800,fontSize: 20)),
              SizedBox(height: 10,),

              GridView.builder(
                physics: NeverScrollableScrollPhysics(),
                  shrinkWrap: true,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2 ,childAspectRatio: 0.75),
                  
                  itemCount: Products.length,
                itemBuilder: (context,i){
                    return  InkWell(
                      child: Container(
                          decoration: BoxDecoration(
                              boxShadow: [BoxShadow(
                                  color:Colors.orangeAccent,
                                  blurRadius: 20,
                                  spreadRadius: 1,
                                  offset: Offset(0,0)
                              )]
                          ),
                          child:Card(child: Column(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [

                                Expanded(
                                  child: Image.asset(Products[i]["image"],fit: BoxFit.contain,),
                                ),

                                Column(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    Text(Products[i]["title"],style: TextStyle(
                                        fontWeight: FontWeight.w700,
                                        fontSize: 20
                                    ),),

                                    Text(Products[i]["subtitle"],textAlign: TextAlign.center,style: TextStyle(
                                        fontWeight: FontWeight.w400,
                                        fontSize: 12
                                    ),),

                                    Text(Products[i]["price"],style: TextStyle(
                                        color: Colors.orange,
                                        fontWeight: FontWeight.w700,
                                        fontSize: 15
                                    ),),
                                  ],
                                ),



                                Container(
                                  height: 18,
                                  width: 70,
                                  margin: EdgeInsets.symmetric(vertical: 10),
                                  child: MaterialButton(
                                    color: Colors.black,
                                    textColor: Colors.orange,
                                    child: Text(
                                      "Details",
                                      style: TextStyle(
                                        fontWeight: FontWeight.w600,
                                        fontSize: 10,
                                      ),
                                    ),
                                    onPressed: () {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) => Details(data: Products[i]),
                                        ),
                                      );
                                    },
                                  ),
                                )


                              ]
                          ),)
                      ),
                      onTap: (){
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => Details(data: Products[i]),
                          ),
                        );
                      },
                    );
                },


              ),



            ],
        ),
    ),
      

    
    );
  }
}
