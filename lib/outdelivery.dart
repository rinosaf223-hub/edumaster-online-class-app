import 'package:flutter/material.dart';

class Outdelivery extends StatelessWidget {
  const Outdelivery({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Out For Delivery"),
        backgroundColor: Colors.blue,
      ),
      body: SafeArea(
        child: const Center(
          child: Text(
            "🚚 Your order is on the way.\n\nExpected arrival in 30 minutes.",
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 22),
          ),
        ),
      ),
    );
  }
}
