import 'package:firstproject/educationapp/aiquiz6.dart';
import 'package:flutter/material.dart';

class Aivid6 extends StatelessWidget {
  const Aivid6({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF5F6FA),

      appBar: AppBar(
        backgroundColor: Colors.deepOrange,
        title: const Text("AI Video", style: TextStyle(color: Colors.white)),
      ),

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [
              Container(
                height: 220,
                width: double.infinity,

                decoration: BoxDecoration(
                  color: Colors.black87,
                  borderRadius: BorderRadius.circular(15),
                ),

                child: const Center(
                  child: Icon(
                    Icons.play_circle_fill,
                    size: 80,
                    color: Colors.white,
                  ),
                ),
              ),

              const SizedBox(height: 20),

              const Text(
                "Lesson 6 - AI Project Development",
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 10),

              const Text(
                "Duration : 40 Minutes",
                style: TextStyle(color: Colors.grey, fontSize: 17),
              ),

              const SizedBox(height: 20),

              const Text(
                "In this lesson you will learn how to create "
                "an AI project and implement AI solutions.",
                style: TextStyle(fontSize: 16),
              ),

              const SizedBox(height: 30),
              Center(
                child: SizedBox(
                  width: 200,
                  height: 55,

                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.deepOrange,
                    ),

                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const Aiquiz6(),
                        ),
                      );
                    },

                    child: const Text(
                      "Start Quiz",
                      style: TextStyle(color: Colors.white, fontSize: 18),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
