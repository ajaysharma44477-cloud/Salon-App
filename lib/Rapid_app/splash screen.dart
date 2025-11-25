import 'dart:async';

import 'package:flutter/material.dart';

import 'onboarding.dart';


class Splash extends StatefulWidget {
  const Splash({super.key});

  @override
  State<Splash> createState() => _SplashState();
}

class _SplashState extends State<Splash> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
Timer(Duration(seconds: 2), (){
Navigator.push(context,MaterialPageRoute(builder: (context)=> Onboarding()));
});
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black12,
      body: Stack(
        children: [
          Image.asset("assets/images/Vector.png"),
          Positioned(bottom: 350,left: 120,

              child: Image.asset("assets/images/Rapidshield Logo WHITE AND RED 1.png"))
        ],
      ),
    );
  }
}
