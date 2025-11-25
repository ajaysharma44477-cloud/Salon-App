import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:loginauth9/Salon App/User Panel/signup.dart';
import 'package:loginauth9/Salon App/helper/bold.dart';
import 'package:loginauth9/Salon%20App/User%20Panel/shared/sharedperf.dart';
import 'database/database1.dart';

class Profile extends StatefulWidget {
  const Profile({super.key});

  @override
  State<Profile> createState() => _ProfileState();
}

class _ProfileState extends State<Profile> {
  String username = "Loading...";
  User? user = FirebaseAuth.instance.currentUser;
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _feedbackController = TextEditingController();
  bool isEditing = false;

  @override
  void initState() {
    super.initState();
    fetchUsername();
  }

  // Fetch username from Firestore
  void fetchUsername() async {
    String? name = await Dbmethods123().getUsername();
    if (name != null) {
      setState(() {
        username = name;
        _nameController.text = name;
      });
    }
  }

  // Save updated name to Firestore
  Future<void> saveName() async {
    if (_nameController.text.trim().isEmpty) return;
    try {
      String uid = user!.uid;
      await FirebaseFirestore.instance
          .collection("appusers")
          .where("uid", isEqualTo: uid)
          .get()
          .then((snapshot) {
        if (snapshot.docs.isNotEmpty) {
          snapshot.docs.first.reference
              .update({"name": _nameController.text.trim()});
        }
      });

      setState(() {
        username = _nameController.text.trim();
        isEditing = false;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Name updated successfully")),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Error updating name: $e")),
      );
    }
  }

  // ✅ Logout user and clear SharedPreferences
  Future<void> logoutUser() async {
    try {
      await FirebaseAuth.instance.signOut();

      // Clear all saved user data
      final pref = SharedPreferncehelper();
      await pref.clearUserData();

      if (mounted) {
        Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(builder: (context) => const Salonsignup()),
              (route) => false,
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Error logging out: $e")),
      );
    }
  }

  // Delete account
  Future<void> deleteAccount() async {
    try {
      String uid = user!.uid;
      await FirebaseFirestore.instance.collection("appusers").doc(uid).delete();
      await user!.delete();

      final pref = SharedPreferncehelper();
      await pref.clearUserData();

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Account deleted successfully.")),
        );
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const Salonsignup()),
        );
      }
    } on FirebaseAuthException catch (e) {
      if (e.code == 'requires-recent-login') {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("Please log in again to delete your account."),
          ),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Error deleting account: ${e.message}")),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Unexpected error: $e")),
      );
    }
  }

  // Feedback dialog
  void showFeedbackDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Feedback"),
        content: TextField(
          controller: _feedbackController,
          maxLines: 4,
          decoration: const InputDecoration(
            hintText: "Share your feedback...",
            border: OutlineInputBorder(),
          ),
        ),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Cancel")),
          TextButton(
            onPressed: () {
              if (_feedbackController.text.trim().isNotEmpty) {
                FirebaseFirestore.instance.collection("feedbacks").add({
                  "uid": user?.uid,
                  "email": user?.email ?? "Unknown user",
                  "feedback": _feedbackController.text.trim(),
                  "timestamp": DateTime.now(),
                });
                _feedbackController.clear();
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Thank you for your feedback!")),
                );
              }
            },
            child: const Text("Submit"),
          ),
        ],
      ),
    );
  }

  // About Us dialog
  void showAboutUsDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("About Us"),
        content: const Text(
          "Welcome to our Salon_App!\n\nWe aim to provide you the best beauty and grooming experience with professional stylists and quality service.\n\nApp developed by Ajay Sharma 💅✨",
        ),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Close")),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isTablet = size.width > 600;

    return Scaffold(
      backgroundColor: Colors.pink.shade50,
      body: Column(
        children: [
          // Header
          Container(
            width: double.infinity,
            padding: EdgeInsets.only(
              top: size.height * 0.08,
              bottom: size.height * 0.05,
            ),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.pink.shade700, Colors.pinkAccent],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
              borderRadius: const BorderRadius.only(
                bottomLeft: Radius.circular(35),
                bottomRight: Radius.circular(35),
              ),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CircleAvatar(
                  radius: isTablet ? 80 : 60,
                  backgroundImage:
                  const AssetImage("assets/images/girl-dp_43.webp"),
                ),
                SizedBox(height: size.height * 0.02),
                isEditing
                    ? Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SizedBox(
                      width: isTablet ? 250 : 180,
                      child: TextField(
                        controller: _nameController,
                        decoration: const InputDecoration(
                          filled: true,
                          fillColor: Colors.white,
                          border: OutlineInputBorder(),
                          contentPadding:
                          EdgeInsets.symmetric(horizontal: 12),
                        ),
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.check, color: Colors.white),
                      onPressed: saveName,
                    ),
                  ],
                )
                    : Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(username,
                        style: Appwidget12.bold(
                            isTablet ? 28 : 22, Colors.white)),
                    IconButton(
                      icon: const Icon(Icons.edit, color: Colors.white),
                      onPressed: () =>
                          setState(() => isEditing = true),
                    ),
                  ],
                ),
                Text(
                  user?.email ?? "No Email",
                  style: Appwidget12.bold(isTablet ? 18 : 14, Colors.white70),
                ),
              ],
            ),
          ),

          SizedBox(height: size.height * 0.03),

          // Body cards
          Expanded(
            child: ListView(
              padding: EdgeInsets.symmetric(horizontal: size.width * 0.05),
              children: [
                _actionCard(
                  icon: Icons.feedback_outlined,
                  title: "Feedback",
                  color: Colors.deepPurpleAccent,
                  onTap: showFeedbackDialog,
                ),
                SizedBox(height: size.height * 0.02),
                _actionCard(
                  icon: Icons.info_outline,
                  title: "About Us",
                  color: Colors.blueAccent,
                  onTap: showAboutUsDialog,
                ),
                SizedBox(height: size.height * 0.02),
                _actionCard(
                  icon: Icons.logout,
                  title: "Logout",
                  color: Colors.pinkAccent,
                  onTap: () {
                    showDialog(
                      context: context,
                      builder: (context) => AlertDialog(
                        title: const Text("Logout"),
                        content:
                        const Text("Are you sure you want to log out?"),
                        actions: [
                          TextButton(
                              onPressed: () => Navigator.pop(context),
                              child: const Text("Cancel")),
                          TextButton(
                              onPressed: () {
                                Navigator.pop(context);
                                logoutUser();
                              },
                              child: const Text("Logout",
                                  style:
                                  TextStyle(color: Colors.redAccent))),
                        ],
                      ),
                    );
                  },
                ),
                SizedBox(height: size.height * 0.02),
                _actionCard(
                  icon: Icons.delete_forever,
                  title: "Delete Account",
                  color: Colors.redAccent,
                  onTap: () {
                    showDialog(
                      context: context,
                      builder: (context) => AlertDialog(
                        title: const Text("Delete Account"),
                        content: const Text(
                            "This action cannot be undone. Do you really want to delete your account?"),
                        actions: [
                          TextButton(
                              onPressed: () => Navigator.pop(context),
                              child: const Text("Cancel")),
                          TextButton(
                              onPressed: () {
                                Navigator.pop(context);
                                deleteAccount();
                              },
                              child: const Text("Delete",
                                  style:
                                  TextStyle(color: Colors.redAccent))),
                        ],
                      ),
                    );
                  },
                ),
                SizedBox(height: size.height * 0.05),
                Center(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text("Made with ",
                          style: Appwidget12.bold(
                              isTablet ? 18 : 14, Colors.black)),
                      const Icon(Icons.favorite,
                          color: Colors.redAccent, size: 18),
                      Text(" by Ajay Sharma",
                          style: Appwidget12.bold(
                              isTablet ? 18 : 14, Colors.black)),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _actionCard({
    required IconData icon,
    required String title,
    required Color color,
    required VoidCallback onTap,
  }) {
    final isTablet = MediaQuery.of(context).size.width > 600;
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
              color: color.withOpacity(0.2), blurRadius: 6, spreadRadius: 2)
        ],
      ),
      child: ListTile(
        leading: Icon(icon, color: color, size: isTablet ? 32 : 26),
        title:
        Text(title, style: Appwidget12.bold(isTablet ? 20 : 18, Colors.black)),
        trailing: Icon(Icons.arrow_forward_ios_outlined,
            color: color, size: isTablet ? 22 : 18),
        onTap: onTap,
      ),
    );
  }
}
