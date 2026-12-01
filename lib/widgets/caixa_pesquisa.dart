import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:projeto_jogos/providers/app_provider.dart';

// caixa de pesquisa
class CaixaPesquisa extends StatefulWidget {
  const CaixaPesquisa({super.key});

  @override
  State<CaixaPesquisa> createState() => _CaixaPesquisaState();
}

class _CaixaPesquisaState extends State<CaixaPesquisa> {
  // guarda o texto digitado
  TextEditingController pesquisaController = TextEditingController();

  @override
  void initState() {
    super.initState();
    // campo abre com a ultima pesquisa ja digitada
    pesquisaController.text = context.read<AppProvider>().busca;
  }

  // manda o texto pro provider e fecha a caixa de pesquisa
  void pesquisar(String texto) {
    context.read<AppProvider>().pesquisar(texto);
    Navigator.pop(context); // fecha a caixa de pesquisa
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text('Pesquisar jogo'),
      content: TextField(
        controller: pesquisaController,
        autofocus: true, // faz com que o campo pegue o foco causando o teclado a abrir
        decoration: InputDecoration(
          hintText: 'Nome do jogo',
          prefixIcon: Icon(Icons.search),
        ),
        onSubmitted: pesquisar, // faz apertar em ok ou enter tambem funcionar
      ),
      // botoes da caixa de pesquisa
      actions: [
        // limpa a pesquisa e mostra todos os jogos
        TextButton(
          onPressed: () {
            pesquisar('');
          },
          child: Text('Limpar'),
        ),
        // pesquisa o texto digitado
        TextButton(
          onPressed: () {
            pesquisar(pesquisaController.text);
          },
          child: Text('Pesquisar'),
        ),
      ],
    );
  }
}
