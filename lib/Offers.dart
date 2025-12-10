import 'package:flutter/material.dart';
import 'CustomContainer.dart';
class Offers extends StatelessWidget {
  const Offers({super.key});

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
        leading: Icon(Icons.shopping_cart, color: Colors.white,),
      ),

      body: SingleChildScrollView(
        child: Column(
        children: [

          SizedBox(height: 5,),
          Align(
            alignment: Alignment.centerLeft,
            child: Text("   New Watches",style: TextStyle(
              fontWeight: FontWeight.w800
          ),),),
          SizedBox(height: 5,),


          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [

                CustomContainer(imagePath:"images/watch1.png",color: Colors.orangeAccent.withOpacity(0.2),),
                CustomContainer(imagePath:"images/watch2.png",color: Colors.orangeAccent.withOpacity(0.2),),
                CustomContainer(imagePath:"images/watch3.png",color: Colors.orangeAccent.withOpacity(0.2),),
                CustomContainer(imagePath:"images/watch5.webp",color: Colors.orangeAccent.withOpacity(0.2),),
                CustomContainer(imagePath:"images/watch7.webp",color: Colors.orangeAccent.withOpacity(0.2),),
                CustomContainer(imagePath:"images/watch8.webp",color: Colors.orangeAccent.withOpacity(0.2),),
                CustomContainer(imagePath:"images/watch9.webp",color: Colors.orangeAccent.withOpacity(0.2),),

              ],
            ),
          ) ,


          SizedBox(height: 5,),
          Align(
            alignment: Alignment.centerLeft,
            child: Text("   New Phones",style: TextStyle(
                fontWeight: FontWeight.w800
            ),),),
          SizedBox(height: 5,),


          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [

                CustomContainer(imagePath:"images/phone1.png",color: Colors.orangeAccent.withOpacity(0.3),),
                CustomContainer(imagePath:"images/phone2.png",color: Colors.orangeAccent.withOpacity(0.3),),
                CustomContainer(imagePath:"images/phone4.png",color: Colors.orangeAccent.withOpacity(0.3),),
                CustomContainer(imagePath:"images/phone5.png",color: Colors.orangeAccent.withOpacity(0.3),),
                CustomContainer(imagePath:"images/phone6.png",color: Colors.orangeAccent.withOpacity(0.3),),

              ],
            )
          ),


          SizedBox(height: 5,),
          Align(
            alignment: Alignment.centerLeft,
            child: Text("   New Laptops",style: TextStyle(
                fontWeight: FontWeight.w800
            ),),),
          SizedBox(height: 5,),


          SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [

                  CustomContainer(imagePath:"images/computer1.png",color: Colors.orangeAccent.withOpacity(0.4),),
                  CustomContainer(imagePath:"images/computer2.png",color: Colors.orangeAccent.withOpacity(0.4),),
                  CustomContainer(imagePath:"images/laptop8.png",color: Colors.orangeAccent.withOpacity(0.4),),
                  CustomContainer(imagePath:"images/laptop9.png",color: Colors.orangeAccent.withOpacity(0.4),),
                  CustomContainer(imagePath:"images/laptop10.png",color: Colors.orangeAccent.withOpacity(0.4),),

                ]
              )
          ),


          SizedBox(height: 5,),
          Align(
            alignment: Alignment.centerLeft,
            child: Text("   New Screen",style: TextStyle(
                fontWeight: FontWeight.w800
            ),),),
          SizedBox(height: 5,),


          SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                  children: [

                    CustomContainer(imagePath:"images/screen1.png",color: Colors.orangeAccent.withOpacity(0.5),),
                    CustomContainer(imagePath:"images/screen5.png",color: Colors.orangeAccent.withOpacity(0.5),),
                    CustomContainer(imagePath:"images/screen3.png",color: Colors.orangeAccent.withOpacity(0.5),),
                    CustomContainer(imagePath:"images/screen4.png",color: Colors.orangeAccent.withOpacity(0.5),),
                    CustomContainer(imagePath:"images/screen2.png",color: Colors.orangeAccent.withOpacity(0.5),),
                    CustomContainer(imagePath:"images/screen6.png",color: Colors.orangeAccent.withOpacity(0.5),),

                  ]
              )
          ),







        ],
      )
      )
    );
  }
}
