import 'package:flutter/material.dart';

class Specialoffer extends StatelessWidget {
  const Specialoffer({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Special Offer"),
        backgroundColor: Colors.green,
      ),
      body: SafeArea(
        child: const Center(
          child: Text(
            "🎉 Today's Offer\n\nGet 20% OFF on all Fruits.\nOffer ends at 11:59 PM.",
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 22),
          ),
        ),
      ),
    );
  }
}
