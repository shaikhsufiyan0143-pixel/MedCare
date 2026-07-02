import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'addmedicine_screen.dart';

void main() {
  runApp(const MyApp());
}

/// 🔹 MAIN APP
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: MedicationReminderScreen(),
    );
  }
}

/// 🔹 MAIN SCREEN (STATEFUL)
class MedicationReminderScreen extends StatefulWidget {
  const MedicationReminderScreen({super.key});

  @override
  State<MedicationReminderScreen> createState() =>
      _MedicationReminderScreenState();
}

class _MedicationReminderScreenState
    extends State<MedicationReminderScreen> {
  final Color primaryColor = const Color(0xFF2F4B8B);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        leading: const Icon(Icons.arrow_back, color: Colors.black),
        title: const Text(
          "Medication Reminder",
          style: TextStyle(color: Colors.black),
        ),
        centerTitle: true,
      ),

      /// 🔹 BODY
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            /// 🔹 FIRST SECTION
            sectionHeader("Reminder to Take Medicine", "Lihat Semua"),

            const SizedBox(height: 10),

            reminderCard(
              title: "Manage your medication",
              subtitle:
              "Add the medicine you are taking and create a reminder to take the medicine",
            ),

            const SizedBox(height: 20),

            /// 🔹 SECOND SECTION
            sectionHeader("History of Taking Medication", ""),

            const SizedBox(height: 10),

            reminderCard(
              title: "View all your medication history",
              subtitle:
              "Add the medicine you are taking and create a reminder to take the medicine",
            ),

            const Spacer(),

            /// 🔹 BUTTON
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: primaryColor,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(25),
                  ),
                ),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const AddMedicineScreen(),
                    ),
                  );
                },
                child: const Text(
                  "Add Medicine",
                  style: TextStyle(fontSize: 16,color: Colors.white),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }

  /// 🔹 SECTION HEADER
  Widget sectionHeader(String title, String action) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title,
            style: const TextStyle(
                fontSize: 14, fontWeight: FontWeight.w500)),
        if (action.isNotEmpty)
          Text(action,
              style: const TextStyle(
                  fontSize: 12, color: Colors.blue)),
      ],
    );
  }

  /// 🔹 CARD WITH DASHED BORDER
  Widget reminderCard({
    required String title,
    required String subtitle,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(
          color: Colors.grey.shade300,
          style: BorderStyle.solid,
        ),
        borderRadius: BorderRadius.circular(12),
      ),

      child: Column(
        children: [
          /// 🔹 IMAGE
          Image.asset(
            "assets/medication.png",
            height: 80,
          ),

          const SizedBox(height: 10),

          /// 🔹 TITLE
          Text(
            title,
            style: const TextStyle(
                fontWeight: FontWeight.bold, fontSize: 14),
            textAlign: TextAlign.center,
          ),

          const SizedBox(height: 6),

          /// 🔹 SUBTITLE
          Text(
            subtitle,
            style: const TextStyle(
                fontSize: 12, color: Colors.grey),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}