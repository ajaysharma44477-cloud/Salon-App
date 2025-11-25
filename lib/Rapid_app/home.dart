import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import 'package:slide_to_act/slide_to_act.dart';

import '../Login_Pages/home.dart';
import 'Settings.dart';
import 'chatwithrapid.dart';
import 'editpro.dart';
import 'grid.dart';
import 'helper.dart';

class Page1bro extends StatefulWidget {
  const Page1bro({super.key});

  @override
  State<Page1bro> createState() => _Page1broState();
}

class _Page1broState extends State<Page1bro> {
  final slide=GlobalKey();
  final drawer=GlobalKey<ScaffoldState>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: drawer,
      backgroundColor: Colors.grey.shade200,
      appBar: AppBar(
        backgroundColor: Colors.grey.shade200,
        elevation: 0,
        leading: IconButton(onPressed: (){setState(() {
          drawer.currentState!.openDrawer();
        });}, icon: Icon(CupertinoIcons.list_dash,size: 31,)),
        title: Text("Emergency Alert",style: Appwid1.whitebold(Colors.orange, 31),),centerTitle: true,
        actions: [IconButton(onPressed: (){}, icon: InkWell(onTap:(){},child: Badge(largeSize: 30,child: Icon(Icons.notification_add,size: 31,),)))],
      ),
      drawer: Drawer(
        backgroundColor: Colors.red,
        child: ListView(
          children: [
            InkWell(onTap:(){
              Navigator.push(context,MaterialPageRoute(builder: (context)=> Editpro()));
            },child: CircleAvatar(backgroundImage: AssetImage("assets/images/页面-1.png"),radius: 50,)),
            SizedBox(height: 10,),
            Align(alignment: Alignment.center,child: Text("Pepper Carter",style: Appwid1.whitebold(Colors.white, 21),)),
            SizedBox(height: 20,),
            Padding(
              padding: const EdgeInsets.only(left: 20,right: 20),
              child: Divider(color: Colors.white,),
            ),
            Card(elevation: 3,
              color: Colors.red,
              child: InkWell(onTap: (){
                Navigator.push(context,MaterialPageRoute(builder: (context)=> Home()));
              },
                child: ListTile(
                  leading: Icon(Icons.home,color: Colors.black,),
                  title: Text("Home",style: TextStyle(color: Colors.white,fontSize: 21),),
                ),
              ),
            ),
            SizedBox(height: 10,),
            Card(elevation: 3,
              color: Colors.red,
              child: InkWell(onTap: (){},
                child: ListTile(
                  leading: Icon(Icons.notification_add),
                  title: Text("Security Alerts/Newsletter",style: Appwid1.whitebold(Colors.white, 19),),
                ),
              ),
            ),
            SizedBox(height: 10,),
            Card(elevation: 3,
              color: Colors.red,
              child: InkWell(onTap: (){},
                child: ListTile(
                  leading: Icon(Icons.comment),
                  title: Text("F.A.Q",style: Appwid1.whitebold(Colors.white, 21),),
                ),
              ),
            ),SizedBox(height: 10,),
            Card(elevation: 3,
              color: Colors.red,
              child: InkWell(onTap: (){},
                child: ListTile(
                  leading: Icon(Icons.info),
                  title: Text("About us",style: Appwid1.whitebold(Colors.white, 21),),
                ),
              ),
            ),
            SizedBox(height: 10,),
            Card(elevation: 3,
              color: Colors.red,
              child: InkWell(onTap: (){
                Navigator.push(context,MaterialPageRoute(builder: (context)=> Settings()));
              },
                child: ListTile(
                  leading: Icon(Icons.settings),
                  title: Text("Setting",style: Appwid1.whitebold(Colors.white, 21),),
                ),
              ),
            ),
            SizedBox(height: 10,),
            Card(elevation: 3,
              color: Colors.red,
              child: InkWell(onTap: (){},
                child: ListTile(
                  leading: Icon(Icons.calendar_month),
                  title: Text("Terms & Condition",style: Appwid1.whitebold(Colors.white, 21),),
                ),
              ),
            ),
            SizedBox(height: 10,),
            Card(elevation: 3,
              color: Colors.red,
              child: InkWell(onTap: (){},
                child: ListTile(
                  leading: Icon(Icons.calendar_today_outlined),
                  title: Text(" Our Policies",style: Appwid1.whitebold(Colors.white, 21),),
                ),
              ),
            )

          ],
        ),
      ),
      body: ListView(
        padding: EdgeInsets.only(left: 20,right: 20),
        children: [
          SizedBox(height: 20,),
          SlideAction(
            key: slide,
              text: "S.O.S\n"
                  "Swipe for Emergency Only",
            textStyle: TextStyle(
              fontSize: 21,
              fontWeight: FontWeight.bold,
              color: Colors.red
            ),
            outerColor: Colors.grey.shade300,
            innerColor: Colors.red,
            sliderButtonIcon: Icon(Icons.double_arrow_rounded,color: Colors.black ,size: 30,),
            borderRadius: 21,
            elevation: 6,
            onSubmit: (){
              ScaffoldMessenger.of(context).showSnackBar(SnackBar(backgroundColor: Colors.purple,content: Text("sos is send")));
              Future.delayed(Duration(seconds: 2),(){
                slide.currentState?.reassemble();
              });
            }

          ),
          SizedBox(height: 30,),
        SizedBox(
          height: 700,
          child: GridView(physics:NeverScrollableScrollPhysics(),shrinkWrap: true,gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2,mainAxisSpacing: 10,crossAxisSpacing: 20,childAspectRatio: 0.8),children: [
            gridbro(text: "Request Security\n       Escort", img:"Group.png" ),
            InkWell(onTap:(){
              Navigator.push(context,MaterialPageRoute(builder: (context)=> Chatwithrapid()));
            },child: gridbro(text: "Chat with \nRapid shield", img: "chat_1_fill.png")),
            gridbro(text: "Report an \naccident", img: "Group 1686555972.png"),
            gridbro(text: "Requesting a \nTowing vechile", img: "truck.png"),
            gridbro(text: "Request on\n ambulance", img: "ambulance.png"),

          ],),
        ),
          SizedBox(height: 50,),


        ],
      ),
    );
  }
}
