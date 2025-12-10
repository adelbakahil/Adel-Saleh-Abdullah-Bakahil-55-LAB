import 'package:flutter/material.dart';
class Search extends StatelessWidget {
  const Search({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body:
        Column(
          children: [
            Row(children: [

              Container(
                width: 260,
                height: 40,
                margin: EdgeInsets.only(top: 30,bottom: 30,left: 30),
                alignment: Alignment.center,

                child: TextFormField(
                  decoration: InputDecoration(
                      border: OutlineInputBorder(),
                      labelText: "write here",
                      labelStyle: TextStyle(
                          color: Colors.orange
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.orange),
                      ),
                      enabledBorder: OutlineInputBorder(
                          borderSide: BorderSide(color: Colors.grey)
                      )
                  ),
                  keyboardType: TextInputType.text,
                ),
              ),

              Container(
                width: 40,
                height: 40,
                margin: EdgeInsets.only(
                    left: 10
                ),
                decoration: BoxDecoration(
                  color: Colors.orange,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: IconButton(
                    icon: Icon(Icons.search,color: Colors.white,),
                    onPressed: (){

                    }),
              ),


            ],),

            SizedBox(height: 150),

            Icon(Icons.search,size: 50,color: Colors.grey,),



          ],
        )

    );
  }
}
