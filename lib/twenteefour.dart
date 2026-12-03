import 'package:firstproject/Twenteethree.dart';
import 'package:firstproject/banana.dart';
import 'package:firstproject/beef.dart';
import 'package:firstproject/carrot.dart';
import 'package:firstproject/crabs.dart';
import 'package:firstproject/orange.dart';
import 'package:firstproject/twenteefive.dart';
import 'package:firstproject/twenteeseven.dart';
import 'package:firstproject/twenteesix.dart';
import 'package:firstproject/twenteetwo.dart';
import 'package:flutter/material.dart';

class Twenteefour extends StatelessWidget {
  const Twenteefour({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color.fromRGBO(247, 250, 245, 1),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 1,
        selectedItemColor: Colors.green,
        unselectedItemColor: Colors.grey,
        type: BottomNavigationBarType.fixed,

        items: [
          BottomNavigationBarItem(
            icon: IconButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => Twenteetwo()),
                );
              },
              icon: Icon(Icons.home),
            ),
            label: "Home",
          ),
          BottomNavigationBarItem(
            icon: IconButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => Twenteefour()),
                );
              },
              icon: Icon(Icons.favorite_outline),
            ),
            label: "Wishlist",
          ),
          BottomNavigationBarItem(
            icon: IconButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => Twenteefive()),
                );
              },
              icon: Icon(Icons.shopping_cart_outlined),
            ),
            label: "Cart",
          ),
          BottomNavigationBarItem(
            icon: IconButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => Twenteesix()),
                );
              },
              icon: Icon(Icons.receipt_long),
            ),
            label: "Orders",
          ),
          BottomNavigationBarItem(
            icon: IconButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => Twenteeseven()),
                );
              },
              icon: Icon(Icons.person_outline),
            ),
            label: "Profile",
          ),
        ],
      ),

      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,

        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.black),

          onPressed: () {
            Navigator.pop(context);
          },
        ),

        title: Text(
          "Wishlist",
          style: TextStyle(
            color: Colors.black,
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),

        centerTitle: true,

        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 15),

            child: IconButton(
              icon: const Icon(
                Icons.shopping_cart_outlined,
                color: Colors.green,
              ),

              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const Twenteefive()),
                );
              },
            ),
          ),
        ],
      ),

      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.all(10),

            child: Column(
              children: [
                Container(
                  height: 45,
                  width: double.infinity,

                  decoration: BoxDecoration(
                    color: Colors.white,

                    borderRadius: BorderRadius.circular(12),
                  ),

                  child: TextField(
                    decoration: InputDecoration(
                      hintText: "Search Products",

                      hintStyle: TextStyle(color: Colors.grey, fontSize: 13),

                      prefixIcon: Icon(Icons.search, color: Colors.grey),

                      border: InputBorder.none,
                    ),
                  ),
                ),

                SizedBox(height: 15),

                SizedBox(height: 10),

                wishlistItem(
                  context,
                  "assets/images/carrot.png",
                  "Delicious Carrot",
                  "₹60.00",
                  "₹80.00",
                  "100.0 GM",
                  Carrot(),
                ),

                wishlistItem(
                  context,
                  "assets/images/ima8.png",
                  "Crabs",
                  "₹800.10",
                  "₹1000.50",
                  "100 ML",
                  Crabs(),
                ),
                wishlistItem(
                  context,
                  "assets/images/ava.png",
                  "Avacoda",
                  "₹100.00",
                  "₹130.50",
                  "1.0 KG",
                  Twenteethree(),
                ),

                wishlistItem(
                  context,
                  "assets/images/mea1.png",
                  "Beef",
                  "₹460.00",
                  "₹600.50",
                  "1.0 KG",
                  Beef(),
                ),
                wishlistItem(
                  context,
                  "assets/images/ora.png",
                  "Orange",
                  "₹60.00",
                  "₹800.50",
                  "1.0 KG",
                  Orange(),
                ),
                wishlistItem(
                  context,
                  "assets/images/fru3.png",
                  "Banana",
                  "₹400.00",
                  "₹600.50",
                  "1.0 KG",
                  Banana(),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget wishlistItem(
    BuildContext context,
    String image,
    String name,
    String price,
    String oldPrice,
    String size,
    Widget page,
  ) {
    return GestureDetector(
      onTap: () {
        Navigator.push(context, MaterialPageRoute(builder: (context) => page));
      },
      child: Container(
        margin: EdgeInsets.only(bottom: 10),

        height: 80,

        decoration: BoxDecoration(
          color: Colors.white,

          borderRadius: BorderRadius.circular(12),
        ),

        child: Row(
          children: [
            Container(
              height: 90,
              width: 90,

              margin: EdgeInsets.all(10),

              decoration: BoxDecoration(
                color: Color(0xffF2F8EE),

                borderRadius: BorderRadius.circular(12),
              ),

              child: Image.asset(image, fit: BoxFit.contain),
            ),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,

                mainAxisAlignment: MainAxisAlignment.center,

                children: [
                  Text(name, style: TextStyle(fontWeight: FontWeight.bold)),

                  SizedBox(height: 5),

                  Row(
                    children: [
                      Text(
                        price,
                        style: TextStyle(
                          color: Colors.green,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      SizedBox(width: 5),

                      Text(
                        oldPrice,
                        style: TextStyle(
                          decoration: TextDecoration.lineThrough,
                          color: Colors.grey,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),

                  SizedBox(height: 8),

                  Container(
                    height: 18,
                    width: 70,

                    decoration: BoxDecoration(
                      color: Colors.grey.shade100,
                      borderRadius: BorderRadius.circular(5),
                    ),

                    child: Center(
                      child: Text(size, style: TextStyle(fontSize: 11)),
                    ),
                  ),
                ],
              ),
            ),

            Column(
              mainAxisAlignment: MainAxisAlignment.center,

              children: [
                Icon(Icons.favorite, color: Colors.green, size: 22),

                SizedBox(height: 15),

                GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => Twenteefive()),
                    );
                  },

                  child: Container(
                    height: 30,

                    width: 75,

                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.grey.shade300),

                      borderRadius: BorderRadius.circular(5),

                      color: Colors.white,
                    ),

                    child: const Center(
                      child: Text(
                        "Add to Cart",

                        style: TextStyle(fontSize: 10, color: Colors.black),
                      ),
                    ),
                  ),
                ),
              ],
            ),

            SizedBox(width: 8),
          ],
        ),
      ),
    );
  }
}
