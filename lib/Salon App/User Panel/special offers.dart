import 'package:flutter/material.dart';
import 'package:loginauth9/Salon%20App/helper/bold.dart';

import 'offerdetails.dart'; // 👈 Import next screen

class SpecialOffersPage extends StatelessWidget {
  const SpecialOffersPage({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final bool isTablet = size.width > 600;

    final List<Map<String, String>> offers = [
      {
        "title": "Spa Bliss Offer",
        "subtitle": "Get 30% off on any spa treatment this weekend!",
        "details":
        "Pamper yourself with our luxurious spa treatments. Get 30% off this weekend only! Enjoy massages, scrubs, and full-body relaxation by expert therapists.",
        "img": "assets/images/spa.webp",
        "price": "999",
      },
      {
        "title": "Mani-Pedi Combo",
        "subtitle": "Book both and save ₹499 instantly.",
        "details":
        "Treat your hands and feet to perfection! Avail our Mani-Pedi combo and save ₹499. Offer valid till Sunday only.",
        "img": "assets/images/pedi.jpeg",
        "price": "799",
      },
      {
        "title": "Makeup Magic",
        "subtitle": "Bridal & party makeup at 25% discount.",
        "details":
        "Make your special day even more beautiful. Get 25% off on bridal and party makeup packages by professional artists.",
        "img": "assets/images/makeup.jpeg",
        "price": "1499",
      },
      {
        "title": "Hair Transformation",
        "subtitle": "Free hair wash + style on any haircut service.",
        "details":
        "Get a fresh look! Book any haircut and enjoy a free hair wash and styling session worth ₹299 — absolutely free!",
        "img": "assets/images/haircut.jpeg",
        "price": "499",
      },
    ];

    return Scaffold(
      backgroundColor: Colors.pink.shade50,
      appBar: AppBar(
        backgroundColor: Colors.pink.shade700,
        title: Text(
          "Special Offers",
          style: Appwidget12.bold(isTablet ? 28 : 22, Colors.white),
        ),
        centerTitle: true,
        elevation: 5,
      ),
      body: ListView.builder(
        itemCount: offers.length,
        padding: EdgeInsets.symmetric(
          horizontal: size.width * 0.05,
          vertical: size.height * 0.02,
        ),
        itemBuilder: (context, index) {
          final offer = offers[index];
          return _offerCard(
            context,
            title: offer["title"]!,
            subtitle: offer["subtitle"]!,
            details: offer["details"]!,
            imgPath: offer["img"]!,
            price: offer["price"]!,
            isTablet: isTablet,
          );
        },
      ),
    );
  }

  Widget _offerCard(
      BuildContext context, {
        required String title,
        required String subtitle,
        required String details,
        required String imgPath,
        required String price,
        required bool isTablet,
      }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      child: Card(
        elevation: 6,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        shadowColor: Colors.pink.shade200,
        child: InkWell(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => OfferDetailsPage(
                  title: title,
                  subtitle: subtitle,
                  details: details,
                  imgPath: imgPath,
                  price: price,
                ),
              ),
            );
          },
          child: ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: Stack(
              alignment: Alignment.bottomLeft,
              children: [
                Image.asset(
                  imgPath,
                  height: isTablet ? 250 : 180,
                  width: double.infinity,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      height: isTablet ? 250 : 180,
                      color: Colors.grey.shade300,
                      child: const Icon(
                        Icons.broken_image,
                        size: 50,
                        color: Colors.grey,
                      ),
                    );
                  },
                ),
                Container(
                  width: double.infinity,
                  padding: EdgeInsets.all(isTablet ? 18 : 12),
                  color: Colors.black.withOpacity(0.45),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(title,
                          style:
                          Appwidget12.bold(isTablet ? 22 : 18, Colors.white)),
                      const SizedBox(height: 5),
                      Text(subtitle,
                          style: TextStyle(
                              color: Colors.white.withOpacity(0.9),
                              fontSize: isTablet ? 16 : 13)),
                      const SizedBox(height: 8),
                      ElevatedButton.icon(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => OfferDetailsPage(
                                title: title,
                                subtitle: subtitle,
                                details: details,
                                imgPath: imgPath,
                                price: price,
                              ),
                            ),
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.pinkAccent,
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10)),
                        ),
                        icon: const Icon(Icons.local_offer_outlined, size: 18),
                        label: const Text("View Offer"),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
