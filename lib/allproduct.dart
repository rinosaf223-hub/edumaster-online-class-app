import 'package:firstproject/apple.dart';
import 'package:firstproject/beef.dart';
import 'package:firstproject/brocoli.dart';
import 'package:firstproject/carrot.dart';
import 'package:firstproject/goat.dart';
import 'package:firstproject/octo.dart';
import 'package:firstproject/orange.dart';
import 'package:firstproject/prawn.dart';
import 'package:firstproject/twenteefive.dart';
import 'package:firstproject/twenteefour.dart';
import 'package:firstproject/twenteeseven.dart';
import 'package:firstproject/twenteesix.dart';
import 'package:flutter/material.dart';

class AllProducts extends StatefulWidget {
  const AllProducts({super.key});

  @override
  State<AllProducts> createState() => _AllProductsState();
}

class _AllProductsState extends State<AllProducts> {
  bool appleFav = false;
  bool orangeFav = false;

  bool broccoliFav = false;
  bool carrotFav = false;

  bool beefFav = false;
  bool muttonFav = false;

  bool prawnFav = false;
  bool octopusFav = false;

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
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        title: const Text(
          "All Products",
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
      ),

      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(12),
                child: Container(
                  height: 50,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade100,
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: const TextField(
                    decoration: InputDecoration(
                      border: InputBorder.none,
                      prefixIcon: Icon(Icons.search),
                      hintText: "Search Products",
                    ),
                  ),
                ),
              ),

              const Padding(
                padding: EdgeInsets.only(left: 12, bottom: 15),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    "Fresh Products",
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                  ),
                ),
              ),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  productCard(
                    context,
                    image: "assets/images/fru1.png",
                    name: "Apple",
                    type: "Fruit",
                    price: "₹230/kg",
                    favourite: appleFav,
                    onFavourite: () {
                      setState(() {
                        appleFav = !appleFav;
                      });
                    },
                    page: const Apple(),
                  ),
                  productCard(
                    context,
                    image: "assets/images/fru2.png",
                    name: "Orange",
                    type: "Fruit",
                    price: "₹80/kg",
                    favourite: orangeFav,
                    onFavourite: () {
                      setState(() {
                        orangeFav = !orangeFav;
                      });
                    },
                    page: const Orange(),
                  ),
                ],
              ),

              const SizedBox(height: 20),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  productCard(
                    context,
                    image: "assets/images/ima4.png",
                    name: "Broccoli",
                    type: "Veggies",
                    price: "₹230/kg",
                    favourite: broccoliFav,
                    onFavourite: () {
                      setState(() {
                        broccoliFav = !broccoliFav;
                      });
                    },
                    page: const Broccoli(),
                  ),
                  productCard(
                    context,
                    image: "assets/images/carrot.png",
                    name: "Carrot",
                    type: "Veggies",
                    price: "₹80/kg",
                    favourite: carrotFav,
                    onFavourite: () {
                      setState(() {
                        carrotFav = !carrotFav;
                      });
                    },
                    page: const Carrot(),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  productCard(
                    context,
                    image: "assets/images/mea1.png",
                    name: "Beef",
                    type: "Meat",
                    price: "₹230/kg",
                    favourite: beefFav,
                    onFavourite: () {
                      setState(() {
                        beefFav = !beefFav;
                      });
                    },
                    page: const Beef(),
                  ),
                  productCard(
                    context,
                    image: "assets/images/go.png",
                    name: "Mutton",
                    type: "Meat",
                    price: "₹600/kg",
                    favourite: muttonFav,
                    onFavourite: () {
                      setState(() {
                        muttonFav = !muttonFav;
                      });
                    },
                    page: const Goat(),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  productCard(
                    context,
                    image: "assets/images/sea1.png",
                    name: "Prawn",
                    type: "Seafood",
                    price: "₹230/kg",
                    favourite: prawnFav,
                    onFavourite: () {
                      setState(() {
                        prawnFav = !prawnFav;
                      });
                    },
                    page: const Prawn(),
                  ),
                  productCard(
                    context,
                    image: "assets/images/thi.png",
                    name: "Stingray ",
                    type: "Seafood",
                    price: "₹350/kg",
                    favourite: octopusFav,
                    onFavourite: () {
                      setState(() {
                        octopusFav = !octopusFav;
                      });
                    },
                    page: const Octo(),
                  ),
                ],
              ),

              const SizedBox(height: 20),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget productCard(
    BuildContext context, {
    required String image,
    required String name,
    required String type,
    required String price,
    required bool favourite,
    required VoidCallback onFavourite,
    required Widget page,
  }) {
    return GestureDetector(
      onTap: () {
        Navigator.push(context, MaterialPageRoute(builder: (context) => page));
      },
      child: Container(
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
                Container(
                  height: 90,
                  width: 160,
                  padding: const EdgeInsets.all(10),
                  child: Image.asset(image, fit: BoxFit.contain),
                ),

                Positioned(
                  right: 10,
                  top: 8,
                  child: GestureDetector(
                    onTap: () {
                      onFavourite();

                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const Twenteefour(),
                        ),
                      );
                    },
                    child: Icon(
                      favourite ? Icons.favorite : Icons.favorite_border,
                      color: favourite ? Colors.green : Colors.grey,
                      size: 22,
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

            Text(
              type,
              style: const TextStyle(color: Colors.grey, fontSize: 13),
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
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const Twenteefive()),
                );
              },
              child: Container(
                height: 30,
                width: 125,
                decoration: BoxDecoration(
                  color: Colors.green,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.shopping_cart, color: Colors.white, size: 16),
                    SizedBox(width: 5),
                    Text(
                      "Add",
                      style: TextStyle(color: Colors.white, fontSize: 13),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
