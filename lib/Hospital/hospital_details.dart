import 'package:flutter/material.dart';

import 'hospital_map_screen.dart';

class HospitalDetailsScreen extends StatefulWidget {
  const HospitalDetailsScreen({super.key});

  @override
  State<HospitalDetailsScreen> createState() =>
      _HospitalDetailsScreenState();
}

class _HospitalDetailsScreenState extends State<HospitalDetailsScreen> {

  /// ✅ GLOBAL PRIMARY COLOR
  static const Color primary = Color(0xFF26408B);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3F4F6),

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(30),
            ),

            child: Stack(
              children: [

                /// 🔥 SCROLL AREA
                CustomScrollView(
                  slivers: [

                    /// 🔹 IMAGE
                    SliverToBoxAdapter(
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(25),
                        child: Image.asset(
                          "assets/hospital-1.png",
                          height: 190,
                          width: double.infinity,
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),

                    /// 🔹 DETAILS
                    SliverToBoxAdapter(
                      child: Padding(
                        padding: const EdgeInsets.all(14),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              "Ospedale San Raffaele",
                              style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.w700),
                            ),
                            const SizedBox(height: 4),
                            const Text(
                              "Via Olgettina, 60, 20132 Milano MI, Italy",
                              style: TextStyle(color: Colors.grey, fontSize: 12),
                            ),
                            const SizedBox(height: 6),
                            Row(
                              children: const [
                                Icon(Icons.phone, size: 14, color: primary),
                                SizedBox(width: 6),
                                Text(
                                  "+1 023 261 5827 1726",
                                  style: TextStyle(color: primary, fontSize: 12),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),

                    /// 🔹 SPECIALTIES
                    const SliverToBoxAdapter(
                      child: Padding(
                        padding: EdgeInsets.symmetric(horizontal: 14),
                        child: Text("Specialties",
                            style: TextStyle(
                                fontWeight: FontWeight.w600,
                                color: primary)),
                      ),
                    ),

                    SliverToBoxAdapter(
                      child: Padding(
                        padding: const EdgeInsets.all(10),
                        child: GridView.count(
                          crossAxisCount: 4,
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          children: [
                            _specialItem(Icons.person, "General"),
                            _specialItem(Icons.medical_services, "Dentistry"),
                            _specialItem(Icons.female, "Gynecology"),
                            _specialItem(Icons.spa, "Dermatology"),
                            _specialItem(Icons.psychology, "Neurology"),
                            _specialItem(Icons.favorite, "Cardiology"),
                            _specialItem(Icons.remove_red_eye, "Eye"),
                          ],
                        ),
                      ),
                    ),

                    /// 🔹 ROOMS TITLE
                    const SliverToBoxAdapter(
                      child: Padding(
                        padding: EdgeInsets.symmetric(horizontal: 14),
                        child: Text("Type Rooms",
                            style: TextStyle(
                                fontWeight: FontWeight.w600,
                                color: primary)),
                      ),
                    ),

                    /// 🔹 ROOMS LIST
                    SliverList(
                      delegate: SliverChildListDelegate([
                        _roomCard("General Ward", "4 persons", "120", "10", "\$100-\$150"),
                        _roomCard("Semi-Private Rooms", "2 persons", "80", "30", "\$170-\$210"),
                        _roomCard("Private Rooms", "1 person", "40", "20", "\$300-\$350"),
                        _roomCard("Deluxe Suites", "", "12", "6", "\$600-\$1,000"),
                        const SizedBox(height: 80),
                      ]),
                    ),
                  ],
                ),

                /// 🔥 FIXED BUTTONS
                Positioned(
                  bottom: 10,
                  left: 10,
                  right: 10,
                  child: Row(
                    children: [
                      Expanded(
                        child: GestureDetector(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const HospitalMapScreen(),
                              ),
                            );
                          },
                          child: Container(
                            height: 50,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(25),
                              border: Border.all(color: primary),
                              color: Colors.white,
                            ),
                            child: const Center(
                              child: Text(
                                "Maps",
                                style: TextStyle(color: primary),
                              ),
                            ),
                          ),
                        )
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Container(
                          height: 50,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(25),
                            color: primary,
                          ),
                          child: const Center(
                            child: Text("Contact Now",
                                style: TextStyle(color: Colors.white)),
                          ),
                        ),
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

  /// 🔹 SPECIAL ITEM
  Widget _specialItem(IconData icon, String title) {
    return Column(
      children: [
        Container(
          height: 45,
          width: 45,
          decoration: BoxDecoration(
            color: primary.withOpacity(0.1),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(icon, color: primary),
        ),
        const SizedBox(height: 5),
        Text(title,
            style: const TextStyle(fontSize: 11, color: primary)),
      ],
    );
  }

  /// 🔹 ROOM CARD
  Widget _roomCard(String title, String subtitle, String beds,
      String available, String price) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: primary.withOpacity(0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title,
              style: const TextStyle(
                  fontWeight: FontWeight.w600, color: primary)),
          if (subtitle.isNotEmpty)
            Text("($subtitle)",
                style: const TextStyle(fontSize: 11)),
          const SizedBox(height: 5),
          Text("Total beds : $beds"),
          Text("Remaining Availability : $available beds"),
          Text("Price per night : $price"),
        ],
      ),
    );
  }
}