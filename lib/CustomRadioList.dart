import 'package:flutter/material.dart';

class CustomRadioListTile extends StatefulWidget {
  CustomRadioListTile({super.key,required this.Label});

  String? Label;

  @override
  State<CustomRadioListTile> createState() => _State();
}

class _State extends State<CustomRadioListTile> {


  String? isSelected;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [

        Radio(
          value: widget.Label,
          groupValue: isSelected,
          activeColor: Colors.orange,
          onChanged: (value) {
            setState(() {
              isSelected = value;
            });
          },
        ),
        Text("$widget.Label"),
      ],
    );

  }
}
