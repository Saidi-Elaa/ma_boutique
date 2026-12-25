import 'dart:convert';

import 'package:http/http.dart' as http;

Future<List<dynamic>> chargerProduits() async {
  final url = Uri.parse('https://dummyjson.com/products?limit=20');
  final reponse = await http.get(url);

  // 200 veut dire que tout s'est bien passé.
  if (reponse.statusCode != 200) {
    throw Exception('Erreur ${reponse.statusCode}');
  }

  final donnees = jsonDecode(reponse.body);
  return donnees['products'];
}