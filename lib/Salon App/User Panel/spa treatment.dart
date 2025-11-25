import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:loginauth9/Salon%20App/User%20Panel/database/database1.dart';
import 'package:loginauth9/Salon%20App/helper/bold.dart';
import 'package:razorpay_flutter/razorpay_flutter.dart';

class Spatreat extends StatefulWidget {
  const Spatreat({super.key});

  @override
  State<Spatreat> createState() => _SpatreatState();
}

class _SpatreatState extends State<Spatreat> {
  final List<String> days = [
    "Sun\n25",
    "Mon\n26",
    "Tues\n27",
    "Wed\n28",
    "Thur\n29",
    "Fri\n30"
  ];

  final List<String> timeslots = [
    '09:00 AM', '10:00 AM', '11:00 AM', '12:00 PM',
    '01:00 PM', '02:00 PM', '03:00 PM', '04:00 PM',
    '05:00 PM', '06:00 PM', '07:00 PM', '08:00 PM',
  ];

  int selectedDate = -1;
  int selectedTime = -1;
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

  @override
  void dispose() {
    _razorpay.clear();
    super.dispose();
  }

  void openCheckout() {
    var options = {
      "key": "rzp_test_x06jFybbHld4pK",
      "name": "Salon App",
      "description": "Spa Treatment Booking",
      "amount": 250 * 100,
      "prefill": {"contact": "9876543210", "email": "test@gmail.com"},
      "external": {"wallets": ["paytm"]},
    };
    try {
      _razorpay.open(options);
    } catch (e) {
      debugPrint("Error: $e");
    }
  }

  void _handlePaymentSuccess(PaymentSuccessResponse response) async {
    User? user = FirebaseAuth.instance.currentUser;
    if (user == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("⚠️ Please log in before booking.")),
      );
      return;
    }
    if (selectedDate == -1 || selectedTime == -1) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please select a date and time.")),
      );
      return;
    }

    String selectedDay = days[selectedDate];
    String selectedTimeSlot = timeslots[selectedTime];
    try {
      await db.savebooking(
        selectedDay,
        selectedTimeSlot,
        response.paymentId ?? "",
        "Spa Treatment",
        250,
      );
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("✅ Booking successful! Payment ID: ${response.paymentId}")),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("❌ Error saving booking: $e")),
      );
    }
  }

  void _handlePaymentError(PaymentFailureResponse response) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("❌ Payment error: ${response.message}")),
    );
  }

  void _handleExternalWallet(ExternalWalletResponse response) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("💳 External Wallet: ${response.walletName}")),
    );
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isTablet = size.width > 600;

    return Scaffold(
      backgroundColor: Colors.pink.shade700,
      appBar: AppBar(
        backgroundColor: Colors.pink.shade700,
        elevation: 0,
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: const Icon(Icons.arrow_back, color: Colors.white, size: 26),
        ),
        title: Text("Spa Treatment", style: Appwidget12.bold(22, Colors.white)),
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          return SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // 💆 Specialist Info
                Container(
                  margin: const EdgeInsets.symmetric(vertical: 12),
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: Colors.white54, width: 1.5),
                  ),
                  child: Row(
                    children: [
                      const CircleAvatar(
                        radius: 35,
                        backgroundImage: AssetImage("assets/images/salon dp.webp"),
                      ),
                      const SizedBox(width: 15),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text("Priya Sharma", style: Appwidget12.bold(24, Colors.white)),
                            Text("Spa Specialist", style: Appwidget12.bold(17, Colors.white70)),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 8),

                // 📅 Day Selection
                _buildSectionTitle("CHOOSE YOUR DAY"),
                const SizedBox(height: 6),
                _buildDaySelector(isTablet),
                const SizedBox(height: 10),

                // Divider
                Divider(color: Colors.white.withOpacity(0.5), thickness: 3),

                const SizedBox(height: 12),
                _buildBottomContainer(isTablet, size),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(left: 8),
      child: Text(title, style: Appwidget12.bold(22, Colors.white)),
    );
  }

  Widget _buildDaySelector(bool isTablet) {
    return SizedBox(
      height: isTablet ? 110 : 80,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: days.length,
        itemBuilder: (context, index) {
          bool isSelected = selectedDate == index;
          return GestureDetector(
            onTap: () => setState(() => selectedDate = index),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 250),
              margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
              padding: const EdgeInsets.all(10),
              width: isTablet ? 100 : 70,
              decoration: BoxDecoration(
                color: isSelected ? Colors.white : Colors.transparent,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: Colors.white70, width: 2),
                boxShadow: isSelected
                    ? [const BoxShadow(color: Colors.white30, blurRadius: 5, spreadRadius: 1)]
                    : [],
              ),
              child: Center(
                child: Text(
                  days[index],
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: isSelected ? Colors.black : Colors.white,
                    fontWeight: FontWeight.w600,
                    fontSize: isTablet ? 18 : 14,
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildBottomContainer(bool isTablet, Size size) {
    final crossAxisCount = isTablet ? 4 : 3;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 400),
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(28),
          topRight: Radius.circular(28),
        ),
      ),
      child: Column(
        children: [
          Align(
            alignment: Alignment.centerLeft,
            child: Text("CHOOSE YOUR TIME", style: Appwidget12.bold(22, Colors.black)),
          ),
          const SizedBox(height: 10),

          // Time Slots
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: timeslots.length,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: crossAxisCount,
              crossAxisSpacing: 8,
              mainAxisSpacing: 8,
              childAspectRatio: isTablet ? 2.5 : 2.2,
            ),
            itemBuilder: (context, index) {
              bool isSelected = selectedTime == index;
              return InkWell(
                onTap: () => setState(() => selectedTime = index),
                borderRadius: BorderRadius.circular(20),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 250),
                  decoration: BoxDecoration(
                    color: isSelected ? Colors.pinkAccent : Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: Colors.black87, width: 1.2),
                    boxShadow: isSelected
                        ? [const BoxShadow(color: Colors.pinkAccent, blurRadius: 6)]
                        : [],
                  ),
                  child: Center(
                    child: Text(
                      timeslots[index],
                      style: TextStyle(
                        color: isSelected ? Colors.white : Colors.black87,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
          const SizedBox(height: 25),

          // BOOK NOW Button
          GestureDetector(
            onTap: () {
              if (selectedDate != -1 && selectedTime != -1) {
                openCheckout();
              } else {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Please select both day and time")),
                );
              }
            },
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              height: 52,
              width: size.width * 0.45,
              decoration: BoxDecoration(
                color: Colors.pinkAccent,
                borderRadius: BorderRadius.circular(20),
                boxShadow: const [
                  BoxShadow(color: Colors.pinkAccent, blurRadius: 10, spreadRadius: 1)
                ],
              ),
              child: Center(
                child: Text(
                  "BOOK NOW",
                  style: Appwidget12.bold(16, Colors.white),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
