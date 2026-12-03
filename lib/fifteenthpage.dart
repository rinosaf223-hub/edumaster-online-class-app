import 'package:flutter/material.dart';

class Fifteenthpage extends StatelessWidget {
  const Fifteenthpage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 226, 230, 235),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.only(top: 8.0),
                child: Row(
                  children: [
                    Column(
                      children: [
                        ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            shape: CircleBorder(),
                            backgroundColor: const Color.fromARGB(
                              255,
                              206,
                              222,
                              235,
                            ),
                          ),
                          onPressed: () {},
                          child: Icon(Icons.arrow_back),
                        ),
                      ],
                    ),
                    SizedBox(width: 70),
                    Column(
                      children: [
                        Text(
                          'All Courses',
                          style: TextStyle(
                            fontWeight: FontWeight.w700,
                            color: Colors.black,
                            fontSize: 18,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(width: 100),
                    Column(
                      children: [
                        ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            shape: CircleBorder(),
                            backgroundColor: const Color.fromARGB(
                              255,
                              206,
                              222,
                              235,
                            ),
                          ),
                          onPressed: () {},
                          child: Icon(Icons.filter_list),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(height: 30),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: TextField(
                  decoration: InputDecoration(
                    contentPadding: EdgeInsets.all(18),
                    fillColor: Colors.white,
                    filled: true,
                    prefixIcon: Icon(
                      Icons.search,
                      color: const Color.fromARGB(255, 68, 50, 116),
                    ),
                    hintText: 'Search for Courses',
                    hintStyle: TextStyle(color: Colors.grey),
                    suffixIcon: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(5),
                          color: const Color.fromARGB(255, 206, 222, 235),
                        ),
                        padding: const EdgeInsets.all(8.0),
                        child: Icon(
                          Icons.grid_view,
                          color: const Color.fromARGB(255, 68, 50, 116),
                          size: 14,
                        ),
                      ),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderSide: BorderSide(
                        color: const Color.fromARGB(255, 226, 224, 224),
                      ),
                      borderRadius: BorderRadius.circular(30),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide(
                        color: const Color.fromARGB(255, 226, 224, 224),
                      ),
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
                        color: Colors.blueAccent,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: Colors.grey.shade300,
                          width: 1,
                        ),
                      ),
                      child: Row(
                        children: [
                          Icon(Icons.check, color: Colors.white),
                          Text('All', style: TextStyle(color: Colors.white)),
                        ],
                      ),
                    ),
                    _buildStaticTabItem('programming'),
                    _buildStaticTabItem('design'),
                    _buildStaticTabItem('Business'),
                  ],
                ),
              ),

              Row(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text(
                      'Popular Courses',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  SizedBox(width: 130),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color.fromARGB(255, 206, 222, 235),
                    ),
                    onPressed: () {},
                    child: Row(
                      children: [
                        Icon(
                          Icons.menu_outlined,
                          color: const Color.fromARGB(255, 29, 72, 105),
                        ),
                        SizedBox(width: 4),
                        Text(
                          'Sort By',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: const Color.fromARGB(255, 29, 72, 104),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),

              Row(
                children: [
                  _buildContainer(
                    Colors.blueAccent,
                    Colors.blueAccent,
                    Colors.blueAccent,
                    '4.9',
                    'Flutter Developments',
                    'Build iOS and Android',
                    'apps with a single codeb...',
                    '25',
                    Icons.psychology,
                    const Color.fromARGB(255, 144, 169, 201),
                  ),

                  _buildContainer(
                    const Color.fromARGB(255, 79, 180, 131),
                    const Color.fromARGB(255, 79, 180, 131),
                    const Color.fromARGB(255, 79, 180, 131),

                    '4.8',
                    'Python Programming',
                    'Learn Python',
                    'programming from scratch.',
                    '18',
                    Icons.code,
                    const Color.fromARGB(146, 144, 169, 201),
                  ),
                ],
              ),
              SizedBox(height: 15),
              Row(
                children: [
                  _buildContainer(
                    const Color.fromARGB(213, 250, 94, 47),
                    Colors.deepOrange,
                    Colors.deepOrange,
                    '4.7',
                    'UI/UX Design',
                    'Design beautiful',
                    'user interfaces.',
                    '14',
                    Icons.brush,
                    const Color.fromARGB(73, 250, 94, 47),
                  ),

                  _buildContainer(
                    const Color.fromARGB(255, 137, 218, 255),
                    const Color.fromARGB(255, 137, 218, 255),
                    const Color.fromARGB(255, 137, 218, 255),
                    '4.6',
                    'Data Science',
                    'Learn data Science and ',
                    'Machine Learning',
                    '23',
                    Icons.analytics,
                    const Color.fromARGB(101, 137, 218, 255),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Visual widget construction template for the outline design pills
  Widget _buildStaticTabItem(String title) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: const Color.fromARGB(255, 226, 230, 235),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: const Color.fromARGB(255, 49, 101, 143),
          width: 1,
        ),
      ),
      child: Text(title),
    );
  }

  // Visual widget construction template for the outline design pills
  Widget _buildContainer(
    Color color,
    Color star,
    Color rate,
    String rating,
    String title,
    String subtitle,
    String secondsubtitle,
    String value,
    IconData icon,
    Color baground,
  ) {
    return Padding(
      padding: const EdgeInsets.only(left: 18.0),
      child: Container(
        height: 210,
        width: 170,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),

          boxShadow: [
            BoxShadow(color: baground, blurRadius: 10, spreadRadius: 1),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 85,
              width: 250,
              decoration: BoxDecoration(
                color: color,
                borderRadius: BorderRadius.only(
                  topRight: Radius.circular(20),
                  topLeft: Radius.circular(20),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Container(
                          height: 20,
                          width: 42,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.only(
                              bottomRight: Radius.circular(12),
                            ),
                            color: Colors.white,
                          ),
                          child: Padding(
                            padding: const EdgeInsets.only(
                              top: 3.0,
                              bottom: 3.0,
                              left: 8.0,
                            ),
                            child: Row(
                              children: [
                                Icon(Icons.star, color: star, size: 12),
                                Text(
                                  rating,
                                  style: TextStyle(
                                    color: rate,
                                    fontSize: 10,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 8),
                  Padding(
                    padding: const EdgeInsets.only(left: 120.0),
                    child: Row(
                      children: [Icon(icon, color: Colors.white, size: 35)],
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(left: 6.0, top: 6.0, bottom: 6.0),
              child: Text(
                title,
                style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(left: 6.0),
              child: Text(
                subtitle,
                style: TextStyle(fontSize: 13, fontWeight: FontWeight.w500),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(left: 6.0),
              child: Text(
                secondsubtitle,
                style: TextStyle(fontSize: 13, fontWeight: FontWeight.w500),
              ),
            ),
            SizedBox(height: 15),
            Padding(
              padding: const EdgeInsets.only(left: 6.0),
              child: Row(
                children: [
                  Icon(
                    Icons.alarm_outlined,
                    color: const Color.fromARGB(255, 55, 10, 133),
                    size: 14,
                  ),
                  SizedBox(width: 5),
                  Text(
                    '$value lessons',
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w200,
                      color: const Color.fromARGB(255, 55, 10, 133),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
