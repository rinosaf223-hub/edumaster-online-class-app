import 'package:flutter/material.dart';

class NextDeliveryPage extends StatelessWidget {
  const NextDeliveryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Next Delivery"),
        backgroundColor: Colors.orange,
      ),
      body: SafeArea(
        child: const Center(
          child: Text(
            "Your next delivery is scheduled for\nFriday\n4:00 PM",
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 22),
          ),
        ),
      ),
    );
  }
}
