import 'package:flutter/material.dart';

class Homeedit extends StatelessWidget {
  const Homeedit({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF7FAF5),

      appBar: AppBar(
        backgroundColor: Colors.green,

        title: const Text(
          "Edit Address",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),

        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.white),

          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),

      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 20),

            Container(
              margin: const EdgeInsets.all(15),

              padding: const EdgeInsets.all(15),

              decoration: BoxDecoration(
                color: Colors.white,

                borderRadius: BorderRadius.circular(20),
              ),

              child: Column(
                children: [
                  TextField(
                    decoration: InputDecoration(
                      labelText: "Name",

                      prefixIcon: const Icon(Icons.person, color: Colors.green),

                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                    ),
                  ),

                  const SizedBox(height: 15),

                  TextField(
                    decoration: InputDecoration(
                      labelText: "Address",

                      prefixIcon: const Icon(
                        Icons.location_on,
                        color: Colors.green,
                      ),

                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                    ),
                  ),

                  const SizedBox(height: 15),

                  TextField(
                    decoration: InputDecoration(
                      labelText: "City",

                      prefixIcon: const Icon(
                        Icons.location_city,
                        color: Colors.green,
                      ),

                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            GestureDetector(
              onTap: () {
                Navigator.pop(context);
              },

              child: Container(
                height: 50,

                width: 200,

                decoration: BoxDecoration(
                  color: Colors.green,

                  borderRadius: BorderRadius.circular(25),
                ),

                child: const Center(
                  child: Text(
                    "Save Address",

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
    );
  }
}
