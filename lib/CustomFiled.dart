import 'package:flutter/material.dart';
class CustomFiled extends StatelessWidget {
   CustomFiled({super.key , required this.Label });
 String Label;
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      decoration: InputDecoration(
        filled: true,
        fillColor: Colors.grey[200],
        labelText: "$Label",
        border:OutlineInputBorder(

        ),

        contentPadding: EdgeInsets.symmetric(vertical: 8,horizontal: 12),

        focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: BorderSide(color: Colors.orangeAccent)
        ),

        enabledBorder: OutlineInputBorder(
            borderSide: BorderSide(color: Colors.white),
          borderRadius: BorderRadius.circular(10),
        )
      ),
    );
  }
}
