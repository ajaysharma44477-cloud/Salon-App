import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:loginauth9/Salon%20App/User%20Panel/database/database1.dart';
import 'package:loginauth9/Salon%20App/helper/bold.dart';

class Admindash extends StatefulWidget {
  const Admindash({super.key});

  @override
  State<Admindash> createState() => _AdmindashState();
}

class _AdmindashState extends State<Admindash> {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final Dbmethods123 db = Dbmethods123();

  @override
  Widget build(BuildContext context) {
    // 🔹 MediaQuery for responsive UI
    final size = MediaQuery.of(context).size;
    final textScale = MediaQuery.of(context).textScaleFactor;
    final screenHeight = size.height;
    final screenWidth = size.width;

    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        backgroundColor: Colors.pinkAccent,
        centerTitle: true,
        elevation: 6,
        title: Text(
          "Admin Dashboard",
          style: Appwidget12.bold(24 * textScale, Colors.white),
        ),
      ),
      body: StreamBuilder<QuerySnapshot>(
        stream: _firestore
            .collection("bookings")
            .orderBy("timestamp", descending: true)
            .snapshots(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
            return Center(
              child: Text(
                "No bookings found",
                style: TextStyle(fontSize: 18 * textScale),
              ),
            );
          }

          var bookings = snapshot.data!.docs;

          return Column(
            children: [
              Expanded(
                child: ListView.builder(
                  padding: EdgeInsets.symmetric(
                      horizontal: screenWidth * 0.04,
                      vertical: screenHeight * 0.015),
                  itemCount: bookings.length,
                  itemBuilder: (context, index) {
                    var booking = bookings[index];
                    var bookingData = booking.data() as Map<String, dynamic>;

                    String bookingId = booking.id;
                    String service = bookingData['serviceName'] ?? "Unknown";
                    String userId = bookingData['userId'] ?? "N/A";
                    String status = bookingData['status'] ?? "pending";
                    String day = bookingData['day'] ?? "N/A";
                    String time = bookingData['time'] ?? "N/A";
                    int price = bookingData['price'] ?? 0;

                    // 🔹 Responsive Card
                    return Card(
                      elevation: 5,
                      shadowColor: Colors.pinkAccent.withOpacity(0.3),
                      margin: EdgeInsets.symmetric(vertical: screenHeight * 0.01),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Padding(
                        padding: EdgeInsets.all(screenWidth * 0.04),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              service,
                              style: Appwidget12.bold(
                                  20 * textScale, Colors.black87),
                            ),
                            SizedBox(height: screenHeight * 0.006),
                            Text("User ID: $userId",
                                style: TextStyle(fontSize: 14 * textScale)),
                            Text("Day: $day  •  Time: $time",
                                style: TextStyle(fontSize: 14 * textScale)),
                            Text("Price: ₹$price",
                                style: TextStyle(fontSize: 14 * textScale)),
                            SizedBox(height: screenHeight * 0.008),
                            Text(
                              "Status: $status",
                              style: TextStyle(
                                color: status == "accepted"
                                    ? Colors.green
                                    : status == "declined"
                                    ? Colors.red
                                    : Colors.orange,
                                fontWeight: FontWeight.bold,
                                fontSize: 15 * textScale,
                              ),
                            ),
                            SizedBox(height: screenHeight * 0.012),

                            // 🔹 Buttons only for pending bookings
                            if (status == "pending")
                              Wrap(
                                spacing: screenWidth * 0.03,
                                runSpacing: screenHeight * 0.01,
                                children: [
                                  ElevatedButton(
                                    onPressed: () => db.updateBookingStatus(
                                        bookingId, "accepted"),
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: Colors.green,
                                      padding: EdgeInsets.symmetric(
                                        horizontal: screenWidth * 0.05,
                                        vertical: screenHeight * 0.015,
                                      ),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(10),
                                      ),
                                    ),
                                    child: Text(
                                      "Accept",
                                      style: TextStyle(
                                          fontSize: 14 * textScale,
                                          color: Colors.white),
                                    ),
                                  ),
                                  ElevatedButton(
                                    onPressed: () => db.updateBookingStatus(
                                        bookingId, "declined"),
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: Colors.redAccent,
                                      padding: EdgeInsets.symmetric(
                                        horizontal: screenWidth * 0.05,
                                        vertical: screenHeight * 0.015,
                                      ),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(10),
                                      ),
                                    ),
                                    child: Text(
                                      "Decline",
                                      style: TextStyle(
                                          fontSize: 14 * textScale,
                                          color: Colors.white),
                                    ),
                                  ),
                                ],
                              ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),


            ],
          );
        },
      ),
    );
  }
}
