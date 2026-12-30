import 'dart:convert';

import 'package:http/http.dart' as http;

// Télécharge les 20 premiers produits.
Future<List<dynamic>> chargerProduits() {
  return telecharger('https://dummyjson.com/products?limit=20');
}

// Bonus : télécharge les produits qui correspondent au texte cherché.
Future<List<dynamic>> chercherProduits(String texte) {
  final mot = Uri.encodeQueryComponent(texte);
  return telecharger('https://dummyjson.com/products/search?q=$mot');
}

// Télécharge une adresse et renvoie sa liste de produits.
Future<List<dynamic>> telecharger(String adresse) async {
  final reponse = await http.get(Uri.parse(adresse));

  // 200 veut dire que tout s'est bien passé.
  if (reponse.statusCode != 200) {
    throw Exception('Erreur ${reponse.statusCode}');
  }

  final donnees = jsonDecode(reponse.body);
  return donnees['products'];
}