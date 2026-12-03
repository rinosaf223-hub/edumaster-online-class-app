import 'package:firstproject/educationapp/homescreen.dart';
import 'package:flutter/material.dart';

class Pycertificate extends StatelessWidget {
  const Pycertificate({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF5F6FA),

      appBar: AppBar(
        backgroundColor: Colors.deepOrange,
        title: const Text("Certificate", style: TextStyle(color: Colors.white)),
      ),

      body: SafeArea(
        child: SingleChildScrollView(
          child: Center(
            child: Padding(
              padding: const EdgeInsets.all(20),

              child: Column(
                children: [
                  // ===============================
                  // CERTIFICATE BOX
                  // ===============================
                  Container(
                    padding: const EdgeInsets.all(25),

                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: Colors.deepOrange, width: 2),
                    ),

                    child: Column(
                      mainAxisSize: MainAxisSize.min,

                      children: [
                        const Icon(
                          Icons.workspace_premium,
                          size: 90,
                          color: Colors.orange,
                        ),

                        const SizedBox(height: 20),

                        const Text(
                          "Certificate of Completion",
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 25),

                        const Text(
                          "This Certificate is Proudly\n"
                          "         Presented To",
                          style: TextStyle(fontSize: 17),
                        ),

                        const SizedBox(height: 12),

                        const Text(
                          "Fathima Rinosa",
                          style: TextStyle(
                            fontSize: 30,
                            fontWeight: FontWeight.bold,
                            color: Colors.deepOrange,
                          ),
                        ),

                        const SizedBox(height: 20),

                        const Text(
                          "For Successfully Completing",
                          style: TextStyle(fontSize: 17),
                        ),

                        const SizedBox(height: 10),

                        const Text(
                          "Python Programming\n"
                          "          Course",
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 28),

                        const Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,

                          children: [
                            Column(
                              children: [
                                Text(
                                  "Instructor",
                                  style: TextStyle(fontWeight: FontWeight.bold),
                                ),
                                Text("Miss.Priya Sharma"),
                              ],
                            ),

                            Column(
                              children: [
                                Text(
                                  "Date",
                                  style: TextStyle(fontWeight: FontWeight.bold),
                                ),
                                Text("15-08-2026"),
                              ],
                            ),
                          ],
                        ),

                        const SizedBox(height: 20),
                      ],
                    ),
                  ),

                  const SizedBox(height: 20),

                  // ===============================
                  // DOWNLOAD ICON BUTTON
                  // ===============================
                  SizedBox(
                    width: 40,
                    height: 40,

                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.deepOrange,

                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),

                        padding: EdgeInsets.zero,
                      ),

                      // DESIGN ONLY
                      onPressed: () {},

                      child: const Icon(
                        Icons.download,
                        color: Colors.white,
                        size: 25,
                      ),
                    ),
                  ),

                  const SizedBox(height: 8),

                  const Text(
                    "Download Certificate",
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: Colors.black87,
                    ),
                  ),

                  const SizedBox(height: 20),

                  // ===============================
                  // BACK TO HOME BUTTON
                  // ===============================
                  SizedBox(
                    width: 200,
                    height: 50,

                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.deepOrange,

                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),

                      onPressed: () {
                        Navigator.pushAndRemoveUntil(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const HomeScreen(),
                          ),
                          (route) => false,
                        );
                      },

                      child: const Text(
                        "Back to Home",
                        style: TextStyle(color: Colors.white, fontSize: 18),
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
