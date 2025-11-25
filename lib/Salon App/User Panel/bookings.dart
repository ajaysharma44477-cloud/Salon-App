import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'database/database1.dart';

import 'package:loginauth9/Salon%20App/helper/bold.dart';

class Bookings extends StatefulWidget {
  const Bookings({super.key});

  @override
  State<Bookings> createState() => _BookingsState();
}

class _BookingsState extends State<Bookings> {
  final Dbmethods123 db = Dbmethods123();
  User? user;

  @override
  void initState() {
    super.initState();
    _loadUser();
  }

  void _loadUser() async {
    await Future.delayed(const Duration(milliseconds: 500));
    setState(() {
      user = FirebaseAuth.instance.currentUser;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.pink.shade50,
      appBar: AppBar(
        title: Text("BOOKINGS", style: Appwidget12.bold(28, Colors.white)),
        backgroundColor: Colors.pinkAccent,
        centerTitle: true,
      ),
      body: user == null
          ? const Center(child: CircularProgressIndicator())
          : StreamBuilder<QuerySnapshot>(
        stream: db.getUserBookings(user!.uid),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return const Center(child: Text("Something went wrong."));
          }

          if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.calendar_today,
                      size: 90, color: Colors.pinkAccent),
                  const SizedBox(height: 10),
                  Text("No Bookings Found!",
                      style: Appwidget12.bold(20, Colors.black54)),
                ],
              ),
            );
          }

          final bookings = snapshot.data!.docs;

          return ListView.builder(
            padding: const EdgeInsets.all(10),
            itemCount: bookings.length,
            itemBuilder: (context, index) {
              final data = bookings[index].data() as Map<String, dynamic>;

              String service = data['serviceName'] ?? 'Unknown Service';
              String day = data['day'] ?? 'Day';
              String time = data['time'] ?? 'Time';
              String status = data['status'] ?? 'pending';
              int price = data['price'] ?? 0;

              Color statusColor;
              switch (status.toLowerCase()) {
                case "accepted":
                  statusColor = Colors.green;
                  break;
                case "declined":
                  statusColor = Colors.redAccent;
                  break;
                case "completed":
                  statusColor = Colors.blueAccent;
                  break;
                default:
                  statusColor = Colors.orangeAccent;
              }

              return Card(
                margin: const EdgeInsets.symmetric(vertical: 8),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                elevation: 4,
                child: ListTile(
                  leading: CircleAvatar(
                    backgroundColor: Colors.pinkAccent,
                    child: const Icon(Icons.cut,
                        color: Colors.white, size: 20),
                  ),
                  title: Text(service,
                      style: Appwidget12.bold(18, Colors.black)),
                  subtitle: Padding(
                    padding: const EdgeInsets.only(top: 4),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("Day: $day"),
                        Text("Time: $time"),
                        Text("Price: ₹$price"),
                        Text("Status: ${status.toUpperCase()}",
                            style: TextStyle(
                                color: statusColor,
                                fontWeight: FontWeight.bold)),
                      ],
                    ),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
