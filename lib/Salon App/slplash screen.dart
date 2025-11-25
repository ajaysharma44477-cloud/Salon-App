import 'dart:async';
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:loginauth9/Salon%20App/Admin%20panel/Admin%20login.dart';
import 'package:loginauth9/Salon%20App/User%20Panel/Login.dart';
import 'package:loginauth9/Salon%20App/User%20Panel/signup.dart';
import 'package:loginauth9/Salon%20App/helper/bold.dart';

class Slplash23 extends StatefulWidget {
  const Slplash23({super.key});

  @override
  State<Slplash23> createState() => _Slplash23State();
}

class _Slplash23State extends State<Slplash23> {
  @override
  void initState() {
    super.initState();
    checkLoginStatus();
  }

  Future<void> checkLoginStatus() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();

    // Retrieve saved user info
    String? email = prefs.getString("USEREMAILKEY");
    String? role = prefs.getString("USERROLEKEY");

    // Wait for 2 seconds (splash duration)
    await Future.delayed(const Duration(seconds: 2));

    if (email != null && role != null) {
      // 🔹 User already logged in
      if (role == "Admin") {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const AdminLogin()),
        );
      } else {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const Login12()),
        );
      }
    } else {
      // 🔹 New user → show signup page
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const Salonsignup()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFFF5F9E), Color(0xFFFFC3A0)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // App Logo
            Container(
              height: 140,
              width: 140,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withOpacity(0.2),
                border: Border.all(color: Colors.white, width: 3),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(100),
                child: Image.asset(
                  "assets/images/splashsalon.png",
                  fit: BoxFit.cover,
                ),
              ),
            ),
            const SizedBox(height: 30),

            // App Name
            Text(
              "Glamify Salon",
              style: Appwidget12.bold(35, Colors.white),
            ),
            const SizedBox(height: 10),

            // Tagline
            Text(
              "Your beauty, our passion 💫",
              style: TextStyle(
                fontSize: 18,
                color: Colors.white.withOpacity(0.9),
                fontWeight: FontWeight.w400,
              ),
            ),

            const SizedBox(height: 40),

            // Simple loading indicator
            const CircularProgressIndicator(
              valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
              strokeWidth: 3,
            ),
          ],
        ),
      ),
    );
  }
}
