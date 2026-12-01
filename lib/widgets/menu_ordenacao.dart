import 'package:flutter/material.dart';
import 'package:projeto_jogos/widgets/opcao_ordem.dart';

// menu de ordenacao
class MenuOrdenacao extends StatelessWidget {
  const MenuOrdenacao({super.key});

  @override
  Widget build(BuildContext context) {
    // safearea nao deixa o menu ficar atras da barra do celular
    return SafeArea( 
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          OpcaoOrdem(
            icone: Icons.shopping_cart,
            titulo: 'Mais comprados',
            ordem: 'Reviews',
          ),
          OpcaoOrdem(
            icone: Icons.attach_money,
            titulo: 'Menor preço',
            ordem: 'Price',
          ),
          OpcaoOrdem(
            icone: Icons.star,
            titulo: 'Mais bem avaliados',
            ordem: 'Metacritic',
          ),
        ],
      ),
    );
  }
}
