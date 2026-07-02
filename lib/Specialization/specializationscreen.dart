import 'package:flutter/material.dart';
import 'package:med_care/utils/app_colors.dart';

class SpecializationScreen extends StatefulWidget {
  const SpecializationScreen({super.key});

  @override
  State<SpecializationScreen> createState() => _SpecializationScreenState();
}

class _SpecializationScreenState extends State<SpecializationScreen> {

  /// ✅ DATA LIST (correct place)
  final List<Map<String, dynamic>> specializations = [
    {"icon": Icons.border_all_rounded, "title": "All"},
    {"icon": Icons.person_rounded, "title": "Pediatrics"},
    {"icon": Icons.medical_services, "title": "Dentistry"},
    {"icon": Icons.person, "title": "Physician"},
    {"icon": Icons.visibility, "title": "Optometrist"},
    {"icon": Icons.psychology, "title": "Neurology"},
    {"icon": Icons.hearing, "title": "Otolaryngology"},
    {"icon": Icons.air, "title": "Pulmonologist"},
    {"icon": Icons.self_improvement, "title": "Psychiatrist"},
    {"icon": Icons.water_drop, "title": "Nephrology"},
    {"icon": Icons.favorite, "title": "Cardiology"},
    {"icon": Icons.fastfood, "title": "Gastroenterology"},
    {"icon": Icons.wc, "title": "Urology"},
    {"icon": Icons.accessibility_new, "title": "Orthopedic"},
    {"icon": Icons.bolt, "title": "Endocrine"},
    {"icon": Icons.face, "title": "Dermatologist"},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],

      appBar: AppBar(
        title: const Text(
          'Specialization',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: const Icon(Icons.arrow_back),
        ),
      ),


      body: Padding(
        padding: const EdgeInsets.all(12),

        child: GridView.builder(
          itemCount: specializations.length,

          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 4,
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
            childAspectRatio: 0.8,
          ),

          itemBuilder: (context, index) {
            final item = specializations[index];

            return Column(
              children: [


                Container(
                  height: 60,
                  width: 60,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.blue.shade100),
                  ),
                  child: Center(
                    child: Icon(
                        item["icon"],
                        size: 30,
                        color: AppColors.primary
                    ),
                  ),
                ),

                const SizedBox(height: 6),


                Text(
                  item["title"],
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 10),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}