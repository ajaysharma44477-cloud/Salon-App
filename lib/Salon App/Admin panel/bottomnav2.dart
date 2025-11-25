import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'package:flutter/material.dart';
import 'package:loginauth9/Salon%20App/Admin%20panel/admin%20dashboard.dart';
import 'package:loginauth9/Salon%20App/Admin%20panel/profile.dart';

class Bottomnav23 extends StatefulWidget {
  const Bottomnav23({super.key});

  @override
  State<Bottomnav23> createState() => _Bottomnav23State();
}

class _Bottomnav23State extends State<Bottomnav23> {
  late List<Widget> pages;
  late Admindash admindash;
  late Profile23 profile23;
  int currentIndex = 0;

  @override
  void initState() {
    super.initState();
    admindash = const Admindash();
    profile23 = const Profile23();
    pages = [admindash, profile23];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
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
            ),
          ],
        ),
        child: CurvedNavigationBar(
          index: currentIndex,
          onTap: (int index) {
            setState(() {
              currentIndex = index;
            });
          },
          backgroundColor: Colors.transparent,
          color: Colors.white,
          buttonBackgroundColor: Colors.pinkAccent,
          height: 60,
          animationDuration: const Duration(milliseconds: 250),

          items: const [
            Icon(Icons.dashboard_rounded, color: Colors.pink, size: 30),
            Icon(Icons.person_rounded, color: Colors.pink, size: 30),
          ],
        ),
      ),
    );
  }
}
