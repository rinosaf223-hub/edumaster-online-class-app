import 'package:firstproject/fruits.dart';
import 'package:firstproject/meats.dart';
import 'package:firstproject/seafoods.dart';
import 'package:firstproject/twenteeeight.dart';
import 'package:firstproject/twenteefive.dart';
import 'package:firstproject/twenteefour.dart';
import 'package:firstproject/twenteeseven.dart';
import 'package:firstproject/twenteetwo.dart';
import 'package:flutter/material.dart';

class Twenteesix extends StatelessWidget {
  const Twenteesix({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color.fromRGBO(247, 250, 245, 1),

      appBar: AppBar(
        backgroundColor: Color(0xffEAF7E6),

        elevation: 0,

        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios, color: Colors.green),

          onPressed: () {
            Navigator.pop(context);
          },
        ),

        title: Text(
          "My Order",
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),

        centerTitle: true,

        actions: [
          Icon(Icons.search, color: Colors.black),

          SizedBox(width: 15),

          Icon(Icons.more_vert, color: Colors.black),

          SizedBox(width: 10),
        ],
      ),

      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.all(12),

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [
                SizedBox(height: 20),

                Container(
                  padding: EdgeInsets.all(12),

                  decoration: BoxDecoration(
                    color: Colors.white,

                    borderRadius: BorderRadius.circular(15),
                  ),

                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,

                    children: [
                      Row(
                        children: [
                          Container(
                            height: 45,

                            width: 45,

                            decoration: BoxDecoration(
                              color: Color(0xffEAF7E6),

                              borderRadius: BorderRadius.circular(10),
                            ),

                            child: Image.asset(
                              "assets/images/veggi.png",

                              fit: BoxFit.contain,
                            ),
                          ),

                          SizedBox(width: 10),

                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,

                              children: [
                                Text(
                                  "Fresh Vegetable",
                                  style: TextStyle(fontWeight: FontWeight.bold),
                                ),

                                Text(
                                  "Order #ORD-2025-001",
                                  style: TextStyle(
                                    color: Colors.grey,
                                    fontSize: 12,
                                  ),
                                ),
                              ],
                            ),
                          ),

                          Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 4,
                            ),

                            decoration: BoxDecoration(
                              color: Color.fromRGBO(232, 248, 221, 1),

                              borderRadius: BorderRadius.circular(15),
                            ),

                            child: Text(
                              "In Progress",

                              style: TextStyle(
                                color: Colors.green,
                                fontSize: 11,
                              ),
                            ),
                          ),
                        ],
                      ),

                      SizedBox(height: 15),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,

                        children: [
                          Text("4 items", style: TextStyle(color: Colors.grey)),

                          Text(
                            "\₹2000.99",
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),

                      SizedBox(height: 10),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,

                        children: [
                          Text(
                            "Estimated delivery",
                            style: TextStyle(color: Colors.grey),
                          ),

                          Text(
                            "Today, 4:30 PM",
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),

                      SizedBox(height: 15),
                      SizedBox(height: 15),

                      Center(
                        child: ElevatedButton(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const Twenteeeight(),
                              ),
                            );
                          },

                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.green,
                            fixedSize: const Size(170, 45),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),

                          child: const Text(
                            "Track Order",
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                SizedBox(height: 20),

                Text(
                  "Recent Orders",

                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),

                SizedBox(height: 10),

                recentOrder(
                  context,
                  "assets/images/meen.png",
                  "Raw seafoods",
                  "2 items",
                  "\₹2300.40",
                  "Delivered",
                  Colors.green,
                  Seafoods(),
                ),

                recentOrder(
                  context,
                  "assets/images/fru.png",
                  "Fresh Fruits",
                  "1 item",
                  "\₹650.99",
                  "Shipping",
                  Colors.orange,
                  Fruits(),
                ),

                recentOrder(
                  context,
                  "assets/images/go.png",
                  "Goat meats",
                  "1 item",
                  "\₹800.99",
                  "Cancelled",
                  Colors.red,
                  Meats(),
                ),
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 3,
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
    );
  }

  Widget orderTab(String text, bool active) {
    return Container(
      height: 32,

      width: 90,

      margin: EdgeInsets.only(right: 5),

      decoration: BoxDecoration(
        color: active ? Color.fromRGBO(46, 175, 93, 1) : Colors.white,

        borderRadius: BorderRadius.circular(8),
      ),

      child: Center(
        child: Text(
          text,

          style: TextStyle(
            color: active ? Colors.white : Colors.grey,

            fontSize: 12,

            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }

  Widget recentOrder(
    BuildContext context,
    String image,
    String name,
    String items,
    String price,
    String status,
    Color statusColor,
    Widget page,
  ) {
    {
      return Container(
        margin: EdgeInsets.only(bottom: 12),

        padding: EdgeInsets.all(10),

        decoration: BoxDecoration(
          color: Colors.white,

          borderRadius: BorderRadius.circular(15),
        ),

        child: Row(
          children: [
            Container(
              height: 55,

              width: 55,

              decoration: BoxDecoration(
                color: Color.fromRGBO(238, 247, 232, 1),

                borderRadius: BorderRadius.circular(10),
              ),

              child: Image.asset(image),
            ),

            SizedBox(width: 10),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [
                  Text(name, style: TextStyle(fontWeight: FontWeight.bold)),

                  Text(
                    items,
                    style: TextStyle(color: Colors.grey, fontSize: 12),
                  ),

                  SizedBox(height: 8),

                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => page),
                      );
                    },
                    child: Container(
                      height: 28,
                      width: 100,
                      decoration: BoxDecoration(
                        color: Color.fromRGBO(234, 247, 230, 1),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Center(
                        child: Text(
                          "Buy Again",
                          style: TextStyle(color: Colors.green, fontSize: 12),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            Column(
              children: [
                Text(price, style: TextStyle(fontWeight: FontWeight.bold)),

                SizedBox(height: 8),

                Text(
                  status,
                  style: TextStyle(
                    color: statusColor,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ],
        ),
      );
    }
  }
}
