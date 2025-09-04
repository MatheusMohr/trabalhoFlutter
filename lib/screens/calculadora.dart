import 'package:flutter/material.dart';
import 'package:trabalhoflutter/component/menu-component.dart';

class CalculadoraPage extends StatefulWidget {
  const CalculadoraPage({super.key});

  @override
  State<CalculadoraPage> createState() => _CalculadoraPageState();
}

class _CalculadoraPageState extends State<CalculadoraPage> {
  String _display = '0';
  double? _firstOperand;
  String? _operator;
  bool _shouldClear = false;
  bool _errorState = false;

  void _onPressed(String value) {
    setState(() {
      if (_errorState && value != 'AC') return;

      if (value == 'AC') {
        _display = '0';
        _firstOperand = null;
        _operator = null;
        _shouldClear = false;
        _errorState = false;
      } else if (value == '<-') {
        if (_display.length > 1) {
          _display = _display.substring(0, _display.length - 1);
        } else {
          _display = '0';
        }
      } else if (value == '.') {
        if (!_display.contains('.')) _display += '.';
      } else if (value == '+' || value == '-' || value == 'x' || value == '÷') {
        _firstOperand = double.tryParse(_display);
        _operator = value;
        _shouldClear = true;
      } else if (value == '=') {
        if (_firstOperand != null && _operator != null) {
          double secondOperand = double.tryParse(_display) ?? 0;
          double result = 0;

          if (_operator == '÷' && secondOperand == 0) {
            _display = 'Divisão por zero';
            _errorState = true;
            _firstOperand = null;
            _operator = null;
            _shouldClear = true;
            return;
          }

          switch (_operator) {
            case '+':
              result = _firstOperand! + secondOperand;
              break;
            case '-':
              result = _firstOperand! - secondOperand;
              break;
            case 'x':
              result = _firstOperand! * secondOperand;
              break;
            case '÷':
              result = _firstOperand! / secondOperand;
              break;
          }

          _display = result.toStringAsFixed(result.truncateToDouble() == result ? 0 : 2);
          _firstOperand = null;
          _operator = null;
          _shouldClear = true;
        }
      } else {
        if (_display == '0' || _shouldClear) {
          _display = value;
          _shouldClear = false;
        } else {
          _display += value;
        }
      }
    });
  }

  Widget _buildButton(String text,
      {Color? color, Color? textColor, bool isZeroButton = false}) {
    return Expanded(
      flex: isZeroButton ? 2 : 1,
      child: Padding(
        padding: const EdgeInsets.all(4.0),
        child: ElevatedButton(
          onPressed: () => _onPressed(text),
          style: ElevatedButton.styleFrom(
            backgroundColor: color ?? Colors.white,
            foregroundColor: textColor ?? (color != null ? Colors.white : Colors.black87),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
            padding: const EdgeInsets.symmetric(vertical: 22),
            elevation: 2,
          ),
          child: Text(
            text,
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.normal,
              color: color != null ? Colors.white : Colors.black87,
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final Color operatorColor = Colors.blueGrey;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Calculadora"),
        backgroundColor: operatorColor,
        foregroundColor: Colors.white,
        elevation: 2,
      ),
      drawer: const MenuComponent(),
      backgroundColor: Colors.white,
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 360),
          child: Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.2),
                  spreadRadius: 2,
                  blurRadius: 5,
                  offset: const Offset(0, 3),
                ),
              ],
            ),
            child: Padding(
              padding: const EdgeInsets.all(12.0),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    alignment: Alignment.centerRight,
                    padding: const EdgeInsets.fromLTRB(16, 24, 16, 12),
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      alignment: Alignment.centerRight,
                      child: Text(
                        _display,
                        style: TextStyle(
                          fontSize: 48,
                          fontWeight: FontWeight.normal,
                          color: _errorState ? Colors.red : Colors.black87,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Row(children: [
                    _buildButton("AC", color: Colors.red.shade400),
                    _buildButton("<-"),
                    _buildButton("÷", color: operatorColor),
                  ]),
                  Row(children: [
                    _buildButton("7"),
                    _buildButton("8"),
                    _buildButton("9"),
                    _buildButton("x", color: operatorColor),
                  ]),
                  Row(children: [
                    _buildButton("4"),
                    _buildButton("5"),
                    _buildButton("6"),
                    _buildButton("-", color: operatorColor),
                  ]),
                  Row(children: [
                    _buildButton("1"),
                    _buildButton("2"),
                    _buildButton("3"),
                    _buildButton("+", color: operatorColor),
                  ]),
                  Row(children: [
                    _buildButton("0", isZeroButton: true),
                    _buildButton("."),
                    _buildButton("=", color: operatorColor),
                  ]),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
