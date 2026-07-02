import 'package:flutter/material.dart';

class HealthHistoryScreen extends StatefulWidget {
  const HealthHistoryScreen({super.key});

  @override
  State<HealthHistoryScreen> createState() =>
      _HealthHistoryScreenState();
}

class _HealthHistoryScreenState
    extends State<HealthHistoryScreen> {

  /// DROPDOWN VALUE
  String selectedFilter = "Disease History";

  /// FILTER LIST
  final List<String> filters = [
    "Disease History",
    "Allergy History",
    "Surgery History",
    "History of Drugs Consumed",
  ];

  /// HISTORY DATA
  final List<Map<String, String>> historyList = [
    {
      "title": "Diagnosis : January 10, 2022",
      "tag": "Disease History",
    },
    {
      "title": "Diagnosis : May 15, 2023",
      "tag": "Disease History",
    },
    {
      "title": "Severity : Severe, Precautions",
      "subtitle": "Avoid foods containing nuts",
      "tag": "Allergy History",
    },
    {
      "title": "Surgery : Heart Operation",
      "subtitle": "Completed Successfully",
      "tag": "Surgery History",
    },
    {
      "title": "Drug : Antibiotics",
      "subtitle": "Consumed for 5 days",
      "tag": "History of Drugs Consumed",
    },
  ];

  @override
  Widget build(BuildContext context) {

    /// FILTERED LIST
    final filteredList = historyList
        .where((item) => item['tag'] == selectedFilter)
        .toList();

    return Scaffold(
      backgroundColor: Colors.white,

      /// APPBAR
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,

        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },

          icon: const Icon(
            Icons.arrow_back_ios,
            color: Colors.black,
            size: 18,
          ),
        ),

        title: const Text(
          "Health History",

          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.w600,
            fontSize: 16,
          ),
        ),
      ),

      /// BODY
      body: Padding(
        padding: const EdgeInsets.all(16),

        child: Column(
          children: [

            /// DROPDOWN
            Container(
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

                  value: selectedFilter,

                  isExpanded: true,

                  icon: const Icon(
                    Icons.keyboard_arrow_down,
                    color: Colors.indigo,
                  ),

                  items: filters.map((String value) {

                    return DropdownMenuItem<String>(
                      value: value,

                      child: Text(
                        value,

                        style: const TextStyle(
                          fontSize: 14,
                          color: Colors.indigo,
                        ),
                      ),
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

            const SizedBox(height: 18),

            /// HISTORY LIST
            Expanded(
              child: filteredList.isEmpty
                  ? const Center(
                child: Text(
                  "No History Found",
                  style: TextStyle(
                    color: Colors.grey,
                  ),
                ),
              )
                  : ListView.builder(

                itemCount: filteredList.length,

                itemBuilder: (context, index) {

                  final item = filteredList[index];

                  return historyCard(item);
                },
              ),
            ),
          ],
        ),
      ),

      /// BOTTOM NAVIGATION BAR
      bottomNavigationBar: BottomNavigationBar(

        currentIndex: 3,

        type: BottomNavigationBarType.fixed,

        selectedItemColor:
        const Color(0xff243c96),

        unselectedItemColor: Colors.grey,

        items: const [

          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            label: "Home",
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.grid_view_outlined),
            label: "Services",
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.history),
            label: "History",
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: "Profile",
          ),
        ],
      ),
    );
  }

  /// =====================================
  /// HISTORY CARD
  /// =====================================

  Widget historyCard(Map<String, String> item) {

    return Container(
      margin: const EdgeInsets.only(bottom: 16),

      padding: const EdgeInsets.all(16),

      decoration: BoxDecoration(
        color: Colors.black,

        borderRadius:
        BorderRadius.circular(8),
      ),

      child: Column(
        crossAxisAlignment:
        CrossAxisAlignment.start,

        children: [

          /// TOP TAG
          Align(
            alignment: Alignment.topRight,

            child: Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 10,
                vertical: 4,
              ),

              decoration: BoxDecoration(
                color: Colors.grey.shade800,

                borderRadius:
                BorderRadius.circular(5),
              ),

              child: Text(
                item['tag'] ?? '',

                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 10,
                ),
              ),
            ),
          ),

          const SizedBox(height: 20),

          /// TITLE
          Text(
            item['title'] ?? '',

            style: const TextStyle(
              color: Colors.grey,
              fontSize: 13,
            ),
          ),

          const SizedBox(height: 10),

          /// SUBTITLE
          if (item['subtitle'] != null)
            Text(
              item['subtitle']!,

              style: const TextStyle(
                color: Colors.grey,
                fontSize: 13,
              ),
            ),

          const SizedBox(height: 14),

          /// DETAILS BUTTON
          GestureDetector(
            onTap: () {},

            child: const Text(
              "Check Details",

              style: TextStyle(
                color: Colors.blue,
                fontSize: 13,
              ),
            ),
          ),
        ],
      ),
    );
  }
}