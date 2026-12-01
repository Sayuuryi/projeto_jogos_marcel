import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:projeto_jogos/providers/app_provider.dart';

class OpcaoOrdem extends StatelessWidget {
  final IconData icone;
  final String titulo;
  final String ordem;

  const OpcaoOrdem({
    super.key,
    required this.icone,
    required this.titulo,
    required this.ordem,
  });

  @override
  Widget build(BuildContext context) {
    AppProvider provider = context.read<AppProvider>();
    bool selecionada = provider.ordem == ordem;

    return ListTile(
      leading: Icon(icone, color: Color.fromRGBO(139, 92, 246, 1)),
      title: Text(titulo),
      // check na escolhida
      trailing: selecionada ? Icon(Icons.check, color: Color.fromRGBO(139, 92, 246, 1)) : null,
      onTap: () {
        provider.mudarOrdem(ordem, titulo);
        Navigator.pop(context); // fecha o menu
      },
    );
  }
}
