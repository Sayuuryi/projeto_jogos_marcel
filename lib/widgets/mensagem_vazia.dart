import 'package:flutter/material.dart';

// lista vazia
class MensagemVazia extends StatelessWidget {
  final IconData icone;
  final String texto;
  final VoidCallback? tentarNovamente; // botao opcional

  const MensagemVazia({
    super.key,
    required this.icone,
    required this.texto,
    this.tentarNovamente,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icone, size: 70, color: Color.fromRGBO(156, 163, 175, 1)),
          SizedBox(height: 15),
          Text(texto, style: TextStyle(fontSize: 16, color: Color.fromRGBO(156, 163, 175, 1))),
          SizedBox(height: 15),
          if (tentarNovamente != null)
            TextButton(
              onPressed: tentarNovamente,
              child: Text('Tentar novamente'),
            ),
        ],
      ),
    );
  }
}
