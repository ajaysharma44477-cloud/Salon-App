import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:loginauth9/Salon%20App/User%20Panel/database/database1.dart';
import 'package:loginauth9/Salon%20App/helper/bold.dart';
import 'package:razorpay_flutter/razorpay_flutter.dart';

class MassagePage extends StatefulWidget {
  const MassagePage({super.key});

  @override
  State<MassagePage> createState() => _MassagePageState();
}

class _MassagePageState extends State<MassagePage> {
  final List<String> days = ["Sun\n25", "Mon\n26", "Tues\n27", "Wed\n28", "Thur\n29", "Fri\n30"];
  final List<String> timeslots = [
    '09:00 AM', '10:00 AM', '11:00 AM', '12:00 PM', '01:00 PM', '02:00 PM',
    '03:00 PM', '04:00 PM', '05:00 PM', '06:00 PM', '07:00 PM', '08:00 PM',
    '09:00 PM', '10:00 PM', '11:00 PM'
  ];

  final Dbmethods123 db = Dbmethods123();
  int? selectedDate;
  int? selectedTime;
  late Razorpay _razorpay;
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _razorpay = Razorpay();
    _razorpay.on(Razorpay.EVENT_PAYMENT_SUCCESS, _handleSuccess);
    _razorpay.on(Razorpay.EVENT_PAYMENT_ERROR, _handleError);
    _razorpay.on(Razorpay.EVENT_EXTERNAL_WALLET, _handleWallet);
  }

  void openCheckout() {
    var options = {
      "key": "rzp_test_x06jFybbHld4pK",
      "name": "Salon_App",
      "description": "Massage Booking Payment",
      "amount": 100000, // ₹1000 (in paise)
      "prefill": {
        "contact": FirebaseAuth.instance.currentUser?.phoneNumber ?? "9999999999",
        "email": FirebaseAuth.instance.currentUser?.email ?? "guest@gmail.com"
      },
      "external": {"wallet": ["paytm"]}
    };

    try {
      _razorpay.open(options);
    } catch (e) {
      debugPrint("Razorpay Error: $e");
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Error opening payment gateway")),
      );
    }
  }

  Future<void> _handleSuccess(PaymentSuccessResponse response) async {
    setState(() => _isLoading = true);
    String day = days[selectedDate ?? 0];
    String time = timeslots[selectedTime ?? 0];
    String uid = FirebaseAuth.instance.currentUser?.uid ?? "guest";

    try {
      await db.savebooking(
        day, time, response.paymentId ?? "", "Massage", 1000,
      );

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("✅ Payment Successful: ${response.paymentId}")),
      );

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => BookingSuccessPage(day: day, time: time),
        ),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Error saving booking: $e")),
      );
    } finally {
      setState(() => _isLoading = false);
    }
  }

  void _handleError(PaymentFailureResponse response) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("❌ Payment failed. Try again.")),
    );
  }

  void _handleWallet(ExternalWalletResponse response) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("External Wallet: ${response.walletName}")),
    );
  }

  @override
  void dispose() {
    _razorpay.clear();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.pink.shade700,
      appBar: AppBar(
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: const Icon(Icons.arrow_back, size: 28, color: Colors.white),
        ),
        title: Text("Massage Booking", style: Appwidget12.bold(22, Colors.white)),
        backgroundColor: Colors.pink.shade700,
        elevation: 0,
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator(color: Colors.white))
          : SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 15),
            const ListTile(
              leading: CircleAvatar(
                radius: 30,
                foregroundImage: AssetImage("assets/images/girl-dp-20.webp"),
              ),
              title: Text(
                "Reena Relax Studio",
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.white),
              ),
              subtitle: Text("Massage Specialist", style: TextStyle(fontSize: 16, color: Colors.white70)),
            ),
            const SizedBox(height: 15),
            Padding(
              padding: const EdgeInsets.only(left: 12),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text("CHOOSE YOUR SLOT", style: Appwidget12.bold(22, Colors.white)),
              ),
            ),
            const SizedBox(height: 8),
            SizedBox(
              height: 95,
              child: ListView.builder(
                itemCount: days.length,
                scrollDirection: Axis.horizontal,
                itemBuilder: (context, index) {
                  bool isSelected = selectedDate == index;
                  return GestureDetector(
                    onTap: () => setState(() => selectedDate = index),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: isSelected ? Colors.white : Colors.transparent,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: Colors.white, width: 2),
                        boxShadow: isSelected
                            ? [BoxShadow(color: Colors.black26, blurRadius: 6, offset: Offset(0, 3))]
                            : [],
                      ),
                      child: Center(
                        child: Text(days[index],
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: isSelected ? Colors.pink.shade700 : Colors.white,
                              fontWeight: FontWeight.bold,
                            )),
                      ),
                    ),
                  );
                },
              ),
            ),
            const Divider(thickness: 3, color: Colors.white),
            Container(
              width: double.infinity,
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(30),
                  topRight: Radius.circular(30),
                ),
              ),
              child: Column(
                children: [
                  const SizedBox(height: 20),
                  Padding(
                    padding: const EdgeInsets.only(left: 18),
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: Text("CHOOSE YOUR TIME", style: Appwidget12.bold(24, Colors.black)),
                    ),
                  ),
                  const SizedBox(height: 10),
                  GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: timeslots.length,
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 3,
                      mainAxisSpacing: 6,
                      crossAxisSpacing: 6,
                      childAspectRatio: 2.1,
                    ),
                    itemBuilder: (context, index) {
                      bool isSelected = selectedTime == index;
                      return InkWell(
                        onTap: () => setState(() => selectedTime = index),
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 200),
                          margin: const EdgeInsets.all(5),
                          decoration: BoxDecoration(
                            color: isSelected ? Colors.pink.shade600 : Colors.white,
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(color: Colors.black54),
                          ),
                          child: Center(
                            child: Text(
                              timeslots[index],
                              style: TextStyle(
                                color: isSelected ? Colors.white : Colors.black,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                  const SizedBox(height: 20),
                  InkWell(
                    onTap: () {
                      if (selectedDate == null || selectedTime == null) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text("Please select both day and time")),
                        );
                        return;
                      }
                      openCheckout();
                    },
                    child: Container(
                      height: 55,
                      width: 180,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(colors: [
                          Colors.pinkAccent,
                          Colors.pink.shade700,
                        ]),
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: const [
                          BoxShadow(color: Colors.black26, blurRadius: 6, offset: Offset(0, 3)),
                        ],
                      ),
                      child: Center(
                        child: Text("BOOK NOW", style: Appwidget12.bold(18, Colors.white)),
                      ),
                    ),
                  ),
                  const SizedBox(height: 30),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Success page after booking
class BookingSuccessPage extends StatelessWidget {
  final String day;
  final String time;

  const BookingSuccessPage({super.key, required this.day, required this.time});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.pink.shade700,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.check_circle, color: Colors.white, size: 100),
            const SizedBox(height: 20),
            Text("Booking Confirmed!", style: Appwidget12.bold(28, Colors.white)),
            const SizedBox(height: 10),
            Text("Your massage is booked for", style: Appwidget12.bold(18, Colors.white70)),
            const SizedBox(height: 10),
            Text("$day at $time", style: Appwidget12.bold(22, Colors.white)),
            const SizedBox(height: 30),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                foregroundColor: Colors.pink.shade700,
                padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 12),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
              ),
              onPressed: () => Navigator.pop(context),
              child: const Text("Back to Home"),
            ),
          ],
        ),
      ),
    );
  }
}
