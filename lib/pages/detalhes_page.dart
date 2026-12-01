import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:projeto_jogos/models/jogo.dart';
import 'package:projeto_jogos/models/loja.dart';
import 'package:projeto_jogos/models/oferta.dart';
import 'package:projeto_jogos/services/jogo_api.dart';
import 'package:projeto_jogos/widgets/botao_favorito.dart';
import 'package:projeto_jogos/widgets/carregando.dart';
import 'package:projeto_jogos/widgets/imagem_jogo.dart';
import 'package:projeto_jogos/widgets/loja_item.dart';
import 'package:projeto_jogos/widgets/mensagem_vazia.dart';
import 'package:projeto_jogos/widgets/preco_jogo.dart';

// tela de detalhes
class DetalhesPage extends StatefulWidget {
  final Jogo jogo;

  const DetalhesPage({super.key, required this.jogo});

  @override
  State<DetalhesPage> createState() => _DetalhesPageState();
}

class _DetalhesPageState extends State<DetalhesPage> {
  JogoApi api = JogoApi();
  List<Oferta> ofertas = []; // ofertas
  Map<String, Loja> lojas = {}; // lojas
  bool carregando = true;

  @override
  void initState() {
    super.initState();
    carregar(); // busca as lojas
  }

  void carregar() async {
    try {
      ofertas = await api.buscarOfertas(widget.jogo.gameID);
      lojas = await api.buscarLojas();
    } catch (e) {
      ofertas = [];
    }

    if (!mounted) return; // tela ainda aberta?

    // so dessa tela
    setState(() {
      carregando = false;
    });
  }

  // abre a loja no navegador
  void abrirLoja(Oferta oferta) async {
    Uri link = Uri.parse(
      'https://www.cheapshark.com/redirect?dealID=${oferta.dealID}',
    );
    await launchUrl(link, mode: LaunchMode.externalApplication);
  }

  @override
  Widget build(BuildContext context) {
    Jogo jogo = widget.jogo;

    // lista de lojas
    List<Widget> partesLojas = [];
    if (carregando) {
      partesLojas.add(Carregando());
    } else if (ofertas.isEmpty) {
      partesLojas.add(
        MensagemVazia(icone: Icons.store, texto: 'Nenhuma loja encontrada'),
      );
    } else {
      // primeira e a mais barata
      for (int i = 0; i < ofertas.length; i++) {
        // loja da oferta
        Loja loja = lojas[ofertas[i].storeID] ?? Loja('', 'Loja', '');

        partesLojas.add(
          LojaItem(
            loja: loja,
            oferta: ofertas[i],
            maisBarata: i == 0,
            onTap: () {
              abrirLoja(ofertas[i]);
            },
          ),
        );
      }
    }

    return Scaffold(
      appBar: AppBar(
        title: Text('Detalhes'),
        actions: [BotaoFavorito(jogo: jogo)],
      ),
      body: ListView(
        children: [
          ImagemJogo(url: jogo.thumb),
          Padding(
            padding: EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  jogo.title,
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 10),
                PrecoJogo(
                  precoNormal: jogo.price,
                  precoPromocao: jogo.salePrice,
                  desconto: jogo.savings,
                ),
                SizedBox(height: 25),
                Text(
                  'Onde comprar',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 10),
                // lista de lojas
                Column(children: partesLojas),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
