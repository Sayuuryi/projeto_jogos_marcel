import 'package:flutter/material.dart';
import 'package:projeto_jogos/widgets/selo_desconto.dart';

// precos do jogo
class PrecoJogo extends StatelessWidget {
  final double precoNormal;
  final double precoPromocao;
  final double desconto;

  const PrecoJogo({
    super.key,
    required this.precoNormal,
    required this.precoPromocao,
    required this.desconto,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        SeloDesconto(desconto: desconto),
        SizedBox(width: 8),
        Text(
          'US\$ ${precoNormal.toStringAsFixed(2)}',
          style: TextStyle(
            color: Color.fromRGBO(156, 163, 175, 1),
            decoration: TextDecoration.lineThrough, // preco normal riscado
          ),
        ),
        SizedBox(width: 8),
        Text(
          'US\$ ${precoPromocao.toStringAsFixed(2)}',
          style: TextStyle(
            color: Color.fromRGBO(34, 197, 94, 1),
            fontSize: 17,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }
}
