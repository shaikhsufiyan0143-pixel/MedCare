import 'package:flutter/material.dart';
import 'doctor_details_screen.dart';

class ChatDoctorScreen extends StatefulWidget {
  const ChatDoctorScreen({super.key});

  @override
  State<ChatDoctorScreen> createState() => _ChatDoctorScreenState();
}

class _ChatDoctorScreenState extends State<ChatDoctorScreen> {

  final TextEditingController searchController = TextEditingController();

  final List<Map<String, String>> doctors = [
    {
      "name": "Dr. Luca Rossi",
      "specialist": "Cardiology Specialist",
      "experience": "3 Years",
      "image": "assets/doc1.png"
    },
    {
      "name": "Dr. Marco Ferrari",
      "specialist": "Orthopedics Specialist",
      "experience": "3 Years",
      "image": "assets/doc2.png"
    },
    {
      "name": "Dr. Sofia Müller",
      "specialist": "Dermatology Specialist",
      "experience": "6 Years",
      "image": "assets/doc3.png"
    },

  ];

  List<Map<String, String>> filteredDoctors = [];

  @override
  void initState() {
    super.initState();
    filteredDoctors = doctors;
  }

  void searchDoctor(String query) {
    final results = doctors.where((doctor) {
      return doctor["name"]!
          .toLowerCase()
          .contains(query.toLowerCase());
    }).toList();

    setState(() {
      filteredDoctors = results;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],

      appBar: AppBar(
        title: const Text("Chat Doctor"),
        centerTitle: true,
      ),

      body: Column(
        children: [

          // 🔍 Search
          Padding(
            padding: const EdgeInsets.all(12),
            child: TextField(
              controller: searchController,
              onChanged: searchDoctor,
              decoration: InputDecoration(
                hintText: "Find a doctor",
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),

          // 📋 List
          Expanded(
            child: ListView.builder(
              itemCount: filteredDoctors.length,
              itemBuilder: (context, index) {

                final doctor = filteredDoctors[index];

                return InkWell(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                            DoctorDetailsScreen(doctor: doctor),
                      ),
                    );
                  },

                  child: Container(
                    margin: const EdgeInsets.all(10),
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                    ),

                    child: Row(
                      children: [

                        CircleAvatar(
                          radius: 28,
                          backgroundImage:
                          AssetImage(doctor["image"]!),
                        ),

                        const SizedBox(width: 10),

                        Expanded(
                          child: Column(
                            crossAxisAlignment:
                            CrossAxisAlignment.start,
                            children: [

                              Text(
                                doctor["name"]!,
                                style: const TextStyle(
                                    fontWeight: FontWeight.bold),
                              ),

                              Text(doctor["specialist"]!,
                                  style: const TextStyle(color: Colors.grey)),

                              Text(doctor["experience"]!,
                                  style: const TextStyle(color: Colors.grey)),
                            ],
                          ),
                        ),

                        const Icon(Icons.arrow_forward_ios, size: 16)
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}