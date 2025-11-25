import 'package:flutter/material.dart';
class Poparrow extends StatelessWidget {
  const Poparrow({super.key});

  @override
  Widget build(BuildContext context) {
    return  Row(children: [
      Card(
        child: Container(
          decoration: BoxDecoration(
              shape: BoxShape.rectangle
          ),
          child: IconButton(onPressed: (){}, icon: Icon(Icons.arrow_back_ios,color: Colors.orange,)),
        ),
      )
    ],);
  }
}
