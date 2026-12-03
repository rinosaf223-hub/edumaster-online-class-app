import 'package:firstproject/address.dart';
import 'package:firstproject/editpro.dart';
import 'package:firstproject/pay.dart';
import 'package:firstproject/twenteefive.dart';
import 'package:firstproject/twenteefour.dart';
import 'package:firstproject/twenteesix.dart';
import 'package:firstproject/twenteetwo.dart';
import 'package:flutter/material.dart';

class Twenteeseven extends StatelessWidget {
  const Twenteeseven({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromRGBO(247, 250, 245, 1),

      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              Container(
                height: 220,

                width: double.infinity,

                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      Color.fromRGBO(29, 107, 77, 1),
                      Color.fromRGBO(99, 185, 92, 1),
                    ],

                    begin: Alignment.topLeft,

                    end: Alignment.bottomRight,
                  ),

                  borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(35),

                    bottomRight: Radius.circular(35),
                  ),
                ),

                child: Stack(
                  children: [
                    Positioned(
                      top: 35,

                      left: 10,

                      child: IconButton(
                        icon: const Icon(
                          Icons.arrow_back_ios,
                          color: Colors.white,
                        ),

                        onPressed: () {
                          Navigator.pop(context);
                        },
                      ),
                    ),

                    Column(
                      children: [
                        const SizedBox(height: 50),

                        const Text(
                          "My Profile",

                          style: TextStyle(
                            color: Colors.white,

                            fontSize: 22,

                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 20),

                        Container(
                          margin: const EdgeInsets.symmetric(horizontal: 20),

                          padding: const EdgeInsets.all(12),

                          decoration: BoxDecoration(
                            color: Colors.white,

                            borderRadius: BorderRadius.circular(20),
                          ),

                          child: Row(
                            children: [
                              CircleAvatar(
                                radius: 30,

                                backgroundImage: AssetImage(
                                  "assets/images/profile.png",
                                ),
                              ),

                              const SizedBox(width: 15),

                              const Column(
                                crossAxisAlignment: CrossAxisAlignment.start,

                                children: [
                                  Text(
                                    "Fathima",

                                    style: TextStyle(
                                      fontSize: 18,

                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),

                                  Text(
                                    "fathima@gmail.com",

                                    style: TextStyle(color: Colors.grey),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              Container(
                margin: const EdgeInsets.symmetric(horizontal: 15),

                padding: const EdgeInsets.all(15),

                decoration: BoxDecoration(
                  color: const Color.fromRGBO(234, 247, 230, 1),

                  borderRadius: BorderRadius.circular(20),
                ),

                child: Row(
                  children: [
                    Container(
                      height: 45,

                      width: 45,

                      decoration: BoxDecoration(
                        color: Colors.white,

                        borderRadius: BorderRadius.circular(15),
                      ),

                      child: const Icon(
                        Icons.workspace_premium,

                        color: Colors.green,
                      ),
                    ),

                    const SizedBox(width: 15),

                    const Column(
                      crossAxisAlignment: CrossAxisAlignment.start,

                      children: [
                        Text(
                          "Fresh Member",

                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),

                        Text(
                          "Get more rewards & offers",

                          style: TextStyle(color: Colors.grey, fontSize: 12),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              const Padding(
                padding: EdgeInsets.only(left: 18),

                child: Align(
                  alignment: Alignment.centerLeft,

                  child: Text(
                    "Account",

                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ),
              ),

              const SizedBox(height: 10),

              GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const Editpro()),
                  );
                },

                child: profileBox(Icons.person_outline, "Edit Profile"),
              ),

              GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const Pay()),
                  );
                },

                child: profileBox(Icons.payment_outlined, "Payment Method"),
              ),

              GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const Address()),
                  );
                },

                child: profileBox(Icons.location_on_outlined, "Saved Address"),
              ),

              GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const Twenteesix()),
                  );
                },

                child: profileBox(Icons.shopping_bag_outlined, "My Orders"),
              ),

              const SizedBox(height: 15),

              GestureDetector(
                onTap: () {
                  Navigator.pushAndRemoveUntil(
                    context,

                    MaterialPageRoute(builder: (context) => const Twenteetwo()),

                    (route) => false,
                  );
                },

                child: Container(
                  height: 45,

                  width: 160,

                  decoration: BoxDecoration(
                    color: Colors.white,

                    borderRadius: BorderRadius.circular(25),

                    border: Border.all(color: Colors.green),
                  ),

                  child: const Row(
                    mainAxisAlignment: MainAxisAlignment.center,

                    children: [
                      Icon(Icons.logout, color: Colors.red, size: 20),

                      SizedBox(width: 8),

                      Text(
                        "Logout",

                        style: TextStyle(
                          color: Colors.red,

                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 30),
            ],
          ),
        ),
      ),

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 4,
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

  static Widget profileBox(IconData icon, String title) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 15, vertical: 6),

      padding: const EdgeInsets.all(12),

      decoration: BoxDecoration(
        color: Colors.white,

        borderRadius: BorderRadius.circular(15),
      ),

      child: Row(
        children: [
          Container(
            height: 40,

            width: 40,

            decoration: BoxDecoration(
              color: const Color.fromRGBO(234, 247, 230, 1),

              borderRadius: BorderRadius.circular(12),
            ),

            child: Icon(icon, color: Colors.green),
          ),

          const SizedBox(width: 15),

          Expanded(
            child: Text(
              title,

              style: const TextStyle(fontWeight: FontWeight.w500),
            ),
          ),

          const Icon(Icons.arrow_forward_ios, size: 15, color: Colors.grey),
        ],
      ),
    );
  }
}
