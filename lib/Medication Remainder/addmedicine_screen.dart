import 'package:flutter/material.dart';
import 'package:med_care/Medication%20Remainder/medicationremainder.dart';

class AddMedicineScreen extends StatefulWidget {
  const AddMedicineScreen({super.key});

  @override
  State<AddMedicineScreen> createState() => _AddMedicineScreenState();
}

class _AddMedicineScreenState extends State<AddMedicineScreen> {
  final Color primaryColor = const Color(0xFF2F4B8B);

  String? dosage;
  String? period;
  String? timesPerDay;
  String? time;
  String? rules;
  String? duration;

  DateTime? startDate;
  bool notifications = true;

  final TextEditingController notesController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],

      /// 🔹 APP BAR
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () {
            Navigator.pop(context); // 👈 ye previous screen pe le jayega
          },
        ),
        title: const Text(
          "Details About The Drug",
          style: TextStyle(color: Colors.black,fontWeight: FontWeight.bold,fontSize: 18),
        ),
        centerTitle: true,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [

            /// 🔹 TOP GREEN CARD
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: Colors.green[100],
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Paracetamol 500 mg",
                      style: TextStyle(fontWeight: FontWeight.bold)),
                  SizedBox(height: 5),
                  Text(
                    "Take 1 tablet every 6 hours as needed to reduce fever or pain.",
                    style: TextStyle(fontSize: 12),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 15),

            /// 🔹 FORM CARD
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                children: [

                  /// IMAGE
                  Container(
                    height: 80,
                    width: 80,
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.grey.shade300),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.camera_alt, color: Colors.grey),
                  ),

                  const SizedBox(height: 15),

                  dropdown("Dosage", ["1 Tablet", "2 Tablets"], (val) {
                    setState(() => dosage = val);
                  }),

                  dropdown("Period of Taking Medicine",
                      ["Every Day", "Weekly"], (val) {
                        setState(() => period = val);
                      }),

                  dropdown("How Many Times a Day",
                      ["1 Time", "2 Times", "3 Times"], (val) {
                        setState(() => timesPerDay = val);
                      }),

                  timePickerField(),

                  dropdown("Drinking Rules",
                      ["Before Meals", "After Meals"], (val) {
                        setState(() => rules = val);
                      }),

                  datePickerField(),

                  dropdown("Duration of Consumption",
                      ["1 Week", "2 Weeks", "1 Month"], (val) {
                        setState(() => duration = val);
                      }),

                  /// NOTES
                  const SizedBox(height: 10),
                  TextField(
                    controller: notesController,
                    decoration: InputDecoration(
                      hintText: "Add your notes",
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 15),

            /// 🔹 NOTIFICATION SWITCH
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text("Activate notifications"),
                  Switch(
                    value: notifications,
                    onChanged: (val) {
                      setState(() => notifications = val);
                    },
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            /// 🔹 SAVE BUTTON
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
                  Navigator.push(context, MaterialPageRoute(builder:
                      (context) =>Medicationremainder()));
                },
                child: const Text("Save",style: TextStyle(color: Colors.white),),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// 🔹 DROPDOWN
  Widget dropdown(String title, List<String> items,
      Function(String?) onChanged) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: DropdownButtonFormField<String>(
        decoration: InputDecoration(
          labelText: title,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
        items: items
            .map((e) => DropdownMenuItem(value: e, child: Text(e)))
            .toList(),
        onChanged: onChanged,
      ),
    );
  }

  /// 🔹 DATE PICKER
  Widget datePickerField() {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: TextFormField(
        readOnly: true,
        decoration: InputDecoration(
          labelText: "Drinking Start Date",
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
        onTap: () async {
          DateTime? picked = await showDatePicker(
            context: context,
            initialDate: DateTime.now(),
            firstDate: DateTime(2020),
            lastDate: DateTime(2100),
          );
          if (picked != null) {
            setState(() => startDate = picked);
          }
        },
      ),
    );
  }

  /// 🔹 TIME PICKER
  Widget timePickerField() {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: TextFormField(
        readOnly: true,
        decoration: InputDecoration(
          labelText: "Time to Take Medicine",
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
        onTap: () async {
          TimeOfDay? picked =
          await showTimePicker(context: context, initialTime: TimeOfDay.now());
          if (picked != null) {
            setState(() => time = picked.format(context));
          }
        },
      ),
    );
  }
}