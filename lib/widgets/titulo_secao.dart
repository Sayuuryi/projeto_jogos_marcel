import 'package:flutter/material.dart';

// botao de ordenacao
class TituloSecao extends StatelessWidget {
  final String texto;
  final VoidCallback onTap;

  const TituloSecao({super.key, required this.texto, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(12, 8, 12, 8),
      child: InkWell( // inkwell deixa clicavel com efeito de onda
        onTap: onTap,
        borderRadius: BorderRadius.circular(20),
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          decoration: BoxDecoration(
            color: Color.fromRGBO(28, 28, 36, 1),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: Color.fromRGBO(139, 92, 246, 1)),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                texto,
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              SizedBox(width: 6),
              Icon(Icons.expand_more, color: Color.fromRGBO(139, 92, 246, 1)),
            ],
          ),
        ),
      ),
    );
  }
}
