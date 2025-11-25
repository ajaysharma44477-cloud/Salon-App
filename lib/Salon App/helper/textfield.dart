import 'package:flutter/material.dart';
class Textfield12 extends StatelessWidget {
  final TextEditingController controller;
  final String text;
  final Icon icon;
  final  String? Function(String?)? validator;
  const Textfield12({required this.validator,required this.controller,required this.text,required this.icon,super.key});

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      validator:validator ,
      controller: controller,
      decoration: InputDecoration(
          prefixIcon: icon,
          hintText: text,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(21),
          )
      ),
    );
  }
}
