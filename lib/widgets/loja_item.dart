import 'package:flutter/material.dart';
import 'package:projeto_jogos/models/loja.dart';
import 'package:projeto_jogos/models/oferta.dart';
import 'package:projeto_jogos/widgets/selo_desconto.dart';

// uma loja da parte onde comprar
class LojaItem extends StatelessWidget {
  final Loja loja;
  final Oferta oferta;
  final bool maisBarata; // destaca o item mais barato
  final VoidCallback onTap;

  const LojaItem({
    super.key,
    required this.loja,
    required this.oferta,
    required this.maisBarata,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Color.fromRGBO(28, 28, 36, 1),
      margin: EdgeInsets.symmetric(vertical: 5),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(
          color: maisBarata ? Color.fromRGBO(139, 92, 246, 1) : Colors.transparent,
          width: 2,
        ),
      ),
      child: ListTile(
        onTap: onTap,
        // logo da loja
        leading: Image.network(
          loja.logo,
          width: 40,
          height: 40,
          errorBuilder: (context, erro, stackTrace) {
            return Icon(Icons.storefront, color: Color.fromRGBO(139, 92, 246, 1), size: 40);
          },
        ),
        title: Text(loja.nome, style: TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Row(
          children: [
            SeloDesconto(desconto: oferta.savings),
            if (maisBarata)
              Text('  Mais barato', style: TextStyle(color: Color.fromRGBO(139, 92, 246, 1))),
          ],
        ),
        trailing: Text(
          'US\$ ${oferta.price.toStringAsFixed(2)}',
          style: TextStyle(
            color: Color.fromRGBO(34, 197, 94, 1),
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}
