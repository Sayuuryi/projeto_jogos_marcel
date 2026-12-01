import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:projeto_jogos/models/jogo.dart';
import 'package:projeto_jogos/models/oferta.dart';
import 'package:projeto_jogos/models/loja.dart';

class JogoApi {
  // busca os jogos
  Future<List<Jogo>> buscarJogos(String busca, String ordem, int pagina) async {

    // monta o link da api
    Uri url = Uri.https('www.cheapshark.com', '/api/1.0/deals', {
      'pageSize': '30',
      'title': busca,
      'sortBy': ordem,
      'pageNumber': pagina.toString(),
    });

    // faz a chamada da api
    http.Response response = await http.get(url);

    // codigo 200 = deu certo
    if (response.statusCode != 200) {
      throw Exception('Erro ao buscar jogos');
    }

    // json para lista
    var dados = json.decode(response.body);

    // lista de jogos
    List<Jogo> jogos = [];

    // jogos ja adicionados a lista
    List<String> jaAdicionados = [];

    // adiciona sem repetir
    for (var item in dados) {
      Jogo jogo = Jogo.fromJson(item);

      // se ja tiver entao ele pula
      if (jaAdicionados.contains(jogo.gameID)) {
        continue;
      }

      jogos.add(jogo);
      jaAdicionados.add(jogo.gameID);
    }

    // retorna a lista
    return jogos;
  }

  // busca as ofertas de jogos
  Future<List<Oferta>> buscarOfertas(String gameID) async {
    http.Response response = await http.get(
      Uri.parse('https://www.cheapshark.com/api/1.0/games?id=$gameID'),
    );

    if (response.statusCode != 200) {
      throw Exception('Erro ao buscar ofertas');
    }

    var dados = json.decode(response.body);

    // lista de lojas vem do campo deals
    // cria uma oferta para cada loja
    List<Oferta> ofertas = [];
    for (var item in dados['deals']) {
      ofertas.add(Oferta.fromJson(item));
    }
    return ofertas;
  }

  // busca as lojas
  Future<Map<String, Loja>> buscarLojas() async {
    http.Response response = await http.get(
      Uri.parse('https://www.cheapshark.com/api/1.0/stores'),
    );

    if (response.statusCode != 200) {
      throw Exception('Erro ao buscar lojas');
    }

    var dados = json.decode(response.body);

    Map<String, Loja> lojas = {};
    for (var item in dados) {
      Loja loja = Loja.fromJson(item);
      lojas[loja.storeID] = loja;
    }
    return lojas;
  }
}
