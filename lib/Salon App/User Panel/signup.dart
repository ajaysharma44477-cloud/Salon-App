
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:loginauth9/Salon%20App/Admin%20panel/Admin%20login.dart';
import 'package:loginauth9/Salon%20App/User%20Panel/Login.dart';
import 'package:loginauth9/Salon%20App/User%20Panel/database/database1.dart';
import 'package:loginauth9/Salon%20App/User%20Panel/shared/sharedperf.dart';
import 'package:loginauth9/Salon%20App/helper/bold.dart';
import 'package:loginauth9/Salon%20App/helper/button.dart';
import 'package:loginauth9/Salon%20App/helper/helper.dart';
import 'package:loginauth9/Salon%20App/helper/textfield.dart';


import 'homepage.dart'; // ✅ Add your Home screen import here

class Salonsignup extends StatefulWidget {
  const Salonsignup({super.key});

  @override
  State<Salonsignup> createState() => _SalonsignupState();
}

class _SalonsignupState extends State<Salonsignup>
    with SingleTickerProviderStateMixin {
  final Dbmethods123 db = Dbmethods123();
  final SharedPreferncehelper sphelp = SharedPreferncehelper();

  final TextEditingController namecontroller = TextEditingController();
  final TextEditingController emailcontroller = TextEditingController();
  final TextEditingController passcontroller = TextEditingController();

  String selectrole = "User";
  bool isvisible = true;
  final formkey = GlobalKey<FormState>();

  late AnimationController _controller;
  late Animation<double> fadeAnimation;
  late Animation<Offset> slideAnimation;
  late Animation<double> scaleAnimation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      duration: const Duration(milliseconds: 1200),
      vsync: this,
    );

    fadeAnimation = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeIn),
    );

    slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.2),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOut),
    );

    scaleAnimation = Tween<double>(begin: 0.8, end: 1).animate(
      CurvedAnimation(parent: _controller, curve: Curves.elasticOut),
    );

    _controller.forward();

    // ✅ Auto-login check
    checkLoginStatus();
  }

  void checkLoginStatus() async {
    bool loggedIn = await sphelp.getUserLoggedIn();
    if (loggedIn) {
      // ✅ If already logged in, skip signup & login
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const Homepage()), // your home
      );
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  // 🔹 Registration Function
  void regis() async {
    final name = namecontroller.text.trim();
    final email = emailcontroller.text.trim();
    final pass = passcontroller.text.trim();

    if (name.isEmpty || email.isEmpty || pass.isEmpty) return;

    try {
      await FirebaseAuth.instance.createUserWithEmailAndPassword(
        email: email,
        password: pass,
      );

      User? user = FirebaseAuth.instance.currentUser;
      await user?.updateDisplayName(name);
      await user?.reload();

      await db.addusers(name, email, pass, selectrole);
      await sphelp.saveusername(name);
      await sphelp.saveuseremail(email);
      await sphelp.saveuserrole(selectrole);
      await sphelp.saveUserLoggedIn(true); // ✅ Auto-login save

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("$selectrole registered successfully!")),
      );

      // ✅ Directly navigate to respective home after signup
      if (selectrole == "Admin") {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const AdminLogin()),
        );
      } else {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const Homepage()),
        );
      }
    } on FirebaseAuthException catch (e) {
      if (e.code == "weak-password") {
        ScaffoldMessenger.of(context)
            .showSnackBar(const SnackBar(content: Text("Weak password")));
      } else if (e.code == "email-already-in-use") {
        ScaffoldMessenger.of(context)
            .showSnackBar(const SnackBar(content: Text("Email already in use")));
      }
    } catch (e) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text("Error: $e")));
    }
  }

  @override
  Widget build(BuildContext context) {
    SizeConfig.init(context);
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: Colors.white),
          onPressed: () {
            Navigator.pushReplacement(
                context, MaterialPageRoute(builder: (context) => const Login12()));
          },
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.info_outline, color: Colors.white),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text("Welcome to Glamify Salon — Sign up to continue 💅"),
                ),
              );
            },
          ),
        ],
      ),
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset(
              "assets/images/salon1.png",
              fit: BoxFit.cover,
              colorBlendMode: BlendMode.darken,
              color: Colors.black.withOpacity(0.3),
            ),
          ),
          Center(
            child: FadeTransition(
              opacity: fadeAnimation,
              child: SlideTransition(
                position: slideAnimation,
                child: SingleChildScrollView(
                  child: Container(
                    margin: const EdgeInsets.symmetric(horizontal: 18),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(31),
                      boxShadow: const [
                        BoxShadow(
                            blurRadius: 15,
                            offset: Offset(4, 8),
                            color: Colors.black26)
                      ],
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(15.0),
                      child: Form(
                        key: formkey,
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const SizedBox(height: 10),
                            FadeTransition(
                              opacity: fadeAnimation,
                              child: Text("Salon Signup",
                                  style: Appwidget12.bold(31, Colors.black)),
                            ),
                            const Padding(
                              padding: EdgeInsets.symmetric(horizontal: 100),
                              child: Divider(thickness: 2, color: Colors.pink),
                            ),
                            const SizedBox(height: 10),
                            Textfield12(
                              validator: (value) =>
                              value!.isEmpty ? "Please enter your name" : null,
                              controller: namecontroller,
                              text: "Name",
                              icon: const Icon(Icons.person, color: Colors.purple),
                            ),
                            const SizedBox(height: 20),
                            Textfield12(
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return "Please enter email";
                                } else if (!value.contains("@")) {
                                  return "Enter valid email";
                                }
                                return null;
                              },
                              controller: emailcontroller,
                              text: "Email",
                              icon: const Icon(Icons.email, color: Colors.purple),
                            ),
                            const SizedBox(height: 20),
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
                            DropdownButtonHideUnderline(
                              child: DropdownButton<String>(
                                value: selectrole,
                                items: const [
                                  DropdownMenuItem(
                                      value: "Admin", child: Text("Admin")),
                                  DropdownMenuItem(
                                      value: "User", child: Text("User")),
                                ],
                                onChanged: (value) {
                                  setState(() {
                                    selectrole = value!;
                                  });
                                },
                              ),
                            ),
                            const SizedBox(height: 10),
                            ScaleTransition(
                              scale: scaleAnimation,
                              child: InkWell(
                                onTap: () {
                                  if (formkey.currentState!.validate()) {
                                    regis();
                                  }
                                },
                                child: Button(
                                  color: Colors.pink,
                                  colorg1: Colors.purple,
                                  text: "Sign Up",
                                  colorg2: Colors.pinkAccent,
                                  colorh: Colors.white,
                                ),
                              ),
                            ),
                            const SizedBox(height: 10),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text("Already have an account?",
                                    style: Appwidget12.bold(15, Colors.grey)),
                                TextButton(
                                  onPressed: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                          builder: (context) => const Login12()),
                                    );
                                  },
                                  child: Text("Login",
                                      style: Appwidget12.bold(19, Colors.pink)),
                                ),
                              ],
                            ),
                            TextButton(
                              onPressed: () {
                                Navigator.pushReplacement(
                                    context,
                                    MaterialPageRoute(
                                        builder: (context) => const AdminLogin()));
                              },
                              child: Text("Admin Login",
                                  style: Appwidget12.bold(21, Colors.blue)),
                            ),
                            const SizedBox(height: 10),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          )
        ],
      ),
    );
  }
}
