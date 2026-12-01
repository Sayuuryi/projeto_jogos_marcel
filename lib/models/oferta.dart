// oferta de uma loja
class Oferta {
  String storeID; // codigo da loja
  String dealID; // codigo da promocao
  double price; // preco
  double retailPrice; // preco normal
  double savings; // desconto

  // api para oferta
  Oferta.fromJson(Map<String, dynamic> json)
    : storeID = json['storeID'],
      dealID = json['dealID'],
      price = double.parse(json['price']),
      retailPrice = double.parse(json['retailPrice']),
      savings = double.parse(json['savings']);
}
