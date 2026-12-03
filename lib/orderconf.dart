import 'package:flutter/material.dart';

class Orderconf extends StatelessWidget {
  const Orderconf({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Order Confirmed"),
        backgroundColor: Colors.orange,
      ),
      body: SafeArea(
        child: const Center(
          child: Text(
            "✅ Your order has been confirmed.\n\nWe have started preparing your order.",
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 22),
          ),
        ),
      ),
    );
  }
}
