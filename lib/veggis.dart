import 'package:firstproject/brocoli.dart';
import 'package:firstproject/carrot.dart';
import 'package:firstproject/pumpkin.dart';
import 'package:firstproject/tomato.dart';
import 'package:firstproject/twenteefive.dart';
import 'package:firstproject/twenteefour.dart';
import 'package:firstproject/twenteeseven.dart';
import 'package:firstproject/twenteesix.dart';
import 'package:flutter/material.dart';

class Veggis extends StatefulWidget {
  const Veggis({super.key});

  @override
  State<Veggis> createState() => _VeggisState();
}

class _VeggisState extends State<Veggis> {
  bool broccoliFav = false;
  bool carrotFav = false;
  bool tomatoFav = false;
  bool pumpkinFav = false;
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
          "Fresh Veggies",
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

                      hintText: "Search vegetables",
                    ),
                  ),
                ),
              ),

              Padding(
                padding: EdgeInsets.all(12),

                child: Text(
                  "Vegetables",

                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                ),
              ),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  veggieCard(
                    "assets/images/ima4.png",
                    "Broccoli",
                    "₹230/kg",
                    broccoliFav,
                    () {
                      setState(() {
                        broccoliFav = !broccoliFav;
                      });
                    },
                    () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => Broccoli()),
                      );
                    },
                    () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => Twenteefive()),
                      );
                    },
                  ),
                  veggieCard(
                    "assets/images/carrot.png",
                    "Carrot",
                    "₹80/kg",
                    carrotFav,
                    () {
                      setState(() {
                        carrotFav = !carrotFav;
                      });
                    },
                    () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => Carrot()),
                      );
                    },
                    () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => Twenteefive()),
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
                    "assets/images/ima3.png",
                    "Tomato",
                    "₹60/kg",
                    tomatoFav,
                    () {
                      setState(() {
                        tomatoFav = !tomatoFav;
                      });
                    },
                    () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => Tomato()),
                      );
                    },
                    () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => Twenteefive()),
                      );
                    },
                  ),

                  veggieCard(
                    "assets/images/pump.png",
                    "Pumpkin",
                    "₹50/kg",
                    pumpkinFav,
                    () {
                      setState(() {
                        pumpkinFav = !pumpkinFav;
                      });
                    },
                    () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => Pumpkin()),
                      );
                    },
                    () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => Twenteefive()),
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
    VoidCallback onAddTap,
  ) {
    return Container(
      height: 205,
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
              GestureDetector(
                onTap: onCardTap,
                child: Container(
                  height: 90,
                  width: 160,
                  padding: const EdgeInsets.all(10),
                  child: Image.asset(image, fit: BoxFit.contain),
                ),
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
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 2),

          const Text(
            "Veggies",
            style: TextStyle(color: Colors.grey, fontSize: 13),
          ),

          const SizedBox(height: 5),

          Text(
            price,
            style: const TextStyle(
              color: Colors.green,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 8),

          GestureDetector(
            onTap: onAddTap,
            child: Container(
              height: 30,
              width: 125,
              decoration: BoxDecoration(
                color: Colors.green,
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Center(
                child: Text(
                  "Add",
                  style: TextStyle(color: Colors.white, fontSize: 13),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
