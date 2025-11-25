import 'package:flutter/material.dart';
import 'package:loginauth9/Rapid_app/pop%20arrow.dart';

import '../Login_Pages/home.dart';
import 'Contsiner hepler.dart';
import 'helper.dart';


class Otp extends StatefulWidget {
  const Otp({super.key});

  @override
  State<Otp> createState() => _OtpState();
}

class _OtpState extends State<Otp> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.only(left: 20,right: 20),
        child: ListView(
          children: [
           Poparrow(),
            SizedBox(height: 20,),
            Text("OTP Verification",style: Appwid1.whitebold(Colors.orange.shade800, 31),),
            SizedBox(height: 10,),
            Text("Enter the verification code we just send to your email address.",style: Appwid1.whitebold(Colors.grey, 15),),
            SizedBox(height: 30,),

            SizedBox(height: 30,),
            Padding(
              padding: const EdgeInsets.only(left: 29,right: 29),
              child: InkWell(onTap: (){
                Navigator.push(context,MaterialPageRoute(builder: (context)=> Home()));
              },child: Conhelp(color: Colors.red, colorg1: Colors.red.shade800, text: "Verify", colorg2: Colors.black, colorh: Colors.white)),
            ),
            SizedBox(height: 20,),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text("Did'nt ge a code?",style: Appwid1.whitebold(Colors.black, 15),),
                TextButton(onPressed: (){}, child: Text("Resend",style: Appwid1.whitebold(Colors.orange, 19),))
              ],
            )

          ],
        ),
      ),
    );
  }
}
