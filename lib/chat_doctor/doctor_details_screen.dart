import 'package:flutter/material.dart';
import 'package:med_care/history_screen/chat_screen.dart';
import 'confirmation_screen.dart';

class DoctorDetailsScreen extends StatefulWidget {
  final Map<String, String> doctor;

  const DoctorDetailsScreen({super.key, required this.doctor});

  @override
  State<DoctorDetailsScreen> createState() => _DoctorDetailsScreenState();
}

class _DoctorDetailsScreenState extends State<DoctorDetailsScreen> {

  int? selectedTime;
  int? selectedDate;

  List<String> times = [
    "9.00 AM",
    "10.00 AM",
    "1.00 PM",
    "2.00 PM",
    "3.00 PM",
    "4.00 PM"
  ];

  List<String> days = ["Wed\n22", "Thu\n23", "Fri\n24", "Sat\n25", "Sun\n26"];

  @override
  Widget build(BuildContext context) {

    final doctor = widget.doctor;

    return Scaffold(
      backgroundColor: const Color(0xffF5F6FA),

      appBar: AppBar(
        backgroundColor: const Color(0xffEDE7F6),
        elevation: 0,
        centerTitle: true,
        title: const Text("Doctor Details",
            style: TextStyle(color: Colors.black)),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
      ),

      body: SingleChildScrollView(
        child: Column(
          children: [

            // 🔵 HEADER
            Container(
              width: double.infinity,
              padding: const EdgeInsets.only(bottom: 20),
              decoration: const BoxDecoration(
                color: Color(0xffEDE7F6),
                borderRadius:
                BorderRadius.vertical(bottom: Radius.circular(30)),
              ),
              child: Column(
                children: [

                  const SizedBox(height: 10),

                  CircleAvatar(
                    radius: 45,
                    backgroundImage: AssetImage(doctor["image"]!),
                  ),

                  const SizedBox(height: 10),

                  Text(
                    doctor["name"]!,
                    style: const TextStyle(
                        fontSize: 18, fontWeight: FontWeight.bold),
                  ),

                  Text(
                    "${doctor["specialist"]} • ${doctor["experience"]}",
                    style: const TextStyle(color: Colors.grey),
                  ),

                  const SizedBox(height: 5),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      ...List.generate(
                          5,
                              (index) => const Icon(Icons.star,
                              color: Colors.orange, size: 16)),
                      const SizedBox(width: 5),
                      const Text("4.5 | 12 Reviews",
                          style: TextStyle(fontSize: 12))
                    ],
                  )
                ],
              ),
            ),

            const SizedBox(height: 15),

            // 📚 INFO CARDS
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15),
              child: Row(
                children: [
                  Expanded(child: infoCard("Education", "University of Milan")),
                  const SizedBox(width: 10),
                  Expanded(child: infoCard("License", "1276126552881")),
                ],
              ),
            ),

            const SizedBox(height: 15),

            // ⏰ WORKING HOURS
            sectionTitle("Working Hours"),

            Padding(
              padding: const EdgeInsets.all(10),
              child: Wrap(
                spacing: 10,      // left-right gap
                runSpacing: 10,   // upar-niche gap
                children: List.generate(times.length, (index) {

                  bool isSelected = selectedTime == index;

                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        selectedTime = index;
                      });
                    },

                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 15, vertical: 10),

                      decoration: BoxDecoration(
                        color: isSelected ? Colors.blue : Colors.grey[200],
                        borderRadius: BorderRadius.circular(10),
                      ),

                      child: Text(
                        times[index],
                        style: TextStyle(
                          color: isSelected ? Colors.white : Colors.black,
                        ),
                      ),
                    ),
                  );
                }),
              ),
            ),

            // 📅 SCHEDULE
            sectionTitle("Schedule"),

            SizedBox(
              height: 80,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: days.length,
                itemBuilder: (context, index) {
                  return GestureDetector(
                    onTap: () => setState(() => selectedDate = index),
                    child: Container(
                      width: 70,
                      margin: const EdgeInsets.only(left: 12),
                      decoration: BoxDecoration(
                        color: selectedDate == index
                            ? Colors.blue
                            : Colors.white,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Center(
                        child: Text(
                          days[index],
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: selectedDate == index
                                ? Colors.white
                                : Colors.black,
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 10),

            // ⭐ REVIEW
            sectionTitle("Review"),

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

            const SizedBox(height: 90),
          ],
        ),
      ),

      // 🔘 BUTTONS
      bottomNavigationBar: Container(
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [

            Expanded(
              child: OutlinedButton.icon(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => ChatScreen(),
                    ),
                  );
                },
                icon: const Icon(Icons.chat),
                label: const Text("Chat"),
              ),
            ),

            const SizedBox(width: 10),

            Expanded(
              child: ElevatedButton(
                onPressed: () {

                  if (selectedDate == null || selectedTime == null) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                          content: Text("Please select date & time")),
                    );
                    return;
                  }

                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => ConfirmationScreen(
                        date: days[selectedDate!],
                        time: times[selectedTime!],
                      ),
                    ),
                  );
                },
                child: const Text("Make Appointment"),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // 🔹 INFO CARD
  Widget infoCard(String title, String value) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(color: Colors.grey)),
          const SizedBox(height: 5),
          Text(value,
              style: const TextStyle(fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }

  // 🔹 SECTION TITLE
  Widget sectionTitle(String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 6),
      child: Align(
        alignment: Alignment.centerLeft,
        child: Text(text,
            style:
            const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
      ),
    );
  }

  // 🔥 REVIEW CARD WITH IMAGE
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
                onBackgroundImageError: (_, __) {},
              ),
              const SizedBox(width: 10),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(name,
                      style: const TextStyle(fontWeight: FontWeight.bold)),
                  const Text("1 day ago",
                      style: TextStyle(fontSize: 12, color: Colors.grey)),
                ],
              )
            ],
          ),

          const SizedBox(height: 10),

          Row(
            children: List.generate(
              5,
                  (index) => const Icon(Icons.star,
                  size: 14, color: Colors.orange),
            ),
          ),

          const SizedBox(height: 8),

          Text(review, maxLines: 3, overflow: TextOverflow.ellipsis),
        ],
      ),
    );
  }
}