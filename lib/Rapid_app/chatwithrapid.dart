import 'package:flutter/material.dart';
import 'package:loginauth9/Rapid_app/pop%20arrow.dart';
import 'package:loginauth9/Rapid_app/textfield.dart';

import 'Contsiner hepler.dart';
import 'helper.dart';


class Chatwithrapid extends StatefulWidget {
  const Chatwithrapid({super.key});

  @override
  State<Chatwithrapid> createState() => _ChatwithrapidState();
}

class _ChatwithrapidState extends State<Chatwithrapid> {
  TextEditingController namecontroller=TextEditingController();
  TextEditingController emailcontroller=TextEditingController();
  TextEditingController phonenocontroller=TextEditingController();
  TextEditingController describecontroller=TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: Poparrow(),
        title: Text("Chat with Rapid Shield",style: Appwid1.whitebold(Colors.orange, 24),),centerTitle: true,
        actions: [IconButton(onPressed: (){}, icon: Badge(child: Icon(Icons.notification_add,size: 31,)))],
      ),
      body: ListView(
        padding: EdgeInsets.only(left: 10,right: 10),
        children: [
          SizedBox(height: 40,),
          Textfield(text: "your name", controller: namecontroller),
          SizedBox(height: 40,),
          Textfield(text: "Enter your Email", controller: namecontroller),
          SizedBox(height: 40,),
          Textfield(text: "Enter Phone Number", controller: namecontroller),
          SizedBox(height: 40,),
      Card(margin: EdgeInsets.only(left: 10,right: 20),
        elevation: 4,
        child: TextField(
          maxLines: 8,
          controller: describecontroller,
          decoration: InputDecoration(
              contentPadding: EdgeInsets.only(left: 20),
              hintText: "Please describe the reason",
              hintStyle: TextStyle(color: Colors.grey),
              border: InputBorder.none

          ),
        ),
      ),
          SizedBox(height: 30,),
          Padding(
            padding: const EdgeInsets.only(left: 10,right: 10),
            child: InkWell(onTap:(){},child: Conhelp(color: Colors.red, colorg1: Colors.red.shade800, text: "Chat", colorg2: Colors.black, colorh: Colors.white)),
          )
        ],
      ),
    );
  }
}
