import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class Textfield extends StatelessWidget {
  final String text;
  TextEditingController controller;
   Textfield({required this.text,required this.controller,super.key});

  @override
  Widget build(BuildContext context) {
    return Card(margin: EdgeInsets.only(left: 10,right: 20),
      elevation: 4,
      child: TextField(
        controller: controller,
        decoration: InputDecoration(
            contentPadding: EdgeInsets.only(left: 20),
            hintText: text,
            hintStyle: TextStyle(color: Colors.grey),
            border: InputBorder.none

        ),
      ),
    );
  }
}
