import 'package:flutter/material.dart';

class Newarrive extends StatelessWidget {
  const Newarrive({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("New Arrivals"),
        backgroundColor: Colors.teal,
      ),
      body: SafeArea(
        child: const Center(
          child: Text(
            "🛒 New vegetables and fruits are now available.\n\nCheck them out today!",
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 22),
          ),
        ),
      ),
    );
  }
}
