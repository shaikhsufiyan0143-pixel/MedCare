import 'package:flutter/material.dart';
import 'package:med_care/chat_doctor/chat_doctor_screen.dart';
import 'package:med_care/hospital/list_hospital.dart';
import '../Articles/artical_list.dart';
import '../Specialization/specializationscreen.dart';

class ServiceScreen extends StatefulWidget {
  const ServiceScreen({super.key});

  @override
  State<ServiceScreen> createState() => _ServiceScreenState();
}

class _ServiceScreenState extends State<ServiceScreen> {

  final List<Map<String, String>> services = [
    {"image": "assets/chat.png", "title": "Chat Doctor"},
    {"image": "assets/hospital.png", "title": "Hospitals"},
    {"image": "assets/emergency.png", "title": "Emergency"},
    {"image": "assets/article.png", "title": "Article"},
    {"image": "assets/Reminder.png", "title": "Reminder"},
    {"image": "assets/special.png", "title": "Specialization"},
  ];

  /// ✅ CLICK FUNCTION
  void onServiceClick(String title) {

    switch (title) {

      case "Chat Doctor":
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => const ChatDoctorScreen(),
          ),
        );
        break;

      case "Hospitals":
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => const HospitalListScreen(),
          ),
        );
        break;

      case "Specialization":
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => const SpecializationScreen(),
          ),
        );
        break;

      case "Article":
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => const ArticalList(),
          ),
        );
        break;

      default:
        showMessage("$title clicked");
    }
  }

  /// ✅ SNACKBAR
  void showMessage(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(msg)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],

      appBar: AppBar(
        title: const Text(
          "Services",
          style: TextStyle(color: Colors.white),
        ),
        centerTitle: true,
        backgroundColor: Colors.deepPurple,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.all(10),

        child: GridView.builder(
          itemCount: services.length,

          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 0.9,
          ),

          itemBuilder: (context, index) {

            final service = services[index];

            return InkWell(
              borderRadius: BorderRadius.circular(15),

              onTap: () {
                onServiceClick(service["title"] ?? "");
              },

              child: Container(
                padding: const EdgeInsets.all(8),

                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(15),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.shade300,
                      blurRadius: 6,
                      offset: const Offset(2, 3),
                    )
                  ],
                ),

                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [

                    /// 🔥 Image Safe Load
                    Image.asset(
                      service["image"] ?? "",
                      height: 30,
                      width: 30,
                      errorBuilder: (context, error, stackTrace) {
                        return const Icon(Icons.image_not_supported);
                      },
                    ),

                    const SizedBox(height: 8),

                    Text(
                      service["title"] ?? "",
                      textAlign: TextAlign.center,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w500,
                      ),
                    )
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}