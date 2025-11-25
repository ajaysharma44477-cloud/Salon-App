import 'package:flutter/material.dart';
import 'package:loginauth9/Rapid_app/pop%20arrow.dart';

import 'helper.dart';


class Home2 extends StatefulWidget {
  const Home2({super.key});

  @override
  State<Home2> createState() => _Home2State();
}

class _Home2State extends State<Home2> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView(padding: EdgeInsets.only(left: 20,top: 60),
        children: [
          Row(
            children: [
              Poparrow(),
              SizedBox(width: 40,),
              Text("Emergency Alert",style: TextStyle(color: Colors.orange.shade800,fontSize: 28,fontWeight: FontWeight.bold,fontStyle: FontStyle.italic,shadows: [Shadow(
                blurRadius: 2,offset: Offset(2, 1)
              )]),)

            ],
          ),
          SizedBox(height: 30,),
          InkWell(onLongPress: (){},child: Image.asset("assets/images/Section.png",height: 340,width: 340,)),
          SizedBox(height: 20,),
          Center(child: Text("Tap to Record",style: Appwid1.whitebold(Colors.black, 21),)),
          SizedBox(height: 20,),
          Container(margin: EdgeInsets.only(right: 10),
            height: 150,
            width: double.infinity,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(21),
              border: Border.all(color: Colors.grey,width: 1.5)
            ),
            child: Column(
              children: [
                IconButton(onPressed: (){}, icon: Icon(Icons.videocam,size: 70,)),
                Text("Record a 60 second video",style: Appwid1.whitebold(Colors.grey, 21),)
              ],
            ),
          ),
          SizedBox(height: 30,),
          Padding(
            padding: const EdgeInsets.only(left: 100,right: 100),
            child: ElevatedButton(onPressed: (){}, style: ElevatedButton.styleFrom(
              backgroundColor:Colors.red ,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadiusGeometry.circular(21)
              ),elevation: 3
            ),child: Text("SEND S.O.S",style: Appwid1.whitebold(Colors.white, 21),)),
          )
        ],
      ),
    );
  }
}
