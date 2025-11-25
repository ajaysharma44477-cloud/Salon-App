import 'package:flutter/material.dart';

import 'helper.dart';

class gridbro extends StatelessWidget {
  final String text,img;
  const gridbro({required this.text,required this.img,super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 3,
      child: Container(
        height: 100,
        width: 50,
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(21),
            color: Colors.grey.shade100
        ),
        child: Column(
          children: [
            SizedBox(height: 20,),
            ClipRRect(borderRadius: BorderRadius.circular(21),child: Image.asset("assets/images/$img",height:120,width: 120,fit: BoxFit.cover,)),
            SizedBox(height: 20,),
            Center(child: Text("$text",style: Appwid1.whitebold(Colors.black, 15),))
          ],
        ),
      ),
    );
  }
}
