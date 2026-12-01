class Jogo {
  String dealID;
  String gameID; // codigo do jogo
  String title;
  String thumb;
  double price;
  double salePrice;
  double savings;

  Jogo(this.dealID, this.gameID, this.title, this.thumb, this.price, this.salePrice, this.savings);

  // api para jogo
  Jogo.fromJson(Map<String, dynamic> json)
    : dealID = json['dealID'],
      gameID = json['gameID'],
      title = json['title'],
      // troca a imagem pequena pela grande
      thumb = json['thumb'].replaceAll('capsule_sm_120', 'header'),
      price = double.parse(json['normalPrice']),
      salePrice = double.parse(json['salePrice']),
      savings = double.parse(json['savings']);

  // banco para jogo
  Jogo.fromMap(Map<String, dynamic> map)
    : dealID = map['dealID'],
      gameID = map['gameID'],
      title = map['title'],
      thumb = map['thumb'],
      price = map['price'],
      salePrice = map['salePrice'],
      savings = map['savings'];
  
  // jogo para banco
  Map<String, dynamic> toMap(int usuarioId) {
    return {
      'usuario_id': usuarioId,
      'dealID': dealID,
      'gameID': gameID,
      'title': title,
      'thumb': thumb,
      'price': price,
      'salePrice': salePrice,
      'savings': savings,
    };
  }

}