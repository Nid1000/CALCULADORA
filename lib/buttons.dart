import 'package:flutter/material.dart';

class BtnLight extends StatelessWidget {
  final String numero;
  final Function(String) onClick;
  final Color backgroundColor; 
  final Color foregroundColor; 

  const BtnLight({
    super.key,
    required this.numero,
    required this.onClick,
    this.backgroundColor = Colors.blueAccent, 
    this.foregroundColor = Colors.white, 
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(4.0),
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: backgroundColor,
          foregroundColor: foregroundColor, 
          shape: const CircleBorder(), 
          padding: const EdgeInsets.all(20),
        ),
        onPressed: () => onClick(numero),
        child: Text(
          numero,
          style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}
