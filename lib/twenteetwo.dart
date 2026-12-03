import 'package:firstproject/Twenteethree.dart';
import 'package:firstproject/allproduct.dart';
import 'package:firstproject/brocoli.dart';
import 'package:firstproject/brodetail.dart';
import 'package:firstproject/calendarpage.dart';
import 'package:firstproject/chicken.dart';
import 'package:firstproject/fruits.dart';
import 'package:firstproject/meats.dart';
import 'package:firstproject/mutton.dart';
import 'package:firstproject/notificationpage.dart';
import 'package:firstproject/orange.dart';
import 'package:firstproject/pumpkin.dart';
import 'package:firstproject/salmon.dart';
import 'package:firstproject/seafoods.dart';
import 'package:firstproject/snapper.dart';
import 'package:firstproject/twenteeeight.dart';
import 'package:firstproject/twenteefive.dart';
import 'package:firstproject/twenteefour.dart';
import 'package:firstproject/twenteeseven.dart';
import 'package:firstproject/twenteesix.dart';
import 'package:firstproject/veggis.dart';
import 'package:flutter/material.dart';

class Twenteetwo extends StatefulWidget {
  const Twenteetwo({super.key});

  @override
  State<Twenteetwo> createState() => _TwenteetwoState();
}

class _TwenteetwoState extends State<Twenteetwo> {
  bool isAvocadoFavourite = true;
  bool isBroccoliFavourite = false;
  bool isSnapperFavourite = false;
  bool isChickenFavourite = false;
  bool isDragonFavourite = false;
  bool isBellFavourite = false;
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
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 20,
                ),
                child: Row(
                  children: [
                    GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const Twenteeeight(),
                          ),
                        );
                      },
                      child: Container(
                        height: 40,
                        width: 40,
                        decoration: BoxDecoration(
                          color: Colors.green,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Icon(
                          Icons.location_on,
                          color: Colors.white,
                        ),
                      ),
                    ),

                    const SizedBox(width: 12),

                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: const [
                          Text(
                            "Deliver To",
                            style: TextStyle(color: Colors.grey, fontSize: 13),
                          ),
                          SizedBox(height: 3),
                          Text(
                            "Tuticorin ",
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),

                    GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const CalendarPage(),
                          ),
                        );
                      },
                      child: Container(
                        height: 45,
                        width: 45,
                        decoration: BoxDecoration(
                          color: Colors.grey.shade100,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Icon(Icons.calendar_today),
                      ),
                    ),

                    const SizedBox(width: 10),

                    Stack(
                      children: [
                        GestureDetector(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const NotificationPage(),
                              ),
                            );
                          },
                          child: Container(
                            height: 45,
                            width: 45,
                            decoration: BoxDecoration(
                              color: Colors.grey.shade100,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: const Icon(Icons.notifications_none),
                          ),
                        ),

                        Positioned(
                          right: 2,
                          top: 2,
                          child: Container(
                            alignment: Alignment.center,
                            height: 15,
                            width: 15,
                            decoration: const BoxDecoration(
                              color: Colors.red,
                              shape: BoxShape.circle,
                            ),
                            child: const Text(
                              "6",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 11,
                                fontWeight: FontWeight.bold,
                                height: 1,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(height: 15),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: Container(
                  height: 55,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade100,

                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: const TextField(
                      decoration: InputDecoration(
                        border: InputBorder.none,

                        prefixIcon: Icon(Icons.search),

                        hintText: "Search fresh products or brands",
                      ),
                    ),
                  ),
                ),
              ),
              SizedBox(height: 20),
              Padding(
                padding: const EdgeInsets.only(left: 13.0),
                child: Container(
                  height: 170,
                  width: 370,

                  decoration: BoxDecoration(
                    color: Color(0xff1D6B4D),
                    borderRadius: BorderRadius.circular(22),
                  ),

                  child: Stack(
                    children: [
                      Padding(
                        padding: EdgeInsets.all(20),

                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,

                          mainAxisAlignment: MainAxisAlignment.center,

                          children: [
                            Text(
                              "This week's fresh picks",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 22,
                                fontWeight: FontWeight.bold,
                              ),
                            ),

                            SizedBox(height: 5),

                            Text(
                              "100% organic delivered\nwithin 3 hours",
                              style: TextStyle(
                                color: Colors.white70,
                                fontSize: 14,
                              ),
                            ),

                            SizedBox(height: 15),

                            GestureDetector(
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => AllProducts(),
                                  ),
                                );
                              },
                              child: Container(
                                height: 35,
                                width: 75,
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: Center(
                                  child: Text(
                                    "Shop Now",
                                    style: TextStyle(
                                      color: Colors.black,
                                      fontSize: 12,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),

                      Positioned(
                        right: -8,

                        bottom: -22,

                        child: Image.asset(
                          "assets/images/fruitss.png",

                          height: 150,

                          width: 180,

                          fit: BoxFit.contain,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 15),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    height: 8,
                    width: 8,
                    decoration: const BoxDecoration(
                      color: Colors.green,
                      shape: BoxShape.circle,
                    ),
                  ),

                  const SizedBox(width: 5),

                  Container(
                    height: 8,
                    width: 8,
                    decoration: BoxDecoration(
                      color: Colors.grey.shade400,
                      shape: BoxShape.circle,
                    ),
                  ),

                  const SizedBox(width: 5),

                  Container(
                    height: 8,
                    width: 8,
                    decoration: BoxDecoration(
                      color: Colors.grey.shade400,
                      shape: BoxShape.circle,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 25),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,

                  children: [
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Text(
                        "Shop by Category",

                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),

                    GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const AllProducts(),
                          ),
                        );
                      },
                      child: Padding(
                        padding: const EdgeInsets.only(right: 13.0),
                        child: Text(
                          "See all",
                          style: TextStyle(
                            color: Colors.green,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 20),
              Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      categoryItem(context, "assets/images/in1.png", "Fruits"),

                      categoryItem(context, "assets/images/in2.png", "Veggies"),

                      categoryItem(context, "assets/images/in3.png", "Meats"),

                      categoryItem(context, "assets/images/in4.png", "Seafood"),
                    ],
                  ),
                ],
              ),
              SizedBox(height: 25),

              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text(
                    "Fresh Products",
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                ),
              ),

              SizedBox(height: 15),

              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Container(
                        height: 176,
                        width: 108,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(15),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.grey.shade200,
                              blurRadius: 5,
                            ),
                          ],
                        ),

                        child: Column(
                          children: [
                            Stack(
                              children: [
                                GestureDetector(
                                  onTap: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) => Twenteethree(),
                                      ),
                                    );
                                  },
                                  child: Container(
                                    height: 90,
                                    width: 100,
                                    padding: EdgeInsets.all(15),

                                    child: Image.asset(
                                      "assets/images/ava.png",
                                      fit: BoxFit.contain,
                                    ),
                                  ),
                                ),

                                Positioned(
                                  right: 1,
                                  top: 10,
                                  child: GestureDetector(
                                    onTap: () {
                                      setState(() {
                                        isAvocadoFavourite =
                                            !isAvocadoFavourite;
                                      });
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) =>
                                              Twenteefour(), // Your next page
                                        ),
                                      );
                                    },
                                    child: Icon(
                                      isAvocadoFavourite
                                          ? Icons.favorite
                                          : Icons.favorite_border,

                                      color: isAvocadoFavourite
                                          ? Colors.green
                                          : Colors.green,
                                    ),
                                  ),
                                ),
                              ],
                            ),

                            Text(
                              "Avacoda",
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.bold,
                              ),
                            ),

                            Text(
                              "Fruits",
                              style: TextStyle(color: Colors.grey),
                            ),

                            Text(
                              "\₹100/150kg",
                              style: TextStyle(
                                color: Colors.green,
                                fontWeight: FontWeight.bold,
                              ),
                            ),

                            SizedBox(height: 1),

                            GestureDetector(
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => Twenteefive(),
                                  ),
                                );
                              },
                              child: Container(
                                height: 23,
                                width: 70,
                                decoration: BoxDecoration(
                                  color: Colors.green,
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Icon(
                                      Icons.shopping_cart,
                                      color: Colors.white,
                                      size: 14,
                                    ),
                                    SizedBox(width: 5),
                                    Text(
                                      "Add",
                                      style: TextStyle(color: Colors.white),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(width: 1),

                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Container(
                        height: 176,
                        width: 108,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(15),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.grey.shade200,
                              blurRadius: 5,
                            ),
                          ],
                        ),

                        child: Column(
                          children: [
                            Stack(
                              children: [
                                GestureDetector(
                                  onTap: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) => Broccoli(),
                                      ),
                                    );
                                  },
                                  child: Container(
                                    height: 90,
                                    width: 100,
                                    padding: EdgeInsets.all(15),

                                    child: Image.asset(
                                      "assets/images/ima4.png",
                                      fit: BoxFit.contain,
                                    ),
                                  ),
                                ),

                                Positioned(
                                  right: 1,
                                  top: 10,
                                  child: GestureDetector(
                                    onTap: () {
                                      setState(() {
                                        isBroccoliFavourite =
                                            !isBroccoliFavourite;
                                      });
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) =>
                                              Twenteefour(), // Your next page
                                        ),
                                      );
                                    },
                                    child: Icon(
                                      isBroccoliFavourite
                                          ? Icons.favorite
                                          : Icons.favorite_border,
                                      color: Colors.green,
                                    ),
                                  ),
                                ),
                              ],
                            ),

                            Text(
                              "Broccoli",
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.bold,
                              ),
                            ),

                            Text(
                              "Veggies",
                              style: TextStyle(color: Colors.grey),
                            ),

                            Text(
                              "\₹230/150 kg",
                              style: TextStyle(
                                color: Colors.green,
                                fontWeight: FontWeight.bold,
                              ),
                            ),

                            SizedBox(height: 1),

                            GestureDetector(
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => Twenteefive(),
                                  ),
                                );
                              },
                              child: Container(
                                height: 23,
                                width: 70,
                                decoration: BoxDecoration(
                                  color: Colors.green,
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Icon(
                                      Icons.shopping_cart,
                                      color: Colors.white,
                                      size: 14,
                                    ),
                                    SizedBox(width: 5),
                                    Text(
                                      "Add",
                                      style: TextStyle(color: Colors.white),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(width: 1),
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Container(
                        height: 176,
                        width: 108,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(15),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.grey.shade200,
                              blurRadius: 5,
                            ),
                          ],
                        ),

                        child: Column(
                          children: [
                            Stack(
                              children: [
                                GestureDetector(
                                  onTap: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) => Snapper(),
                                      ),
                                    );
                                  },
                                  child: Container(
                                    height: 90,
                                    width: 100,
                                    padding: EdgeInsets.all(15),

                                    child: Image.asset(
                                      "assets/images/fa1.png",
                                      fit: BoxFit.contain,
                                    ),
                                  ),
                                ),

                                Positioned(
                                  right: 1,
                                  top: 10,
                                  child: GestureDetector(
                                    onTap: () {
                                      setState(() {
                                        isSnapperFavourite =
                                            !isSnapperFavourite;
                                      });

                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) => Twenteefour(),
                                        ),
                                      );
                                    },
                                    child: Icon(
                                      isSnapperFavourite
                                          ? Icons.favorite
                                          : Icons.favorite_border,
                                      color: Colors.green,
                                    ),
                                  ),
                                ),
                              ],
                            ),

                            Text(
                              "Snapper",
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.bold,
                              ),
                            ),

                            Text("Fish", style: TextStyle(color: Colors.grey)),

                            Text(
                              "\₹100/150kg",
                              style: TextStyle(
                                color: Colors.green,
                                fontWeight: FontWeight.bold,
                              ),
                            ),

                            SizedBox(height: 1),

                            GestureDetector(
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => Twenteefive(),
                                  ),
                                );
                              },
                              child: Container(
                                height: 23,
                                width: 70,
                                decoration: BoxDecoration(
                                  color: Colors.green,
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Icon(
                                      Icons.shopping_cart,
                                      color: Colors.white,
                                      size: 14,
                                    ),
                                    SizedBox(width: 5),
                                    Text(
                                      "Add",
                                      style: TextStyle(color: Colors.white),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 15),

              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Container(
                        height: 176,
                        width: 108,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(15),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.grey.shade200,
                              blurRadius: 5,
                            ),
                          ],
                        ),

                        child: Column(
                          children: [
                            Stack(
                              children: [
                                GestureDetector(
                                  onTap: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) => Chicken(),
                                      ),
                                    );
                                  },
                                  child: Container(
                                    height: 90,
                                    width: 100,
                                    padding: EdgeInsets.all(15),

                                    child: Image.asset(
                                      "assets/images/ima6.png",
                                      fit: BoxFit.contain,
                                    ),
                                  ),
                                ),

                                Positioned(
                                  right: 1,
                                  top: 10,
                                  child: GestureDetector(
                                    onTap: () {
                                      setState(() {
                                        isChickenFavourite =
                                            !isChickenFavourite;
                                      });

                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) => Twenteefour(),
                                        ),
                                      );
                                    },
                                    child: Icon(
                                      isChickenFavourite
                                          ? Icons.favorite
                                          : Icons.favorite_border,
                                      color: Colors.green,
                                    ),
                                  ),
                                ),
                              ],
                            ),

                            Text(
                              "Chicken",
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.bold,
                              ),
                            ),

                            Text("Meat", style: TextStyle(color: Colors.grey)),

                            Text(
                              "\₹140/150kg",
                              style: TextStyle(
                                color: Colors.green,
                                fontWeight: FontWeight.bold,
                              ),
                            ),

                            SizedBox(height: 1),

                            GestureDetector(
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => Twenteefive(),
                                  ),
                                );
                              },
                              child: Container(
                                height: 23,
                                width: 70,
                                decoration: BoxDecoration(
                                  color: Colors.green,
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Icon(
                                      Icons.shopping_cart,
                                      color: Colors.white,
                                      size: 14,
                                    ),
                                    SizedBox(width: 5),
                                    Text(
                                      "Add",
                                      style: TextStyle(color: Colors.white),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Container(
                        height: 176,
                        width: 108,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(15),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.grey.shade200,
                              blurRadius: 5,
                            ),
                          ],
                        ),

                        child: Column(
                          children: [
                            Stack(
                              children: [
                                GestureDetector(
                                  onTap: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) => Orange(),
                                      ),
                                    );
                                  },
                                  child: Container(
                                    height: 90,
                                    width: 100,
                                    padding: EdgeInsets.all(15),

                                    child: Image.asset(
                                      "assets/images/ora.png",
                                      fit: BoxFit.contain,
                                    ),
                                  ),
                                ),

                                Positioned(
                                  right: 1,
                                  top: 10,
                                  child: GestureDetector(
                                    onTap: () {
                                      setState(() {
                                        isDragonFavourite = !isDragonFavourite;
                                      });

                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) => Twenteefour(),
                                        ),
                                      );
                                    },
                                    child: Icon(
                                      isDragonFavourite
                                          ? Icons.favorite
                                          : Icons.favorite_border,
                                      color: Colors.green,
                                    ),
                                  ),
                                ),
                              ],
                            ),

                            Text(
                              "Orange",
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.bold,
                              ),
                            ),

                            Text(
                              "Fruits",
                              style: TextStyle(color: Colors.grey),
                            ),

                            Text(
                              "\₹230/150 kg",
                              style: TextStyle(
                                color: Colors.green,
                                fontWeight: FontWeight.bold,
                              ),
                            ),

                            SizedBox(height: 1),

                            GestureDetector(
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => Twenteefive(),
                                  ),
                                );
                              },
                              child: Container(
                                height: 23,
                                width: 70,
                                decoration: BoxDecoration(
                                  color: Colors.green,
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Icon(
                                      Icons.shopping_cart,
                                      color: Colors.white,
                                      size: 14,
                                    ),
                                    SizedBox(width: 5),
                                    Text(
                                      "Add",
                                      style: TextStyle(color: Colors.white),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Container(
                        height: 176,
                        width: 108,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(15),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.grey.shade200,
                              blurRadius: 5,
                            ),
                          ],
                        ),

                        child: Column(
                          children: [
                            Stack(
                              children: [
                                GestureDetector(
                                  onTap: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) => Pumpkin(),
                                      ),
                                    );
                                  },
                                  child: Container(
                                    height: 90,
                                    width: 100,
                                    padding: EdgeInsets.all(15),

                                    child: Image.asset(
                                      "assets/images/pump.png",
                                      fit: BoxFit.contain,
                                    ),
                                  ),
                                ),

                                Positioned(
                                  right: 1,
                                  top: 10,
                                  child: GestureDetector(
                                    onTap: () {
                                      setState(() {
                                        isBellFavourite = !isBellFavourite;
                                      });

                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) => Twenteefour(),
                                        ),
                                      );
                                    },
                                    child: Icon(
                                      isBellFavourite
                                          ? Icons.favorite
                                          : Icons.favorite_border,
                                      color: Colors.green,
                                    ),
                                  ),
                                ),
                              ],
                            ),

                            Text(
                              "Pumpkin ",
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.bold,
                              ),
                            ),

                            Text(
                              "Veggies",
                              style: TextStyle(color: Colors.grey),
                            ),

                            Text(
                              "\₹100/150kg",
                              style: TextStyle(
                                color: Colors.green,
                                fontWeight: FontWeight.bold,
                              ),
                            ),

                            SizedBox(height: 1),

                            GestureDetector(
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => Twenteefive(),
                                  ),
                                );
                              },
                              child: Container(
                                height: 23,
                                width: 70,
                                decoration: BoxDecoration(
                                  color: Colors.green,
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Icon(
                                      Icons.shopping_cart,
                                      color: Colors.white,
                                      size: 14,
                                    ),
                                    SizedBox(width: 5),
                                    Text(
                                      "Add",
                                      style: TextStyle(color: Colors.white),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget categoryItem(BuildContext context, String image, String title) {
    return GestureDetector(
      onTap: () {
        if (title == "Fruits") {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const Fruits()),
          );
        } else if (title == "Veggies") {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const Veggis()),
          );
        } else if (title == "Meats") {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const Meats()),
          );
        } else if (title == "Seafood") {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const Seafoods()),
          );
        }
      },

      child: Column(
        children: [
          Container(
            height: 60,
            width: 60,
            decoration: BoxDecoration(
              color: Colors.grey.shade100,
              borderRadius: BorderRadius.circular(15),
            ),
            child: Padding(
              padding: const EdgeInsets.all(8),
              child: Image.asset(image),
            ),
          ),

          const SizedBox(height: 5),

          Text(
            title,
            style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500),
          ),
        ],
      ),
    );
  }
}
