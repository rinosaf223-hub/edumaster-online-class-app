import 'package:firstproject/educationapp/homescreen.dart';
import 'package:firstproject/educationapp/mycourse.dart';
import 'package:firstproject/educationapp/paysucai.dart';
import 'package:firstproject/educationapp/paysuccess.dart';
import 'package:firstproject/educationapp/profile.dart';
import 'package:flutter/material.dart';

class Paymai extends StatefulWidget {
  const Paymai({super.key});

  @override
  State<Paymai> createState() => _PaymaiState();
}

class _PaymaiState extends State<Paymai> {
  String selectedPayment = "Google Pay";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF5F6FA),

      appBar: AppBar(
        backgroundColor: Colors.deepOrange,
        title: const Text("Payment", style: TextStyle(color: Colors.white)),
      ),

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [
              const Text(
                "Order Summary",
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 20),

              Card(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
                child: const ListTile(
                  leading: Icon(
                    Icons.school,
                    color: Colors.deepOrange,
                    size: 40,
                  ),

                  title: Text(
                    "Artificial Intelligence",
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),

                  subtitle: Text("Instructor : Rahul Kumar"),

                  trailing: Text(
                    "1499",
                    style: TextStyle(
                      color: Colors.deepOrange,
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 30),

              const Text(
                "Select Payment Method",
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 20),

              paymentTile(Icons.account_balance_wallet, "Google Pay"),

              paymentTile(Icons.credit_card, "Credit / Debit Card"),

              paymentTile(Icons.account_balance, "Net Banking"),

              const Spacer(),

              Align(
                alignment: Alignment.center,
                child: SizedBox(
                  width: 220,
                  height: 55,

                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.deepOrange,
                    ),

                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const Paysucai(),
                        ),
                      );
                    },

                    child: const Text(
                      "PAY NOW",
                      style: TextStyle(fontSize: 18, color: Colors.white),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 0,
        selectedItemColor: Colors.deepOrange,
        unselectedItemColor: Colors.grey,

        onTap: (index) {
          if (index == 0) {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => const HomeScreen()),
            );
          }

          if (index == 1) {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const MyCoursesScreen()),
            );
          }

          if (index == 2) {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const ProfileScreen()),
            );
          }
        },

        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),

          BottomNavigationBarItem(
            icon: Icon(Icons.menu_book),
            label: "My Courses",
          ),

          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
        ],
      ),
    );
  }

  Widget paymentTile(IconData icon, String title) {
    return Card(
      child: ListTile(
        leading: Icon(icon, color: Colors.deepOrange),

        title: Text(title),

        trailing: Radio<String>(
          value: title,
          groupValue: selectedPayment,
          activeColor: Colors.deepOrange,

          onChanged: (value) {
            setState(() {
              selectedPayment = value!;
            });
          },
        ),

        onTap: () {
          setState(() {
            selectedPayment = title;
          });
        },
      ),
    );
  }
}
