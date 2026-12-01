import 'package:flutter/material.dart';
import 'package:projeto_jogos/database/db_helper.dart';
import 'package:projeto_jogos/models/jogo.dart';
import 'package:projeto_jogos/models/usuario.dart';
import 'package:projeto_jogos/services/jogo_api.dart';

// dados das telas
// notifylisteners avisa as telas
class AppProvider extends ChangeNotifier {
  DbHelper db = DbHelper();
  JogoApi api = JogoApi();

  Usuario? usuario;
  List<Jogo> jogos = [];
  List<Jogo> favoritos = [];
  bool carregando = false;
  String busca = ''; // texto da pesquisa
  String ordem = 'Reviews'; // ordenacao
  String nomeOrdem = 'Mais comprados'; // nome da ordenacao
  int pagina = 0; // pagina atual

  // cadastra usuario
  Future<bool> cadastrar(String login, String senha) async {
    Usuario novo = Usuario(null, login, senha);
    return await db.cadastrarUsuario(novo);
  }

  // faz o login
  Future<bool> entrar(String login, String senha) async {
    usuario = await db.fazerLogin(login, senha);

    if (usuario == null) {
      return false; // login errado
    }

    favoritos = await db.buscarFavoritos(usuario!.id!);
    notifyListeners();
    return true;
  }

  // busca os jogos
  Future<void> carregarJogos() async {
    carregando = true;
    notifyListeners(); 

    try {
      jogos = await api.buscarJogos(busca, ordem, pagina);
    } catch (e) {
      jogos = [];
    }

    carregando = false;
    notifyListeners();
  }

  // pesquisa pelo nome
  void pesquisar(String texto) {
    busca = texto;
    pagina = 0; // pesquisa nova comeca na primeira pagina
    carregarJogos();
  }

  // troca a ordenacao
  void mudarOrdem(String novaOrdem, String novoNome) {
    ordem = novaOrdem;
    nomeOrdem = novoNome;
    pagina = 0;
    carregarJogos();
  }

  // proxima pagina
  void proximaPagina() {
    pagina = pagina + 1;
    carregarJogos();
  }

  // pagina anterior
  void paginaAnterior() {
    if (pagina > 0) {
      pagina = pagina - 1;
      carregarJogos();
    }
  }

  // verificar se o jogo esta nos favoritos
  bool ehFavorito(Jogo jogo) {
    for (var fav in favoritos) {
      if (fav.gameID == jogo.gameID) {
        return true;
      }
    }
    return false;
  }

  // adiciona ou remove dos favoritos
  Future<void> alternarFavorito(Jogo jogo) async {
    if (ehFavorito(jogo)) {
      await db.removerFavorito(usuario!.id!, jogo.gameID);
    } else {
      await db.adicionarFavorito(usuario!.id!, jogo);
    }

    // atualiza os favoritos
    favoritos = await db.buscarFavoritos(usuario!.id!);
    notifyListeners();
  }

  // desloga do aplicativo
  void sair() {
    usuario = null;
    busca = '';
    ordem = 'Reviews';
    nomeOrdem = 'Mais comprados';
    pagina = 0;
    jogos = [];
    favoritos = [];
  }
  
}
