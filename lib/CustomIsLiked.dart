import 'package:flutter/material.dart';

class Customisliked extends StatefulWidget {
  const Customisliked({super.key});

  @override
  State<Customisliked> createState() => _CustomislikedState();
}

class _CustomislikedState extends State<Customisliked> {

  bool isLiked = false;

  @override
  Widget build(BuildContext context) {
    return IconButton(
        icon: Icon(isLiked ? Icons.star : Icons.star_border,color: isLiked? Colors.redAccent : Colors.red,),

      onPressed: (){
          setState(() {
            isLiked = !isLiked;
          });
      },
    );
  }
}
