import 'package:flutter/material.dart';

class Task1 extends StatefulWidget {
  const Task1({super.key});

  @override
  State<Task1> createState() => _Task1State();
}

class Person {
  String? name;
  int? age;
  int? rollNumber;
  Person() {
    print("This is a default constructor");
  }
  Person.guest(String name, int age, int rollNumber) {
    this.name = name;
    this.age = age;
    this.rollNumber = rollNumber;
  }
}

void displayDet({required String name, int age = 18}) {
  print("Name: $name");
  print("Age: $age");
  print("-----------");
}

class Rectangle {
  double _width;
  double height;
  Rectangle(this._width, this.height);
  double get getArea => _width * height;
  set setWidth(double newWidth) {
    _width = newWidth;
  }

  double get width => _width;
}

abstract class Shape {
  int val1, val2;
  Shape(this.val1, this.val2);
  void area();
}

class Circle extends Shape {
  Circle(int val1, int val2) : super(val1, val2);
  void area() {
    print("The area of the circle is ${3.14 * val1 * val1}");
  }
}

class Square extends Shape {
  Square(int val1, int val2) : super(val1, val2);
  void area() {
    print("The area of the square is ${val1 * val1}");
  }
}

late String Country;
Future<String> fetchUserData() async {
  await Future.delayed(Duration(seconds: 2));
  return "User Data fetched successfully";
}

class _Task1State extends State<Task1> {
  void main1() async {
    var name = "Fathima";
    final age = 21;
    const country = "India";
    print("var variable $name");
    print("final age $age");
    print("const country $country");
    print("---------------------------------------------------------");
    int num1 = 10;
    int num2 = 20;
    {
      print("first number:$num1");
      print("second number:$num2");
      print("add:${num1 + num2}");
      print("sub:${num1 - num2}");
      print("mul:${num1 * num2}");
      print("div:${num1 / num2}");
      print("mod:${num1 % num2}");
    }
    print("----------------------------------------------------------");
    int numb = 20;
    if (numb > 0) {
      print("the number is negative");
    } else if (numb < 0) {
      print("the number is positive");
    } else {
      print("the number is zero");
    }
    print("---------------------------------------------------------");

    int day = 3;

    switch (day) {
      case 1:
        print("Monday");
        break;
      case 2:
        print("Tuesday");
        break;
      case 3:
        print("Wednesday");
        break;
      case 4:
        print("Thursday");
        break;
      case 5:
        print("Friday");
        break;
      case 6:
        print("Saturday");
        break;
      case 7:
        print("Sunday");
        break;
      default:
        print("Invalid day number");
    }
    print("-------------------------------------------------------");

    print("Even numbers between 1 and 20:");

    for (int i = 1; i <= 20; i++) {
      if (i % 2 == 0) {
        print(i);
      }
    }
    print("--------------------------------------------------------");
    int n = 10;
    while (n >= 1) {
      print(n);
      n--;
    }
    print("--------------------------------------------------------");
    int count = 1;
    do {
      print('hello');
      count++;
    } while (count <= 3);
    print("--------------------------------------------------------");

    for (int i = 1; i <= 10; i++) {
      if (i == 5) {
        continue;
      }
      if (i == 8) {
        break;
      }
      print(i);
    }
    print("--------------------------------------------------------");
    var e = 1;
    if (e == 1) {
      print('crt');
    } else {
      print('wrong');
    }

    bool isEven(int n) {
      return n % 2 == 0;
    }

    for (int i = 1; i <= 10; i++) {
      if (isEven(i)) {
        print(" true ");
      } else {
        print("false");
      }
    }
    print("----------------------------------------------------------");
    displayDet(name: "Fathima");
    displayDet(name: "Rinosa", age: 21);
    print("----------------------------------------------------------");
    List<String> fruits = ['APPLE', 'ORANGE', 'BANANA', 'GOA'];
    fruits.forEach((n) => print(n));
    print("----------------------------------------------------------");
    Map<String, int> students = {"Alice": 85, "Bob": 90, "Charlie": 78};
    students.forEach((name, marks) {
      print("Student: $name, Marks: $marks");
    });
    print("----------------------------------------------------------");
    List<int> numbers = [1, 2, 2, 3, 3, 4];
    Set<int> uniqueNumbers = numbers.toSet();
    print("Original List: $numbers");
    print("List after removing duplicates: $uniqueNumbers");
    print("----------------------------------------------------------");
    List<int> values = [10, 9, 8, 20, 6];

    List<int> greaterNumbers = values.where((number) => number > 10).toList();

    print("Original List: $values");
    print("Numbers greater than 10: $greaterNumbers");
    print("----------------------------------------------------------");
    Person student = Person.guest("John", 20, 1);
    print("Name: ${student.name}");
    print("Age: ${student.age}");
    print("Roll Number: ${student.rollNumber}");
    print("----------------------------------------------------------");
    Rectangle rect = Rectangle(10, 5);
    print("Width: ${rect.width}");
    print("Height: ${rect.height}");
    print("Area: ${rect.getArea}");
    rect.setWidth = 20;
    print("\nAfter updating width:");
    print("Width: ${rect.width}");
    print("Height: ${rect.height}");
    print("Area: ${rect.getArea}");
    print("----------------------------------------------------------");
    Shape shape;
    shape = Circle(5, 0);
    shape.area();
    shape = Square(4, 0);
    shape.area();
    print("----------------------------------------------------------");
    String? city;
    Country = "India";
    print("city:${city ?? "Chennai"}");
    print("country:${country}");
    print("----------------------------------------------------------");
    try {
      String data = await fetchUserData();
      print(data);
      var s = 1;
      if (s == 10 && s <= 10) {
        print("January");
      } else if (s == 20 || s != 20) {
        print("February");
      } else if (s <= 30 != s <= 40) {
        print("march");
      } else {
        print("invalid");
      }
    } catch (e) {
      print("error:$e");
    }
  }

  @override
  Widget build(BuildContext context) {
    main1();
    return Scaffold();
  }
}
