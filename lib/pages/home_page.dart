import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:projeto_jogos/providers/app_provider.dart';
import 'package:projeto_jogos/pages/favoritos_page.dart';
import 'package:projeto_jogos/pages/login_page.dart';
import 'package:projeto_jogos/widgets/indicador_pagina.dart';
import 'package:projeto_jogos/widgets/caixa_pesquisa.dart';
import 'package:projeto_jogos/widgets/carregando.dart';
import 'package:projeto_jogos/widgets/jogo_item.dart';
import 'package:projeto_jogos/widgets/mensagem_vazia.dart';
import 'package:projeto_jogos/widgets/menu_ordenacao.dart';
import 'package:projeto_jogos/widgets/titulo_secao.dart';

// tela principal
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    // redesenha a tela quando o provider muda
    AppProvider provider = context.watch<AppProvider>();

    // mostra carregando ou mensagem vazia ou a lista de jogos
    Widget lista;
    if (provider.carregando) {
      lista = Carregando();
    } else if (provider.jogos.isEmpty) {
      lista = MensagemVazia(
        icone: Icons.search_off,
        texto: 'Nenhum jogo encontrado',
        tentarNovamente: () {
          provider.carregarJogos();
        },
      );
    } else {
      lista = ListView.builder(
        itemCount: provider.jogos.length,
        itemBuilder: (context, index) {
          return JogoItem(jogo: provider.jogos[index]);
        },
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Text('SawooGames'),
        actions: [
          // icone de pesquisa
          IconButton(
            icon: Icon(Icons.search),
            onPressed: () {
              showDialog(
                context: context,
                builder: (context) => CaixaPesquisa(),
              );
            },
          ),
          // icone de favoritos
          IconButton(
            icon: Icon(Icons.favorite),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => FavoritosPage()),
              );
            },
          ),
          // icone de sair
          IconButton(
            icon: Icon(Icons.logout),
            onPressed: () {
              provider.sair();
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => LoginPage()),
              );
            },
          ),
        ],
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // menu pra fazer ordenacao
          TituloSecao(
            texto: provider.nomeOrdem,
            onTap: () {
              showModalBottomSheet(
                context: context,
                builder: (context) => MenuOrdenacao(),
              );
            },
          ),
          // deixa voce arrastar pro lado e entao troca de pagina
          Expanded(
            child: GestureDetector(
              onHorizontalDragEnd: (detalhes) {
                double velocidade = detalhes.primaryVelocity ?? 0;

                // esquerda vai pra proxima pagina
                if (velocidade < -300) {
                  provider.proximaPagina();
                }

                // direita volta uma pagina
                if (velocidade > 300) {
                  provider.paginaAnterior();
                }
              },
              child: lista,
            ),
          ),
          IndicadorPagina(),
        ],
      ),
    );
  }
}
