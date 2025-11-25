import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:loginauth9/Salon%20App/Admin%20panel/bottomnav2.dart';
import 'package:loginauth9/Salon%20App/User%20Panel/signup.dart';

import 'package:loginauth9/Salon%20App/helper/bold.dart';
import 'package:loginauth9/Salon%20App/helper/button.dart';
import 'package:loginauth9/Salon%20App/helper/textfield.dart';

import '../User Panel/shared/sharedperf.dart';

class AdminLogin extends StatefulWidget {
  const AdminLogin({super.key});

  @override
  State<AdminLogin> createState() => _AdminLoginState();
}

class _AdminLoginState extends State<AdminLogin> with SingleTickerProviderStateMixin {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  bool isVisible = true;
  bool isLoading = false;

  final SharedPreferncehelper sphelp = SharedPreferncehelper();

  late AnimationController _controller;
  late Animation<double> fadeAnimation;
  late Animation<double> scaleAnimation;

  @override
  void initState() {
    super.initState();

    // Animation
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    );

    fadeAnimation = CurvedAnimation(parent: _controller, curve: Curves.easeIn);
    scaleAnimation = Tween<double>(begin: 0.8, end: 1.0)
        .animate(CurvedAnimation(parent: _controller, curve: Curves.elasticOut));

    _controller.forward();

    // ✅ Auto-login check
    checkLoginStatus();
  }

  void checkLoginStatus() async {
    bool loggedIn = await sphelp.getUserLoggedIn();
    if (loggedIn) {
      String? role = await sphelp.getuserrole();
      if (role != null && role.toLowerCase() == "admin") {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const Bottomnav23()),
        );
      }
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  // Forgot Password
  Future<void> forgotPasswordDialog() async {
    TextEditingController resetEmailController = TextEditingController();

    await showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text(
          "Reset Password",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        content: TextField(
          controller: resetEmailController,
          keyboardType: TextInputType.emailAddress,
          decoration: const InputDecoration(
            hintText: "Enter your registered admin email",
            prefixIcon: Icon(Icons.email_outlined, color: Colors.pink),
          ),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text("Cancel")),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.pinkAccent,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
            ),
            onPressed: () async {
              final email = resetEmailController.text.trim();
              if (email.isEmpty || !email.contains("@")) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Enter a valid email")),
                );
                return;
              }

              try {
                await FirebaseAuth.instance.sendPasswordResetEmail(email: email);
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Password reset email sent!")),
                );
              } on FirebaseAuthException catch (e) {
                String msg = "Failed to send email";
                if (e.code == 'user-not-found') msg = "No admin found with this email.";
                ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
              }
            },
            child: const Text("Send"),
          ),
        ],
      ),
    );
  }

  // Admin Login
  Future<void> adminLogin() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => isLoading = true);

    try {
      final String email = emailController.text.trim();
      final String pass = passController.text.trim();

      UserCredential userCredential = await FirebaseAuth.instance
          .signInWithEmailAndPassword(email: email, password: pass);

      final User? user = userCredential.user;
      if (user == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("User not found")),
        );
        return;
      }

      final QuerySnapshot adminSnapshot = await FirebaseFirestore.instance
          .collection("admins")
          .where("email", isEqualTo: email)
          .get();

      if (adminSnapshot.docs.isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("No admin record found in Firestore")),
        );
        return;
      }

      final adminData = adminSnapshot.docs.first.data() as Map<String, dynamic>;
      final role = (adminData["role"] ?? "").toString();
      final name = (adminData["name"] ?? "").toString();

      if (role.toLowerCase() != "admin") {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Access denied! Not an admin.")),
        );
        return;
      }

      // ✅ Save admin info in SharedPreferences
      await sphelp.saveusername(name);
      await sphelp.saveuseremail(email);
      await sphelp.saveuserrole(role);
      await sphelp.saveUserLoggedIn(true);

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Admin Login Successful ✅")),
      );

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const Bottomnav23()),
      );
    } on FirebaseAuthException catch (e) {
      String msg = "Login failed";
      if (e.code == "user-not-found") msg = "Admin not found";
      if (e.code == "wrong-password") msg = "Incorrect password";
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Error: $e")));
    } finally {
      setState(() => isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Background
          Positioned.fill(
            child: Image.asset(
              "assets/images/salon1.png",
              fit: BoxFit.cover,
              colorBlendMode: BlendMode.darken,
              color: Colors.black.withOpacity(0.4),
            ),
          ),

          // Login Card
          Center(
            child: FadeTransition(
              opacity: fadeAnimation,
              child: ScaleTransition(
                scale: scaleAnimation,
                child: SingleChildScrollView(
                  child: Container(
                    margin: const EdgeInsets.symmetric(horizontal: 18),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.95),
                      borderRadius: BorderRadius.circular(21),
                      boxShadow: const [
                        BoxShadow(
                          color: Colors.black26,
                          blurRadius: 12,
                          offset: Offset(0, 6),
                        ),
                      ],
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(18.0),
                      child: Form(
                        key: _formKey,
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const SizedBox(height: 15),
                            Text("Admin Login", style: Appwidget12.bold(31, Colors.black)),
                            const Padding(
                              padding: EdgeInsets.symmetric(horizontal: 100),
                              child: Divider(thickness: 2, color: Colors.pink),
                            ),
                            const SizedBox(height: 15),

                            Textfield12(
                              validator: (value) {
                                if (value == null || value.isEmpty) return "Please enter email";
                                if (!value.contains("@")) return "Enter a valid email";
                                return null;
                              },
                              controller: emailController,
                              text: "Email",
                              icon: const Icon(Icons.email, color: Colors.pink),
                            ),
                            const SizedBox(height: 20),

                            TextFormField(
                              validator: (value) {
                                if (value == null || value.isEmpty) return "Please enter password";
                                if (value.length < 6) return "Password must be at least 6 characters";
                                return null;
                              },
                              obscureText: isVisible,
                              controller: passController,
                              decoration: InputDecoration(
                                hintText: "Password",
                                prefixIcon: const Icon(Icons.lock, color: Colors.purpleAccent),
                                suffixIcon: IconButton(
                                  onPressed: () => setState(() => isVisible = !isVisible),
                                  icon: Icon(isVisible ? Icons.visibility_off : Icons.visibility),
                                ),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(21),
                                ),
                              ),
                            ),
                            const SizedBox(height: 10),

                            Align(
                              alignment: Alignment.centerLeft,
                              child: TextButton(
                                onPressed: forgotPasswordDialog,
                                child: Text("Forgot Password?", style: Appwidget12.bold(15, Colors.pink)),
                              ),
                            ),

                            const SizedBox(height: 5),

                            InkWell(
                              onTap: adminLogin,
                              child: isLoading
                                  ? const CircularProgressIndicator(color: Colors.pinkAccent)
                                  : Button(
                                color: Colors.pinkAccent,
                                colorg1: Colors.purple,
                                colorg2: Colors.orange,
                                colorh: Colors.white,
                                text: "Login",
                              ),
                            ),
                            TextButton(
                              onPressed: () {
                                Navigator.pushReplacement(
                                  context,
                                  MaterialPageRoute(builder: (context) => const Salonsignup()),
                                );
                              },
                              child: Text("Register", style: Appwidget12.bold(21, Colors.blue)),
                            ),
                            const SizedBox(height: 25),
                          ],
                        ),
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
