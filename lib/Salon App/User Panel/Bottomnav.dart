import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'package:flutter/material.dart';
import 'package:loginauth9/Salon%20App/User%20Panel/bookings.dart';
import 'package:loginauth9/Salon%20App/User%20Panel/homepage.dart';
import 'package:loginauth9/Salon%20App/User%20Panel/profile.dart';
import 'package:loginauth9/main.dart';

class Bottomnav extends StatefulWidget {
  const Bottomnav({super.key});

  @override
  State<Bottomnav> createState() => _BottomnavState();
}

class _BottomnavState extends State<Bottomnav> {
  late List<Widget> pages;
  late Homepage homepage;
  late Bookings bookings;
  late Profile profile;

  int currentIndex = 0;

  @override
  void initState() {
    super.initState();
    homepage=const Homepage();
    bookings = const Bookings();
    profile = const Profile();
    pages = [homepage, bookings, profile];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true, // lets the bar float smoothly
      backgroundColor: Colors.white,
      body: SafeArea(child: pages[currentIndex]),

      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.pink.shade700, Colors.pinkAccent],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.pink.withOpacity(0.4),
              blurRadius: 10,
              offset: const Offset(0, -2),
            )
          ],
        ),
        child: CurvedNavigationBar(
          index: currentIndex,
          onTap: (int index) {
            setState(() {
              currentIndex = index;
            });
          },
          backgroundColor: Colors.transparent, // blend into gradient
          color: Colors.white,
          buttonBackgroundColor: Colors.pinkAccent,
          height: 60,
          animationDuration: const Duration(milliseconds: 250),

          items: const [
            Icon(Icons.home_rounded, color: Colors.pink, size: 30),
            Icon(Icons.calendar_month_rounded, color: Colors.pink, size: 30),
            Icon(Icons.person_rounded, color: Colors.pink, size: 30),
          ],
        ),
      ),
    );
  }
}
