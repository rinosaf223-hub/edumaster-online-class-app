import 'package:firstproject/twenteefive.dart';
import 'package:firstproject/twenteefour.dart';
import 'package:firstproject/twenteeseven.dart';
import 'package:firstproject/twenteesix.dart';
import 'package:firstproject/twenteetwo.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';

final ImagePicker picker = ImagePicker();
File? selectedImage;

class Apple extends StatefulWidget {
  const Apple({super.key});

  @override
  State<Apple> createState() => _TwenteethreeState();
}

class _TwenteethreeState extends State<Apple> {
  bool isFavourite = false;
  Future<void> openCamera() async {
    final XFile? photo = await picker.pickImage(source: ImageSource.camera);
    if (photo != null) {
      setState(() {
        selectedImage = File(photo.path);
      });
    }
  }

  Future<void> openGallery() async {
    final XFile? photo = await picker.pickImage(source: ImageSource.gallery);
    if (photo != null) {
      setState(() {
        selectedImage = File(photo.path);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color.fromRGBO(247, 250, 245, 1),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 0,
        selectedItemColor: Colors.green,
        unselectedItemColor: Colors.grey,
        type: BottomNavigationBarType.fixed,

        items: [
          BottomNavigationBarItem(
            icon: IconButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => Twenteetwo()),
                );
              },
              icon: Icon(Icons.home),
            ),
            label: "Home",
          ),
          BottomNavigationBarItem(
            icon: IconButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => Twenteefour()),
                );
              },
              icon: Icon(Icons.favorite_outline),
            ),
            label: "Wishlist",
          ),
          BottomNavigationBarItem(
            icon: IconButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => Twenteefive()),
                );
              },
              icon: Icon(Icons.shopping_cart_outlined),
            ),
            label: "Cart",
          ),
          BottomNavigationBarItem(
            icon: IconButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => Twenteesix()),
                );
              },
              icon: Icon(Icons.receipt_long),
            ),
            label: "Orders",
          ),
          BottomNavigationBarItem(
            icon: IconButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => Twenteeseven()),
                );
              },
              icon: Icon(Icons.person_outline),
            ),
            label: "Profile",
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  ElevatedButton(onPressed: openCamera, child: Text('Camera')),
                  ElevatedButton(
                    onPressed: openGallery,
                    child: Text('Gallery'),
                  ),
                ],
              ),
              selectedImage != null
                  ? Image.file(selectedImage!, height: 200)
                  : Text('No image selected'),
              Stack(
                children: [
                  Container(
                    height: 280,
                    width: double.infinity,

                    margin: const EdgeInsets.all(8),

                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [
                          Color(0xffDFF7D8),
                          Color.fromARGB(255, 215, 219, 212),
                        ],

                        begin: Alignment.topLeft,

                        end: Alignment.bottomRight,
                      ),

                      borderRadius: const BorderRadius.only(
                        bottomLeft: Radius.circular(45),

                        bottomRight: Radius.circular(45),
                      ),
                    ),

                    child: Stack(
                      alignment: Alignment.center,

                      children: [
                        Align(
                          alignment: const Alignment(0, 0.1),

                          child: Image.network(
                            'https://thumbs.dreamstime.com/b/red-apple-isolated-clipping-path-19130134.jpg',

                            height: 230,

                            width: 230,

                            fit: BoxFit.contain,
                          ),
                        ),
                      ],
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

                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: GestureDetector(
                        onTap: () {
                          Navigator.pop(context);
                        },
                        child: const Icon(Icons.arrow_back),
                      ),
                    ),
                  ),

                  Positioned(
                    top: 45,

                    right: 20,

                    child: Container(
                      height: 40,

                      width: 40,

                      decoration: BoxDecoration(
                        color: Colors.white,

                        borderRadius: BorderRadius.circular(10),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.grey.shade300,
                            blurRadius: 10,
                          ),
                        ],
                      ),

                      child: GestureDetector(
                        onTap: () {
                          setState(() {
                            isFavourite = !isFavourite;
                          });

                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => Twenteefour(),
                            ),
                          );
                        },
                        child: Icon(
                          isFavourite ? Icons.favorite : Icons.favorite_border,
                          color: isFavourite ? Colors.green : Colors.grey,
                        ),
                      ),
                    ),
                  ),
                ],
              ),

              SizedBox(height: 20),

              Center(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,

                  children: [
                    Container(
                      height: 5,

                      width: 30,

                      decoration: BoxDecoration(
                        color: Colors.green,

                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),

                    SizedBox(width: 8),

                    Container(
                      height: 5,

                      width: 18,

                      decoration: BoxDecoration(
                        color: Colors.grey.shade300,

                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    SizedBox(width: 8),
                    Container(
                      height: 5,

                      width: 13,

                      decoration: BoxDecoration(
                        color: Colors.grey.shade300,

                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ],
                ),
              ),

              SizedBox(height: 20),

              Padding(
                padding: EdgeInsets.all(15),

                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,

                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.center,

                      children: [
                        Text(
                          "Fresh Red \nApple",
                          style: TextStyle(
                            fontSize: 25,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        Row(
                          children: [
                            Container(
                              height: 35,
                              width: 35,

                              decoration: BoxDecoration(
                                color: Colors.green,
                                borderRadius: BorderRadius.circular(8),
                              ),

                              child: Icon(
                                Icons.remove,
                                color: Colors.white,
                                size: 18,
                              ),
                            ),

                            SizedBox(width: 8),

                            Text(
                              "2 Kg",
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),

                            SizedBox(width: 8),

                            Container(
                              height: 35,
                              width: 35,

                              decoration: BoxDecoration(
                                color: Colors.green,
                                borderRadius: BorderRadius.circular(8),
                              ),

                              child: Icon(
                                Icons.add,
                                color: Colors.white,
                                size: 18,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),

                    SizedBox(height: 10),

                    Row(
                      children: [
                        Text(
                          "\₹600.55",

                          style: TextStyle(
                            color: Colors.green,

                            fontSize: 22,

                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        Text(" /1 kg", style: TextStyle(color: Colors.grey)),
                      ],
                    ),

                    SizedBox(height: 15),

                    Row(
                      children: [
                        Icon(Icons.star, color: Colors.orange),

                        Icon(Icons.star, color: Colors.orange),

                        Icon(Icons.star, color: Colors.orange),

                        Icon(Icons.star, color: Colors.orange),

                        Icon(Icons.star_border, color: Colors.grey),

                        SizedBox(width: 8),

                        Text("(4.4)", style: TextStyle(color: Colors.grey)),
                      ],
                    ),

                    SizedBox(height: 20),

                    Text(
                      "Description",

                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    SizedBox(height: 8),

                    Text(
                      "Fresh apples are rich in fiber and vitamins. "
                      "Perfect for healthy snacks.",

                      style: TextStyle(color: Colors.grey, height: 1.5),
                    ),

                    SizedBox(height: 25),

                    Text(
                      "Similar Product",

                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    SizedBox(height: 15),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,

                      children: [
                        Container(
                          height: 75,
                          width: 75,

                          decoration: BoxDecoration(
                            color: Colors.green.shade50,
                            borderRadius: BorderRadius.circular(15),
                          ),

                          child: Padding(
                            padding: EdgeInsets.all(10),

                            child: Image.asset(
                              "assets/images/app.png",
                              fit: BoxFit.contain,
                            ),
                          ),
                        ),

                        Container(
                          height: 75,
                          width: 75,

                          decoration: BoxDecoration(
                            color: Colors.green.shade50,
                            borderRadius: BorderRadius.circular(15),
                          ),

                          child: Padding(
                            padding: EdgeInsets.all(10),

                            child: Image.asset(
                              "assets/images/stra.png",
                              fit: BoxFit.contain,
                            ),
                          ),
                        ),

                        Container(
                          height: 75,
                          width: 75,

                          decoration: BoxDecoration(
                            color: Colors.green.shade50,
                            borderRadius: BorderRadius.circular(15),
                          ),

                          child: Padding(
                            padding: EdgeInsets.all(10),

                            child: Image.asset(
                              "assets/images/ora.png",
                              fit: BoxFit.contain,
                            ),
                          ),
                        ),

                        Container(
                          height: 75,
                          width: 75,

                          decoration: BoxDecoration(
                            color: Colors.green.shade50,
                            borderRadius: BorderRadius.circular(15),
                          ),

                          child: Padding(
                            padding: EdgeInsets.all(10),

                            child: Image.asset(
                              "assets/images/berr.png",
                              fit: BoxFit.contain,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(height: 25),
              Container(
                height: 90,

                margin: EdgeInsets.symmetric(horizontal: 15),

                padding: EdgeInsets.all(15),

                decoration: BoxDecoration(
                  color: Colors.white,

                  borderRadius: BorderRadius.circular(20),

                  boxShadow: [
                    BoxShadow(color: Colors.grey.shade300, blurRadius: 10),
                  ],
                ),

                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,

                  children: [
                    Column(
                      mainAxisAlignment: MainAxisAlignment.center,

                      crossAxisAlignment: CrossAxisAlignment.start,

                      children: [
                        Text(
                          "Total",
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),

                        Text(
                          "₹600.55",
                          style: TextStyle(
                            color: Colors.green,
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),

                    GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => Twenteefive(),
                          ),
                        );
                      },

                      child: Container(
                        height: 50,

                        width: 150,

                        decoration: BoxDecoration(
                          color: Colors.green,

                          borderRadius: BorderRadius.circular(15),
                        ),

                        child: Center(
                          child: Text(
                            "Add Cart",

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
            ],
          ),
        ),
      ),
    );
  }
}
