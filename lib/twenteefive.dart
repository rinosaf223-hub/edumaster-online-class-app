import 'package:firstproject/checkout.dart';
import 'package:firstproject/twenteefour.dart';
import 'package:firstproject/twenteeseven.dart';
import 'package:firstproject/twenteesix.dart';
import 'package:firstproject/twenteetwo.dart';
import 'package:flutter/material.dart';

class Twenteefive extends StatelessWidget {
  const Twenteefive({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color.fromRGBO(247, 250, 245, 1),

      appBar: AppBar(
        backgroundColor: Colors.white,

        elevation: 0,

        title: Text(
          "My Cart",
          style: TextStyle(
            color: Colors.black,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),

        centerTitle: false,
      ),

      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.all(12),

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [
                cartItem(
                  "assets/images/rash.png",
                  "Raspberries",
                  "1 Kilogram",
                  "\₹400.00",
                ),

                cartItem(
                  "assets/images/dra.png",
                  "Dragon",
                  "1 Kilogram",
                  "\₹600.00",
                ),

                cartItem(
                  "assets/images/bell.png",
                  "Bell Peppers",
                  "2 Kilograms",
                  "\₹500.00",
                ),

                SizedBox(height: 15),

                Container(
                  width: double.infinity,

                  padding: EdgeInsets.all(15),

                  decoration: BoxDecoration(
                    color: Colors.white,

                    borderRadius: BorderRadius.circular(15),
                  ),

                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,

                    children: [
                      Text(
                        "Order Summary",
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),

                      SizedBox(height: 12),

                      summaryRow("Items", "3"),

                      summaryRow("Subtotal", "\₹1500.00"),

                      summaryRow("Discount", "-\₹100.00"),

                      summaryRow("Delivery Charges", "\₹50.00"),

                      Divider(),

                      summaryRow("Total", "\₹1450.00", bold: true),
                    ],
                  ),
                ),

                SizedBox(height: 15),

                GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const Checkout()),
                    );
                  },

                  child: Padding(
                    padding: const EdgeInsets.only(left: 90.0),
                    child: Container(
                      height: 50,

                      width: 180,

                      decoration: BoxDecoration(
                        color: Colors.green,

                        borderRadius: BorderRadius.circular(25),
                      ),

                      child: const Center(
                        child: Text(
                          "Checkout",

                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 2,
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

  Widget cartItem(String image, String name, String weight, String price) {
    return Container(
      margin: EdgeInsets.only(bottom: 10),

      height: 90,

      decoration: BoxDecoration(
        color: Colors.white,

        borderRadius: BorderRadius.circular(12),
      ),

      child: Row(
        children: [
          Container(
            height: 70,

            width: 70,

            margin: EdgeInsets.all(10),

            decoration: BoxDecoration(
              color: Color.fromRGBO(234, 247, 216, 1),

              borderRadius: BorderRadius.circular(12),
            ),

            child: Image.asset(image, fit: BoxFit.contain),
          ),

          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,

              crossAxisAlignment: CrossAxisAlignment.start,

              children: [
                Text(name, style: TextStyle(fontWeight: FontWeight.bold)),

                Text(
                  weight,

                  style: TextStyle(fontSize: 12, color: Colors.grey),
                ),

                Text(
                  price,

                  style: TextStyle(
                    color: Colors.black,

                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),

          Column(
            mainAxisAlignment: MainAxisAlignment.center,

            children: [
              Align(
                alignment: Alignment.topRight,

                child: Icon(Icons.close, size: 15, color: Colors.grey),
              ),

              SizedBox(height: 10),

              Row(
                children: [
                  Container(
                    height: 20,

                    width: 20,

                    decoration: BoxDecoration(
                      color: Color.fromRGBO(143, 212, 0, 1),

                      shape: BoxShape.circle,
                    ),

                    child: Icon(Icons.remove, size: 14),
                  ),

                  SizedBox(width: 5),

                  Text("01", style: TextStyle(fontSize: 12)),

                  SizedBox(width: 5),

                  Container(
                    height: 20,

                    width: 20,

                    decoration: BoxDecoration(
                      color: Color.fromRGBO(143, 212, 0, 1),

                      shape: BoxShape.circle,
                    ),

                    child: Icon(Icons.add, size: 14),
                  ),
                ],
              ),
            ],
          ),

          SizedBox(width: 10),
        ],
      ),
    );
  }

  Widget summaryRow(String title, String value, {bool bold = false}) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 4),

      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,

        children: [
          Text(
            title,

            style: TextStyle(
              fontWeight: bold ? FontWeight.bold : FontWeight.normal,
            ),
          ),

          Text(
            value,

            style: TextStyle(
              fontWeight: bold ? FontWeight.bold : FontWeight.normal,
            ),
          ),
        ],
      ),
    );
  }
}
