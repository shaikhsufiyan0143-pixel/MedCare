import 'package:flutter/material.dart';
import 'package:med_care/Shopping/product_details_screen.dart';
import 'package:med_care/utils/app_colors.dart';

class MedicineDetailsScreen extends StatefulWidget {
  const MedicineDetailsScreen({super.key});

  @override
  State<MedicineDetailsScreen> createState() => _MedicineDetailsScreenState();
}

class _MedicineDetailsScreenState extends State<MedicineDetailsScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        leading: Icon(Icons.arrow_back,),
        actions: [
          Icon(Icons.share_outlined),
          SizedBox(height: 10,)
        ],
      ),
      body: SingleChildScrollView(
        child: Container(
            padding: EdgeInsets.all(10),
            height:1700,
            width: double.infinity,
            color: Colors.white70,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Image.asset("assets/buf.png",height: 200,width: 400,),
                SizedBox(height: 5,),
                Text('Bufect Strip of 4 tablets-Heat and Pain Relief\nMedicine',style: TextStyle(fontWeight: FontWeight.bold),),
                SizedBox(height: 4,),
                Text('Per Strip',style: TextStyle(color: Colors.black12),),
                SizedBox(height: 2,),
                Text('Start Form',style: TextStyle(color: Colors.black,fontWeight: FontWeight.bold),),
                SizedBox(height: 4,),
                Text("₹145",),

                SizedBox(height: 30,),
                Text('Product Description',style: TextStyle(fontWeight: FontWeight.bold,fontSize: 20),),
                SizedBox(height: 5,),
                Text('Bufect is a reliable and effective medication'
                    '\npresented in a convenient strip containing four'
                    '\ntablets. Each tablet is meticulously formulated to\n'
                    'provide targeted relief from various ailments. With\n'
                    'its user-friendly packaging and easy-to-carry\n'
                    'design, Bufect ensures quick access to relief\n'
                    'whenever and wherever needed. Trust Bufect for\n'
                    'fast-acting and dependable relief from discomfort.',style: TextStyle(color: Colors.black38),),
                SizedBox(height: 7,),
                Text('Benifits',style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold),),
                SizedBox(height: 5,),
                Text('*Provides fast and effective relief from pain and\n discomfort'),
                SizedBox(height: 5,),
                Text('*Suitable for a wide range of ailments, including\n headaches, muscle aches, fever, and menstrual\n cramps'),
                SizedBox(height: 5,),
                Text('*Each tablet is individually sealed for freshness and\n potency'),

                SizedBox(height: 10,),
                Text('Composition',style: TextStyle(fontWeight: FontWeight.bold,fontSize: 20),),
                SizedBox(height: 5,),
                Text('*Acetaminophen (500 mg)'),
                SizedBox(height: 5,),
                Text('*Ibuprofen(200 mg)'),
                SizedBox(height: 5,),
                Text('*Caffeine (50 mg)'),

                SizedBox(height: 10,),
                Text('Dosage',style: TextStyle(fontWeight: FontWeight.bold,fontSize: 20),),
                SizedBox(height: 5,),
                Text('*Adults: Take 1 tablet every 4 to 6 hours as needed.\n Do not exceed 4 tablets in 24 hours.'),
                SizedBox(height: 5,),
                Text('*Children (ages 6-12): Take half a tablet every 4 to 6\n hours as needed. Do not exceed 2 tablets in 24\n hours.'),
                SizedBox(height: 5,),
                Text('*Children under 6 years: Consult a healthcare\n professional before use.'),


                SizedBox(height: 10,),
                Text('Storage Instruction ',style: TextStyle(fontWeight: FontWeight.bold,fontSize: 20),),
                SizedBox(height: 5,),
                Text('For optimal potency and safety, it is recommended'
                    '\nto store this medication in a cool, dry place, away'
                    '\nfrom direct sunlight. Exposure to excessive heat or'
                    '\nmoisture may compromise the quality of the\nproduct. '),


                SizedBox(height: 10,),
                Text('Special Precaution',style: TextStyle(fontWeight: FontWeight.bold,fontSize: 20),),
                SizedBox(height: 5,),
                Text('*Do not exceed the recommended dosage.'),
                SizedBox(height: 5,),
                Text('*Consult a healthcare professional before use if \n pregnant,breastfeeding, or taking other \n medications.'),
                SizedBox(height: 5,),
                Text('*Discontinue use and seek medical advice if adverse \n reactions occur.'),




                SizedBox(height: 10,),
                Text('Review',style: TextStyle(fontWeight: FontWeight.bold,fontSize: 20),),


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
                SizedBox(height: 30,),
                SizedBox(
                  height: 40,
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => ProductDetailsScreen(),
                        ),
                      );
                    },
                    child: Text("Add to Cart"),
                  )
                )

              ],
            )
        ),
      )
    );
  }
}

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

