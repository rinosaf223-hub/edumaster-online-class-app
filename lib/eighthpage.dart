import 'package:firstproject/ninthpage.dart';
import 'package:flutter/material.dart';

class Eighthpage extends StatelessWidget {
  const Eighthpage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => Ninthpage()),
          );
        },
        child: Icon(Icons.verified_user_rounded),
      ),
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 118, 66, 209),
        title: Text(
          'ListTile',
          style: TextStyle(
            decoration: TextDecoration.lineThrough,
            color: Colors.white,
            fontSize: 25,
          ),
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              children: [
                ListTile(
                  leading: CircleAvatar(
                    backgroundColor: const Color.fromARGB(255, 118, 66, 209),
                    child: Text(
                      '0',
                      style: TextStyle(color: Colors.white, fontSize: 18),
                    ),
                  ),
                  title: Text(
                    'Item 0',
                    style: TextStyle(color: Colors.black, fontSize: 18),
                  ),
                  subtitle: Text(
                    'Item description',
                    style: TextStyle(color: Colors.grey, fontSize: 18),
                  ),
                  trailing: Icon(Icons.more_vert, color: Colors.grey),
                ),
                ListTile(
                  leading: CircleAvatar(
                    backgroundColor: const Color.fromARGB(255, 118, 66, 209),
                    child: Text(
                      '1',
                      style: TextStyle(color: Colors.white, fontSize: 18),
                    ),
                  ),
                  title: Text(
                    'Item 1',
                    style: TextStyle(color: Colors.black, fontSize: 18),
                  ),
                  subtitle: Text(
                    'Item description',
                    style: TextStyle(color: Colors.grey, fontSize: 18),
                  ),
                  trailing: Icon(Icons.more_vert, color: Colors.grey),
                ),
                ListTile(
                  leading: CircleAvatar(
                    backgroundColor: const Color.fromARGB(255, 118, 66, 209),
                    child: Text(
                      '2',
                      style: TextStyle(color: Colors.white, fontSize: 18),
                    ),
                  ),
                  title: Text(
                    'Item 2',
                    style: TextStyle(color: Colors.black, fontSize: 18),
                  ),
                  subtitle: Text(
                    'Item description',
                    style: TextStyle(color: Colors.grey, fontSize: 18),
                  ),
                  trailing: Icon(Icons.more_vert, color: Colors.grey),
                ),
                ListTile(
                  leading: CircleAvatar(
                    backgroundColor: const Color.fromARGB(255, 118, 66, 209),
                    child: Text(
                      '3',
                      style: TextStyle(color: Colors.white, fontSize: 18),
                    ),
                  ),
                  title: Text(
                    'Item 3',
                    style: TextStyle(color: Colors.black, fontSize: 18),
                  ),
                  subtitle: Text(
                    'Item description',
                    style: TextStyle(color: Colors.grey, fontSize: 18),
                  ),
                  trailing: Icon(Icons.more_vert, color: Colors.grey),
                ),
                ListTile(
                  leading: CircleAvatar(
                    backgroundColor: const Color.fromARGB(255, 118, 66, 209),
                    child: Text(
                      '4',
                      style: TextStyle(color: Colors.white, fontSize: 18),
                    ),
                  ),
                  title: Text(
                    'Item 4',
                    style: TextStyle(color: Colors.black, fontSize: 18),
                  ),
                  subtitle: Text(
                    'Item description',
                    style: TextStyle(color: Colors.grey, fontSize: 18),
                  ),
                  trailing: Icon(Icons.more_vert, color: Colors.grey),
                ),
                ListTile(
                  leading: CircleAvatar(
                    backgroundColor: const Color.fromARGB(255, 118, 66, 209),
                    child: Text(
                      '5',
                      style: TextStyle(color: Colors.white, fontSize: 18),
                    ),
                  ),
                  title: Text(
                    'Item 5',
                    style: TextStyle(color: Colors.black, fontSize: 18),
                  ),
                  subtitle: Text(
                    'Item description',
                    style: TextStyle(color: Colors.grey, fontSize: 18),
                  ),
                  trailing: Icon(Icons.more_vert, color: Colors.grey),
                ),
                ListTile(
                  leading: CircleAvatar(
                    backgroundColor: const Color.fromARGB(255, 118, 66, 209),
                    child: Text(
                      '6',
                      style: TextStyle(color: Colors.white, fontSize: 18),
                    ),
                  ),
                  title: Text(
                    'Item 6',
                    style: TextStyle(color: Colors.black, fontSize: 18),
                  ),
                  subtitle: Text(
                    'Item description',
                    style: TextStyle(color: Colors.grey, fontSize: 18),
                  ),
                  trailing: Icon(Icons.more_vert, color: Colors.grey),
                ),
                ListTile(
                  leading: CircleAvatar(
                    backgroundColor: const Color.fromARGB(255, 118, 66, 209),
                    child: Text(
                      '7',
                      style: TextStyle(color: Colors.white, fontSize: 18),
                    ),
                  ),
                  title: Text(
                    'Item 7',
                    style: TextStyle(color: Colors.black, fontSize: 18),
                  ),
                  subtitle: Text(
                    'Item description',
                    style: TextStyle(color: Colors.grey, fontSize: 18),
                  ),
                  trailing: Icon(Icons.more_vert, color: Colors.grey),
                ),
                ListTile(
                  leading: CircleAvatar(
                    backgroundColor: const Color.fromARGB(255, 118, 66, 209),
                    child: Text(
                      '8',
                      style: TextStyle(color: Colors.white, fontSize: 18),
                    ),
                  ),
                  title: Text(
                    'Item 8',
                    style: TextStyle(color: Colors.black, fontSize: 18),
                  ),
                  subtitle: Text(
                    'Item description',
                    style: TextStyle(color: Colors.grey, fontSize: 18),
                  ),
                  trailing: Icon(Icons.more_vert, color: Colors.grey),
                ),
                ListTile(
                  leading: CircleAvatar(
                    backgroundColor: const Color.fromARGB(255, 118, 66, 209),
                    child: Text(
                      '9',
                      style: TextStyle(color: Colors.white, fontSize: 18),
                    ),
                  ),
                  title: Text(
                    'Item 9',
                    style: TextStyle(color: Colors.black, fontSize: 18),
                  ),
                  subtitle: Text(
                    'Item description',
                    style: TextStyle(color: Colors.grey, fontSize: 18),
                  ),
                  trailing: Icon(Icons.more_vert, color: Colors.grey),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
