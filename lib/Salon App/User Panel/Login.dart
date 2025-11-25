import 'dart:async';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:loginauth9/Salon%20App/Admin%20panel/Admin%20login.dart';
import 'package:loginauth9/Salon%20App/User%20Panel/Bottomnav.dart';
import 'package:loginauth9/Salon%20App/User%20Panel/signup.dart';
import 'package:loginauth9/Salon%20App/helper/bold.dart';
import 'package:loginauth9/Salon%20App/helper/button.dart';
import 'package:loginauth9/Salon%20App/helper/helper.dart';
import 'package:loginauth9/Salon%20App/helper/textfield.dart';

class Login12 extends StatefulWidget {
  const Login12({super.key});

  @override
  State<Login12> createState() => _Login12State();
}

class _Login12State extends State<Login12> with SingleTickerProviderStateMixin {
  TextEditingController emailcontroller = TextEditingController();
  TextEditingController passcontroller = TextEditingController();
  bool isvisible = true;
  final key = GlobalKey<FormState>();
  String email = "", pass = "";

  late AnimationController _controller;
  late Animation<double> fadeAnimation;
  late Animation<double> scaleAnimation;

  @override
  void initState() {
    super.initState();

    // 🎬 Animation setup
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    );

    fadeAnimation = CurvedAnimation(parent: _controller, curve: Curves.easeIn);
    scaleAnimation = Tween<double>(begin: 0.8, end: 1.0)
        .animate(CurvedAnimation(parent: _controller, curve: Curves.elasticOut));

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  // 🔹 Login Function
  Future<void> login() async {
    if (email.isEmpty || pass.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please fill all fields")),
      );
      return;
    }

    try {
      UserCredential userCredential = await FirebaseAuth.instance
          .signInWithEmailAndPassword(email: email, password: pass);

      QuerySnapshot snapshot = await FirebaseFirestore.instance
          .collection("appusers")
          .where("email", isEqualTo: email)
          .limit(1)
          .get();

      if (snapshot.docs.isNotEmpty) {
        String role = snapshot.docs.first["role"].toString().toLowerCase();

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Login Successful as $role")),
        );

        if (role == "admin") {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => AdminLogin()),
          );
        } else {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => Bottomnav()),
          );
        }
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("No user record found in Firestore")),
        );
      }
    } on FirebaseAuthException catch (e) {
      String message = "Login failed";
      if (e.code == "user-not-found") {
        message = "User not found";
      } else if (e.code == "wrong-password") {
        message = "Wrong password";
      }
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(message)));
    } catch (e) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text("Error: $e")));
    }
  }

  // 🔹 Forgot Password Function
  void forgotPasswordDialog() {
    final TextEditingController resetController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: Colors.white,
          shape:
          RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          title: const Text(
            "Reset Password",
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          content: TextField(
            controller: resetController,
            keyboardType: TextInputType.emailAddress,
            decoration: const InputDecoration(
              hintText: "Enter your registered email",
              prefixIcon: Icon(Icons.email, color: Colors.pinkAccent),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () async {
                final resetEmail = resetController.text.trim();
                if (resetEmail.isEmpty) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("Please enter your email")),
                  );
                  return;
                }

                try {
                  await FirebaseAuth.instance
                      .sendPasswordResetEmail(email: resetEmail);

                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                        content: Text("Password reset email sent successfully")),
                  );
                } on FirebaseAuthException catch (e) {
                  String msg = "Error sending reset email";
                  if (e.code == "user-not-found") {
                    msg = "No user found with this email";
                  }
                  ScaffoldMessenger.of(context)
                      .showSnackBar(SnackBar(content: Text(msg)));
                }
              },
              child: const Text(
                "Send",
                style: TextStyle(color: Colors.pinkAccent),
              ),
            ),
          ],
        );
      },
    );
  }

  // 🔹 UI
  @override
  Widget build(BuildContext context) {
    SizeConfig.init(context);
    return Scaffold(
      body: Stack(
        children: [
          // 🌸 Background Image
          Positioned.fill(
            child: Image.asset(
              "assets/images/salon1.png",
              fit: BoxFit.cover,
              colorBlendMode: BlendMode.darken,
              color: Colors.black.withOpacity(0.4),
            ),
          ),

          // ✨ Animated Login Card
          Center(
            child: FadeTransition(
              opacity: fadeAnimation,
              child: ScaleTransition(
                scale: scaleAnimation,
                child: Container(
                  margin: const EdgeInsets.symmetric(horizontal: 18),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(21),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black26,
                        blurRadius: 15,
                        offset: const Offset(0, 8),
                      ),
                    ],
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 15, vertical: 20),
                    child: Form(
                      key: key,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const SizedBox(height: 10),
                          Text("Salon Login",
                              style: Appwidget12.bold(31, Colors.black)),
                          const Padding(
                            padding: EdgeInsets.only(left: 100, right: 100),
                            child: Divider(thickness: 2, color: Colors.pink),
                          ),
                          const SizedBox(height: 10),

                          // ✉️ Email Field
                          Textfield12(
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return "Please enter email";
                              } else if (!value.contains("@") ||
                                  !value.contains(".")) {
                                return "Enter valid email";
                              }
                              return null;
                            },
                            controller: emailcontroller,
                            text: "Email",
                            icon: const Icon(Icons.email, color: Colors.pink),
                          ),

                          const SizedBox(height: 25),

                          // 🔒 Password Field
                          TextFormField(
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return "Please enter password";
                              } else if (value.length < 6) {
                                return "Password must be at least 6 characters";
                              }
                              return null;
                            },
                            obscureText: isvisible,
                            controller: passcontroller,
                            decoration: InputDecoration(
                              hintText: "Password",
                              prefixIcon: const Icon(Icons.lock,
                                  color: Colors.purpleAccent),
                              suffixIcon: IconButton(
                                onPressed: () {
                                  setState(() {
                                    isvisible = !isvisible;
                                  });
                                },
                                icon: Icon(
                                  isvisible
                                      ? Icons.visibility_off
                                      : Icons.visibility,
                                ),
                              ),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(21),
                              ),
                            ),
                          ),

                          const SizedBox(height: 10),

                          // 🔹 Forgot Password Button
                          Align(
                            alignment: Alignment.centerLeft,
                            child: TextButton(
                              onPressed: forgotPasswordDialog,
                              child: Text(
                                "Forgot Password?",
                                style: Appwidget12.bold(15, Colors.black),
                              ),
                            ),
                          ),

                          // 🎨 Login Button
                          InkWell(
                            onTap: () {
                              if (key.currentState!.validate()) {
                                setState(() {
                                  email = emailcontroller.text.trim();
                                  pass = passcontroller.text.trim();
                                });
                                login();
                              }
                            },
                            child: Button(
                              color: Colors.pinkAccent,
                              colorg1: Colors.purple,
                              text: "Login",
                              colorg2: Colors.orange,
                              colorh: Colors.white,
                            ),
                          ),

                          const SizedBox(height: 10),

                          // 🔹 Signup Redirect
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                "Don't have an account?",
                                style: Appwidget12.bold(15, Colors.grey),
                              ),
                              TextButton(
                                onPressed: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                        builder: (context) =>
                                        const Salonsignup()),
                                  );
                                },
                                child: Text(
                                  "Register",
                                  style: Appwidget12.bold(19, Colors.red),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
