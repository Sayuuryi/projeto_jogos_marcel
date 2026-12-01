import 'package:flutter/material.dart';
import 'package:projeto_jogos/models/jogo.dart';
import 'package:projeto_jogos/pages/detalhes_page.dart';
import 'package:projeto_jogos/widgets/botao_favorito.dart';
import 'package:projeto_jogos/widgets/imagem_jogo.dart';
import 'package:projeto_jogos/widgets/preco_jogo.dart';

// card do jogo
class JogoItem extends StatelessWidget {
  final Jogo jogo;

  const JogoItem({super.key, required this.jogo});

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Color.fromRGBO(28, 28, 36, 1),
      margin: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      clipBehavior: Clip.antiAlias, // faz o recorte da imagem na borda
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: InkWell(
        // abre os detalhes do jogo
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => DetalhesPage(jogo: jogo)),
          );
        },
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ImagemJogo(url: jogo.thumb),
            Padding(
              padding: EdgeInsets.all(12),
              child: Row(
                children: [
                  // ocupa o espaco restante na linha
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          jogo.title,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis, // corta nome grande
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 8),
                        PrecoJogo(
                          precoNormal: jogo.price,
                          precoPromocao: jogo.salePrice,
                          desconto: jogo.savings,
                        ),
                      ],
                    ),
                  ),
                  BotaoFavorito(jogo: jogo),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
