import 'package:flutter/material.dart';

class BtnLight extends StatelessWidget {
  final String numero;
  final Function(String) onClick;

  const BtnLight({
    super.key,
    required this.numero,
    required this.onClick,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(4.0),
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.grey[200],
          foregroundColor: Colors.black,
          shape: const CircleBorder(), // Para que sea circular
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