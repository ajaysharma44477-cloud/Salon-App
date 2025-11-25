import 'package:flutter/material.dart';

class Done1 extends StatefulWidget {
  const Done1({super.key});

  @override
  State<Done1> createState() => _Done1State();
}

class _Done1State extends State<Done1> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("done"),),
    );
  }
}
