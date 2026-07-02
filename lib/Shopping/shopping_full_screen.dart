import 'package:flutter/material.dart';
import 'package:med_care/Shopping/cart.dart';
import 'package:med_care/Shopping/shopping_filter_screen.dart';
import 'package:med_care/home%20&%20navigation/deshboard_screen.dart';


class Product{
  final String name;
  final String subtitle;
  final String price;
  final String image;

  Product({
    required this.name,
    required this.subtitle,
    required this.price,
    required this.image,
  });
}

class ShoppingFullScreen extends StatefulWidget {
  const ShoppingFullScreen({super.key});

  @override
  State<ShoppingFullScreen> createState() => _ShoppingFullScreenState();
}

class _ShoppingFullScreenState extends State<ShoppingFullScreen> {

  List<Product> products = [
    Product(
      name: "Promag 10 Tablets",
      subtitle: "Per Strip",
      price: "₹200",
      image: "assets/promag.png",
    ),
    Product(
      name: "Promag 10 Tablets",
      subtitle: "Per Strip",
      price: "₹150",
      image: "assets/strip.png",
    ),
    Product(
      name: "Promag 10 Tablets",
      subtitle: "Per Strip",
      price: "₹200",
      image: "assets/promag.png",
    )
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,

        leading: IconButton(
          onPressed: (){
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context)=> DeshboardScreen()),
            );
          },
          icon: Icon(Icons.arrow_back),
        ),

        title: Container(
          height: 40,
          decoration: BoxDecoration(
            color: Colors.grey.shade200,
            borderRadius: BorderRadius.circular(12),
          ),
          child: const TextField(
            style: TextStyle(fontSize: 14),
            decoration: InputDecoration(
              hintText: "Search product or store",
              border: InputBorder.none,
              prefixIcon: Icon(Icons.search),
              contentPadding: EdgeInsets.symmetric(vertical: 10),
              isDense: true,
            ),
          ),
        ),

        actions: [
          IconButton(
            onPressed: (){
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context)=> Cart()),
              );
            },
            icon: const Icon(Icons.add_shopping_cart),
          ),
          
        ],
      ),

      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            const SizedBox(height: 10),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Row(
                children: [

                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: Colors.grey.shade200,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: const Icon(Icons.tune, size: 20),
                  ),

                  const SizedBox(width: 10),

                  Expanded(
                    child: SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: [

                          /// 👉 YE BUTTON BAN GAYA
                          InkWell(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => MedicineTreatmentScreen(),
                                ),
                              );
                              print("Medicine & Treatment clicked");
                              // yaha navigation ya action likh sakte ho
                            },
                            child: categoryChip("Medicine & Treatment"),
                          ),

                          categoryChip("Milk"),
                          categoryChip("Sexual Health"),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(height: 10),

            Container(
              padding: EdgeInsets.all(15),
              height: 196,
              width: double.infinity,
              color: Colors.green.shade100,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  Text(
                    'official Store',
                    style: TextStyle(fontSize: 15,fontWeight: FontWeight.bold),
                  ),

                  Text(
                    'special offers from various renowned brands',
                    style: TextStyle(fontSize: 13),
                  ),

                  SizedBox(height: 10),

                  SizedBox(
                    height: 116,
                    child: ListView(
                      scrollDirection: Axis.horizontal,
                      children: [
                        storeCard('assets/brand1.png'),
                        storeCard('assets/brand2.png'),
                        storeCard('assets/brand1.png'),
                        storeCard('assets/brand2.png'),
                      ],
                    ),
                  )
                ],
              ),
            ),
            Container(
              padding: EdgeInsets.all(20),
              child: Column(

                children: [
                  sectionTitle("Hot Sales",context),
                ],
              ),
            ),


            Container(
              height: 200, // 🔥 IMPORTANT FIX
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: products.length,
                itemBuilder: (context,index){
                  final product = products[index];
                  return productCard(product);
                },
              ),
            ),
            Container(
              padding: EdgeInsets.all(20),
              child: Column(

                children: [
                  sectionTitle("Recently Viewed",context),
                ],
              ),
            ),
            Container(
              height: 200, // 🔥 IMPORTANT FIX
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: products.length,
                itemBuilder: (context,index){
                  final product = products[index];
                  return productCard(product);
                },
              ),
            ),

            Container(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  sectionTitle("Layanan Kesehatan",context),
                  SizedBox(height: 15),

                  Container(
                    height: 150,
                    child: ListView(
                      scrollDirection: Axis.horizontal,
                      children: [
                        layananCard("Vaccine", "assets/bsp-1.png"),
                        SizedBox(width: 15),
                        layananCard("Braces", "assets/bsp-2.png"),
                        SizedBox(width: 15),
                        layananCard("Wheelchair", "assets/bsp-3.jpg"),
                        SizedBox(width: 15),
                        layananCard("Mask", "assets/bsp-4.jpg"),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      )
    );
  }
 }







Widget categoryChip(String text){
  return Container(
    margin: EdgeInsets.only(right: 10),
    padding: EdgeInsets.symmetric(horizontal: 14, vertical: 10),
    decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: Colors.grey.shade200
    ),
    child: Text(text, style: TextStyle(fontSize: 15)),
  );
}

Widget storeCard(String image) {
  return Container(
    width: 100,
    margin: EdgeInsets.only(right: 10),
    decoration: BoxDecoration(
      color: Colors.grey.shade300,
      borderRadius: BorderRadius.circular(15),
    ),
    child: ClipRRect(
      borderRadius: BorderRadius.circular(15),
      child: Image.asset(
        image,
        fit: BoxFit.cover,
      ),
    ),
  );
}

Widget sectionTitle(String title,BuildContext context) {
  return Container(
    height: 35,
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: const TextStyle(
              fontWeight: FontWeight.bold, fontSize: 22),
        ),
        TextButton(
          onPressed: () {

          },
          child: const Text("See all"),
        )
      ],
    ),
  );
}

Widget productCard(Product product) {
  return Container(
    width: 170,
    margin: const EdgeInsets.only(left: 12, top: 8, bottom: 8),
    padding: const EdgeInsets.all(10),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(16),
      boxShadow: [
        BoxShadow(
          color: Colors.grey.shade200,
          blurRadius: 6,
          spreadRadius: 2,
        ),
      ],
    ),

    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [

        /// 🖼 IMAGE TOP RIGHT
        Align(
          alignment: Alignment.topRight,
          child: Container(
            height: 70,
            width: 90,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              image: DecorationImage(
                image: AssetImage(product.image),
                fit: BoxFit.contain,
              ),
            ),
          ),
        ),

        const SizedBox(height: 3),

        /// 📦 NAME
        Text(
          product.name,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w600,
          ),
        ),

        const SizedBox(height: 2),

        /// 📄 SUBTITLE
        Text(
          product.subtitle,
          style: TextStyle(
            fontSize: 11,
            color: Colors.grey.shade600,
          ),
        ),

        const Spacer(),

        /// 💰 PRICE + BUTTON
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [

            /// PRICE
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Start from",
                  style: TextStyle(
                    fontSize: 10,
                    color: Colors.grey.shade500,
                  ),
                ),
                Text(
                  product.price,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: Colors.blue,
                  ),
                ),
              ],
            ),

            /// ADD BUTTON
            Container(
              padding: const EdgeInsets.symmetric(
                  horizontal: 14, vertical: 5),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: Colors.blue),
              ),
              child: const Text(
                "Add",
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.blue,
                  fontWeight: FontWeight.w500,
                ),
              ),
            )
          ],
        )
      ],
    ),
  );
}
Widget layananCard(String title, String imagePath) {
  return Container(
    width: 140,
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(15),
      image: DecorationImage(
        image: AssetImage(imagePath),
        fit: BoxFit.cover,
      ),
    ),
    child: Container(
      alignment: Alignment.bottomLeft,
      padding: EdgeInsets.all(10),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
        gradient: LinearGradient(
          colors: [Colors.black.withOpacity(0.6), Colors.transparent],
          begin: Alignment.bottomCenter,
          end: Alignment.topCenter,
        ),
      ),
      child: Text(
        title,
        style: TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
        ),
      ),
    ),
  );
}