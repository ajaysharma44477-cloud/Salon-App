import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:loginauth9/Salon%20App/User%20Panel/Makeup.dart';
import 'package:loginauth9/Salon%20App/User%20Panel/Massage.dart';
import 'package:loginauth9/Salon%20App/User%20Panel/detail%20page.dart';
import 'package:loginauth9/Salon%20App/User%20Panel/pedicure.dart';
import 'package:loginauth9/Salon%20App/User%20Panel/spa%20treatment.dart';
import 'package:loginauth9/Salon%20App/User%20Panel/special%20offers.dart';
import 'package:loginauth9/Salon%20App/User%20Panel/database/database1.dart';
import 'package:loginauth9/Salon%20App/helper/bold.dart';

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> with SingleTickerProviderStateMixin {
  String username = "User";
  late AnimationController _controller;
  late Animation<double> _fadeIn;
  TextEditingController _searchController = TextEditingController();
  String searchQuery = "";
  String greeting = "Hello";

  List<Map<String, dynamic>> services = [
    {
      "title": "HAIR CUT",
      "subtitle": "Get the best haircut by our stylists.",
      "img": "assets/images/purple-clipart-scissors-pencil-and-color-purple-32.webp",
      "page": DetailPage(),
      "category": "Hair"
    },
    {
      "title": "SPA TREATMENT",
      "subtitle": "Relax and rejuvenate with luxury spa services.",
      "img": "assets/images/towel.webp",
      "page": Spatreat(),
      "category": "Spa"
    },
    {
      "title": "PEDICURE",
      "subtitle": "Pamper your feet with the finest pedicure care.",
      "img": "assets/images/Garnet_Glass-9_400x.webp",
      "page": PedicurePage(),
      "category": "Pedicure"
    },
    {
      "title": "MAKEUP",
      "subtitle": "Professional makeup artists to glam up your day.",
      "img": "assets/images/makeup.webp",
      "page": MakeupPage(),
      "category": "Makeup"
    },
    {
      "title": "MASSAGE",
      "subtitle": "Relax your body and soul with soothing massages.",
      "img": "assets/images/lotion.png",
      "page": MassagePage(),
      "category": "Massage"
    },
  ];

  List<String> categories = ["All", "Hair", "Spa", "Pedicure", "Makeup", "Massage"];
  String selectedCategory = "All";

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1000),
    );
    _fadeIn = CurvedAnimation(parent: _controller, curve: Curves.easeIn);
    _controller.forward();

    // Fetch username safely after build
    WidgetsBinding.instance.addPostFrameCallback((_) => fetchUsername());

    // Set greeting based on time
    var hour = DateTime.now().hour;
    if (hour < 12) {
      greeting = "Good Morning";
    } else if (hour < 17) {
      greeting = "Good Afternoon";
    } else {
      greeting = "Good Evening";
    }
  }

  Future<void> fetchUsername() async {
    try {
      String? name = await Dbmethods123().getUsername();
      if (mounted && name != null) {
        setState(() => username = name);
      }
    } catch (e) {
      print("Error fetching username: $e");
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final bool isTablet = size.width > 600;

    List<Map<String, dynamic>> filteredServices = services.where((service) {
      final matchesCategory = selectedCategory == "All" || service["category"] == selectedCategory;
      final matchesSearch = service["title"].toLowerCase().contains(searchQuery.toLowerCase());
      return matchesCategory && matchesSearch;
    }).toList();

    return Scaffold(
      backgroundColor: Colors.pink.shade700,
      body: SafeArea(
        child: FadeTransition(
          opacity: _fadeIn,
          child: SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            child: Column(
              children: [
                // 🌸 Greeting Section with motivational tip
                Stack(
                  children: [
                    Container(
                      width: double.infinity,
                      height: size.height * 0.32,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [Colors.pink.shade600, Colors.pinkAccent.shade100],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        borderRadius: const BorderRadius.only(
                          bottomLeft: Radius.circular(50),
                          bottomRight: Radius.circular(50),
                        ),
                        boxShadow: const [
                          BoxShadow(color: Colors.black26, blurRadius: 6, offset: Offset(0, 4)),
                        ],
                      ),
                      padding: EdgeInsets.only(
                        left: size.width * 0.05,
                        top: size.height * 0.04,
                        bottom: size.height * 0.02,
                        right: size.width * 0.25,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text("$greeting,", style: Appwidget12.bold(isTablet ? 38 : 26, Colors.white)),
                          Text(username, style: Appwidget12.bold(isTablet ? 32 : 24, Colors.white)),
                          const SizedBox(height: 8),
                          Text(
                            "Ready for your next beauty session?",
                            style: Appwidget12.bold(isTablet ? 20 : 15, Colors.white),
                          ),
                          const SizedBox(height: 10),
                          // 💡 Motivational tip
                          Text(
                            "Tip: Stay hydrated and glowing! ✨",
                            style: TextStyle(
                              color: Colors.white.withOpacity(0.9),
                              fontSize: isTablet ? 16 : 13,
                              fontStyle: FontStyle.italic,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Positioned(
                      bottom: 0,
                      right: 0,
                      child: Image.asset(
                        "assets/images/salon girl.png",
                        width: size.width * 0.25,
                      ),
                    ),
                  ],
                ),

                // 🔹 Search Bar
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: size.width * 0.05, vertical: 12),
                  child: TextField(
                    controller: _searchController,
                    onChanged: (val) => setState(() => searchQuery = val),
                    decoration: InputDecoration(
                      hintText: "Search Services...",
                      prefixIcon: const Icon(Icons.search, color: Colors.pinkAccent),
                      filled: true,
                      fillColor: Colors.white,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(25),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                ),

                // 🔹 Category Tabs
                Container(
                  height: 40,
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: categories.length,
                    itemBuilder: (context, index) {
                      final cat = categories[index];
                      final selected = cat == selectedCategory;
                      return GestureDetector(
                        onTap: () => setState(() => selectedCategory = cat),
                        child: Container(
                          margin: const EdgeInsets.symmetric(horizontal: 6),
                          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
                          decoration: BoxDecoration(
                            color: selected ? Colors.pinkAccent : Colors.white,
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(color: Colors.pink.shade200),
                          ),
                          child: Center(
                            child: Text(
                              cat,
                              style: TextStyle(
                                color: selected ? Colors.white : Colors.black,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),

                const SizedBox(height: 10),

                // 🔹 Services List
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: size.width * 0.05),
                  child: Column(
                    children: filteredServices.map((service) {
                      return _serviceCard(
                        context: context,
                        title: service["title"],
                        subtitle: service["subtitle"],
                        imgPath: service["img"],
                        onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => service["page"])),
                        isTablet: isTablet,
                      );
                    }).toList(),
                  ),
                ),

                const SizedBox(height: 20),

                // 🔹 Special Offers Carousel
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: size.width * 0.05),
                  child: CarouselSlider(
                    options: CarouselOptions(
                      height: isTablet ? 250 : 180,
                      autoPlay: true,
                      enlargeCenterPage: true,
                    ),
                    items: [
                      "assets/images/spa.webp",
                      "assets/images/makeup.jpeg",
                      "assets/images/pedi.jpeg",
                      "assets/images/haircut.jpeg"
                    ].map((img) {
                      return Builder(
                        builder: (context) {
                          return GestureDetector(
                            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const SpecialOffersPage())),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(20),
                              child: Image.asset(
                                img,
                                fit: BoxFit.cover,
                                width: double.infinity,
                                errorBuilder: (context, error, stackTrace) => Container(
                                  color: Colors.grey.shade300,
                                  child: const Icon(Icons.broken_image, size: 50, color: Colors.grey),
                                ),
                              ),
                            ),
                          );
                        },
                      );
                    }).toList(),
                  ),
                ),

                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // Service Card Widget
  Widget _serviceCard({
    required BuildContext context,
    required String title,
    required String subtitle,
    required String imgPath,
    required VoidCallback onTap,
    required bool isTablet,
  }) {
    return Card(
      elevation: 5,
      margin: const EdgeInsets.symmetric(vertical: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: onTap,
        child: Padding(
          padding: EdgeInsets.all(isTablet ? 16 : 10),
          child: Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(15),
                child: Image.asset(
                  imgPath,
                  height: isTablet ? 120 : 80,
                  width: isTablet ? 120 : 80,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) => Container(
                    color: Colors.grey.shade300,
                    height: isTablet ? 120 : 80,
                    width: isTablet ? 120 : 80,
                    child: const Icon(Icons.broken_image, size: 40, color: Colors.grey),
                  ),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: Appwidget12.bold(isTablet ? 22 : 17, Colors.black)),
                    const SizedBox(height: 4),
                    Text(subtitle,
                        style: TextStyle(color: Colors.grey.shade700, fontSize: isTablet ? 16 : 13, height: 1.3)),
                  ],
                ),
              ),
              const Icon(Icons.arrow_forward_ios, color: Colors.pinkAccent, size: 18),
            ],
          ),
        ),
      ),
    );
  }
}
