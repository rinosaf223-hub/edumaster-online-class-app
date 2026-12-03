import 'package:flutter/material.dart';

class TomorrowPage extends StatelessWidget {
  const TomorrowPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Tomorrow Delivery"),
        backgroundColor: Colors.green,
      ),
      body: SafeArea(
        child: const Center(
          child: Text(
            "Your delivery is scheduled for\nTomorrow\n10:00 AM - 12:00 PM",
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 22),
          ),
        ),
      ),
    );
  }
}
