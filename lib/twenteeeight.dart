import 'package:flutter/material.dart';

class Twenteeeight extends StatelessWidget {
  const Twenteeeight({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade200,

      body: SafeArea(
        child: Stack(
          children: [
            Positioned(
              top: -70,

              left: 0,

              right: 0,

              child: Container(
                height: 450,

                width: double.infinity,

                child: Image.asset("assets/images/map.png", fit: BoxFit.cover),
              ),
            ),

            Positioned(
              top: 45,

              left: 20,

              child: Container(
                height: 40,

                width: 40,

                decoration: BoxDecoration(
                  color: Colors.white,

                  borderRadius: BorderRadius.circular(12),
                ),

                child: IconButton(
                  icon: const Icon(Icons.arrow_back_ios, size: 18),

                  onPressed: () {
                    Navigator.pop(context);
                  },
                ),
              ),
            ),

            const Positioned(
              top: 55,

              left: 100,

              child: Text(
                "Location Map",

                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
            ),

            Positioned(
              top: 120,

              right: 70,

              child: Container(
                height: 35,

                width: 35,

                decoration: const BoxDecoration(
                  color: Colors.green,

                  shape: BoxShape.circle,
                ),

                child: const Icon(Icons.person, color: Colors.white),
              ),
            ),

            Positioned(
              bottom: 120,

              left: 15,

              right: 15,

              child: Container(
                padding: const EdgeInsets.all(12),

                decoration: BoxDecoration(
                  color: Colors.white,

                  borderRadius: BorderRadius.circular(25),
                ),

                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,

                  children: [
                    const Text(
                      "Shipping details",

                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 15),

                    Row(
                      children: [
                        Container(
                          height: 60,

                          width: 60,

                          decoration: BoxDecoration(
                            color: Colors.green.shade50,

                            borderRadius: BorderRadius.circular(15),
                          ),

                          child: Image.asset("assets/images/veggi.png"),
                        ),

                        const SizedBox(width: 15),

                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,

                          children: [
                            const Text(
                              "Fresh Vegetable (1KG)",

                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),

                            const Text(
                              "\$750.00/kg",

                              style: TextStyle(
                                color: Colors.grey,
                                fontSize: 12,
                              ),
                            ),

                            const Text(
                              "\$750.20 (Paid)",

                              style: TextStyle(
                                color: Colors.green,

                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            Positioned(
              bottom: 20,

              left: 15,

              right: 15,

              child: Container(
                padding: const EdgeInsets.all(8),

                decoration: BoxDecoration(
                  color: const Color.fromRGBO(34, 34, 34, 1),

                  borderRadius: BorderRadius.circular(20),
                ),

                child: Row(
                  children: [
                    CircleAvatar(
                      radius: 22,

                      backgroundImage: AssetImage(
                        "assets/images/deliveryboy.png",
                      ),
                    ),

                    const SizedBox(width: 15),

                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,

                        children: [
                          Text(
                            "Mahmud Hasan",

                            style: TextStyle(
                              color: Colors.white,

                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          Text(
                            "Food Courier",

                            style: TextStyle(
                              color: Colors.white70,
                              fontSize: 12,
                            ),
                          ),

                          Text("★★★★★", style: TextStyle(color: Colors.orange)),
                        ],
                      ),
                    ),

                    Container(
                      height: 38,

                      width: 38,

                      decoration: const BoxDecoration(
                        color: Colors.green,

                        shape: BoxShape.circle,
                      ),

                      child: const Icon(Icons.phone, color: Colors.white),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
