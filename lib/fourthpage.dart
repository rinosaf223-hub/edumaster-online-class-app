import 'package:firstproject/fifthpagd.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class Fourthpage extends StatelessWidget {
  const Fourthpage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset('assets/images/login.png', height: 120),
            SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: TextField(
                decoration: InputDecoration(
                  enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.lightBlueAccent),
                    borderRadius: BorderRadius.circular(50),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.lightBlueAccent),
                    borderRadius: BorderRadius.circular(50),
                  ),
                  counterText: '',
                  prefixIcon: Icon(Icons.email),
                  hintText: 'Username',
                  hintStyle: TextStyle(color: Colors.white),
                  fillColor: Colors.lightBlueAccent,
                  filled: true,
                ),
                cursorColor: Colors.white,
                style: TextStyle(fontSize: 15, color: Colors.black),
                inputFormatters: [
                  FilteringTextInputFormatter.singleLineFormatter,
                ],
                obscureText: false,
                readOnly: false,
              ),
            ),
            SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: TextField(
                decoration: InputDecoration(
                  enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.lightBlueAccent),
                    borderRadius: BorderRadius.circular(50),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.lightBlueAccent),
                    borderRadius: BorderRadius.circular(50),
                  ),
                  counterText: '',
                  prefixIcon: Icon(Icons.email),
                  hintText: 'Password',
                  suffixIcon: Icon(Icons.visibility_off),
                  hintStyle: TextStyle(color: Colors.white),
                  fillColor: Colors.lightBlueAccent,
                  filled: true,
                ),
                cursorColor: Colors.white,
                style: TextStyle(fontSize: 15, color: Colors.black),
                inputFormatters: [
                  FilteringTextInputFormatter.singleLineFormatter,
                ],
                obscureText: false,
                readOnly: false,
              ),
            ),
            SizedBox(height: 20),
            SizedBox(
              height: 40,
              width: 400,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => Fifthpage()),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blueAccent,
                ),
                child: Text(
                  'Login',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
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
