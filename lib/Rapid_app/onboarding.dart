import 'package:flutter/material.dart';
import 'package:loginauth9/Rapid_app/register.dart';


import 'Contsiner hepler.dart';
import 'Login.dart';

class Onboarding extends StatefulWidget {
  const Onboarding({super.key});

  @override
  State<Onboarding> createState() => _OnboardingState();
}

class _OnboardingState extends State<Onboarding> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView(
        physics: NeverScrollableScrollPhysics(),
       // padding: EdgeInsets.only(left: 50,right: 50),
        children: [
          SizedBox(
            height: 100,),
          Center(child: Image.asset("assets/images/Group 129.png",height: 200,width: 200,)),
          SizedBox(height: 30,),
         Padding(
           padding: const EdgeInsets.only(left: 50,right: 50),
           child: InkWell(onTap:(){
             Navigator.push(context,MaterialPageRoute(builder: (context)=> Login()));
           },child: Conhelp(color: Colors.red, colorg1: Colors.red.shade700, text: "LOGIN", colorg2: Colors.black, colorh: Colors.white)),
         ),
          SizedBox(height: 20,),
          Padding(
            padding: const EdgeInsets.only(left: 50,right: 50),
            child: InkWell(onTap:(){ Navigator.push(context,MaterialPageRoute(builder: (context)=> Register()));},child: Conhelp(color: Colors.white, colorg1: Colors.white, text: "REGISTER", colorg2: Colors.white, colorh: Colors.black)),
          ),
          SizedBox(height: 30,),
          TextButton(onPressed: (){}, child: Text("Continue as a guest",style: TextStyle(color: Colors.black,decoration: TextDecoration.underline,decorationColor:Colors.black,decorationThickness:2,fontSize: 15,fontWeight: FontWeight.bold),)),
          SizedBox(height: 270,),
          Row(
            children: [
              Image.asset("assets/images/Group 1686555970.png",height: 60,width: 400,)
            ],
          )
        ],
      ),
    )
    ;
  }
}
