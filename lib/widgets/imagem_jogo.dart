import 'package:flutter/material.dart';

// imagem do jogo
class ImagemJogo extends StatelessWidget {
  final String url;

  const ImagemJogo({super.key, required this.url});

  @override
  Widget build(BuildContext context) {
    // formato da imagem
    return AspectRatio(
      aspectRatio: 460 / 215,
      child: Container(
        color: Color.fromRGBO(28, 28, 36, 1), // fundo enquanto carrega
        child: Image.network(
          url,
          fit: BoxFit.cover,
          cacheWidth: 600, // carrega mais rapido
          // se der erro
          errorBuilder: (context, erro, stackTrace) {
            return Center(
              child: Icon(
                Icons.sports_esports,
                size: 50,
                color: Color.fromRGBO(156, 163, 175, 1),
              ),
            );
          },
        ),
      ),
    );
  }
}
