import 'package:flutter/material.dart';

class Orderdeliverd extends StatelessWidget {
  const Orderdeliverd({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Order Delivered"),
        backgroundColor: Colors.green,
      ),
      body: SafeArea(
        child: const Center(
          child: Text(
            "🎉 Your order has been delivered successfully.\n\nThank you for shopping with us!",
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 22),
          ),
        ),
      ),
    );
  }
}
