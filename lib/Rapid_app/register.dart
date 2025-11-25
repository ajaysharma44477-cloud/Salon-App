import 'package:flutter/material.dart';
import 'package:loginauth9/Rapid_app/textfield.dart';

import 'Contsiner hepler.dart';
import 'Login.dart';
import 'helper.dart';

class Register extends StatefulWidget {
  const Register({super.key});

  @override
  State<Register> createState() => _RegisterState();
}

class _RegisterState extends State<Register> {
  TextEditingController namecontroller=TextEditingController();
  TextEditingController phonecontroller=TextEditingController();
  TextEditingController emailcontroller=TextEditingController();
  TextEditingController passcontroller=TextEditingController();
  TextEditingController confirmpasscontroller=TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView(
        children: [
          Padding(
            padding: const EdgeInsets.only(left: 20,top: 10),
            child: Column(
              children: [
                Row(
                  children: [
                    Card(
                      child: Container(
                        decoration: BoxDecoration(
                        ),
                        child: IconButton(onPressed: (){}, icon: Icon(Icons.arrow_back_ios,color: Colors.orange,)),
                      ),
                    )
                  ],
                ),
                SizedBox(height: 20,),
                Text("Sign up to Experience uor full security solutions",style: Appwid1.whitebold(Colors.orange.shade800, 25),),
                SizedBox(height: 20,),
                Textfield(text: "Username", controller:namecontroller ),
                SizedBox(height: 20,),
                Textfield(text: "Phone number", controller: phonecontroller),
                SizedBox(height: 20,),
                Textfield(text: "Email", controller: emailcontroller),
                SizedBox(height: 20,),
                Textfield(text: "Password", controller: passcontroller),
                SizedBox(height: 20,),
                Textfield(text: "Confirm Password", controller: confirmpasscontroller),
                SizedBox(height: 20,),

                SizedBox(height: 20,),


              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(left: 20,right: 20),
            child: InkWell(onTap:(){},child: Conhelp(color: Colors.red, colorg1: Colors.red.shade900, text: "Register", colorg2: Colors.black, colorh: Colors.white)),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text("Already have an account?",style: Appwid1.whitebold(Colors.black, 15),),
              TextButton(onPressed: (){
                Navigator.push(context,MaterialPageRoute(builder: (context)=> Login()));
              }, child: Text("Login",style:Appwid1.whitebold(Colors.orange, 17),))
            ],),
          SizedBox(height: 160,),
          Image.asset("assets/images/Group 1686555970.png")
        ],
      ),
    );
  }
}
