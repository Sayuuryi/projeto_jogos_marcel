import 'package:flutter/material.dart';

// logo do app
class LogoApp extends StatelessWidget {
  const LogoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(Icons.sports_esports, size: 80, color: Color.fromRGBO(139, 92, 246, 1)),
        SizedBox(height: 10),
        Text(
          'SawooGames',
          style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
        ),
        SizedBox(height: 5),
        Text(
          'As melhores promoções de jogos',
          style: TextStyle(color: Color.fromRGBO(156, 163, 175, 1)),
        ),
      ],
    );
  }
}
