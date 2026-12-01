// loja
class Loja {
  String storeID; 
  String nome; 
  String logo; 

  Loja(this.storeID, this.nome, this.logo);

  // api para loja
  // link do logo
  Loja.fromJson(Map<String, dynamic> json)
    : storeID = json['storeID'],
      nome = json['storeName'],
      logo = 'https://www.cheapshark.com' + json['images']['logo'];
}
