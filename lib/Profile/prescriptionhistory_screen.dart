import 'package:flutter/material.dart';

class PrescriptionHistoryScreen extends StatefulWidget {
  const PrescriptionHistoryScreen({super.key});

  @override
  State<PrescriptionHistoryScreen> createState() =>
      _PrescriptionHistoryScreenState();
}

class _PrescriptionHistoryScreenState
    extends State<PrescriptionHistoryScreen> {

  String selectedFilter = "Active Recipe";

  final List<String> filters = [
    "Active Recipe",
    "Past Prescriptions",
    "Recent Prescriptions",
    "Oldest Prescriptions",
  ];

  final List<Map<String, String>> medicines = [

    {
      "name": "Paracetamol 500 mg",

      "desc":
      "Take 1 tablet every 6 hours as needed to reduce fever or pain.",
    },

    {
      "name": "Amoxicillin 500 mg",

      "desc":
      "Take 1 tablet every 8 hours for 7 days to treat bacterial infection.",
    },

    {
      "name": "Omeprazole 20 mg",

      "desc":
      "Take 1 tablet every morning before eating to reduce stomach acid production.",
    },
  ];

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: const Color(0xfff7f7f7),

      /// APPBAR
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,

        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back_ios,
            color: Colors.black,
            size: 18,
          ),

          onPressed: () {
            Navigator.pop(context);
          },
        ),

        title: const Text(
          "Prescription History",

          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),

      /// BODY
      body: Column(
        children: [

          /// FILTER
          Padding(
            padding: const EdgeInsets.all(16),

            child: Container(
              padding:
              const EdgeInsets.symmetric(horizontal: 14),

              decoration: BoxDecoration(
                color: Colors.white,

                borderRadius:
                BorderRadius.circular(8),

                border: Border.all(
                  color: Colors.grey.shade300,
                ),
              ),

              child: DropdownButtonHideUnderline(
                child: DropdownButton<String>(

                  isExpanded: true,

                  value: selectedFilter,

                  items: filters.map((String value) {

                    return DropdownMenuItem<String>(
                      value: value,

                      child: Text(value),
                    );

                  }).toList(),

                  onChanged: (value) {

                    setState(() {
                      selectedFilter = value!;
                    });
                  },
                ),
              ),
            ),
          ),

          /// LIST
          Expanded(
            child: ListView.builder(

              padding:
              const EdgeInsets.symmetric(horizontal: 16),

              itemCount: 2,

              itemBuilder: (context, index) {

                return prescriptionCard();
              },
            ),
          ),
        ],
      ),
    );
  }

  /// ===================================
  /// CARD
  /// ===================================

  Widget prescriptionCard() {

    return Container(
      margin: const EdgeInsets.only(bottom: 18),

      decoration: BoxDecoration(
        color: Colors.white,

        borderRadius:
        BorderRadius.circular(10),
      ),

      child: Column(
        children: [

          /// TOP HEADER
          Container(
            width: double.infinity,

            padding: const EdgeInsets.symmetric(
              horizontal: 14,
              vertical: 12,
            ),

            decoration: const BoxDecoration(
              color: Color(0xff243c96),

              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(10),
                topRight: Radius.circular(10),
              ),
            ),

            child: const Text(
              "Doctor's Name: Dr. Sufiyan Shaikh, MD",

              style: TextStyle(
                color: Colors.white,
                fontSize: 13,
              ),
            ),
          ),

          /// MEDICINE LIST
          Column(
            children: medicines.map((medicine) {

              return Container(
                width: double.infinity,

                padding: const EdgeInsets.all(14),

                decoration: BoxDecoration(
                  border: Border(

                    bottom: BorderSide(
                      color: Colors.grey.shade300,
                    ),
                  ),
                ),

                child: Column(
                  crossAxisAlignment:
                  CrossAxisAlignment.start,

                  children: [

                    Text(
                      medicine["name"]!,

                      style: const TextStyle(
                        fontWeight:
                        FontWeight.bold,
                        fontSize: 15,
                      ),
                    ),

                    const SizedBox(height: 5),

                    Text(
                      medicine["desc"]!,

                      style: TextStyle(
                        color: Colors.grey.shade700,
                        fontSize: 12,
                        height: 1.5,
                      ),
                    ),
                  ],
                ),
              );

            }).toList(),
          ),

          /// DATE
          Container(
            width: double.infinity,

            padding:
            const EdgeInsets.symmetric(vertical: 8),

            decoration: BoxDecoration(
              color: Colors.grey.shade200,

              borderRadius: const BorderRadius.only(
                bottomLeft: Radius.circular(10),
                bottomRight: Radius.circular(10),
              ),
            ),

            child: const Center(
              child: Text(
                "12 June 2026 - 20 June 2026",

                style: TextStyle(
                  fontSize: 11,
                  color: Colors.grey,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}