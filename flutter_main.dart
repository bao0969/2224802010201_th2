import 'package:flutter/material.dart';
import 'dart:math';

void main() {
  runApp(const CalculatorApp());
}

class CalculatorApp extends StatelessWidget {
  const CalculatorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Calculator',
      theme: ThemeData(
        brightness: Brightness.dark,
        primarySwatch: Colors.blue,
      ),
      home: const CalculatorHome(),
    );
  }
}

class CalculatorHome extends StatefulWidget {
  const CalculatorHome({super.key});

  @override
  State<CalculatorHome> createState() => _CalculatorHomeState();
}

class _CalculatorHomeState extends State<CalculatorHome> {
  String _output = "0";
  String _currentInput = "";
  double _num1 = 0;
  double _num2 = 0;
  String _operand = "";
  List<Map<String, String>> _history = [];
  bool _showHistory = false;

  void buttonPressed(String buttonText) {
    if (buttonText == "C") {
      _output = "0";
      _currentInput = "";
      _num1 = 0;
      _num2 = 0;
      _operand = "";
    } else if (buttonText == "CE") {
      _output = "0";
      _currentInput = "";
    } else if (buttonText == "⌫") {
      if (_currentInput.length > 1) {
        _currentInput = _currentInput.substring(0, _currentInput.length - 1);
        _output = _currentInput;
      } else {
        _currentInput = "";
        _output = "0";
      }
    } else if (buttonText == "+" || buttonText == "-" || buttonText == "×" || buttonText == "÷") {
      if (_currentInput.isNotEmpty) {
        _num1 = double.parse(_currentInput.replaceAll(",", "."));
      } else if (_output != "Lỗi") {
        _num1 = double.parse(_output.replaceAll(",", "."));
      }
      _operand = buttonText;
      _currentInput = "";
    } else if (buttonText == "=") {
      if (_currentInput.isNotEmpty && _operand.isNotEmpty) {
        _num2 = double.parse(_currentInput.replaceAll(",", "."));
        if (_operand == "+") {
          _output = (_num1 + _num2).toString();
        }
        if (_operand == "-") {
          _output = (_num1 - _num2).toString();
        }
        if (_operand == "×") {
          _output = (_num1 * _num2).toString();
        }
        if (_operand == "÷") {
          if (_num2 != 0) {
            _output = (_num1 / _num2).toString();
          } else {
            _output = "Lỗi";
          }
        }
        
        if (_output != "Lỗi") {
          if (_output.endsWith(".0")) {
            _output = _output.substring(0, _output.length - 2);
          }
          _output = _output.replaceAll(".", ",");
          
          String num1Str = _num1.toString();
          if (num1Str.endsWith(".0")) num1Str = num1Str.substring(0, num1Str.length - 2);
          String num2Str = _num2.toString();
          if (num2Str.endsWith(".0")) num2Str = num2Str.substring(0, num2Str.length - 2);
          
          _history.add({
            "expression": "${num1Str.replaceAll(".", ",")} $_operand ${num2Str.replaceAll(".", ",")}", 
            "result": _output
          });
        }
        
        _currentInput = _output;
        _operand = "";
      }
    } else if (buttonText == "x²") {
      double val = double.parse(_output.replaceAll(",", "."));
      double res = val * val;
      String resStr = res.toString();
      if (resStr.endsWith(".0")) {
        resStr = resStr.substring(0, resStr.length - 2);
      }
      resStr = resStr.replaceAll(".", ",");
      _history.add({"expression": "${_output.replaceAll(".", ",")}²", "result": resStr});
      _output = resStr;
      _currentInput = _output;
      _operand = "";
    } else if (buttonText == "√") {
      double val = double.parse(_output.replaceAll(",", "."));
      if (val < 0) {
        _output = "Lỗi";
      } else {
        double res = sqrt(val);
        String resStr = res.toString();
        if (resStr.endsWith(".0")) {
          resStr = resStr.substring(0, resStr.length - 2);
        }
        resStr = resStr.replaceAll(".", ",");
        _history.add({"expression": "√(${_output.replaceAll(".", ",")})", "result": resStr});
        _output = resStr;
        _currentInput = _output;
        _operand = "";
      }
    } else if (buttonText == "%") {
      double val = double.parse(_output.replaceAll(",", "."));
      double res = val / 100;
      String resStr = res.toString();
      if (resStr.endsWith(".0")) resStr = resStr.substring(0, resStr.length - 2);
      resStr = resStr.replaceAll(".", ",");
      _history.add({"expression": "${_output.replaceAll(".", ",")}%", "result": resStr});
      _output = resStr;
      _currentInput = _output;
      _operand = "";
    } else if (buttonText == "¹/x") {
      double val = double.parse(_output.replaceAll(",", "."));
      if (val == 0) {
        _output = "Lỗi";
      } else {
        double res = 1 / val;
        String resStr = res.toString();
        if (resStr.endsWith(".0")) resStr = resStr.substring(0, resStr.length - 2);
        resStr = resStr.replaceAll(".", ",");
        _history.add({"expression": "1/(${_output.replaceAll(".", ",")})", "result": resStr});
        _output = resStr;
        _currentInput = _output;
        _operand = "";
      }
    } else if (buttonText == "+/-") {
      if (_output != "0" && _output != "Lỗi") {
        if (_output.startsWith("-")) {
          _output = _output.substring(1);
        } else {
          _output = "-" + _output;
        }
        _currentInput = _output;
      }
    } else if (buttonText == "🕒") {
      _showHistory = !_showHistory;
    } else if (buttonText == ",") {
      if (!_currentInput.contains(",")) {
        if (_currentInput.isEmpty) {
          _currentInput = "0,";
        } else {
          _currentInput = _currentInput + buttonText;
        }
        _output = _currentInput;
      }
    } else {
      if (_currentInput == "0" || _currentInput == "Lỗi") {
        _currentInput = buttonText;
      } else {
        _currentInput = _currentInput + buttonText;
      }
      _output = _currentInput;
    }
    setState(() {});
  }

  Widget buildButton(String buttonText, {int flex = 1, Color? color, Color? textColor}) {
    Widget childWidget;
    if (buttonText == "⌫") {
      childWidget = Icon(Icons.backspace_outlined, size: 24.0, color: textColor ?? Colors.white);
    } else {
      childWidget = Text(
        buttonText,
        style: TextStyle(
          fontSize: 24.0,
          fontWeight: FontWeight.normal,
          color: textColor ?? Colors.white,
        ),
      );
    }

    return Expanded(
      flex: flex,
      child: Container(
        margin: const EdgeInsets.all(2.0),
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: color ?? const Color(0xFF333333),
            foregroundColor: textColor ?? Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(4),
            ),
            padding: const EdgeInsets.all(16.0),
          ),
          onPressed: () => buttonPressed(buttonText),
          child: childWidget,
        ),
      ),
    );
  }

  Widget buildMemoryButton(String text) {
    return TextButton(
      onPressed: () {},
      child: Text(
        text,
        style: const TextStyle(color: Colors.white54, fontSize: 13, fontWeight: FontWeight.bold),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Column(
          children: <Widget>[
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 10, 20, 0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    "2224802010201 tranquocbao",
                    style: TextStyle(
                      color: Colors.white54,
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  TextButton.icon(
                    onPressed: () {
                      setState(() {
                        _showHistory = !_showHistory;
                      });
                    },
                    icon: const Icon(Icons.history, color: Colors.white, size: 16),
                    label: const Text(
                      "Lịch sử",
                      style: TextStyle(color: Colors.white, fontSize: 13),
                    ),
                    style: TextButton.styleFrom(
                      backgroundColor: Colors.white10,
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            
            Expanded(
              child: Container(
                alignment: Alignment.bottomRight,
                padding: const EdgeInsets.symmetric(
                  vertical: 24.0,
                  horizontal: 24.0,
                ),
                child: SingleChildScrollView(
                  reverse: true,
                  scrollDirection: Axis.horizontal,
                  child: Text(
                    _output,
                    style: const TextStyle(
                      fontSize: 72.0,
                      fontWeight: FontWeight.w300,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ),
            
            _showHistory 
            ? Expanded(
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text("Lịch sử tính toán", style: TextStyle(color: Colors.white70, fontSize: 18)),
                          Row(
                            children: [
                              IconButton(
                                icon: const Icon(Icons.delete_outline, color: Colors.white54),
                                onPressed: () {
                                  setState(() {
                                    _history.clear();
                                  });
                                },
                              ),
                              IconButton(
                                icon: const Icon(Icons.close, color: Colors.white54),
                                onPressed: () {
                                  setState(() {
                                    _showHistory = false;
                                  });
                                },
                              ),
                            ],
                          )
                        ],
                      ),
                      const Divider(color: Colors.white24),
                      Expanded(
                        child: _history.isEmpty 
                            ? const Center(child: Text("Chưa có lịch sử", style: TextStyle(color: Colors.white54)))
                            : ListView.builder(
                                itemCount: _history.length,
                                itemBuilder: (context, index) {
                                  final item = _history[_history.length - 1 - index];
                                  return Padding(
                                    padding: const EdgeInsets.symmetric(vertical: 8.0),
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.end,
                                      children: [
                                        Text(item['expression']! + " =", style: const TextStyle(color: Colors.white54, fontSize: 16)),
                                        const SizedBox(height: 4),
                                        Text(item['result']!, style: TextStyle(color: Colors.lightBlue[300], fontSize: 28)),
                                      ],
                                    ),
                                  );
                                },
                              ),
                      ),
                    ],
                  ),
                ),
              )
            : Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8.0),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      buildMemoryButton("M+"),
                      buildMemoryButton("M-"),
                      buildMemoryButton("MS"),
                    ],
                  ),
                  Row(
                    children: [
                      buildButton("%"),
                      buildButton("CE"),
                      buildButton("C"),
                      buildButton("⌫"),
                    ],
                  ),
                  Row(
                    children: [
                      buildButton("¹/x"),
                      buildButton("x²"),
                      buildButton("√"),
                      buildButton("÷"),
                    ],
                  ),
                  Row(
                    children: [
                      buildButton("7"),
                      buildButton("8"),
                      buildButton("9"),
                      buildButton("×"),
                    ],
                  ),
                  Row(
                    children: [
                      buildButton("4"),
                      buildButton("5"),
                      buildButton("6"),
                      buildButton("-"),
                    ],
                  ),
                  Row(
                    children: [
                      buildButton("1"),
                      buildButton("2"),
                      buildButton("3"),
                      buildButton("+"),
                    ],
                  ),
                  Row(
                    children: [
                      buildButton("+/-"),
                      buildButton("0"),
                      buildButton(","),
                      buildButton("=", color: Colors.lightBlue[300], textColor: Colors.black),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}
