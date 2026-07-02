import 'package:flutter/material.dart';
import 'package:med_care/Articles/articletips_screen.dart';
import 'package:med_care/utils/app_colors.dart';

class ArticalList extends StatefulWidget {
  const ArticalList({super.key});

  @override
  State<ArticalList> createState() => _ArticalListState();
}

class _ArticalListState extends State<ArticalList> {

  /// 🔥 Article Data List
  final List<Map<String, String>> articles = [
    {
      "image": "assets/latest-1.png",
      "category": "Adults",
      "title": "Getting to know Hanta Virus Disease from Rodents",
    },
    {
      "image": "assets/latest-2.png",
      "category": "Infants",
      "title": "How to take care of newborn baby health",
    },
    {
      "image": "assets/latest-3.png",
      "category": "Lifestyle",
      "title": "10 Daily habits for a healthy life",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              /// 🔍 Search Bar (Typing enabled)
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                height: 45,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: const [
                    Icon(Icons.search, color: Colors.grey),
                    SizedBox(width: 10),
                    Expanded(
                      child: TextField(
                        decoration: InputDecoration(
                          hintText: "Search article",
                          hintStyle: TextStyle(color: Colors.grey),
                          border: InputBorder.none,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              /// 🔥 Hot Article
              const Text(
                "Hot Article",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 10),

              Container(
                height: 160,
                width: double.infinity,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(15),
                  image: const DecorationImage(
                    image: AssetImage("assets/food.png"),
                    fit: BoxFit.cover,
                  ),
                ),
                child: Stack(
                  children: [
                    Positioned(
                      bottom: 15,
                      left: 15,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [

                          const Text(
                            "5 Tips for Boosting Your Immune System",
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          const SizedBox(height: 5),

                          /// 🔥 Button
                          ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColors.primary,
                            ),
                            onPressed: () {
                              Navigator.push(context, MaterialPageRoute(builder: (context) =>ArticleTipsScreen()));
                            },
                            child: const Text(
                              "Read Article",
                              style: TextStyle(color: Colors.white),
                            ),
                          )
                        ],
                      ),
                    )
                  ],
                ),
              ),

              const SizedBox(height: 20),

              /// 🔥 Hot Topic
              const Text(
                "Hot Topic",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 10),

              Row(
                children: [
                  topicCard("Mental Health", "assets/hot-1.png"),
                  const SizedBox(width: 10),
                  topicCard("Lifestyle", "assets/lifestyle.png"),
                ],
              ),

              const SizedBox(height: 20),

              /// 🔥 Latest Article
              const Text(
                "Latest Article",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 10),

              /// 🔥 Chips Row
              Row(
                children: [
                  chip("All Article"),
                  chip("Adults"),
                  chip("Infants"),
                ],
              ),

              const SizedBox(height: 10),

              /// 🔥 Articles List
              Column(
                children: articles.map((e) {
                  return articleItem(
                    e["image"]!,
                    e["category"]!,
                    e["title"]!,
                  );
                }).toList(),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// 🔹 Topic Card
  Widget topicCard(String title, String imagePath) {
    return Expanded(
      child: Container(
        height: 80,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          image: DecorationImage(
            image: AssetImage(imagePath),
            fit: BoxFit.cover,
          ),
        ),
        alignment: Alignment.center,
        child: Text(
          title,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }

  /// 🔹 Chip (Only All Article Blue)
  Widget chip(String text) {
    bool isAll = text == "All Article";

    return Container(
      margin: const EdgeInsets.only(right: 10),
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
      decoration: BoxDecoration(
        color: isAll ? AppColors.primary : Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.primary),
      ),
      child: Text(
        text,
        style: TextStyle(
          color: isAll ? Colors.white : AppColors.primary,
        ),
      ),
    );
  }

  /// 🔹 Article Item
  Widget articleItem(String image, String category, String title) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          Container(
            height: 60,
            width: 60,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              image: DecorationImage(
                image: AssetImage(image),
                fit: BoxFit.cover,
              ),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  category,
                  style: const TextStyle(color: Colors.grey, fontSize: 12),
                ),
                Text(
                  title,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}