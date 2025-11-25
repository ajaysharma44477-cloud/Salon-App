import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:loginauth9/Salon%20App/User%20Panel/signup.dart';
import '../User Panel/database/database1.dart';
import '../User Panel/shared/sharedperf.dart'; // SharedPreferences helper
import '../helper/bold.dart';

class Profile23 extends StatefulWidget {
  const Profile23({super.key});

  @override
  State<Profile23> createState() => _Profile23State();
}

class _Profile23State extends State<Profile23>
    with SingleTickerProviderStateMixin {
  String adminName = "Loading...";
  User? user = FirebaseAuth.instance.currentUser;
  TextEditingController _nameController = TextEditingController();
  bool isEditing = false;

  late AnimationController _controller;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    fetchUsername();

    _controller =
        AnimationController(vsync: this, duration: const Duration(seconds: 1));
    _fadeAnimation = CurvedAnimation(parent: _controller, curve: Curves.easeIn);
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    _nameController.dispose();
    super.dispose();
  }

  // 🔹 Fetch admin name
  void fetchUsername() async {
    String? name = await Dbmethods123().getAdminname();
    setState(() {
      adminName = name ?? "Unknown";
      _nameController.text = adminName;
    });
  }

  // 🔹 Save updated admin name
  Future<void> saveAdminName() async {
    if (_nameController.text.trim().isEmpty) return;

    try {
      String uid = user!.uid;
      await FirebaseFirestore.instance
          .collection("admins")
          .where("uid", isEqualTo: uid)
          .get()
          .then((snapshot) {
        if (snapshot.docs.isNotEmpty) {
          snapshot.docs.first.reference
              .update({"name": _nameController.text.trim()});
        }
      });

      setState(() {
        adminName = _nameController.text.trim();
        isEditing = false;
      });

      ScaffoldMessenger.of(context)
          .showSnackBar(const SnackBar(content: Text("Name updated successfully")));
    } catch (e) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text("Error updating name: $e")));
    }
  }

  // 🔹 Logout admin
  Future<void> logoutAdmin() async {
    try {
      // Sign out from Firebase
      await FirebaseAuth.instance.signOut();

      // Clear SharedPreferences
      SharedPreferncehelper sphelp = SharedPreferncehelper();
      await sphelp.clearUserData();

      // Navigate to Admin login screen
      if (mounted) {
        Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(builder: (context) => const Salonsignup()),
              (route) => false,
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text("Error logging out: $e")));
    }
  }

  // 🔹 Delete admin account
  Future<void> deleteAdminAccount() async {
    try {
      String uid = user!.uid;
      await FirebaseFirestore.instance.collection("admins").doc(uid).delete();
      await user!.delete();

      // Clear SharedPreferences
      SharedPreferncehelper sphelp = SharedPreferncehelper();
      await sphelp.clearUserData();

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Admin account deleted successfully.")),
        );
        Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(builder: (context) => const Salonsignup()),
              (route) => false,
        );
      }
    } on FirebaseAuthException catch (e) {
      if (e.code == 'requires-recent-login') {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(
                "Please log in again to delete your account for security reasons."),
          ),
        );
      } else {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text("Error: ${e.message}")));
      }
    } catch (e) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text("Unexpected error: $e")));
    }
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isTablet = size.width > 600;

    return Scaffold(
      backgroundColor: Colors.pink.shade50,
      body: FadeTransition(
        opacity: _fadeAnimation,
        child: Column(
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
                  bottomLeft: Radius.circular(40),
                  bottomRight: Radius.circular(40),
                ),
              ),
              child: Column(
                children: [
                  CircleAvatar(
                    radius: isTablet ? 80 : 60,
                    backgroundImage:
                    const AssetImage("assets/images/girl-dp19.webp"),
                  ),
                  SizedBox(height: size.height * 0.015),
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
                        onPressed: saveAdminName,
                      ),
                    ],
                  )
                      : Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(adminName,
                          style: Appwidget12.bold(
                              isTablet ? 28 : 24, Colors.white)),
                      IconButton(
                        icon: const Icon(Icons.edit, color: Colors.white),
                        onPressed: () => setState(() => isEditing = true),
                      ),
                    ],
                  ),
                  Text(
                    user?.email ?? "No Email",
                    style: Appwidget12.bold(
                        isTablet ? 18 : 14, Colors.white70),
                  ),
                ],
              ),
            ),

            SizedBox(height: size.height * 0.03),

            // Info & Action Cards
            Expanded(
              child: ListView(
                padding: EdgeInsets.symmetric(horizontal: size.width * 0.05),
                children: [
                  _buildInfoCard(
                      icon: Icons.person,
                      title: "Admin Name",
                      subtitle: adminName,
                      isTablet: isTablet),
                  SizedBox(height: size.height * 0.02),
                  _buildInfoCard(
                      icon: Icons.email,
                      title: "Email",
                      subtitle: user?.email ?? "No Email",
                      isTablet: isTablet),
                  SizedBox(height: size.height * 0.04),
                  _buildActionTile(
                      icon: Icons.logout,
                      color: Colors.pinkAccent,
                      title: "Logout",
                      isTablet: isTablet,
                      onTap: () => _showConfirmDialog(
                        title: "Logout",
                        message:
                        "Are you sure you want to log out from your account?",
                        confirmText: "Logout",
                        confirmColor: Colors.redAccent,
                        onConfirm: logoutAdmin,
                      )),
                  SizedBox(height: size.height * 0.02),
                  _buildActionTile(
                      icon: Icons.delete_forever,
                      color: Colors.redAccent,
                      title: "Delete Account",
                      isTablet: isTablet,
                      onTap: () => _showConfirmDialog(
                        title: "Delete Account",
                        message:
                        "This action cannot be undone. Do you really want to delete your account?",
                        confirmText: "Delete",
                        confirmColor: Colors.redAccent,
                        onConfirm: deleteAdminAccount,
                      )),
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
                  SizedBox(height: size.height * 0.02),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoCard({
    required IconData icon,
    required String title,
    required String subtitle,
    required bool isTablet,
  }) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      child: ListTile(
        contentPadding: EdgeInsets.symmetric(
          horizontal: isTablet ? 25 : 18,
          vertical: isTablet ? 12 : 8,
        ),
        leading: Icon(icon, color: Colors.pinkAccent, size: isTablet ? 32 : 26),
        title:
        Text(title, style: Appwidget12.bold(isTablet ? 22 : 18, Colors.black)),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 4),
          child: Text(subtitle,
              style:
              TextStyle(fontSize: isTablet ? 18 : 14, color: Colors.black54)),
        ),
      ),
    );
  }

  Widget _buildActionTile({
    required IconData icon,
    required Color color,
    required String title,
    required VoidCallback onTap,
    required bool isTablet,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(color: color.withOpacity(0.2), blurRadius: 6, spreadRadius: 2)
        ],
      ),
      child: ListTile(
        contentPadding: EdgeInsets.symmetric(
          horizontal: isTablet ? 25 : 18,
          vertical: isTablet ? 10 : 6,
        ),
        leading: Icon(icon, color: color, size: isTablet ? 32 : 26),
        title:
        Text(title, style: Appwidget12.bold(isTablet ? 20 : 18, Colors.black)),
        trailing: Icon(Icons.arrow_forward_ios_outlined,
            color: color, size: isTablet ? 22 : 18),
        onTap: onTap,
      ),
    );
  }

  void _showConfirmDialog({
    required String title,
    required String message,
    required String confirmText,
    required Color confirmColor,
    required VoidCallback onConfirm,
  }) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        title: Text(title, style: Appwidget12.bold(20, Colors.black)),
        content: Text(message, style: const TextStyle(fontSize: 15)),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(context), child: const Text("Cancel")),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              onConfirm();
            },
            child: Text(confirmText, style: TextStyle(color: confirmColor)),
          ),
        ],
      ),
    );
  }
}
