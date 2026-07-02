import 'package:flutter/material.dart';

class ArticleFullScreen extends StatefulWidget {
  final String image;
  final String title;

  const ArticleFullScreen({
    super.key,
    required this.image,
    required this.title,
  });

  @override
  State<ArticleFullScreen> createState() => _ArticleFullScreenState();
}

class _ArticleFullScreenState extends State<ArticleFullScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: GestureDetector(
          onTap: () => Navigator.pop(context),
          child: const Icon(Icons.arrow_back, color: Colors.black),
        ),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            /// 🔥 Title
            Text(
              widget.title,
              style: const TextStyle(
                  fontSize: 18, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 10),

            const Text(
              "Written by Lorem on January 10, 2024",
              style: TextStyle(color: Colors.grey, fontSize: 12),
            ),

            const SizedBox(height: 15),

            /// 🔥 Image
            Container(
              height: 180,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(15),
                image: const DecorationImage(
                  image: AssetImage("assets/hanta.png"),
                  fit: BoxFit.cover,
                ),
              ),
            ),

            const SizedBox(height: 15),

            /// 🔥 Updated Content (FULL TEXT)
            const Text(
              "Introduction:\n"
                  "Hanta virus disease, transmitted primarily through contact with rodent urine, droppings, or saliva, poses a significant health threat to humans worldwide. This article aims to provide an overview of Hanta virus disease, its potential risks, common symptoms, and essential prevention measures.\n\n"

                  "What is Hanta Virus Disease?\n"
                  "Hanta virus disease is a rare but potentially deadly viral infection caused by several strains of hantaviruses. These viruses are typically carried by rodents, such as mice, rats, and voles, and can be transmitted to humans through inhalation of airborne particles contaminated with rodent excreta.\n\n"

                  "Understanding the Risks:\n"
                  "Individuals who live or work in areas with high rodent populations, such as rural or semi-rural environments, are at an increased risk of contracting Hanta virus disease. Activities that involve disturbing rodent habitats, such as cleaning barns, sheds, or attics, can also elevate the risk of exposure.\n\n"

                  "Common Symptoms:\n"
                  "The symptoms of Hanta virus disease can vary widely but often include flu-like symptoms such as fever, muscle aches, headaches, and fatigue. As the disease progresses, individuals may experience respiratory symptoms such as coughing and shortness of breath, which can rapidly escalate to severe respiratory distress and potentially fatal complications.",
              style: TextStyle(fontSize: 14, height: 1.5),
            ),

            const SizedBox(height: 20),

            /// 🔥 Tags
            Wrap(
              spacing: 10,
              children: [
                tag("Content-healthy"),
                tag("Healthcare"),
                tag("Environment"),
              ],
            )
          ],
        ),
      ),
    );
  }

  Widget tag(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.blue),
      ),
      child: Text(text, style: const TextStyle(color: Colors.blue)),
    );
  }
}