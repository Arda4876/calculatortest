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
  String output = "0";
  String input = "";

  void _onPressed(String value) {
    setState(() {
      if (value == "C") {
        input = "";
        output = "0";
      } else if (value == "=") {
        try {
          output = _calculate(input);
        } catch (_) {
          output = "Error";
        }
      } else {
        input += value;
      }
    });
  }

  String _calculate(String expr) {
    // basit 4 işlem için
    try {
      final parsed = expr.replaceAll('×', '*').replaceAll('÷', '/');
      // DİKKAT: eval yok, biz burada basit parse yapıyoruz
      // Bu demo için dart'ın Expression language yok ama basit çözüm:
      final result = _simpleEval(parsed);
      return result.toString();
    } catch (e) {
      return "Error";
    }
  }

  double _simpleEval(String expr) {
    // sadece + - * / destekleyen çok basit bir hesaplama
    // örnek: 12+3*4
    // gerçek projede math parser kullanılır

    List<String> tokens = expr.split(RegExp(r'(?<=[+\-*/])|(?=[+\-*/])'));

    // Önce çarpma/bölme
    for (int i = 0; i < tokens.length; i++) {
      if (tokens[i] == "*" || tokens[i] == "/") {
        double a = double.parse(tokens[i - 1]);
        double b = double.parse(tokens[i + 1]);
        double r = tokens[i] == "*" ? a * b : a / b;
        tokens[i - 1] = r.toString();
        tokens.removeAt(i);
        tokens.removeAt(i);
        i--;
      }
    }

    // Sonra toplama/çıkarma
    double result = double.parse(tokens[0]);
    for (int i = 1; i < tokens.length; i += 2) {
      String op = tokens[i];
      double val = double.parse(tokens[i + 1]);
      if (op == "+") result += val;
      if (op == "-") result -= val;
    }

    return result;
  }

  Widget _buildButton(String text, {Color? color}) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            padding: const EdgeInsets.symmetric(vertical: 25),
            backgroundColor: color ?? Colors.grey[800],
          ),
          onPressed: () => _onPressed(text),
          child: Text(
            text,
            style: const TextStyle(fontSize: 24, color: Colors.white),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Column(
        children: [
          const SizedBox(height: 80),
          Container(
            alignment: Alignment.centerRight,
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            child: Text(
              input,
              style: const TextStyle(fontSize: 32, color: Colors.white70),
            ),
          ),
          Container(
            alignment: Alignment.centerRight,
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
            child: Text(
              output,
              style: const TextStyle(fontSize: 48, color: Colors.white),
            ),
          ),
          const Spacer(),
          Row(children: [
            _buildButton("C", color: Colors.red),
            _buildButton("÷"),
            _buildButton("×"),
            _buildButton("-")
          ]),
          Row(children: [
            _buildButton("7"),
            _buildButton("8"),
            _buildButton("9"),
            _buildButton("+")
          ]),
          Row(children: [
            _buildButton("4"),
            _buildButton("5"),
            _buildButton("6"),
            _buildButton("=")
          ]),
          Row(children: [
            _buildButton("1"),
            _buildButton("2"),
            _buildButton("3"),
            _buildButton("0")
          ]),
          const SizedBox(height: 20),
        ],
      ),
    );
  }
}
