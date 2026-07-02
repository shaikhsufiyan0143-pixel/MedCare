import 'package:flutter/material.dart';
import 'appoinment_success_screen.dart';
class ConfirmationScreen extends StatefulWidget {
  final String date;
  final String time;

  const ConfirmationScreen({
    super.key,
    required this.date,
    required this.time,
  });

  @override
  State<ConfirmationScreen> createState() => _ConfirmationScreenState();
}

class _ConfirmationScreenState extends State<ConfirmationScreen> {

  bool isNotificationOn = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF5F6FA),

      appBar: AppBar(
        backgroundColor: const Color(0xffF5F6FA),
        elevation: 0,
        centerTitle: true,
        title: const Text("Confirmation",
            style: TextStyle(color: Colors.black)),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [

            // 👨‍⚕️ DOCTOR CARD
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(18),
                boxShadow: const [
                  BoxShadow(color: Colors.black12, blurRadius: 6)
                ],
              ),
              child: Column(
                children: [

                  Row(
                    children: [
                      const CircleAvatar(
                        radius: 32,
                        backgroundImage:
                        AssetImage("assets/doc1.png"),
                      ),

                      const SizedBox(width: 12),

                      Column(
                        crossAxisAlignment:
                        CrossAxisAlignment.start,
                        children: const [
                          Text("Dr. Luca Rossi",
                              style: TextStyle(
                                  fontWeight: FontWeight.bold)),
                          SizedBox(height: 4),
                          Text(
                            "Cardiology Specialist • 3 Years",
                            style: TextStyle(color: Colors.grey),
                          ),
                        ],
                      )
                    ],
                  ),

                  const SizedBox(height: 10),

                  Row(
                    children: const [
                      Icon(Icons.star,
                          color: Colors.orange, size: 16),
                      Icon(Icons.star,
                          color: Colors.orange, size: 16),
                      Icon(Icons.star,
                          color: Colors.orange, size: 16),
                      Icon(Icons.star,
                          color: Colors.orange, size: 16),
                      Icon(Icons.star_half,
                          color: Colors.orange, size: 16),
                      SizedBox(width: 5),
                      Text("4.5 | 12 Reviews",
                          style: TextStyle(fontSize: 12)),
                    ],
                  ),

                  const SizedBox(height: 12),

                  Row(
                    children: [
                      Expanded(
                        child: infoBox(
                            "Education", "University of Milan"),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: infoBox(
                            "License", "1276126552881"),
                      ),
                    ],
                  )
                ],
              ),
            ),

            const SizedBox(height: 16),

            // 📄 DETAIL APPOINTMENT
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(18),
                boxShadow: const [
                  BoxShadow(color: Colors.black12, blurRadius: 6)
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  const Text(
                    "Detail Appointment",
                    style: TextStyle(
                        color: Colors.blue,
                        fontWeight: FontWeight.bold),
                  ),

                  const Divider(height: 20),

                  const Text("Date & Time",
                      style: TextStyle(color: Colors.grey)),

                  const SizedBox(height: 4),

                  Text(
                    "${widget.date} | ${widget.time}",
                    style: const TextStyle(
                        fontWeight: FontWeight.bold),
                  ),

                  const SizedBox(height: 12),

                  const Text("Location",
                      style: TextStyle(color: Colors.grey)),

                  const SizedBox(height: 4),

                  Row(
                    mainAxisAlignment:
                    MainAxisAlignment.spaceBetween,
                    children: const [
                      Expanded(
                        child: Text(
                          "Rossi Cardiology Clinic\nVia Garibaldi 15, Milan, Italy",
                          style: TextStyle(
                              fontWeight: FontWeight.bold),
                        ),
                      ),
                      Text("See Maps >",
                          style: TextStyle(color: Colors.blue))
                    ],
                  )
                ],
              ),
            ),

            const SizedBox(height: 16),

            // 🔔 NOTIFICATION
            Container(
              padding:
              const EdgeInsets.symmetric(horizontal: 16),
              height: 60,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(18),
              ),
              child: Row(
                mainAxisAlignment:
                MainAxisAlignment.spaceBetween,
                children: [

                  Row(
                    children: const [
                      Icon(Icons.notifications_none),
                      SizedBox(width: 10),
                      Text("Activate notifications"),
                    ],
                  ),

                  Switch(
                    value: isNotificationOn,
                    onChanged: (value) {
                      setState(() {
                        isNotificationOn = value;
                      });
                    },
                  )
                ],
              ),
            ),

            const Spacer(),

            // 🔵 BUTTON
            GestureDetector(
              onTap: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                    const AppointmentSuccessScreen(),
                  ),
                );
              },
              child: Container(
                height: 60,
                decoration: BoxDecoration(
                  color: const Color(0xff6535d8),
                  borderRadius: BorderRadius.circular(30),
                ),
                child: Row(
                  children: [

                    const SizedBox(width: 8),

                    Container(
                      width: 45,
                      height: 45,
                      decoration: const BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(Icons.arrow_forward),
                    ),

                    const Expanded(
                      child: Center(
                        child: Text(
                          "Check In",
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    )
                  ],
                ),
              ),
            ),

            const SizedBox(height: 6),

            const Text("Swipe to check in",
                style: TextStyle(color: Colors.grey)),
          ],
        ),
      ),
    );
  }

  Widget infoBox(String title, String value) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: const Color(0xffF5F6FA),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title,
              style: const TextStyle(
                  color: Colors.grey, fontSize: 12)),
          const SizedBox(height: 4),
          Text(value,
              style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 12)),
        ],
      ),
    );
  }
}