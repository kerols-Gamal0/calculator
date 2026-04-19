import 'package:flutter/material.dart';
import 'package:math_expressions/math_expressions.dart';

class NewScreen extends StatefulWidget {
  const NewScreen({super.key});

  @override
  State<NewScreen> createState() => _NewScreenState();
}

class _NewScreenState extends State<NewScreen> {
  String input = "";
  String output = "";

  void onButtonPressed(String value) {
    setState(() {
      if (value == "C") {
        input = "";
        output = "";
      } else if (value == "=") {
        if (input.isNotEmpty) {
          calculate();
        }
      } else if (value == "⌫") {
        if (input.isNotEmpty) {
          input = input.substring(0, input.length - 1);
        }
      } else {
        input += value;
      }
    });
  }

  void calculate() {
    try {
      Parser p = Parser();
      Expression exp = p.parse(input);
      ContextModel cm = ContextModel();
      double eval = exp.evaluate(EvaluationType.REAL, cm);
      output = eval.toString();
    } catch (e) {
      output = "Error";
    }
  }

  final List<Map<String, dynamic>> buttons = [
    {"text": "C", "color": Colors.red},
    {"text": "⌫", "color": Colors.orange},
    {"text": "%", "color": Colors.orange},
    {"text": "/", "color": Colors.orange},
    {"text": "7", "color": Colors.white},
    {"text": "8", "color": Colors.white},
    {"text": "9", "color": Colors.white},
    {"text": "*", "color": Colors.orange},
    {"text": "4", "color": Colors.white},
    {"text": "5", "color": Colors.white},
    {"text": "6", "color": Colors.white},
    {"text": "-", "color": Colors.orange},
    {"text": "1", "color": Colors.white},
    {"text": "2", "color": Colors.white},
    {"text": "3", "color": Colors.white},
    {"text": "+", "color": Colors.orange},
    {"text": "0", "color": Colors.white},
    {"text": ".", "color": Colors.white},
    {"text": "=", "color": Colors.green},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xff101820),
      appBar: AppBar(
        leading: Icon(Icons.history, color: Colors.deepOrange),
        backgroundColor: Colors.black,
        title: const Text(
          "Calculator",
          style: TextStyle(color: Colors.deepPurpleAccent),
        ),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Container(
            alignment: Alignment.centerRight,
            height: 100,
            padding: const EdgeInsets.all(20),
            child: Text(
              input,
              style: const TextStyle(color: Colors.white, fontSize: 24),
            ),
          ),
          Container(
            alignment: Alignment.centerRight,
            height: 80,
            padding: const EdgeInsets.all(20),
            child: Text(
              output,
              style: const TextStyle(color: Colors.white, fontSize: 32),
            ),
          ),
          Expanded(
            child: GridView.builder(
              itemCount: buttons.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 4,
              ),
              itemBuilder: (context, index) {
                return CalculatorButton(
                  text: buttons[index]["text"],
                  color: buttons[index]["color"],
                  onPressed: () => onButtonPressed(buttons[index]["text"]),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class CalculatorButton extends StatelessWidget {
  const CalculatorButton({
    super.key,
    required this.text,
    required this.onPressed,
    required this.color,
  });

  final String text;
  final VoidCallback onPressed;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.black,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
        ),
        child: Text(
          text,
          style: TextStyle(
            color: color,
            fontSize: 28,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}
