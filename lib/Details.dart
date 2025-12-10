import 'package:flutter/material.dart';
import 'Index.dart';

class Details extends StatefulWidget {
  final data;

  const Details({super.key, required this.data});

  @override
  State<Details> createState() => _DetailsState();
}

class _DetailsState extends State<Details> {

  String? isSelected;
  int amount = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.orange[100],
        title: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("TechCart", style: TextStyle(fontWeight: FontWeight.w600,
                fontSize: 20,
                color: Colors.black)),
            SizedBox(width: 4,),
            Text("Store", style: TextStyle(fontWeight: FontWeight.w600,
                fontSize: 18,
                color: Colors.orange)),
            SizedBox(width: 6,),
            Icon(Icons.store)
          ],),


      ),
      endDrawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
              decoration: BoxDecoration(
                image: DecorationImage(
                    image: AssetImage("images/drawer.jpg"), fit: BoxFit.cover),
              ),
              child: Text("", style: TextStyle(fontSize: 22)),
            ),
            Container(
              alignment: Alignment.center,
              child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    ListTile(
                      leading: Icon(Icons.home, color: Colors.orange,),
                      title: Text("Home",
                          style: TextStyle(fontWeight: FontWeight.w600,)),
                      onTap: () {},
                    ),

                    ListTile(
                      leading: Icon(Icons.settings, color: Colors.orange,),
                      title: Text("Settings",
                          style: TextStyle(fontWeight: FontWeight.w600,)),
                      onTap: () {},
                    ),

                    ListTile(
                      leading: Icon(Icons.contact_page, color: Colors.orange,),
                      title: Text("Contact us",
                          style: TextStyle(fontWeight: FontWeight.w600,)),
                      onTap: () {},
                    ),

                    ListTile(
                      leading: Icon(Icons.privacy_tip, color: Colors.orange,),
                      title: Text("Privacy",
                          style: TextStyle(fontWeight: FontWeight.w600,)),
                      onTap: () {},
                    ),
                    ListTile(
                      leading: Icon(Icons.login, color: Colors.orange,),
                      title: Text("Sign up",
                          style: TextStyle(fontWeight: FontWeight.w600,)),
                      onTap: () {},
                    ),
                    ListTile(
                      leading: Icon(Icons.logout, color: Colors.orange,),
                      title: Text("Logout",
                          style: TextStyle(fontWeight: FontWeight.w600,)),
                      onTap: () {},
                    ),
                    // Divider(),
                    ListTile(
                      leading: Icon(Icons.info, color: Colors.orange,),
                      title: Text("About us",
                          style: TextStyle(fontWeight: FontWeight.w600,)),
                      onTap: () {},
                    ),

                  ]),)


          ],
        ),
      ),
      body: ListView(

        children: [
          Column(children: [
            Container(
            width: 200,
            height: 200,
            child: Image.asset(widget.data['image']),),

          Center(child: Column(
          children: [
          SizedBox(height: 5,),
          Text(widget.data['title'],style: TextStyle(
          fontWeight: FontWeight.w800,
          fontSize: 24
          ),),
          SizedBox(height: 15),
          Text(widget.data['subtitle'],style: TextStyle(
          fontWeight: FontWeight.w400,
          fontSize: 15
          ),),

          SizedBox(height: 15,),
          Text("Price : ${widget.data['price']}",style: TextStyle(
          color: Colors.orange,
          fontWeight: FontWeight.w700,
          fontSize: 15
          ),),
          SizedBox(height: 15,),
          Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
          Column(
          children: [
          Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

          Radio(
          value: "red",
          groupValue: isSelected,
          activeColor: Colors.red,
          onChanged: (value) {
          setState(() {
          isSelected = value;
          });
          },
          ),
          Text("red"),
          ],
          ),

          Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

          Radio(
          value: "blue",
          groupValue: isSelected,
          activeColor: Colors.blue,
          onChanged: (value) {
          setState(() {
          isSelected = value;
          });
          },
          ),
          Text("blue"),
          ],
          ),



          ],
          ),

          Column(
          children: [
          Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

          Radio(
          value: "black",
          groupValue: isSelected,
          activeColor: Colors.black,
          onChanged: (value) {
          setState(() {
          isSelected = value;
          });
          },
          ),
          Text("black"),
          ],
          ),

          Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

          Radio(
          value: "orange",
          groupValue: isSelected,
          activeColor: Colors.orange,
          onChanged: (value) {
          setState(() {
          isSelected = value;
          });
          },
          ),
          Text("orange"),
          ],
          ),



          ],
          ),
          ],
          ),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [

            Container(
              width: 45,
              height: 25,
              child: MaterialButton(
                onPressed: (){
                  setState(() {
                    amount = amount - 1;
                  });
                },
                child: Text("-"),color: Colors.orangeAccent.withOpacity(0.8),
              ),),


              SizedBox(width: 4,),
              Text("$amount"),
              SizedBox(width: 4,),

                Container(
                  width: 45,
                  height: 25,
                  child: MaterialButton(
                    onPressed: (){
                      setState(() {
                        amount = amount + 1;
                      });
                    },
                    child: Text("+"),color: Colors.orangeAccent.withOpacity(0.8),
                  ),),
            ],),

          Container(
          height: 30,
          width: 200,
          margin: EdgeInsets.only(bottom: 20,top: 20),
          child: MaterialButton(
          color: Colors.black,
          textColor: Colors.orange,
          child: Text(
          "Buy",
          style: TextStyle(
          fontWeight: FontWeight.w600,
          fontSize: 15,
          ),
          ),
          onPressed: () {
          showDialog(
              context: context,
              builder: (context){
                return AlertDialog(
                  title: Text("Congratulation",style: TextStyle(
                    fontWeight: FontWeight.w700
                  ),),
                  contentPadding: EdgeInsets.all(20),
                  content: Text("Your Order has been successfully submitted and will be shipped soon"),
                  actions: [
                    TextButton(
                        child: Text("OK"),
                    onPressed: (){
                      Navigator.pushReplacement(context,MaterialPageRoute(builder: (context)=>Index()));
                    },
                    )
                  ],
                );
              });
          },
          ),
          ),


          ],
          ))
          ],),



  ],


  )



    );
  }
}
