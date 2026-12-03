import 'package:flutter/material.dart';

class CalculatorApp extends StatefulWidget {
  const CalculatorApp({super.key});

  @override
  State<CalculatorApp> createState() => _CalculatorAppState();
}

class _CalculatorAppState extends State<CalculatorApp> {
  String display = "0";

  double? firstOperand;

  String? pendingOperator;

  bool startFresh = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            children: [
              const SizedBox(height: 19),

              const Row(
                children: [
                  Icon(Icons.call_received, color: Colors.white),
                  SizedBox(width: 45),
                  Text(
                    "Calculator",
                    style: TextStyle(color: Colors.white, fontSize: 18),
                  ),
                  SizedBox(width: 30),
                  Text(
                    "Converter",
                    style: TextStyle(color: Colors.grey, fontSize: 18),
                  ),
                  Spacer(),
                  Icon(
                    Icons.more_vert,
                    color: Color.fromARGB(255, 181, 140, 140),
                  ),
                ],
              ),

              const SizedBox(height: 260),

              Padding(
                padding: const EdgeInsets.only(left: 210.0),
                child: Column(
                  children: [
                    Text(
                      display,
                      style: const TextStyle(
                        fontSize: 40,
                        color: Colors.white,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 10),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  calculator("AC", Colors.orange, const Color(0xff2D2D2D), () {
                    clearAll();
                  }),
                  SizedBox(width: 5),
                  icon(Icons.backspace_outlined, Colors.orange, () {
                    backspace();
                  }),
                  SizedBox(width: 5),
                  icon(Icons.percent, Colors.orange, () {
                    percent();
                  }),
                  SizedBox(width: 5),
                  calculator("÷", Colors.orange, const Color(0xff2D2D2D), () {
                    firstOperand = double.parse(display);
                    pendingOperator = "/";
                    startFresh = true;
                  }),
                ],
              ),
              SizedBox(height: 10),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  calculator("7", Colors.white, const Color(0xff2D2D2D), () {
                    inputDigit("7");
                  }),
                  SizedBox(width: 5),
                  calculator("8", Colors.white, const Color(0xff2D2D2D), () {
                    inputDigit("8");
                  }),
                  SizedBox(width: 5),
                  calculator("9", Colors.white, const Color(0xff2D2D2D), () {
                    inputDigit("9");
                  }),
                  SizedBox(width: 5),
                  icon(Icons.close, Colors.orange, () {
                    firstOperand = double.parse(display);
                    pendingOperator = "*";
                    startFresh = true;
                  }),
                ],
              ),
              SizedBox(height: 10),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  calculator("4", Colors.white, const Color(0xff2D2D2D), () {
                    inputDigit("4");
                  }),
                  SizedBox(width: 5),
                  calculator("5", Colors.white, const Color(0xff2D2D2D), () {
                    inputDigit("5");
                  }),
                  SizedBox(width: 5),
                  calculator("6", Colors.white, const Color(0xff2D2D2D), () {
                    inputDigit("6");
                  }),
                  SizedBox(width: 5),
                  icon(Icons.remove, Colors.orange, () {
                    firstOperand = double.parse(display);
                    pendingOperator = "-";
                    startFresh = true;
                  }),
                ],
              ),
              SizedBox(height: 10),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  calculator("1", Colors.white, const Color(0xff2D2D2D), () {
                    inputDigit("1");
                  }),
                  SizedBox(width: 5),
                  calculator("2", Colors.white, const Color(0xff2D2D2D), () {
                    inputDigit("2");
                  }),
                  SizedBox(width: 5),
                  calculator("3", Colors.white, const Color(0xff2D2D2D), () {
                    inputDigit("3");
                  }),
                  SizedBox(width: 5),
                  icon(Icons.add, Colors.orange, () {
                    firstOperand = double.parse(display);
                    pendingOperator = "+";
                    startFresh = true;
                  }),
                ],
              ),
              SizedBox(height: 10),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  icon(Icons.history, Colors.orange, () {}),
                  SizedBox(width: 5),
                  calculator("0", Colors.white, const Color(0xff2D2D2D), () {
                    inputDigit("0");
                  }),
                  SizedBox(width: 5),
                  calculator(".", Colors.white, const Color(0xff2D2D2D), () {
                    inputDecimal();
                  }),
                  SizedBox(width: 5),
                  equalButton(),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  double add(double a, double b) => a + b;
  double subtract(double a, double b) => a - b;
  double multiply(double a, double b) => a * b;

  void clearAll() {
    setState(() {
      display = "0";
      firstOperand = null;
      pendingOperator = null;
      startFresh = false;
    });
  }

  void backspace() {
    setState(() {
      if (startFresh) {
        display = "0";
        startFresh = false;
        return;
      }

      if (display.length > 1) {
        display = display.substring(0, display.length - 1);
      } else {
        display = "0";
      }
    });
  }

  void inputDecimal() {
    setState(() {
      if (startFresh) {
        display = "0";
        startFresh = false;
      }

      if (!display.contains(".")) {
        display += ".";
      }
    });
  }

  void percent() {
    setState(() {
      double number = double.parse(display);
      display = (number / 100).toString();
      startFresh = true;
    });
  }

  double divide(double a, double b) {
    if (b == 0) {
      return double.nan;
    }
    return a / b;
  }

  void inputDigit(String digit) {
    setState(() {
      if (display == "0" || display == "undefined" || startFresh) {
        display = digit;
        startFresh = false;
      } else {
        display += digit;
      }
    });
  }

  Widget calculator(
    String text,
    Color txtColor,
    Color btnColor,
    VoidCallback onPressed,
  ) {
    return SizedBox(
      height: 58,
      width: 76,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: btnColor,
          padding: EdgeInsets.zero,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
          ),
        ),
        onPressed: onPressed,
        child: Center(
          child: Text(
            text,
            textAlign: TextAlign.center,
            style: TextStyle(color: txtColor, fontSize: 28),
          ),
        ),
      ),
    );
  }

  Widget icon(IconData ic, Color col, VoidCallback onPressed) {
    return SizedBox(
      height: 58,
      width: 76,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xff2D2D2D),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
          ),
        ),
        onPressed: onPressed,
        child: Icon(ic, color: col, size: 28),
      ),
    );
  }

  Widget equalButton() {
    return SizedBox(
      height: 58,
      width: 76,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.orange,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
          ),
        ),
        onPressed: () {
          if (firstOperand == null || pendingOperator == null) return;

          double secondOperand = double.parse(display);
          double answer = 0;

          if (pendingOperator == "+") {
            answer = add(firstOperand!, secondOperand);
          }
          if (pendingOperator == "-") {
            answer = subtract(firstOperand!, secondOperand);
          }

          if (pendingOperator == "*") {
            answer = multiply(firstOperand!, secondOperand);
          }

          if (pendingOperator == "/") {
            answer = divide(firstOperand!, secondOperand);
          }

          setState(() {
            display = answer.toString();
            firstOperand = null;
            pendingOperator = null;
            startFresh = true;
          });
        },
        child: const Icon(Icons.drag_handle, color: Colors.white, size: 27),
      ),
    );
  }
}
