import 'package:flutter/material.dart';
import 'package:loginauth9/Rapid_app/pop%20arrow.dart';


import 'helper.dart';

class Settings extends StatefulWidget {
  const Settings({super.key});

  @override
  State<Settings> createState() => _SettingsState();
}

class _SettingsState extends State<Settings> {
  bool isnotification=true;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:  AppBar(
        leading: Poparrow(),
        title: Text("Settings",style: Appwid1.whitebold(Colors.orange, 28),),centerTitle: true,
        actions: [IconButton(onPressed: (){}, icon: Badge(child: Icon(Icons.notification_add,size: 31,)))],
      ),
      body: ListView(padding: EdgeInsets.only(left: 20,right: 20),
        children: [
          SizedBox(height: 20,),
          ListTile(
            leading: Text("Account",style: Appwid1.whitebold(Colors.orange, 28),),
            title:Divider() ,
          ),
          SizedBox(height: 20,),
          Container(
            decoration: BoxDecoration(
              shape: BoxShape.rectangle,
              borderRadius: BorderRadius.circular(21),
              border: Border.all(color: Colors.grey,width: 2)
            ),
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                children: [
                  Row(
                    children: [
                      Text("Edit Profile",style: Appwid1.whitebold(Colors.black, 19),),
                    ],
                  ),

                  Divider(thickness: 2,),
                  Row(
                    children: [
                      Text("Notification",style: Appwid1.whitebold(Colors.black, 19),),
                      SizedBox(width: 170,),
                      Switch(value: isnotification,activeColor: Colors.red, onChanged: (value){
                        setState(() {
                          isnotification=value!;
                        });
                        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(isnotification?"Notification enabled":"Notification disabled"
                        )));
                      })
                    ],
                  ),
                  Divider(thickness: 2,),
                  Row(
                    children: [
                      Text("Privacy",style: Appwid1.whitebold(Colors.black, 19),)
                    ],
                  )
                ],
              ),
            ),
          )
        ],
      ),
    );
  }
}
