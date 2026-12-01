import 'package:flutter/material.dart';

// titulo da tela
class TituloTela extends StatelessWidget {
  final String titulo;
  final String subtitulo;

  const TituloTela({super.key, required this.titulo, required this.subtitulo});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          titulo,
          style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
        ),
        SizedBox(height: 5),
        Text(subtitulo, style: TextStyle(color: Color.fromRGBO(156, 163, 175, 1))),
      ],
    );
  }
}
