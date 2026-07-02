import 'package:flutter/material.dart';
import 'package:med_care/Shopping/shopping_full_screen.dart';

class DeshboardScreen extends StatefulWidget {
  const DeshboardScreen({super.key});

  @override
  State<DeshboardScreen> createState() => _DeshboardScreenState();
}

class _DeshboardScreenState extends State<DeshboardScreen> {
  final List<Map<String, String>> products = [
    {"name": "Mask Pack", "image": "assets/bsp-1.png"},
    {"name": "Surgical Mask", "image": "assets/bsp-2.png"},
    {"name": "Face Cover", "image": "assets/bsp-3.jpg"},
    {"name": "Medical Mask", "image": "assets/bsp-4.jpg"},
  ];
  final List<Map<String, String>> doctors = [
    {"name": "Dr. Leonard", "image": "assets/doctor-1.png"},
    {"name": "Dr. Smith", "image": "assets/doctor-2.png"},
    {"name": "Dr. John", "image": "assets/doctor-3.jpg"},
    {"name": "Dr. Alex", "image": "assets/doctor-4.png"},
  ];


  final List<Map<String, dynamic>> categories = [
    {"icon": Icons.grid_view, "title": "All"},
    {"icon": Icons.person, "title": "General\nPractitioner"},
    {"icon": Icons.medical_services, "title": "Dentistry"},
    {"icon": Icons.female, "title": "Gynecology"},
    {"icon": Icons.remove_red_eye, "title": "Ophthalmology"},
    {"icon": Icons.psychology, "title": "Neurology"},
    {"icon": Icons.accessibility, "title": "Orthopedic"},
    {"icon": Icons.air, "title": "Pulmonologist"},
  ];
  final List<Map<String, String>> hospitals = [
    {
      "name": "City Hospital",
      "image": "assets/h-1.png"
    },
    {
      "name": "Apollo Hospital",
      "image": "assets/h-2.png"
    },
    {
      "name": "Care Clinic",
      "image": "assets/images/hospital.png"
    },
  ];


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],

      appBar: AppBar(
        elevation: 0,
        title: const Text(
          "Hi, Sufiyan",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            onPressed: () {
              Navigator.push(context, MaterialPageRoute(builder: (context)=>ShoppingFullScreen()));
              print("Shopping bag clicked");

            },
            icon: Icon(Icons.shopping_bag),
          ),
          SizedBox(width: 10),
          IconButton(
            onPressed: () {
              print("Notifications clicked");
            },
            icon: Icon(Icons.notifications),
          ),
          SizedBox(width: 10),
        ],
      ),

      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              Image.asset("assets/Banner.png"),

              const SizedBox(height: 15),


              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: TextField(
                  decoration: InputDecoration(
                    hintText: "Find a doctor, medicine or health services",
                    prefixIcon: const Icon(Icons.search),
                    suffixIcon: const Icon(Icons.tune),
                    filled: true,
                    fillColor: Colors.white,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(30),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 20),

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: GridView.builder(
                  itemCount: categories.length,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  gridDelegate:
                  const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 4,
                    mainAxisSpacing: 16,
                    crossAxisSpacing: 12,
                    mainAxisExtent: 85,
                  ),
                  itemBuilder: (context, index) {
                    final item = categories[index];

                    return Column(
                      children: [
                        Container(
                          height: 45,
                          width: 45,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(12),
                            boxShadow: const [
                              BoxShadow(color: Colors.black12, blurRadius: 4)
                            ],
                          ),
                          child: Icon(item["icon"],
                              color: const Color(0xFF26408B)),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          item["title"],
                          textAlign: TextAlign.center,
                          style: const TextStyle(fontSize: 10),
                        )
                      ],
                    );
                  },
                ),
              ),

              const SizedBox(height: 20),


              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text("Consultation with a specialist"),
                      Icon(Icons.arrow_forward_ios, size: 16),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 20),

              /// Chat Doctor
              sectionTitle("Chat Doctor"),

              SizedBox(
                height: 140,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: doctors.length,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  itemBuilder: (context, index) {

                    final item = doctors[index];

                    return GestureDetector(
                      onTap: () {
                        print("${item["name"]} clicked");
                      },
                      child: Container(
                        width: 120,
                        margin: const EdgeInsets.only(right: 12),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Column(
                          children: [

                            // 🔷 IMAGE
                            Expanded(
                              child: ClipRRect(
                                borderRadius: const BorderRadius.vertical(
                                  top: Radius.circular(12),
                                ),
                                child: Image.asset(
                                  item["image"]!,
                                  fit: BoxFit.cover,
                                  width: double.infinity,
                                ),
                              ),
                            ),

                            // 🔷 NAME
                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Text(
                                item["name"]!,
                                style: const TextStyle(fontSize: 12),
                              ),
                            )
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),

              const SizedBox(height: 20),

              /// 🛍 Products
              sectionTitle("Best Selling Products"),

              SizedBox(
                height: 120,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: products.length,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  itemBuilder: (context, index) {
                    final item = products[index];

                    return GestureDetector(
                      onTap: () {
                        print("${item["name"]} clicked");
                      },
                      child: Container(
                        width: 100,
                        margin: const EdgeInsets.only(right: 10),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Column(
                          children: [
                            ClipRRect(
                              borderRadius: const BorderRadius.vertical(
                                top: Radius.circular(12),
                              ),
                              child: Image.asset(
                                item["image"]!,
                                height: 70,
                                width: double.infinity,
                                fit: BoxFit.cover,
                              ),
                            ),
                            const SizedBox(height: 5),
                            Text(
                              item["name"]!,
                              style: const TextStyle(fontSize: 12),
                            )
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),

              /// 🏥 Hospitals
              sectionTitle("Nearby Hospitals"),

              SizedBox(
                height: 150,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: hospitals.length,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  itemBuilder: (context, index) {

                    final item = hospitals[index];

                    return GestureDetector(
                      onTap: () {
                        print("${item["name"]} clicked");
                      },
                      child: Container(
                        width: 180,
                        margin: const EdgeInsets.only(right: 12),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [

                            // 🔷 IMAGE
                            ClipRRect(
                              borderRadius: const BorderRadius.vertical(
                                top: Radius.circular(12),
                              ),
                              child: Image.asset(
                                item["image"]!,
                                height: 100,
                                width: double.infinity,
                                fit: BoxFit.cover,
                              ),
                            ),

                            // 🔷 NAME
                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Text(
                                item["name"]!,
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 13,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),

              const SizedBox(height: 20),
              /// 📄 Articles
              sectionTitle("Health Articles"),
              ListTile(
                leading: Image.asset('assets/ha-1.png'),
                title: Text("Disease Prevention"),
                subtitle: Text('Understanding Vaccination, The Importance of Preventative Medicine\n14 - Jun - 2023'),
              ),
              ListTile(
                leading: Image.asset('assets/ha-2.png'),
                title: Text("Healthy Lifestyle"),
                subtitle: Text('Turning Bad Habits into Healthy Habits: Tips for Living Better\n14 - Jun - 2023'),
              ),
              ListTile(
                leading: Image.asset('assets/ha-2.png'),
                title: Text("Healthy Lifestyle"),
                subtitle: Text('Turning Bad Habits into Healthy Habits: Tips for Living Better\n14 - Jun - 2023'),
              ),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }


  Widget sectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      child: Text(
        title,
        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
      ),
    );
  }
}