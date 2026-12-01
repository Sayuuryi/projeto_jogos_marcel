import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:projeto_jogos/models/jogo.dart';
import 'package:projeto_jogos/providers/app_provider.dart';

// botao de favorito
class BotaoFavorito extends StatelessWidget {
  final Jogo jogo;

  const BotaoFavorito({super.key, required this.jogo});

  @override
  Widget build(BuildContext context) {
    AppProvider provider = context.watch<AppProvider>();
    bool favorito = provider.ehFavorito(jogo);

    return IconButton(
      icon: Icon(
        favorito ? Icons.favorite : Icons.favorite_border,
        color: favorito ? Colors.redAccent : Color.fromRGBO(156, 163, 175, 1),
        size: 28,
      ),
      onPressed: () {
        provider.alternarFavorito(jogo);
      },
    );
  }
}
