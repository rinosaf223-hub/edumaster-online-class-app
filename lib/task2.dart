import 'package:flutter/material.dart';

class Task2 extends StatefulWidget {
  const Task2({super.key});

  @override
  State<Task2> createState() => _Task2State();
}

class _Task2State extends State<Task2> {
  void main2() {
    print("----------------------------------------------------------");
    int numb = 20;
    if (numb > 0) {
      print("the number is positive");
    } else if (numb < 0) {
      print("the number is negative");
    } else {
      print("the number is zero");
    }
    print("------------------------------------------------------------");
    int number = 20;
    if (number % 2 == 0) {
      print("$number is Even");
    } else {
      print("$number is Odd");
    }
    print("------------------------------------------------------------");
    int a = 25;
    int b = 40;

    if (a > b) {
      print(a);
    } else {
      print(b);
    }
    print("------------------------------------------------------------");
    int aa = 65;
    int bb = 40;
    int cc = 52;
    if (aa > bb) {
      print("aa");
    } else if (bb > cc) {
      print("bb");
    } else if (cc > aa) {
      print("cc");
    } else {
      print("invalid");
    }
    print("------------------------------------------------------------");
    int mark = 70;
    if (mark >= 90) {
      print("Grade A");
    } else if (mark >= 80) {
      print("Grade B");
    } else if (mark >= 70) {
      print("Grade c");
    } else if (mark >= 60) {
      print("Grade D");
    } else {
      print("Fail");
    }
    print("------------------------------------------------------------");
    int year = 2020;

    if ((year % 4 == 0 && year % 100 != 0) || (year % 400 == 0)) {
      print("$year is a Leap Year");
    } else {
      print("$year is Not a Leap Year");
    }
    print("------------------------------------------------------------");
    int day = 7;
    if (day == 1) {
      print("monday");
    } else if (day == 2) {
      print("Tuesday");
    } else if (day == 3) {
      print("Wednessday");
    } else if (day == 4) {
      print("Thursday");
    } else if (day == 5) {
      print("Friday");
    } else if (day == 6) {
      print("Saturday");
    } else if (day == 7) {
      print("Sunday");
    } else {
      print("Invalid");
    }
    print("------------------------------------------------------------");
    int age = 7;
    if (age >= 0 && age <= 12) {
      print("Child");
    } else if (age >= 13 && age <= 19) {
      print("Teen ");
    } else if (age >= 20 && age <= 59) {
      print("Adult ");
    } else if (age >= 60) {
      print("Senior ");
    } else {
      print("Invalid Age");
    }
    print("------------------------------------------------------------");
    int nu3 = 21;

    if (nu3 >= 1 && nu3 <= 100) {
      if (nu3 % 2 == 0) {
        print(" is Even");
      } else {
        print(" is Odd");
      }
    } else {
      print("number is not between 1 and 100");
    }
    print("-------------------------------------------------------");
    int aaa = 2;
    int bbb = 3;
    int ccc = 6;

    if ((aaa + bbb > ccc) && (aaa + ccc > bbb) && (bbb + ccc > aaa)) {
      if (aaa == bbb && bbb == ccc) {
        print("Equilateral Triangle");
      } else if (aaa == bbb || bbb == ccc || aaa == ccc) {
        print("Isosceles Triangle");
      } else {
        print("Scalene Triangle");
      }
    } else {
      print("Not a Valid Triangle");
    }
    print("-------------------------------------------------------");
    for (int i = 1; i <= 50; i++) {
      if (i % 3 == 0 && i % 5 == 0) {
        print("FizzBuzz");
      } else if (i % 3 == 0) {
        print("Fizz");
      } else if (i % 5 == 0) {
        print("Buzz");
      } else {
        print(i);
      }
    }
    print("------------------------------------------------------------");
    List<int> numbers = [10, 21, 30, 43, 50, 63, 70, 80, 90];
    List<int> even = [];
    List<int> odd = [];
    for (int number in numbers) {
      if (number % 2 == 0) {
        even.add(number);
      } else {
        odd.add(number);
      }
    }

    print("original number${numbers}");
    print("even number${even}");
    print("odd number${odd}");
    print("-------------------------------------------------------");
    String checkPassword(String fa) {
      if (fa.length < 8) {
        return "Error: Password must be at least 8 characters long.";
      }
      bool hasNumber = false;

      for (int i = 0; i < fa.length; i++) {
        if (fa[i].contains(RegExp(r'[0-9]'))) {
          hasNumber = true;
          break;
        }
      }

      if (!hasNumber) {
        return "Error: Password must contain at least one number.";
      }
      bool hasUppercase = false;

      for (int i = 0; i < fa.length; i++) {
        if (fa[i].contains(RegExp(r'[A-Z]'))) {
          hasUppercase = true;
          break;
        }
      }

      if (!hasUppercase) {
        return "Error: Password must contain at least one uppercase letter.";
      }
      return "Password is valid.";
    }

    print(checkPassword("hello"));
    print(checkPassword("helloworld"));
    print(checkPassword("hello123"));
    print(checkPassword("Hello123"));
    print("-------------------------------------------------------");
    List<int> scores = [85, 32, 40, 75, 28, 90, 39, 50];

    int passCount = 0;
    int failCount = 0;

    for (int score in scores) {
      if (score >= 40) {
        passCount++;
      } else {
        failCount++;
      }
    }

    print("Scores: $scores");
    print("Students Passed: $passCount");
    print("Students Failed: $failCount");
    print("-------------------------------------------------------");
    int attendance = 80;
    int marks = 35;
    if (attendance >= 75) {
      if (marks >= 40) {
        print("Eligible");
      } else {
        print("Eligible with condition");
      }
    } else {
      print("Not Eligible");
    }
    print("-------------------------------------------------------");
    double balance = 60000;
    double withdrawamount = 20000;
    if (withdrawamount <= 0) {
      print("Invalid Amount");
    } else if (withdrawamount > 50000) {
      print("Amount exeed daily limit");
    } else if (withdrawamount > balance) {
      print("Insufficient balance");
    } else {
      balance = balance - withdrawamount;
      print("Withdrawel Successfull");
      print("Withdrawamount:$withdrawamount");
      print("Remining balance:$balance");
    }
    print("-------------------------------------------------------");
    String color = "Green";
    if (color == "red") {
      print("Stop");
    } else if (color == "yellow") {
      print("Get Ready");
    } else if (color == "Green") {
      print("Go ");
    } else {
      print("Invalid Signal");
    }
    print("-------------------------------------------------------");
    void CheckTriange(int angle1, int angle2, int angle3) {
      if (angle1 + angle2 + angle3 == 180) {
        if (angle1 == 90 || angle2 == 90 || angle3 == 90) {
          print("Right Triagle");
        } else if (angle1 > 90 || angle2 > 90 || angle3 > 90) {
          print("Obtuse Triangle");
        } else {
          print("Acute Triangle");
        }
      } else {
        print("Invalid Triangle");
      }
    }

    CheckTriange(60, 60, 60);
    CheckTriange(90, 45, 45);
    CheckTriange(100, 40, 40);
    CheckTriange(80, 50, 40);
    print("-------------------------------------------------------");
    double carttotal = 6500;
    double discount = 0;
    double finalprice;
    if (carttotal > 5000) {
      discount = carttotal * 20 / 100;
    } else if (carttotal > 2000) {
      discount = carttotal * 10 / 100;
    } else if (carttotal > 500) {
      discount = carttotal * 5 / 100;
    } else {
      discount = 0;
    }
    finalprice = carttotal - discount;
    print("Cartotal:$carttotal");
    print("Discount:$discount");
    print("Finalprice:$finalprice");
    print("-------------------------------------------------------");
    void evalstud(int attend, int mar, int behav) {
      if (attend >= 90) {
        if (mar >= 90) {
          if (behav >= 4) {
            print("Topper");
          } else {
            print("Good");
          }
        } else {
          print("Good");
        }
      } else if (attend >= 75) {
        if (mar >= 60) {
          if (behav >= 3) {
            print("Good");
          } else {
            print("Needs improvement");
          }
        } else {
          print("Needs improvement");
        }
      } else if (attend >= 60) {
        if (mar >= 40) {
          if (behav >= 2) {
            print("Needs improvement");
          } else {
            print("At risk");
          }
        } else {
          print("At risk");
        }
      }
    }

    evalstud(95, 92, 5);
    evalstud(80, 70, 4);
    evalstud(65, 45, 2);
    evalstud(50, 35, 1);
  }

  @override
  Widget build(BuildContext context) {
    main2();
    return const Scaffold();
  }
}
