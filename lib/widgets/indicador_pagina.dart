import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:projeto_jogos/providers/app_provider.dart';

// mostra a pagina atual embaixo da tela
class IndicadorPagina extends StatelessWidget {
  const IndicadorPagina({super.key});

  @override
  Widget build(BuildContext context) {
    AppProvider provider = context.watch<AppProvider>();

    return SafeArea(
      child: Padding(
        padding: EdgeInsets.all(8),
        child: Center(
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 14, vertical: 6),
            decoration: BoxDecoration(
              color: Color.fromRGBO(28, 28, 36, 1),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              'Página ${provider.pagina + 1}',
              style: TextStyle(fontSize: 13, color: Color.fromRGBO(156, 163, 175, 1)),
            ),
          ),
        ),
      ),
    );
  }
}
