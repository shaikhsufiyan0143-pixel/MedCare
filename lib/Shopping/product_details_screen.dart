import 'package:flutter/material.dart';
import 'package:med_care/utils/app_colors.dart';

class ProductDetailsScreen extends StatefulWidget {
  const ProductDetailsScreen({super.key});

  @override
  State<ProductDetailsScreen> createState() =>
      _ProductDetailsScreenState();
}

class _ProductDetailsScreenState extends State<ProductDetailsScreen>
    with SingleTickerProviderStateMixin {

  late TabController _tabController;

  @override
  void initState() {
    _tabController = TabController(length: 3, vsync: this);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      /// 🔹 APP BAR
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: const Icon(Icons.arrow_back, color: Colors.black),
        title: const Text(
          "Bufect Strip of 4 Tablets - Heat\nand Pain Relief Medicine",
          style: TextStyle(
              color: Colors.black,
              fontSize: 15,
              fontWeight: FontWeight.bold),
        ),
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 10),
            child: Icon(Icons.share, color: Colors.black),
          )
        ],
      ),

      /// 🔹 BODY
      body: Column(
        children: [

          /// 🔸 TAB BAR
          TabBar(
            controller: _tabController,
            labelColor: Colors.blue,
            unselectedLabelColor: Colors.grey,
            indicatorColor: Colors.blue,
            tabs: const [
              Tab(text: "Description"),
              Tab(text: "Details"),
              Tab(text: "Reviews"),
            ],
          ),

          /// 🔸 TAB VIEW
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [

                /// =====================
                /// 📄 DESCRIPTION TAB
                /// =====================
                SingleChildScrollView(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [

                      sectionTitle("Product Description"),
                      sectionText(
                          "Bufect is a reliable and effective medication presented in a convenient strip containing four tablets. Each tablet is meticulously formulated to provide targeted relief from various ailments. With its user-friendly packaging and easy-to-carry design, Bufect ensures quick access to relief whenever and wherever needed. Trust Bufect for fast-acting and dependable relief from discomfort."),

                      const SizedBox(height: 15),

                      sectionTitle("Benefits"),
                      bullet(
                          "Provides fast and effective relief from pain and discomfort"),
                      bullet(
                          "Suitable for headaches, muscle aches, fever, and menstrual cramps"),
                      bullet(
                          "Each tablet is individually sealed for freshness and potency"),
                    ],
                  ),
                ),

                /// =====================
                /// 📦 DETAILS TAB
                /// =====================
                SingleChildScrollView(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [

                      sectionTitle("Composition"),
                      bullet("Acetaminophen (500 mg)"),
                      bullet("Ibuprofen (200 mg)"),
                      bullet("Caffeine (50 mg)"),

                      const SizedBox(height: 15),

                      sectionTitle("Dosage"),
                      bullet(
                          "Adults: Take 1 tablet every 4 to 6 hours (Max 4/day)"),
                      bullet("Children (6-12): Half tablet every 4 to 6 hours"),
                      bullet("Children under 6: Consult doctor"),

                      const SizedBox(height: 15),

                      sectionTitle("Storage Instructions"),
                      sectionText(
                          "Store in a cool, dry place away from direct sunlight. Avoid excessive heat or moisture."),

                      const SizedBox(height: 15),

                      sectionTitle("Special Precautions"),
                      bullet("Do not exceed recommended dosage"),
                      bullet("Consult doctor if pregnant or breastfeeding"),
                      bullet("Discontinue use if adverse reactions occur"),
                    ],
                  ),
                ),

                /// =====================
                /// ⭐ REVIEWS TAB (UPDATED)
                /// =====================
                SingleChildScrollView(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [

                      sectionTitle("Review"),

                      const SizedBox(height: 10),

                      /// 🔥 Horizontal Reviews
                      SizedBox(
                        height: 160,
                        child: ListView(
                          scrollDirection: Axis.horizontal,
                          children: [
                            reviewCard(
                              "Emily Johnson",
                              "My consultation with Dr. Luca Rossi was excellent.",
                              "assets/review1.jpg",
                            ),
                            reviewCard(
                              "Daniel",
                              "Very professional and helpful doctor.",
                              "assets/review2.jpg",
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 20),

                      sectionTitle("Related products"),

                      const SizedBox(height: 10),

                      /// 🔥 Horizontal Products
                      SizedBox(
                        height: 250,
                        child: ListView(
                          scrollDirection: Axis.horizontal,
                          children: [
                            productCard(
                              image: "assets/promag.png",
                              title: "Promag 10 Tablets",
                              subtitle: "Per Strip",
                              price: "\$2.00",
                            ),
                            productCard(
                              image: "assets/strip.png",
                              title: "STRIP NEURODEX 10 TABLET",
                              subtitle: "Per Strip",
                              price: "\$2.00",
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),

      /// 🔹 BOTTOM BUTTON
      bottomNavigationBar: Container(
        padding: const EdgeInsets.all(12),
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.primary,
            padding: const EdgeInsets.symmetric(vertical: 15),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(30),
            ),
          ),
          onPressed: () {},
          child: const Text(
            "Add to Cart",
            style: TextStyle(color: Colors.white),
          ),
        ),
      ),
    );
  }

  /// 🔹 COMMON WIDGETS

  Widget sectionTitle(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Text(
        text,
        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
      ),
    );
  }

  Widget sectionText(String text) {
    return Text(
      text,
      style: TextStyle(color: Colors.grey[700]),
    );
  }

  Widget bullet(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 5),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("• "),
          Expanded(child: Text(text)),
        ],
      ),
    );
  }

  /// 🔥 REVIEW CARD
  Widget reviewCard(String name, String review, String image) {
    return Container(
      width: 240,
      margin: const EdgeInsets.all(10),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: const [
          BoxShadow(color: Colors.black12, blurRadius: 5)
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          Row(
            children: [
              CircleAvatar(
                radius: 20,
                backgroundImage: AssetImage(image),
              ),
              const SizedBox(width: 10),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text("1 day ago",
                      style: TextStyle(fontSize: 12, color: Colors.grey)),
                ],
              )
            ],
          ),

          const SizedBox(height: 10),

          Row(
            children: List.generate(
              5,
                  (index) =>
              const Icon(Icons.star,
                  size: 14, color: Colors.orange),
            ),
          ),

          const SizedBox(height: 8),

          Text(review),
        ],
      ),
    );
  }

  /// 🔥 PRODUCT CARD

  Widget productCard({
    required String image,
    required String title,
    required String subtitle,
    required String price,
  }) {
    return Container(
      width: 170,
      margin: const EdgeInsets.only(right: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.shade200,
            blurRadius: 8,
            spreadRadius: 2,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          /// 🔹 IMAGE
          Center(
            child: Image.asset(
              image,
              height: 100,
              fit: BoxFit.contain,
            ),
          ),

          const SizedBox(height: 20),

          /// 🔹 TITLE
          Text(
            title,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 13,
            ),
          ),

          const SizedBox(height: 2),

          /// 🔹 SUBTITLE
          Text(
            subtitle,
            style: const TextStyle(
              fontSize: 11,
              color: Colors.grey,
            ),
          ),

          const SizedBox(height: 8),

          /// 🔹 PRICE + BUTTON
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [

              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Start from",
                    style: TextStyle(fontSize: 10, color: Colors.grey),
                  ),
                  Text(
                    price,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      color: AppColors.primary,
                    ),
                  ),
                ],
              ),

              /// 🔵 ADD BUTTON
              Container(
                height: 40,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: AppColors.primary),
                ),
                child: TextButton(
                  onPressed: () {},
                  child: const Text(
                    "Add",
                    style: TextStyle(fontSize: 12),
                  ),
                ),
              )
            ],
          )
        ],
      ),
    );
  }
}