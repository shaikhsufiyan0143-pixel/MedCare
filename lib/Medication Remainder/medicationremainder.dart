import 'package:flutter/material.dart';
import 'package:med_care/utils/app_colors.dart';

class Medicationremainder extends StatefulWidget {
  const Medicationremainder({super.key});

  @override
  State<Medicationremainder> createState() => _MedicationremainderState();
}

class _MedicationremainderState extends State<Medicationremainder> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Remainder Screen',style: TextStyle(color: Colors.white),),
        backgroundColor: AppColors.primary,
        centerTitle: true,
        leading: IconButton(icon: Icon(Icons.arrow_back,color: Colors.white,),
        onPressed: (){
          Navigator.pop(context);
      }
      ,)

      ),

      body: Column(
        children: [
          SizedBox(height: 10,),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.arrow_back_ios,size: 16,),
              SizedBox(width: 70,),
              Text('February',style: TextStyle(fontWeight: FontWeight.bold),),
              SizedBox(width: 70,),
              Icon(Icons.arrow_forward_ios,size: 16,)
            ],
          ),
          SizedBox(height: 20,),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              dateBox("Mod", "21"),
              dateBox("Tue", "22"),
              dateBox("Wed", "23"),
              dateBox("Thu", "24"),
              dateBox("Fri", "25"),
              dateBox("Sat", "26"),
              dateBox("Sun", "27"),

            ],
          ),
          SizedBox(height: 10,),
          Text('Today,20 February 2026'),
          SizedBox(height: 10,),
          Container(
            padding: EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: Colors.grey.shade300),
            ),
            child: Row(
              children: [

                /// 🔸 Circle Icon
                CircleAvatar(
                  radius: 22,
                  backgroundColor: AppColors.primary,
                  child: Icon(
                    Icons.medication,
                    color: Colors.white,
                  ),
                ),

                SizedBox(width: 12),

                /// 🔸 Text Part
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Paracetamol 500 mg",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                      ),
                    ),
                    SizedBox(height: 4),
                    Text(
                      "2.0 Caplets After meal",
                      style: TextStyle(
                        color: Colors.grey,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          SizedBox(height: 400,),
        ElevatedButton(
          onPressed: () {},
          style: ElevatedButton.styleFrom(
            minimumSize: Size(double.infinity, 55),
            backgroundColor: AppColors.primary
          ),
          child: Text('Add Medicine',style: TextStyle(color: Colors.white),),
        )
        ]

      ),

    );
  }
}
Widget dateBox(String day, String date) {
  return Container(
    width: 50,
    padding: EdgeInsets.symmetric(vertical: 8),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(10),
      border: Border.all(color: Colors.grey.shade300),
    ),
    child: Column(
      children: [
        Text(day, style: TextStyle(color: Colors.grey)),
        SizedBox(height: 4),
        Text(
          date,
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ],
    ),
  );
}