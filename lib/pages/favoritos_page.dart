import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:projeto_jogos/providers/app_provider.dart';
import 'package:projeto_jogos/widgets/jogo_item.dart';
import 'package:projeto_jogos/widgets/mensagem_vazia.dart';

// tela de favoritos
class FavoritosPage extends StatelessWidget {
  const FavoritosPage({super.key});

  @override
  Widget build(BuildContext context) {
    AppProvider provider = context.watch<AppProvider>();

    Widget lista;
    if (provider.favoritos.isEmpty) {
      lista = MensagemVazia(
        icone: Icons.favorite_border,
        texto: 'Você ainda não tem favoritos',
      );
    } else {
      lista = ListView.builder(
        itemCount: provider.favoritos.length,
        itemBuilder: (context, index) {
          return JogoItem(jogo: provider.favoritos[index]);
        },
      );
    }

    return Scaffold(
      appBar: AppBar(title: Text('Meus Favoritos')),
      body: lista,
    );
  }
}
