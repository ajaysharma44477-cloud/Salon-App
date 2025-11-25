import 'package:flutter/material.dart';
import 'package:razorpay_flutter/razorpay_flutter.dart';
import 'package:loginauth9/Salon%20App/User%20Panel/database/database1.dart';
import 'package:loginauth9/Salon%20App/helper/bold.dart';

class PedicurePage extends StatefulWidget {
  const PedicurePage({super.key});

  @override
  State<PedicurePage> createState() => _PedicurePageState();
}

class _PedicurePageState extends State<PedicurePage> {
  final List<String> days = ["Sun\n25", "Mon\n26", "Tue\n27", "Wed\n28", "Thu\n29", "Fri\n30"];
  final List<String> timeslots = [
    '09:00 AM', '10:00 AM', '11:00 AM', '12:00 PM',
    '01:00 PM', '02:00 PM', '03:00 PM', '04:00 PM',
    '05:00 PM', '06:00 PM', '07:00 PM', '08:00 PM',
    '09:00 PM', '10:00 PM', '11:00 PM'
  ];

  int selectDate = -1;
  int selectTime = -1;
  late Razorpay _razorpay;
  final Dbmethods123 db = Dbmethods123();

  @override
  void initState() {
    super.initState();
    _razorpay = Razorpay();
    _razorpay.on(Razorpay.EVENT_PAYMENT_SUCCESS, _handleSuccess);
    _razorpay.on(Razorpay.EVENT_PAYMENT_ERROR, _handleError);
    _razorpay.on(Razorpay.EVENT_EXTERNAL_WALLET, _handleWallet);
  }

  @override
  void dispose() {
    _razorpay.clear();
    super.dispose();
  }

  // 💳 Razorpay Checkout
  void openCheckout() {
    var options = {
      "key": "rzp_test_x06jFybbHld4pK",
      "name": "SalonStar",
      "description": "Pedicure Appointment Payment",
      "amount": 50000, // ₹500
      "prefill": {"contact": "9876543210", "email": "user@gmail.com"},
      "external": {"wallets": ["paytm"]}
    };

    try {
      _razorpay.open(options);
    } catch (e) {
      debugPrint("Payment Error: $e");
    }
  }

  // ✅ Success Handler
  void _handleSuccess(PaymentSuccessResponse response) async {
    String selectedDay = days[selectDate];
    String selectedTime = timeslots[selectTime];

    try {
      await db.savebooking(
        selectedDay,
        selectedTime,
        response.paymentId ?? "",
        "Pedicure",
        500,
      );

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: Colors.green.shade600,
          content: Text("✅ Payment Successful! Pedicure booked for $selectedDay at $selectedTime"),
        ),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(backgroundColor: Colors.red, content: Text("Error: $e")),
      );
    }
  }

  // ❌ Error Handler
  void _handleError(PaymentFailureResponse response) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        backgroundColor: Colors.red,
        content: Text("Payment Failed: ${response.message}"),
      ),
    );
  }

  // 💼 Wallet Handler
  void _handleWallet(ExternalWalletResponse response) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        backgroundColor: Colors.blue,
        content: Text("Wallet Selected: ${response.walletName}"),
      ),
    );
  }

  // 🌸 UI Design
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.pink.shade700,
      appBar: AppBar(
        title: Text("Book Pedicure", style: Appwidget12.bold(24, Colors.white)),
        backgroundColor: Colors.pink.shade700,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, size: 24, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
      ),

      body: SingleChildScrollView(
        child: Column(
          children: [
            // 💅 Stylist Info
            ListTile(
              leading: const CircleAvatar(
                radius: 35,
                backgroundImage: AssetImage("assets/images/girl-dp19.webp"),
              ),
              title: Text("Sana Beauty Expert", style: Appwidget12.bold(24, Colors.white)),
              subtitle: Text("Pedicure Specialist", style: Appwidget12.bold(17, Colors.white70)),
            ),

            const SizedBox(height: 20),

            // 📅 Choose Day
            Padding(
              padding: const EdgeInsets.only(left: 15),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text("Choose Your Date", style: Appwidget12.bold(22, Colors.white)),
              ),
            ),

            const SizedBox(height: 10),
            SizedBox(
              height: 95,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: days.length,
                itemBuilder: (context, index) {
                  bool selected = selectDate == index;
                  return GestureDetector(
                    onTap: () => setState(() => selectDate = index),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 300),
                      margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: selected ? Colors.white : Colors.transparent,
                        borderRadius: BorderRadius.circular(18),
                        border: Border.all(color: Colors.white, width: 2),
                        boxShadow: selected
                            ? [BoxShadow(color: Colors.white24, blurRadius: 8, spreadRadius: 2)]
                            : [],
                      ),
                      child: Center(
                        child: Text(
                          days[index],
                          style: Appwidget12.bold(17, selected ? Colors.black : Colors.white),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 15),

            // 🕓 Choose Time
            Container(
              width: double.infinity,
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(35),
                  topRight: Radius.circular(35),
                ),
              ),
              child: Column(
                children: [
                  const SizedBox(height: 20),
                  Text("Choose Time Slot", style: Appwidget12.bold(23, Colors.black)),
                  const SizedBox(height: 15),

                  // ⏰ Time Grid
                  GridView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: timeslots.length,
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 3,
                      mainAxisSpacing: 10,
                      crossAxisSpacing: 10,
                      childAspectRatio: 2.2,
                    ),
                    itemBuilder: (context, index) {
                      bool selected = selectTime == index;
                      return InkWell(
                        onTap: () => setState(() => selectTime = index),
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 250),
                          decoration: BoxDecoration(
                            color: selected ? Colors.pinkAccent : Colors.white,
                            borderRadius: BorderRadius.circular(18),
                            border: Border.all(color: Colors.black54),
                            boxShadow: selected
                                ? [BoxShadow(color: Colors.pinkAccent.withOpacity(0.4), blurRadius: 6)]
                                : [],
                          ),
                          child: Center(
                            child: Text(
                              timeslots[index],
                              style: Appwidget12.bold(
                                  15, selected ? Colors.white : Colors.black),
                            ),
                          ),
                        ),
                      );
                    },
                  ),

                  const SizedBox(height: 25),

                  // 💅 Book Button
                  InkWell(
                    onTap: () {
                      if (selectDate != -1 && selectTime != -1) {
                        openCheckout();
                      } else {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            backgroundColor: Colors.red,
                            content: Text("Please select both Date and Time"),
                          ),
                        );
                      }
                    },
                    child: Container(
                      height: 50,
                      width: 180,
                      decoration: BoxDecoration(
                        color: Colors.pinkAccent,
                        borderRadius: BorderRadius.circular(15),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.pinkAccent.withOpacity(0.3),
                            blurRadius: 10,
                            offset: const Offset(0, 4),
                          )
                        ],
                      ),
                      child: Center(
                        child: Text(
                          "Book Now",
                          style: Appwidget12.bold(18, Colors.white),
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 35),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
