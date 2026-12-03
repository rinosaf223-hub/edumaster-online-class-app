import 'package:flutter/material.dart';

class Eighteenthpage extends StatelessWidget {
  const Eighteenthpage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              Container(
                height: 680,
                width: 370,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      const Color.fromARGB(197, 238, 236, 236),
                      Color.fromARGB(92, 160, 157, 158),
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.topRight,
                  ),
                ),

                child: Stack(
                  children: [
                    Image.asset(
                      "assets/images/mode.png",
                      height: 510,
                      width: 700,
                    ),
                    Positioned(
                      top: 18,
                      left: 18,
                      child: Container(
                        height: 42,
                        width: 42,
                        decoration: BoxDecoration(
                          color: const Color.fromARGB(73, 247, 239, 239),
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: const Color.fromARGB(106, 255, 255, 255),
                          ),
                        ),
                        child: const Icon(
                          Icons.arrow_back,
                          size: 18,
                          color: Colors.black,
                        ),
                      ),
                    ),
                    Positioned(
                      top: 18,
                      left: 270,
                      child: Container(
                        height: 42,
                        width: 42,
                        decoration: BoxDecoration(
                          color: const Color.fromARGB(57, 247, 239, 239),
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: const Color.fromARGB(106, 255, 255, 255),
                          ),
                        ),
                        child: const Icon(
                          Icons.share,
                          size: 18,
                          color: Colors.black,
                        ),
                      ),
                    ),
                    Positioned(
                      top: 18,
                      left: 318,
                      child: Container(
                        height: 42,
                        width: 42,
                        decoration: BoxDecoration(
                          color: const Color.fromARGB(57, 247, 239, 239),
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: const Color.fromARGB(106, 255, 255, 255),
                          ),
                        ),
                        child: const Icon(
                          Icons.favorite,
                          size: 18,
                          color: Color.fromARGB(220, 165, 113, 130),
                        ),
                      ),
                    ),
                    Positioned(
                      top: 300,
                      child: Container(
                        height: 370,
                        width: 368,
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [
                              Color.fromARGB(
                                246,
                                255,
                                255,
                                255,
                              ), // Top - more transparent
                              Color.fromARGB(174, 248, 246, 246), // Middle
                              Color.fromARGB(158, 241, 239, 239), // Bottom
                            ],
                          ),
                          borderRadius: const BorderRadius.only(
                            topLeft: Radius.circular(20),
                            topRight: Radius.circular(20),
                          ),
                        ),
                      ),
                    ),

                    Positioned(
                      top: 528,
                      left: 15,
                      child: Container(
                        height: 32,
                        width: 32,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                        ),
                        child: Image.asset("assets/images/men.png"),
                      ),
                    ),
                    Positioned(
                      top: 528,
                      left: 33,
                      child: Container(
                        height: 32,
                        width: 32,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                          border: Border.all(color: Colors.white),
                        ),
                        child: Image.asset("assets/images/male7.png"),
                      ),
                    ),
                    Positioned(
                      top: 528,
                      left: 50,
                      child: Container(
                        height: 32,
                        width: 32,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                        ),
                        child: Image.asset("assets/images/fema.png"),
                      ),
                    ),
                    const Positioned(
                      top: 533,
                      left: 85,
                      child: Text(
                        "152 likes | 14 reviews",
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    const Positioned(
                      top: 533,
                      left: 150,
                      child: Text(
                        "___________",
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),

                    Positioned(
                      top: 315,
                      left: 15,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: const Color.fromARGB(255, 250, 249, 249),
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(
                            color: const Color.fromARGB(106, 255, 255, 255),
                          ),
                        ),
                        child: const Row(
                          children: [
                            Icon(Icons.star, color: Colors.amber, size: 18),
                            SizedBox(width: 5),
                            Text(
                              "5.0",
                              style: TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const Positioned(
                      top: 352,
                      left: 15,
                      child: Text(
                        "ANNA KARA ",
                        style: TextStyle(
                          fontSize: 30,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ),
                    const Positioned(
                      top: 400,
                      left: 15,
                      child: Text(
                        "Anna Kara emphasizes the individuality of young women\n"
                        "who are not afraid to follow their desires. Every dress is\n"
                        "made to measure in line with the traditional dressmaking\n"
                        "practice. Everything is created in the studio in Krakow\n"
                        "from the initial sketches to the finished designs to the\n"
                        "hand-sewn patches and proprietary lace compositions.",
                        style: TextStyle(fontSize: 13),
                      ),
                    ),

                    Positioned(
                      top: 555,
                      left: 0,
                      right: 0,
                      child: SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Row(
                          children: [
                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Container(
                                width: 280,
                                height: 95,
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(15),
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.only(
                                        left: 13.0,
                                      ),
                                      child: Row(
                                        children: [
                                          Text(
                                            "Get +10 Score Points!",

                                            style: TextStyle(
                                              color: Colors.black,
                                              fontWeight: FontWeight.w700,
                                              fontSize: 15,
                                            ),
                                          ),
                                          SizedBox(width: 60),
                                          Image.asset(
                                            "assets/images/star.png",
                                            height: 44,
                                            width: 44,
                                          ),
                                        ],
                                      ),
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.only(
                                        left: 13.0,
                                      ),
                                      child: Text(
                                        "Explore the store and rate your\n"
                                        "Shopping Experience",
                                        style: TextStyle(
                                          color: Colors.black,
                                          fontWeight: FontWeight.w500,
                                          fontSize: 13,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),

                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Container(
                                width: 280,
                                height: 95,
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(15),
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.only(
                                        left: 13.0,
                                      ),
                                      child: Row(
                                        children: [
                                          Text(
                                            "Free Gift Score Points!",

                                            style: TextStyle(
                                              color: Colors.black,
                                              fontWeight: FontWeight.w700,
                                              fontSize: 15,
                                            ),
                                          ),
                                          SizedBox(width: 60),
                                          Image.asset(
                                            "assets/images/star.png",
                                            height: 44,
                                            width: 44,
                                          ),
                                        ],
                                      ),
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.only(
                                        left: 13.0,
                                      ),
                                      child: Text(
                                        "Elevate Your store and rate your\n"
                                        "Or more items Shop",
                                        style: TextStyle(
                                          color: Colors.black,
                                          fontWeight: FontWeight.w500,
                                          fontSize: 13,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
