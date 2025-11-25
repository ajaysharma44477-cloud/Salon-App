import 'package:flutter/material.dart';
import 'package:loginauth9/Salon%20App/helper/bold.dart';
class Button extends StatelessWidget {
  final Color color,colorg1,colorg2,colorh;
  final String text;
  const Button({required this.color,required this.colorg1,required this.text,required this.colorg2,required this.colorh,super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 50,
      width: 200,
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
      child: Center(child: TextButton(onPressed: (){}, child: Text("$text",style: Appwidget12.bold(21, colorh),))),
    );
  }
}
