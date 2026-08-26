import 'package:flutter/material.dart';

void main() {
  runApp(const CalculatorApp());
}

class CalculatorApp extends StatelessWidget {
  const CalculatorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark(),
      home: const CalculatorPage(),
    );
  }
}

class CalculatorPage extends StatefulWidget {
  const CalculatorPage({super.key});

  @override
  State<CalculatorPage> createState() => _CalculatorPageState();
}

class _CalculatorPageState extends State<CalculatorPage> {
  String display = '0';

  double? firstNumber;
  String? operator;

  // Tirada la qorayo
  void numberPressed(String number) {
    setState(() {
      if (display == '0') {
        display = number;
      } else {
        display += number;
      }
    });
  }

  // Operator-ka
  void operatorPressed(String op) {
    setState(() {
      firstNumber = double.tryParse(display);
      operator = op;

      // Tirada hore + operator-ka ayaan sii haynaa
      display = '$display $op ';
    });
  }

  // Tirada labaad
  void secondNumberPressed(String number) {
    setState(() {
      display += number;
    });
  }
//1+
  // Xisaabinta
  void calculate() {
    if (firstNumber == null || operator == null) return;

    final parts = display.split(' ');
    if (parts.length < 3) return;

    final secondNumber = double.tryParse(parts[2]);

    if (secondNumber == null) return;

    double result = 0;

    switch (operator) {
      case '+':
        result = firstNumber! + secondNumber;
        break;

      case '-':
        result = firstNumber! - secondNumber;
        break;

      case '×':
        result = firstNumber! * secondNumber;
        break;

      case '÷':
        if (secondNumber == 0) {
          setState(() {
            display = 'Error';
            firstNumber = null;
            operator = null;
          });
          return;
        }

        result = firstNumber! / secondNumber;
        break;
    }

    setState(() {
      display = result % 1 == 0
          ? result.toInt().toString()
          : result.toString();

      firstNumber = null;
      operator = null;
    });
  }

  // Clear
  void clear() {
    setState(() {
      display = '0';
      firstNumber = null;
      operator = null;
    });
  }

  // Delete
  void delete() {
    setState(() {
      if (display.length > 1) {
        display = display.substring(0, display.length - 1);
      } else {
        display = '0';
      }
    });
  }

  // Percentage
  void percentage() {
    final parts = display.split(' ');

    if (parts.length == 1) {
      final number = double.tryParse(display);

      if (number != null) {
        setState(() {
          display = (number / 100).toString();
        });
      }
    }
  }

  // Decimal
  void decimal() {
    setState(() {
      final parts = display.split(' ');

      if (parts.length == 1) {
        if (!display.contains('.')) {
          display += '.';
        }
      } else if (parts.length == 3) {
        if (!parts[2].contains('.')) {
          display += '.';
        }
      }
    });
  }

  Widget button(
      String text, {
        VoidCallback? onPressed,
        bool operatorButton = false,
      }) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.all(6),
        child: ElevatedButton(
          onPressed: onPressed,
          style: ElevatedButton.styleFrom(
            backgroundColor:
            operatorButton ? Colors.orange : Colors.grey.shade900,
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(vertical: 22),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(18),
            ),
          ),
          child: Text(
            text,
            style: const TextStyle(
              fontSize: 25,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,

      appBar: AppBar(
        backgroundColor: Colors.black,
        centerTitle: true,
        title: const Text(
          'Calculator',
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: SafeArea(
        child: Column(
          children: [
            // DISPLAY
            Expanded(
              flex: 2,
              child: Container(
                width: double.infinity,
                alignment: Alignment.bottomRight,
                padding: const EdgeInsets.all(25),
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Text(
                    display,
                    style: const TextStyle(
                      fontSize: 50,
                      fontWeight: FontWeight.w300,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ),

            // BUTTONS
            Expanded(
              flex: 5,
              child: Column(
                children: [
                  Row(
                    children: [
                      button(
                        'AC',
                        onPressed: clear,
                      ),
                      button(
                        '⌫',
                        onPressed: delete,
                      ),
                      button(
                        '%',
                        onPressed: percentage,
                      ),
                      button(
                        '÷',
                        operatorButton: true,
                        onPressed: () => operatorPressed('÷'),
                      ),
                    ],
                  ),

                  Row(
                    children: [
                      button(
                        '7',
                        onPressed: () {
                          if (operator != null) {
                            secondNumberPressed('7');
                          } else {
                            numberPressed('7');
                          }
                        },
                      ),
                      button(
                        '8',
                        onPressed: () {
                          if (operator != null) {
                            secondNumberPressed('8');
                          } else {
                            numberPressed('8');
                          }
                        },
                      ),
                      button(
                        '9',
                        onPressed: () {
                          if (operator != null) {
                            secondNumberPressed('9');
                          } else {
                            numberPressed('9');
                          }
                        },
                      ),
                      button(
                        '×',
                        operatorButton: true,
                        onPressed: () => operatorPressed('×'),
                      ),
                    ],
                  ),

                  Row(
                    children: [
                      button(
                        '4',
                        onPressed: () {
                          if (operator != null) {
                            secondNumberPressed('4');
                          } else {
                            numberPressed('4');
                          }
                        },
                      ),
                      button(
                        '5',
                        onPressed: () {
                          if (operator != null) {
                            secondNumberPressed('5');
                          } else {
                            numberPressed('5');
                          }
                        },
                      ),
                      button(
                        '6',
                        onPressed: () {
                          if (operator != null) {
                            secondNumberPressed('6');
                          } else {
                            numberPressed('6');
                          }
                        },
                      ),
                      button(
                        '-',
                        operatorButton: true,
                        onPressed: () => operatorPressed('-'),
                      ),
                    ],
                  ),

                  Row(
                    children: [
                      button(
                        '1',
                        onPressed: () {
                          if (operator != null) {
                            secondNumberPressed('1');
                          } else {
                            numberPressed('1');
                          }
                        },
                      ),
                      button(
                        '2',
                        onPressed: () {
                          if (operator != null) {
                            secondNumberPressed('2');
                          } else {
                            numberPressed('2');
                          }
                        },
                      ),
                      button(
                        '3',
                        onPressed: () {
                          if (operator != null) {
                            secondNumberPressed('3');
                          } else {
                            numberPressed('3');
                          }
                        },
                      ),
                      button(
                        '+',
                        operatorButton: true,
                        onPressed: () => operatorPressed('+'),
                      ),
                    ],
                  ),

                  Row(
                    children: [
                      button(
                        '0',
                        onPressed: () {
                          if (operator != null) {
                            secondNumberPressed('0');
                          } else {
                            numberPressed('0');
                          }
                        },
                      ),
                      button(
                        '.',
                        onPressed: decimal,
                      ),
                      button(
                        '=',
                        operatorButton: true,
                        onPressed: calculate,
                      ),
                    ],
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