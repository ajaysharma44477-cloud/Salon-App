import 'package:flutter/material.dart';
import 'package:razorpay_flutter/razorpay_flutter.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'Bookings.dart';
import 'database/database1.dart';

import 'package:loginauth9/Salon%20App/helper/bold.dart';

class OfferDetailsPage extends StatefulWidget {
  final String title;
  final String subtitle;
  final String details;
  final String imgPath;
  final String price;

  const OfferDetailsPage({
    super.key,
    required this.title,
    required this.subtitle,
    required this.details,
    required this.imgPath,
    required this.price,
  });

  @override
  State<OfferDetailsPage> createState() => _OfferDetailsPageState();
}

class _OfferDetailsPageState extends State<OfferDetailsPage> {
  late Razorpay _razorpay;
  final Dbmethods123 db = Dbmethods123();

  @override
  void initState() {
    super.initState();
    _razorpay = Razorpay();
    _razorpay.on(Razorpay.EVENT_PAYMENT_SUCCESS, _handlePaymentSuccess);
    _razorpay.on(Razorpay.EVENT_PAYMENT_ERROR, _handlePaymentError);
    _razorpay.on(Razorpay.EVENT_EXTERNAL_WALLET, _handleExternalWallet);
  }

  void _handlePaymentSuccess(PaymentSuccessResponse response) async {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text("✅ Payment Successful! ID: ${response.paymentId}"),
        backgroundColor: Colors.green,
      ),
    );

    // Save booking in Firestore
    await db.savebooking(
      DateTime.now().toString().split(' ')[0], // day
      TimeOfDay.now().format(context),         // time
      response.paymentId ?? '',                // payment ID
      widget.title,                             // service name
      int.parse(widget.price),                  // price
    );

    // Navigate to Bookings screen
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const Bookings()),
    );
  }

  void _handlePaymentError(PaymentFailureResponse response) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text("❌ Payment Failed! ${response.message}"),
        backgroundColor: Colors.redAccent,
      ),
    );
  }

  void _handleExternalWallet(ExternalWalletResponse response) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text("Wallet Selected: ${response.walletName}"),
        backgroundColor: Colors.orange,
      ),
    );
  }

  void openCheckout() {
    var options = {
      'key': 'rzp_test_1DP5mmOlF5G5ag', // Replace with your Razorpay key
      'amount': int.parse(widget.price) * 100,
      'name': 'Salon Luxe',
      'description': widget.title,
      'prefill': {'contact': '9999999999', 'email': 'testuser@gmail.com'},
      'theme': {'color': '#E91E63'}
    };

    try {
      _razorpay.open(options);
    } catch (e) {
      debugPrint(e.toString());
    }
  }

  @override
  void dispose() {
    _razorpay.clear();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final bool isTablet = size.width > 600;

    return Scaffold(
      backgroundColor: Colors.pink.shade50,
      appBar: AppBar(
        backgroundColor: Colors.pink.shade700,
        title: Text("Offer Details",
            style: Appwidget12.bold(isTablet ? 26 : 20, Colors.white)),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(size.width * 0.05),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: Image.asset(
                widget.imgPath,
                width: double.infinity,
                height: isTablet ? 300 : 200,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(height: 20),
            Text(widget.title,
                style: Appwidget12.bold(isTablet ? 28 : 22, Colors.pink.shade700)),
            const SizedBox(height: 6),
            Text(widget.subtitle,
                style: TextStyle(
                    fontSize: isTablet ? 18 : 14,
                    color: Colors.pink.shade400,
                    fontWeight: FontWeight.w500)),
            const SizedBox(height: 15),
            Text(widget.details,
                style: TextStyle(fontSize: isTablet ? 17 : 14, color: Colors.grey[800])),
            const SizedBox(height: 25),
            Text("Price: ₹${widget.price}",
                style: Appwidget12.bold(isTablet ? 24 : 18, Colors.black)),
            const SizedBox(height: 30),
            Center(
              child: ElevatedButton.icon(
                onPressed: openCheckout,
                icon: const Icon(Icons.payment_outlined),
                label: const Text("Book Now & Pay"),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.pinkAccent,
                  padding: EdgeInsets.symmetric(
                      horizontal: isTablet ? 50 : 30, vertical: 15),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15)),
                  textStyle: TextStyle(
                      fontSize: isTablet ? 20 : 16, fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
