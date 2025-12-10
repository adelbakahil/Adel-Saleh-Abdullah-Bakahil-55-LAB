import 'package:flutter/material.dart';
import 'Index.dart';
class CustomContainer extends StatelessWidget {
   CustomContainer({super.key ,required this.imagePath, required this.color});
 String imagePath;
 Color color;
  @override
  Widget build(BuildContext context) {
    return InkWell(
        child: Container(
      margin: EdgeInsets.all(5),
      width: 100,
      height: 100,
      decoration: BoxDecoration(
          color: Colors.orangeAccent.withOpacity(0.2),
          borderRadius: BorderRadius.circular(12)
      ),
      child:
      Image.asset("$imagePath",fit: BoxFit.cover,),
    ),
      onTap: (){
        Navigator.pushReplacement(context,MaterialPageRoute(builder: (context)=>Index()));
      },
    );
  }
}
