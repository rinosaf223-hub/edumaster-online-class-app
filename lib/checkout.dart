import 'package:firstproject/twenteetwo.dart';
import 'package:flutter/material.dart';

class Checkout extends StatefulWidget {
  const Checkout({super.key});

  @override
  State<Checkout> createState() => _CheckoutState();
}

class _CheckoutState extends State<Checkout> {
  int selectedPayment = 0;
  bool creditCard = false;
  bool wallet = false;
  bool cashOnDelivery = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color.fromRGBO(247, 250, 245, 1),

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
          "Checkout",
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),

        centerTitle: true,
      ),

      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.all(15),

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [
                Text(
                  "Delivery Address",

                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),

                SizedBox(height: 7),

                Container(
                  height: 75,
                  padding: EdgeInsets.all(10),

                  decoration: BoxDecoration(
                    color: Colors.white,

                    borderRadius: BorderRadius.circular(15),
                  ),

                  child: Row(
                    children: [
                      Container(
                        height: 35,

                        width: 35,

                        decoration: BoxDecoration(
                          color: Colors.green.shade100,

                          borderRadius: BorderRadius.circular(10),
                        ),

                        child: Icon(Icons.location_on, color: Colors.green),
                      ),

                      SizedBox(width: 10),

                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,

                        children: [
                          Text(
                            "Home",

                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),

                          SizedBox(height: 5),

                          Text(
                            "South Korea",

                            style: TextStyle(color: Colors.grey),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                SizedBox(height: 8),

                Text(
                  "Payment Method",

                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),

                SizedBox(height: 8),

                paymentBox(0, Icons.credit_card, "Credit Card"),

                paymentBox(1, Icons.account_balance_wallet, "Wallet"),

                paymentBox(2, Icons.money, "Cash On Delivery"),

                SizedBox(height: 10),
                Container(
                  margin: EdgeInsets.symmetric(horizontal: 15),

                  padding: EdgeInsets.all(12),

                  decoration: BoxDecoration(
                    color: Colors.white,

                    borderRadius: BorderRadius.circular(20),

                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.shade300,
                        blurRadius: 10,
                        offset: Offset(0, 5),
                      ),
                    ],
                  ),

                  child: Column(
                    children: [
                      Container(
                        height: 40,

                        width: 40,

                        decoration: BoxDecoration(
                          color: Colors.green.shade100,

                          shape: BoxShape.circle,
                        ),

                        child: Icon(Icons.check, color: Colors.green, size: 35),
                      ),

                      SizedBox(height: 8),

                      Text(
                        "Order Successful!",
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: Colors.green,
                        ),
                      ),

                      SizedBox(height: 8),

                      Text(
                        "Your order has been placed successfully.",
                        textAlign: TextAlign.center,
                        style: TextStyle(color: Colors.grey, fontSize: 14),
                      ),

                      SizedBox(height: 15),

                      Text(
                        "Order ID: #ORD-2025-001",
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),

                      SizedBox(height: 10),

                      GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => Twenteetwo(),
                            ),
                          );
                        },

                        child: Container(
                          height: 38,

                          width: double.infinity,

                          decoration: BoxDecoration(
                            color: Colors.green,

                            borderRadius: BorderRadius.circular(25),
                          ),

                          child: Center(
                            child: Text(
                              "Continue Shopping",

                              style: TextStyle(
                                color: Colors.white,

                                fontWeight: FontWeight.bold,
                              ),
                            ),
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
      ),
    );
  }

  Widget paymentBox(int index, IconData icon, String title) {
    return GestureDetector(
      onTap: () {
        setState(() {
          selectedPayment = index;
        });
      },
      child: Container(
        margin: EdgeInsets.only(bottom: 10),
        padding: EdgeInsets.all(15),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(15),
        ),
        child: Row(
          children: [
            Icon(icon, color: Colors.green),

            SizedBox(width: 15),

            Expanded(
              child: Text(title, style: TextStyle(fontWeight: FontWeight.bold)),
            ),

            Icon(
              selectedPayment == index
                  ? Icons.check_circle
                  : Icons.radio_button_unchecked,
              color: selectedPayment == index ? Colors.green : Colors.grey,
            ),
          ],
        ),
      ),
    );
  }

  Widget summary(String title, String price, {bool bold = false}) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 6),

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
            price,
            style: TextStyle(
              fontWeight: bold ? FontWeight.bold : FontWeight.normal,
            ),
          ),
        ],
      ),
    );
  }
}
