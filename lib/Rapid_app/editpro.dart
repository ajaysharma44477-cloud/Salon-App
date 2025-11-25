  import 'package:flutter/material.dart';
import 'package:loginauth9/Rapid_app/pop%20arrow.dart';
import 'package:loginauth9/Rapid_app/textfield.dart';

  import 'Contsiner hepler.dart';
import 'helper.dart';

  class Editpro extends StatefulWidget {
    const Editpro({super.key});

    @override
    State<Editpro> createState() => _EditproState();
  }

  class _EditproState extends State<Editpro> {
    TextEditingController namecontroller=new TextEditingController();
    TextEditingController emailcontroller=new TextEditingController();
    TextEditingController phonecontroller=new TextEditingController();
    TextEditingController dobcontroller=new TextEditingController();
    TextEditingController countrycontroller=new TextEditingController();

    String ? selectedindex;
    List<String>names=[
      "India",
      "America",
      "New Zealand",
      "Australia"
    ];
    @override
    Widget build(BuildContext context) {
      return Scaffold(
        appBar:  AppBar(
          leading: Poparrow(),
          title: Text("Edit Profile",style: Appwid1.whitebold(Colors.orange, 28),),centerTitle: true,
          actions: [IconButton(onPressed: (){}, icon: Badge(child: Icon(Icons.notification_add,size: 31,)))],
        ),
        body: ListView(
          padding: EdgeInsets.only(left: 15,right: 15 ),
          children: [
            CircleAvatar(
              radius: 80,
              backgroundImage: AssetImage("assets/images/页面-1.png"),
            ),
            SizedBox(height: 30,),
            Textfield(text: "enter the Name", controller:namecontroller ),
            SizedBox(height: 30,),
            Textfield(text: "enter email", controller: emailcontroller),
            SizedBox(height: 30,),
            Textfield(text: "enter Phoneno.", controller: phonecontroller),
            SizedBox(height: 30,),
            Padding(
              padding: const EdgeInsets.only(left: 20),
              child: Row(
                children: [
                  Text("Date of Birth",style: Appwid1.whitebold(Colors.black, 15),)
                ],
              ),
            ),
            SizedBox(height: 10,),
            Textfield(text: "Enter dob.", controller: dobcontroller),
            SizedBox(height: 30,),
            Padding(
              padding: const EdgeInsets.only(left: 20),
              child: Row(
                children: [
                  Text("Country",style: Appwid1.whitebold(Colors.black, 15),)
                ],
              ),
            ),
        Card(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadiusGeometry.circular(21)
          ),
          child:DropdownButtonHideUnderline(child: DropdownButton(value:selectedindex,hint:Text("Choose your Country"),items:[
DropdownMenuItem(value: "item1",child: Text("India")),
DropdownMenuItem(value: "item2",child: Text("USA")),
DropdownMenuItem(value: "item3",child: Text("Australia")),
          ] , onChanged: (value){
            setState(() {
              selectedindex=value!;

            });
          })
          ) ,
        ),
            SizedBox(height: 20,),
            InkWell(onTap:(){},child: Conhelp(color: Colors.red, colorg1: Colors.red.shade800, text: "Save", colorg2: Colors.black, colorh: Colors.white))
          ],
        ),
      );
    }
  }
