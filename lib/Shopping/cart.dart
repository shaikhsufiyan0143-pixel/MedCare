import 'package:flutter/material.dart';
import 'package:med_care/utils/app_colors.dart';

class Cart extends StatefulWidget {
  const Cart({super.key});

  @override
  State<Cart> createState() => _CartState();
}

class _CartState extends State<Cart> {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,

      /// APP BAR
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        centerTitle: true,
        title: Text("Cart", style: TextStyle(color: Colors.black)),
      ),

      /// BODY
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [

            /// DELIVERY SECTION
            Container(
              padding: EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 22,
                    backgroundImage: AssetImage('assets/cart.png'),
                  ),
                  SizedBox(width: 10),

                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("Delivery to Ami",
                            style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 16)),
                        Text("Milan, Italy",
                            style: TextStyle(color: Colors.grey)),
                      ],
                    ),
                  ),

                  Icon(Icons.keyboard_arrow_down)
                ],
              ),
            ),

            SizedBox(height: 10),

            /// CART ITEMS LIST
            Expanded(
              child: ListView(
                children: [
                  cartItem("Bufect Strip of 4 Tablets", "\$2.00", "assets/buf.png"),
                  cartItem("STRIP NEURODEX 10 TABLET", "\$2.00", "assets/strip.png"),
                  cartItem("Bufect Strip of 4 Tablets", "\$2.00", "assets/buf.png"),
                ],
              ),
            ),

            /// COUPON BOX
            Container(
              padding: EdgeInsets.all(14),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.green),
                borderRadius: BorderRadius.circular(12),
                color: Colors.white,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text("2024CODE",
                      style: TextStyle(fontWeight: FontWeight.bold)),
                  Row(
                    children: [
                      Text("Available",
                          style: TextStyle(color: Colors.blue)),
                      SizedBox(width: 5),
                      Icon(Icons.check_circle,
                          color: Colors.blue, size: 18)
                    ],
                  )
                ],
              ),
            ),

            SizedBox(height: 15),

            /// CONTINUE BUTTON
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                ),
                onPressed: () {},
                child: Text(
                  "Continue",
                  style: TextStyle(fontSize: 16,color: Colors.white),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// CART ITEM WITH IMAGE
  Widget cartItem(String title, String price, String imagePath) {
    return Container(
      margin: EdgeInsets.only(bottom: 10),
      padding: EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [

          /// IMAGE
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: Image.asset(
              imagePath,
              height: 60,
              width: 60,
              fit: BoxFit.cover,
            ),
          ),

          SizedBox(width: 10),

          /// TEXT
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(fontWeight: FontWeight.bold)),
                Text("Per Strip",
                    style: TextStyle(color: Colors.grey, fontSize: 12)),
                Text("Start from: $price",
                    style: TextStyle(color: Colors.blue)),
              ],
            ),
          ),

          /// QUANTITY BUTTON
          Row(
            children: [
              qtyButton(Icons.remove),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: Text("1"),
              ),
              qtyButton(Icons.add),
            ],
          )
        ],
      ),
    );
  }

  /// +/- BUTTON
  Widget qtyButton(IconData icon) {
    return Container(
      padding: EdgeInsets.all(4),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.blue),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Icon(icon, size: 16, color: Colors.blue),
    );
  }
}