import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:random_string/random_string.dart';

class Dbmethods123 {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // 🔹 Add user or admin to Firestore based on role
  Future<void> addusers(
      String name, String email, String password, String role) async {
    String id = randomAlphaNumeric(10);
    try {
      final CollectionReference collection = role == "Admin"
          ? _firestore.collection("admins")
          : _firestore.collection("appusers");

      await collection.doc(id).set({
        "name": name,
        "email": email,
        "password": password,
        "uid": FirebaseAuth.instance.currentUser?.uid, // ✅ store Firebase UID
        "createdAt": DateTime.now(),
        "role": role,
      });

      print("✅ $role added successfully to ${collection.id} with id: $id");
    } catch (e) {
      print("❌ Error adding user/admin: $e");
    }
  }

  // 🔹 Get username of current logged-in user
  Future<String?> getUsername() async {
    User? user = FirebaseAuth.instance.currentUser;

    if (user != null) {
      QuerySnapshot snapshot = await _firestore
          .collection("appusers")
          .where("email", isEqualTo: user.email)
          .get();

      if (snapshot.docs.isNotEmpty) {
        return snapshot.docs.first['name'];
      }
    }
    return null;
  }

  // 🔹 Get admin name of current logged-in admin
  Future<String?> getAdminname() async {
    User? user = FirebaseAuth.instance.currentUser;

    if (user != null) {
      QuerySnapshot snapshot = await _firestore
          .collection("admins")
          .where("email", isEqualTo: user.email)
          .get();

      if (snapshot.docs.isNotEmpty) {
        return snapshot.docs.first['name'];
      }
    }
    return null;
  }

  // 🔹 Save booking to Firestore
  Future<void> savebooking(
    String day,
    String time,
    String paymentId,
    String service,
    int price,
  ) async {
    User? user = FirebaseAuth.instance.currentUser;
    if (user == null) {
      print("❌ No user logged in!");
      return;
    }

    try {
      await _firestore.collection("bookings").add({
        'day': day,
        'time': time,
        'paymentId': paymentId,
        'serviceName': service,
        'price': price,
        'userId': user.uid,
        'timestamp': FieldValue.serverTimestamp(),
        'status': 'pending',
      });
      print("✅ Booking saved successfully for user: ${user.uid}");
    } catch (e) {
      print("❌ Error saving booking: $e");
    }
  }

  // 🔹 Get all bookings for a specific user
  Stream<QuerySnapshot> getUserBookings(String userId) {
    return _firestore
        .collection("bookings")
        .where("userId", isEqualTo: userId)
        .orderBy("timestamp", descending: true)
        .snapshots();
  }

  // 🔹 Update booking status (for admin dashboard)
  Future<void> updateBookingStatus(String bookingId, String status) async {
    try {
      await _firestore.collection("bookings").doc(bookingId).update({
        "status": status,
      });
      print("✅ Booking $status successfully!");
    } catch (e) {
      print("❌ Error updating booking status: $e");
    }
  }

  // 🔹 Get user name from userId (for admin dashboard)
  Future<String> getUserNameById(String userId) async {
    try {
      final snapshot = await _firestore
          .collection("appusers")
          .where("uid", isEqualTo: userId)
          .get();
      if (snapshot.docs.isNotEmpty) {
        return snapshot.docs.first["name"] ?? "Unknown";
      }
    } catch (e) {
      print("❌ Error fetching username: $e");
    }
    return "Unknown";
  }




}
