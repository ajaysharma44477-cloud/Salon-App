import 'package:flutter/material.dart';

import 'helper.dart';

class Conhelp extends StatelessWidget {
  final Color color,colorg1,colorg2,colorh;
  final String text;

  const Conhelp({required this.color,required this.colorg1,required this.text,required this.colorg2,required this.colorh,super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 50,
      width: 50,
      decoration: BoxDecoration(
          border: Border.all(color: Colors.black,width: 2),
          borderRadius: BorderRadius.circular(10),
          shape: BoxShape.rectangle,
          //: Colors.red,
          gradient: LinearGradient(begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                color,
                colorg1,
                colorg2

              ])
      ),
      child: Center(child: TextButton(onPressed: (){}, child: Text("$text",style: Appwid1.whitebold(colorh, 15),))),
    );
  }
}
