import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:loginauth9/Rapid_app/register.dart';
import 'package:loginauth9/Rapid_app/textfield.dart';

import 'Contsiner hepler.dart';
import 'helper.dart';
import 'home.dart';
import 'otp.dart';


class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  TextEditingController namecontroller=TextEditingController();
  TextEditingController passcontroller=TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
     body: ListView(padding: EdgeInsets.only(left: 20,top: 60),
       physics: NeverScrollableScrollPhysics(),
       children: [
         Row(children: [
           Material(elevation: 3,
             child: Container(decoration: BoxDecoration(
               shape: BoxShape.rectangle,
               borderRadius: BorderRadius.circular(31)
             ),
               child: IconButton(onPressed: (){}, icon: Icon(Icons.arrow_back_ios,color: Colors.orange,)),

             ),
           ),

         ],),
         SizedBox(height: 30,),
         Text("Welcome back! Glad to\n see you Again!",style: TextStyle(color: Colors.orange.shade700,fontSize: 31,fontWeight: FontWeight.bold),),
         SizedBox(height: 30,),
         Textfield(text: "username",controller: namecontroller,),
         SizedBox(height: 30,),
         Textfield(text: "Password",controller: passcontroller,),
         SizedBox(height: 10,),
         Align(alignment:Alignment.centerLeft,child: TextButton(onPressed: (){
           Navigator.push(context,MaterialPageRoute(builder: (context)=> Otp()));
         }, child: Text("Forgot Password?",style: Appwid1.whitebold(Colors.grey, 15),))),
         SizedBox(height: 20,),
         Padding(
           padding: const EdgeInsets.only(left: 10,right: 20),
           child: InkWell(onTap: (){
             Navigator.push(context,MaterialPageRoute(builder: (context)=> Page1bro()));

           },child: Conhelp(color: Colors.red, colorg1: Colors.red.shade700, text: "Login", colorg2: Colors.black, colorh: Colors.white)),
         ),
         SizedBox(height: 10,),
         Row(mainAxisAlignment: MainAxisAlignment.center,
           children: [
             Text("Dont have an account?"),
             TextButton(onPressed: (){
               Navigator.push(context,MaterialPageRoute(builder: (context)=> Register()));
             }, child: Text("Register",style: Appwid1.whitebold(Colors.orange, 18),)),
             
           ],
         ),
         SizedBox(height: 10,),
         Center(child: Text("or Login with",style: Appwid1.whitebold(Colors.grey, 15),)),
         SizedBox(height: 30,),
         Row(spacing: 20,
           mainAxisAlignment: MainAxisAlignment.center,
           children: [
             Card(
               elevation: 6,
               child: Container(
                 height: 50,
                 width: 50,
                 decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                   border: Border.all(color: Colors.grey)
               
                 ),
                 child: Image.asset("assets/images/facebook-7118901_640.webp",fit: BoxFit.cover,height: 40,width: 40,),
               ),

             ),
             Card(
               elevation: 6,
               child: Container(
                 height: 50,
                 width: 50,
                 decoration: BoxDecoration(
                     borderRadius: BorderRadius.circular(10),
                     border: Border.all(color: Colors.grey)

                 ),
                 child: Image.asset("assets/images/logo-google-1991840_1280 (2).webp",fit: BoxFit.cover,height: 40,width: 40,),
               ),

             )
           ],
         ),
         SizedBox(height: 125,),
     Row(
       children: [
         Image.asset("assets/images/Group 1686555970.png",height: 60,width: 380,)
       ],
    
    )


         

       ],
     ),
    );
  }
}
