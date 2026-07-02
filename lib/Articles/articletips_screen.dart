import 'package:flutter/material.dart';

import 'articlefull_screen.dart';

class ArticleTipsScreen extends StatefulWidget {
  const ArticleTipsScreen({super.key});

  @override
  State<ArticleTipsScreen> createState() => _ArticleTipsScreenState();
}

class _ArticleTipsScreenState extends State<ArticleTipsScreen> {

  TextEditingController searchController = TextEditingController();

  /// 🔥 Repeat list (same data multiple times)
  List<Map<String, String>> allArticles = List.generate(10, (index) {
    return {
      "image": index % 3 == 0
          ? "assets/latest-1.png"
          : index % 3 == 1
          ? "assets/latest-2.png"
          : "assets/latest-3.png",
      "title": "Getting to know Hanta Virus Disease from Rodents",
      "category": "Adults",
    };
  });

  List<Map<String, String>> filteredArticles = [];

  @override
  void initState() {
    super.initState();
    filteredArticles = allArticles;
  }

  /// 🔍 Search function
  void searchArticles(String value) {
    setState(() {
      filteredArticles = allArticles
          .where((e) =>
          e["title"]!.toLowerCase().contains(value.toLowerCase()))
          .toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      /// 🔙 AppBar (BACK WORKING)
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),

        child: Column(
          children: [

            /// 🔍 SEARCH BAR (WORKING)
            Container(
              height: 45,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              decoration: BoxDecoration(
                color: Colors.grey[200],
                borderRadius: BorderRadius.circular(10),
              ),
              child: Row(
                children: [
                  const Icon(Icons.search, color: Colors.grey),
                  const SizedBox(width: 10),
                  Expanded(
                    child: TextField(
                      controller: searchController,
                      onChanged: searchArticles,
                      decoration: const InputDecoration(
                        hintText: "Tips",
                        border: InputBorder.none,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            /// 🔥 LIST (REPEATING)
            Expanded(
              child: ListView.builder(
                itemCount: filteredArticles.length,
                itemBuilder: (context, index) {

                  final item = filteredArticles[index];

                  return GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => ArticleFullScreen(
                            image: item["image"]!,
                            title: item["title"]!,
                          ),
                        ),
                      );
                    },

                    child: Container(
                      margin: const EdgeInsets.only(bottom: 15),

                      child: Row(
                        children: [

                          /// IMAGE
                          Container(
                            height: 60,
                            width: 60,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10),
                              image: DecorationImage(
                                image: AssetImage(item["image"]!),
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),

                          const SizedBox(width: 10),

                          /// TEXT
                          Expanded(
                            child: Column(
                              crossAxisAlignment:
                              CrossAxisAlignment.start,
                              children: [

                                Text(
                                  item["category"]!,
                                  style: const TextStyle(
                                    color: Colors.grey,
                                    fontSize: 12,
                                  ),
                                ),

                                const SizedBox(height: 5),

                                Text(
                                  item["title"]!,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          )
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}