import 'package:firstproject/secondpage.dart';
import 'package:flutter/material.dart';

class Firstpage extends StatefulWidget {
  const Firstpage({super.key});

  @override
  State<Firstpage> createState() => _FirstpageState();
}

class _FirstpageState extends State<Firstpage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        leading: Icon(Icons.menu, color: Colors.white, size: 30),
        title: Text(
          "welcome to flutter ",
          style: TextStyle(color: Colors.white),
        ),
        centerTitle: true,
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 8.0),
            child: IconButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => Secondpage()),
                );
              },
              icon: Icon(Icons.settings, color: Colors.white),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(right: 8.0),
            child: Icon(Icons.settings, color: Colors.white),
          ),
        ],
      ),
      body: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Column(children: [Icon(Icons.home), Text('home')]),
                Column(children: [Icon(Icons.settings), Text('settings')]),
                Column(children: [Icon(Icons.alarm), Text('alarm')]),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Column(children: [Icon(Icons.home), Text('home')]),
                Column(children: [Icon(Icons.settings), Text('settings')]),
                Column(children: [Icon(Icons.alarm), Text('alarm')]),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Column(children: [Icon(Icons.home), Text('home')]),
                Column(children: [Icon(Icons.settings), Text('settings')]),
                Column(children: [Icon(Icons.alarm), Text('alarm')]),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
