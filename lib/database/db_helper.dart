import 'package:projeto_jogos/models/usuario.dart';
import 'package:projeto_jogos/models/jogo.dart';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DbHelper {
  // abre o banco
  Future<Database> abrirBanco() async {
    // pasta do banco
    String pasta = await getDatabasesPath();

    // caminho do banco
    String caminho = join(pasta, 'jogos.db');

    return openDatabase(
      caminho,
      version: 1,
      // cria as tabelas
      onCreate: (db, version) async {
        await db.execute(
          'CREATE TABLE usuarios (id INTEGER PRIMARY KEY AUTOINCREMENT, login TEXT UNIQUE, senha TEXT)',
        );
        await db.execute(
          'CREATE table favoritos (id INTEGER PRIMARY KEY AUTOINCREMENT, usuario_id INTEGER, dealID TEXT, gameID TEXT, title TEXT, thumb TEXT, price REAL, salePrice REAL, savings REAL)',
        );
      },
    );
  }

  // cadastra o usuario
  Future<bool> cadastrarUsuario(Usuario usuario) async {
    Database db = await abrirBanco();

    // se der erro retorna false
    try {
      // salva no banco
      await db.insert('usuarios', usuario.toMap());
      return true;
    } catch (e) {
      return false;
    }
  }

  // faz o login
  Future<Usuario?> fazerLogin(String login, String senha) async {
    Database db = await abrirBanco();

    // procura no banco
    List<Map<String, dynamic>> resultado = await db.query(
      'usuarios',
      where: 'login = ? AND senha = ?',
      whereArgs: [login, senha],
    );

    // nao achou
    if (resultado.isEmpty) {
      return null;
    }

    // achou
    return Usuario.fromMap(resultado.first);
  }

  // adiciona favorito
  Future<void> adicionarFavorito(int usuarioId, Jogo jogo) async {
    Database db = await abrirBanco();

    // salva no banco
    await db.insert('favoritos', jogo.toMap(usuarioId));
  }

  // remove favorito
  Future<void> removerFavorito(int usuarioId, String gameID) async {
    Database db = await abrirBanco();

    // apaga do banco
    await db.delete(
      'favoritos',
      where: 'usuario_id = ? AND gameID = ?',
      whereArgs: [usuarioId, gameID],
    );
  }

  // busca os favoritos
  Future<List<Jogo>> buscarFavoritos(int usuarioId) async {
    Database db = await abrirBanco();

    // somente do usuario que fez o login
    List<Map<String, dynamic>> resultado = await db.query(
      'favoritos',
      where: 'usuario_id = ?',
      whereArgs: [usuarioId],
    );

    // transforma cada linha do banco em um jogo
    List<Jogo> favoritos = [];
    for (var item in resultado) {
      favoritos.add(Jogo.fromMap(item));
    }
    return favoritos;
  }
}
