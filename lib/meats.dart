import 'package:firstproject/beef.dart';
import 'package:firstproject/camel.dart';
import 'package:firstproject/chicken.dart';
import 'package:firstproject/goat.dart';
import 'package:firstproject/twenteefive.dart';
import 'package:firstproject/twenteefour.dart';
import 'package:firstproject/twenteeseven.dart';
import 'package:firstproject/twenteesix.dart';
import 'package:flutter/material.dart';

class Meats extends StatefulWidget {
  const Meats({super.key});

  @override
  State<Meats> createState() => _VeggisState();
}

class _VeggisState extends State<Meats> {
  bool beefFav = false;
  bool muttonFav = false;
  bool camelFav = false;
  bool chickenFav = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 0,
        selectedItemColor: Colors.green,
        unselectedItemColor: Colors.grey,
        type: BottomNavigationBarType.fixed,

        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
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
          "Fresh Meats",
          style: TextStyle(
            color: Colors.black,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [
              Padding(
                padding: EdgeInsets.all(12),

                child: Container(
                  height: 50,
                  width: double.infinity,

                  decoration: BoxDecoration(
                    color: Colors.grey.shade100,

                    borderRadius: BorderRadius.circular(15),
                  ),

                  child: TextField(
                    decoration: InputDecoration(
                      border: InputBorder.none,

                      prefixIcon: Icon(Icons.search),

                      hintText: "Search Meats",
                    ),
                  ),
                ),
              ),

              Padding(
                padding: EdgeInsets.all(12),

                child: Text(
                  "Meats",

                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                ),
              ),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  veggieCard(
                    "assets/images/mea1.png",
                    "Beef",
                    "₹230/kg",
                    beefFav,
                    () {
                      setState(() {
                        beefFav = !beefFav;
                      });
                    },
                    () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const Beef()),
                      );
                    },
                  ),

                  veggieCard(
                    "assets/images/go.png",
                    "Mutton",
                    "₹600/kg",
                    muttonFav,
                    () {
                      setState(() {
                        muttonFav = !muttonFav;
                      });
                    },
                    () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const Goat()),
                      );
                    },
                  ),
                ],
              ),

              SizedBox(height: 20),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  veggieCard(
                    "assets/images/mea2.png",
                    "Camel",
                    "₹450/kg",
                    camelFav,
                    () {
                      setState(() {
                        camelFav = !camelFav;
                      });
                    },
                    () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const Camel()),
                      );
                    },
                  ),

                  veggieCard(
                    "assets/images/ima6.png",
                    "Chicken",
                    "₹250/kg",
                    chickenFav,
                    () {
                      setState(() {
                        chickenFav = !chickenFav;
                      });
                    },
                    () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const Chicken(),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget veggieCard(
    String image,
    String name,
    String price,
    bool isFavourite,
    VoidCallback onTap,
    VoidCallback onCardTap,
  ) {
    return GestureDetector(
      onTap: onCardTap,
      child: Container(
        height: 205, // reduced height
        width: 160,

        decoration: BoxDecoration(
          color: Colors.white,

          borderRadius: BorderRadius.circular(15),

          boxShadow: [BoxShadow(color: Colors.grey.shade300, blurRadius: 5)],
        ),

        child: Column(
          children: [
            Stack(
              children: [
                Container(
                  height: 90, // reduced image area
                  width: 160,

                  padding: EdgeInsets.all(10),

                  child: Image.asset(image, fit: BoxFit.contain),
                ),
                Positioned(
                  right: 10,
                  top: 8,
                  child: GestureDetector(
                    onTap: () {
                      onTap();

                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => Twenteefour()),
                      );
                    },
                    child: Icon(
                      isFavourite ? Icons.favorite : Icons.favorite_border,
                      color: isFavourite ? Colors.green : Colors.green,
                    ),
                  ),
                ),
              ],
            ),

            Text(
              name,

              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),

            SizedBox(height: 2),

            Text("Meats", style: TextStyle(color: Colors.grey, fontSize: 13)),

            SizedBox(height: 5),

            Text(
              price,

              style: TextStyle(
                color: Colors.green,
                fontWeight: FontWeight.bold,
              ),
            ),

            SizedBox(height: 8),

            Container(
              height: 30,

              width: 125,

              decoration: BoxDecoration(
                color: Colors.green,

                borderRadius: BorderRadius.circular(20),
              ),

              child: Center(
                child: Text(
                  "Add",

                  style: TextStyle(color: Colors.white, fontSize: 13),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
