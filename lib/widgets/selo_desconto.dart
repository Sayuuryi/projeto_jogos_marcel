import 'package:flutter/material.dart';

// selo de desconto
class SeloDesconto extends StatelessWidget {
  final double desconto;

  const SeloDesconto({super.key, required this.desconto});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
        color: Color.fromRGBO(34, 197, 94, 1),
        borderRadius: BorderRadius.circular(4),
      ),
      child: Text(
        '-${desconto.round()}%', // arredondamento do desconto
        style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
      ),
    );
  }
}
