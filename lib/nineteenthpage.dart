import 'package:firstproject/twenteenthpage.dart';
import 'package:firstproject/twenteeone.dart';
import 'package:flutter/material.dart';

class Nineteenthpage extends StatelessWidget {
  const Nineteenthpage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.only(left: 18.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Location', style: TextStyle(color: Colors.grey)),
                Row(
                  children: [
                    Icon(Icons.location_on, color: Colors.brown),
                    Text('New York,USA', style: TextStyle(color: Colors.black)),
                    Icon(
                      Icons.keyboard_arrow_down_outlined,
                      color: Colors.black,
                    ),
                    SizedBox(width: 199),
                    Container(
                      height: 35,
                      width: 35,
                      decoration: BoxDecoration(
                        color: const Color.fromARGB(94, 202, 200, 200),
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: const Color.fromARGB(185, 255, 255, 255),
                        ),
                      ),
                      child: Icon(Icons.notification_add, color: Colors.black),
                    ),
                  ],
                ),
                SizedBox(height: 15),
                Row(
                  children: [
                    SizedBox(
                      height: 50,
                      width: 320,
                      child: TextField(
                        decoration: InputDecoration(
                          fillColor: const Color.fromARGB(98, 255, 255, 255),
                          filled: true,
                          prefixIcon: Icon(
                            Icons.search,
                            color: Color.fromARGB(255, 146, 132, 128),
                          ),
                          hintText: 'Search',
                          hintStyle: TextStyle(color: Colors.grey),
                          enabledBorder: OutlineInputBorder(
                            borderSide: BorderSide(color: Colors.grey),

                            borderRadius: BorderRadius.circular(10),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderSide: BorderSide(color: Colors.grey),
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    SizedBox(
                      height: 50,
                      width: 50,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.brown,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                          padding: EdgeInsets.zero,
                        ),
                        onPressed: () {},
                        child: const Icon(
                          Icons.tune_rounded,
                          color: Colors.white,
                          size: 20,
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 26),
                Stack(
                  clipBehavior: Clip.none,
                  children: [
                    Positioned(
                      child: Container(
                        height: 180,
                        width: 370,
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(
                            colors: [
                              Color.fromARGB(55, 196, 170, 170),
                              Color.fromARGB(197, 241, 236, 236),
                            ],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                          borderRadius: const BorderRadius.only(
                            topLeft: Radius.circular(20),
                            topRight: Radius.circular(20),
                            bottomLeft: Radius.circular(20),
                            bottomRight: Radius.circular(20),
                          ),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Text(
                                  'New Collection',
                                  style: TextStyle(
                                    color: Colors.black,
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.only(left: 9.0),
                                child: Text(
                                  'Discount 50% for',
                                  style: TextStyle(color: Colors.grey),
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.only(left: 9.0),
                                child: Text(
                                  'the first transaction  ',
                                  style: TextStyle(color: Colors.grey),
                                ),
                              ),
                              SizedBox(height: 10),
                              SizedBox(
                                height: 35,
                                width: 100,
                                child: Padding(
                                  padding: const EdgeInsets.only(left: 13.0),
                                  child: ElevatedButton(
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: Colors.brown,
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(10),
                                      ),
                                      padding: EdgeInsets.zero,
                                    ),
                                    onPressed: () {},
                                    child: Text(
                                      'Shop Now',
                                      style: TextStyle(color: Colors.white),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    Positioned(
                      top: 15,
                      left: 160,
                      child: Image.asset("assets/images/fami.png", height: 165),
                    ),
                    Positioned(
                      top: 189,
                      left: 168,
                      child: Container(
                        height: 6,
                        width: 6,
                        decoration: BoxDecoration(
                          color: Colors.grey,
                          shape: BoxShape.circle,
                        ),
                      ),
                    ),
                    Positioned(
                      top: 189,
                      left: 150,
                      child: Container(
                        height: 6,
                        width: 6,
                        decoration: BoxDecoration(
                          color: const Color.fromARGB(255, 179, 176, 176),
                          shape: BoxShape.circle,
                        ),
                      ),
                    ),
                    Positioned(
                      top: 188,
                      left: 183,
                      child: Container(
                        height: 8,
                        width: 8,
                        decoration: BoxDecoration(
                          color: const Color.fromARGB(255, 75, 59, 53),
                          shape: BoxShape.circle,
                        ),
                      ),
                    ),
                    Positioned(
                      top: 189,
                      left: 200,
                      child: Container(
                        height: 6,
                        width: 6,
                        decoration: BoxDecoration(
                          color: Colors.grey,
                          shape: BoxShape.circle,
                        ),
                      ),
                    ),
                    Positioned(
                      top: 189,
                      left: 218,
                      child: Container(
                        height: 6,
                        width: 6,
                        decoration: BoxDecoration(
                          color: Colors.grey,
                          shape: BoxShape.circle,
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 25),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Row(
                    children: [
                      Text(
                        'Category',
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(width: 250),
                      Text(
                        'See All',
                        style: TextStyle(
                          color: Colors.grey,
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ),

                Row(
                  children: [
                    Column(
                      children: [
                        _buildContainer('assets/images/shirt.png'),
                        Text('T-Shirt'),
                      ],
                    ),
                    Column(
                      children: [
                        _buildContainer('assets/images/pant.png'),
                        Text('Pant'),
                      ],
                    ),
                    Column(
                      children: [
                        _buildContainer('assets/images/gown.png'),
                        Text('Dress'),
                      ],
                    ),
                    Column(
                      children: [
                        _buildContainer('assets/images/court.png'),
                        Text('Jacket'),
                      ],
                    ),
                  ],
                ),
                SizedBox(height: 10),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Row(
                    children: [
                      Text(
                        'Flash Sale',
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      SizedBox(width: 100),
                      Text(
                        'Closing in :',
                        style: TextStyle(
                          color: Colors.grey,
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      SizedBox(width: 4),
                      Container(
                        height: 23,
                        width: 24,
                        decoration: BoxDecoration(
                          color: const Color.fromARGB(50, 179, 161, 154),
                          shape: BoxShape.rectangle,
                          borderRadius: BorderRadius.circular(3),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.only(left: 4.0),
                          child: Text(
                            '02',
                            style: TextStyle(
                              color: const Color.fromARGB(255, 155, 127, 117),
                              fontSize: 13,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ),
                      SizedBox(width: 4),
                      Text(
                        ':',
                        style: TextStyle(
                          color: Colors.grey,
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      SizedBox(width: 4),
                      Container(
                        height: 23,
                        width: 24,
                        decoration: BoxDecoration(
                          color: const Color.fromARGB(50, 179, 161, 154),
                          shape: BoxShape.rectangle,
                          borderRadius: BorderRadius.circular(3),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.only(left: 4.0),
                          child: Text(
                            '12',
                            style: TextStyle(
                              color: const Color.fromARGB(255, 155, 127, 117),
                              fontSize: 13,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ),
                      SizedBox(width: 4),
                      Text(
                        ':',
                        style: TextStyle(
                          color: Colors.grey,
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      SizedBox(width: 4),
                      Container(
                        height: 23,
                        width: 24,
                        decoration: BoxDecoration(
                          color: const Color.fromARGB(49, 187, 172, 166),
                          shape: BoxShape.rectangle,
                          borderRadius: BorderRadius.circular(3),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.only(left: 4.0),
                          child: Text(
                            '56',
                            style: TextStyle(
                              color: const Color.fromARGB(255, 155, 127, 117),
                              fontSize: 13,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                DefaultTabController(
                  length: 4,
                  child: TabBar(
                    isScrollable: true,
                    tabAlignment: TabAlignment.start,
                    padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                    labelPadding: EdgeInsets.only(right: 8),
                    indicator: BoxDecoration(),
                    dividerColor: Colors.transparent,
                    tabs: [
                      _buildStaticTabItem('All', Colors.white, Colors.black),
                      SizedBox(width: 11),
                      _buildStaticTabItem('Newest', Colors.brown, Colors.white),
                      SizedBox(width: 11),
                      _buildStaticTabItem(
                        'popular',
                        Colors.white,
                        Colors.black,
                      ),
                      SizedBox(width: 11),
                      _buildStaticTabItem('Man', Colors.white, Colors.black),
                      SizedBox(width: 11),
                      _buildStaticTabItem('Women', Colors.white, Colors.black),
                    ],
                  ),
                ),

                SizedBox(height: 10),
                Stack(
                  clipBehavior: Clip.none,
                  children: [
                    Row(
                      children: [
                        GestureDetector(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => Twenteenthpage(),
                              ),
                            );
                          },

                          child: Container(
                            height: 180,
                            width: 170,
                            decoration: BoxDecoration(
                              gradient: const LinearGradient(
                                colors: [
                                  Color.fromARGB(197, 241, 236, 236),
                                  Color.fromARGB(92, 163, 103, 35),
                                ],
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                              ),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Image.asset("assets/images/head.png"),
                          ),
                        ),

                        const SizedBox(width: 15),

                        Container(
                          height: 180,
                          width: 170,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(20),
                            gradient: const LinearGradient(
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                              colors: [
                                Color(0xFFC1A597),
                                Color(0xFFB19587),
                                Color(0xFFC9AFA0),
                                Color(0xFFB79B8D),
                              ],
                              stops: [0.0, 0.35, 0.70, 1.0],
                            ),
                          ),
                          child: Image.asset("assets/images/boy.png"),
                        ),
                      ],
                    ),
                  ],
                ),
                SizedBox(height: 10),
                Row(
                  children: [
                    Container(
                      height: 180,
                      width: 170,
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [
                            Color.fromARGB(197, 241, 236, 236),
                            Color.fromARGB(92, 163, 103, 35),
                          ],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Image.asset("assets/images/wom1.png"),
                    ),

                    const SizedBox(width: 15),

                    Container(
                      height: 180,
                      width: 170,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20),
                        gradient: const LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [
                            Color(0xFFC1A597),
                            Color(0xFFB19587),
                            Color(0xFFC9AFA0),
                            Color(0xFFB79B8D),
                          ],
                          stops: [0.0, 0.35, 0.70, 1.0],
                        ),
                      ),
                      child: Image.asset("assets/images/wom2.png"),
                    ),
                  ],
                ),
                SizedBox(height: 30),
                Positioned(
                  bottom: -8,
                  left: 3,
                  child: Container(
                    height: 68,
                    width: 350,
                    decoration: BoxDecoration(
                      color: const Color(0xff1E1E2C),
                      borderRadius: BorderRadius.circular(40),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Container(
                          height: 52,
                          width: 52,
                          decoration: const BoxDecoration(
                            color: Colors.white,
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            Icons.home_filled,
                            color: Colors.brown,
                          ),
                        ),
                        const Icon(
                          Icons.shopping_bag_outlined,
                          color: Colors.white54,
                        ),
                        IconButton(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => Twenteeone(),
                              ),
                            );
                          },
                          icon: const Icon(
                            Icons.favorite_border,
                            color: Colors.white54,
                          ),
                        ),
                        const Icon(
                          Icons.chat_bubble_outline,
                          color: Colors.white54,
                        ),
                        const Icon(Icons.person_outline, color: Colors.white54),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 50),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildContainer(String path) {
    return Container(
      height: 95,
      width: 95,
      decoration: BoxDecoration(shape: BoxShape.circle),
      child: Image.asset(path),
    );
  }

  Widget _buildStaticTabItem(String title, Color word, Color words) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: word,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.grey, width: 1),
      ),
      child: Text(
        title,
        style: TextStyle(color: words, fontWeight: FontWeight.w500),
      ),
    );
  }
}
