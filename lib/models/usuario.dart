class Usuario {
  int? id;
  String login;
  String senha;

  Usuario(this.id, this.login, this.senha);

  // banco de dados para usuario
  Usuario.fromMap(Map<String, dynamic> map)
    : id = map['id'],
      login = map['login'],
      senha = map['senha'];

  // usuario para banco de dados
  Map<String, dynamic> toMap() {
    return {'login': login, 'senha': senha};
  }
}
