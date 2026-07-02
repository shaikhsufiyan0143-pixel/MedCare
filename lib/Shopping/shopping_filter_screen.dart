import 'package:flutter/material.dart';
import 'package:med_care/Shopping/cart.dart';

import 'package:med_care/Shopping/finding_pharmacy.dart';
import 'package:med_care/Shopping/medicine_details_screen.dart';

class MedicineTreatmentScreen extends StatefulWidget {
  const MedicineTreatmentScreen({super.key});

  @override
  State<MedicineTreatmentScreen> createState() => _MedicineTreatmentScreenState();
}

class _MedicineTreatmentScreenState extends State<MedicineTreatmentScreen> {

  List<Map<String, dynamic>> products = [
    {
      "name": "Promag 10 Tablets",
      "price": "₹200",
      "image": "assets/promag.png",
      "added": false
    },
    {
      "name": "STRIP NEURODEX 10 TABLET",
      "price": "₹180",
      "image": "assets/strip.png",
      "added": false
    },
    {
      "name": "Mylanta Strip",
      "price": "₹220",
      "image": "assets/myl.png",
      "added": false
    },
    {
      "name": "Bufect Tablets",
      "price": "₹145",
      "image": "assets/buf.png",
      "added": false
    },
    {
      "name": "Bodrex Tablets",
      "price": "₹90",
      "image": "assets/bodrex.png",
      "added": false
    },
    {
      "name": "Paracetamol",
      "price": "₹129",
      "image": "assets/para.png",
      "added": false
    },
  ];

  /// 🔥 BOTTOM SHEET
  void showProductBottomSheet(BuildContext context, Map product) {
    int quantity = 1;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true, // 👈 important
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setStateSheet) {
            return Container(
              height: MediaQuery.of(context).size.height * 0.25, // 👈 height
              padding: EdgeInsets.all(16),
              child: Column(
                children: [

                  /// PRODUCT ROW
                  Row(
                    children: [
                      Image.asset(
                        product['image'],
                        height: 60,
                      ),
                      SizedBox(width: 10),

                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(product['name'],
                                style: TextStyle(fontWeight: FontWeight.bold)),
                            Text("Price: ${product['price']}"),
                          ],
                        ),
                      ),

                      /// QUANTITY
                      Row(
                        children: [
                          IconButton(
                            onPressed: () {
                              if (quantity > 1) {
                                setStateSheet(() => quantity--);
                              }
                            },
                            icon: Icon(Icons.remove),
                          ),
                          Text(quantity.toString()),
                          IconButton(
                            onPressed: () {
                              setStateSheet(() => quantity++);
                            },
                            icon: Icon(Icons.add),
                          ),
                        ],
                      )
                    ],
                  ),

                  Spacer(),

                  /// ADD TO CART
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.pop(context);

                        setState(() {
                          product['added'] = true;
                        });
                      },
                      child: Text("Add to Cart"),
                    ),
                  )
                ],
              ),
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,

      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,

        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),

        title: Container(
          height: 40,
          decoration: BoxDecoration(
            color: Colors.grey.shade200,
            borderRadius: BorderRadius.circular(12),
          ),
          child: const TextField(
            decoration: InputDecoration(
              hintText: "Search product or store",
              border: InputBorder.none,
              prefixIcon: Icon(Icons.search),
            ),
          ),
        ),

        actions: [
          IconButton(
            icon: Icon(Icons.card_giftcard, color: Colors.black),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => Cart(),
                ),
              );
              print("Gift button clicked");
            },
          ),
          SizedBox(width: 10),
        ],
      ),

      body: Column(
        children: [

          /// FILTER
          Padding(
            padding: const EdgeInsets.all(10),
            child: Row(
              children: [

                Container(
                  padding: EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: Colors.grey.shade200,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(Icons.tune),
                ),

                SizedBox(width: 10),

                Expanded(
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        categoryChip("Medicine & Treatment", true),
                        categoryChip("Milk", false),
                        categoryChip("Sexual Health", false),
                      ],
                    ),
                  ),
                )
              ],
            ),
          ),

          /// GRID
          Expanded(
            child: GridView.builder(
              padding: EdgeInsets.all(10),
              itemCount: products.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 10,
                crossAxisSpacing: 5,
                childAspectRatio: 0.75,
              ),
              itemBuilder: (context, index) {
                final product = products[index];

                return Container(
                  padding: EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(15),
                  ),

                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [

                      /// 🔥 IMAGE CLICK → DETAILS SCREEN
                      GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                                  MedicineDetailsScreen(),
                            ),
                          );
                        },
                        child: Center(
                          child: Image.asset(
                            product['image'],
                            height: 80,
                          ),
                        ),
                      ),

                      SizedBox(height: 10),

                      /// NAME
                      Text(
                        product['name'],
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(fontWeight: FontWeight.w600),
                      ),

                      SizedBox(height: 5),

                      /// PRICE
                      Text(
                        product['price'],
                        style: TextStyle(
                          color: Colors.blue,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      Spacer(),

                      /// ADD BUTTON
                      SizedBox(
                        width: double.infinity,
                        child: OutlinedButton(
                          onPressed: () {
                            showProductBottomSheet(context, product);
                          },
                          style: OutlinedButton.styleFrom(
                            side: BorderSide(color: Colors.blue),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(20),
                            ),
                          ),
                          child: Text(
                            product['added'] ? "Added" : "Add",
                            style: TextStyle(color: Colors.blue),
                          ),
                        ),
                      )
                    ],
                  ),
                );
              },
            ),
          )
        ],
      ),
    );
  }

  /// CATEGORY CHIP
  Widget categoryChip(String text, bool selected) {
    return Container(
      margin: EdgeInsets.only(right: 10),
      padding: EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: selected ? Colors.blue.shade100 : Colors.grey.shade200,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Text(
        text,
        style: TextStyle(
          color: selected ? Colors.blue : Colors.black,
          fontWeight: selected ? FontWeight.bold : FontWeight.normal,
        ),
      ),
    );
  }
}