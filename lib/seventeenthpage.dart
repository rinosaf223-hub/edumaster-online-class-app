import 'package:flutter/material.dart';

class Seventeenthpage extends StatelessWidget {
  const Seventeenthpage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 30),
            Padding(
              padding: const EdgeInsets.only(left: 18.0, right: 18, bottom: 10),
              child: TextField(
                decoration: InputDecoration(
                  fillColor: const Color.fromARGB(99, 224, 223, 223),
                  filled: true,
                  prefixIcon: Icon(Icons.search, color: Colors.black),
                  hintText: 'Search ',
                  hintStyle: TextStyle(color: Colors.black),

                  enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.transparent),
                    borderRadius: BorderRadius.circular(30),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.transparent),
                    borderRadius: BorderRadius.circular(30),
                  ),
                ),
              ),
            ),

            DefaultTabController(
              length: 4,
              child: TabBar(
                isScrollable: true,
                tabAlignment: TabAlignment.start,
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
                labelPadding: const EdgeInsets.only(right: 8),
                //Remove the Slider!
                indicator: const BoxDecoration(),
                indicatorSize: TabBarIndicatorSize.tab,
                dividerColor: Colors.transparent,

                tabs: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: const Color.fromARGB(255, 243, 193, 210),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: Colors.grey.shade300, width: 1),
                    ),
                    child: const Text(
                      'All',
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                  _buildStaticTabItem('Home'),
                  _buildStaticTabItem('Clothes'),
                  _buildStaticTabItem('Assessories'),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Container(
                height: 340,
                width: 350,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      const Color.fromARGB(255, 211, 209, 209),
                      Color.fromARGB(92, 158, 138, 145),
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Stack(
                  children: [
                    // Image
                    Image.asset(
                      "assets/images/pics.png",
                      height: 320,
                      width: 350,
                    ),

                    // Rating Box
                    Positioned(
                      top: 15,
                      left: 15,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(20),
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

                    // Favourite Icon
                    Positioned(
                      top: 15,
                      right: 15,
                      child: SizedBox(
                        height: 40,
                        width: 40,
                        child: ElevatedButton(
                          onPressed: () {},
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color.fromARGB(
                              195,
                              250,
                              248,
                              249,
                            ),
                            shape: const CircleBorder(),
                            // Shadow
                            padding: EdgeInsets.zero,
                          ),
                          child: Icon(
                            Icons.favorite,
                            size: 22,
                            color: const Color.fromARGB(220, 165, 113, 130),
                          ),
                        ),
                      ),
                    ),

                    // Bottom White Container
                    Positioned(
                      top: 200,
                      child: Container(
                        height: 140,
                        width: 350,
                        decoration: BoxDecoration(
                          color: Color.fromARGB(184, 250, 248, 248),

                          // Bottom
                          borderRadius: const BorderRadius.only(
                            bottomLeft: Radius.circular(20),
                            bottomRight: Radius.circular(20),
                          ),
                        ),
                      ),
                    ),
                    Positioned(
                      bottom: 80,
                      right: 15,
                      child: Row(
                        children: const [
                          Icon(
                            Icons.favorite,
                            color: Color.fromARGB(255, 165, 113, 130),
                            size: 18,
                          ),
                          SizedBox(width: 4),
                          Text(
                            "152",
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),

                          SizedBox(width: 18),

                          Icon(
                            Icons.chat_bubble,
                            color: Color.fromARGB(255, 165, 113, 130),
                            size: 18,
                          ),
                          SizedBox(width: 4),
                          Text(
                            "14",
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                    ),
                    // Title
                    const Positioned(
                      top: 215,
                      left: 15,
                      child: Text(
                        "ANNA KARA ",
                        style: TextStyle(
                          fontSize: 30,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ),

                    // Description
                    const Positioned(
                      top: 265,
                      left: 15,
                      child: Text(
                        "Anna Kara emphasizes the individuality of young\n"
                        "women who are not afraid to follow their desires...",
                        style: TextStyle(fontSize: 13),
                      ),
                    ),

                    // Likes & Comments
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Container(
                height: 332,
                width: 350,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      const Color.fromARGB(255, 218, 216, 216),
                      Color.fromARGB(92, 223, 219, 220),
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.topRight,
                  ),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Stack(
                  children: [
                    // Image
                    Image.asset(
                      'assets/images/img.png',
                      height: 233,
                      width: 350,
                    ),

                    // Rating Box
                    Positioned(
                      top: 15,
                      left: 15,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(20),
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

                    // Favourite Icon
                    Positioned(
                      top: 15,
                      right: 15,
                      child: SizedBox(
                        height: 40,
                        width: 40,
                        child: ElevatedButton(
                          onPressed: () {},
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color.fromARGB(
                              214,
                              255,
                              255,
                              255,
                            ),
                            shape: const CircleBorder(),
                            // Shadow
                            padding: EdgeInsets.zero,
                          ),
                          child: Icon(
                            Icons.favorite,
                            size: 22,
                            color: const Color.fromARGB(220, 165, 113, 130),
                          ),
                        ),
                      ),
                    ),

                    // Bottom White Container
                    Positioned(
                      top: 210,
                      child: Container(
                        height: 130,
                        width: 350,
                        decoration: const BoxDecoration(
                          gradient: LinearGradient(
                            colors: [
                              Color.fromARGB(255, 211, 209, 209),
                              Color.fromARGB(31, 173, 163, 167),
                            ],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                          borderRadius: BorderRadius.only(
                            bottomLeft: Radius.circular(20),
                            bottomRight: Radius.circular(20),
                          ),
                        ),
                      ),
                    ),
                    Positioned(
                      bottom: 80,
                      right: 15,
                      child: Row(
                        children: const [
                          Icon(
                            Icons.favorite,
                            color: Color.fromARGB(255, 165, 113, 130),
                            size: 18,
                          ),
                          SizedBox(width: 4),
                          Text(
                            "280",
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),

                          SizedBox(width: 18),

                          Icon(
                            Icons.chat_bubble,
                            color: Color.fromARGB(255, 165, 113, 130),
                            size: 18,
                          ),
                          SizedBox(width: 4),
                          Text(
                            "360",
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                    ),
                    Positioned(
                      top: 168,
                      right: 160,
                      child: SizedBox(
                        height: 60,
                        width: 60,
                        child: ElevatedButton(
                          onPressed: () {},
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color.fromARGB(
                              255,
                              248,
                              189,
                              208,
                            ),
                            shape: const CircleBorder(),
                            // Shadow
                            padding: EdgeInsets.zero,
                          ),
                          child: Icon(
                            Icons.menu,
                            size: 22,
                            color: Colors.black,
                          ),
                        ),
                      ),
                    ),
                    // Title
                    const Positioned(
                      top: 215,
                      left: 15,
                      child: Text(
                        "GUCCI ",
                        style: TextStyle(
                          fontSize: 30,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ),

                    // Likes & Comments
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Visual widget construction template for the outline design pills
  Widget _buildStaticTabItem(String title) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: const Color.fromARGB(146, 158, 158, 158),
          width: 1,
        ),
      ),
      child: Text(
        title,
        style: const TextStyle(
          color: Colors.black,
          fontSize: 13,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }

  // Visual widget construction template for the outline design pills
}
