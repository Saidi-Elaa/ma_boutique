// Un article du panier.
class Article {
  Article({
    required this.titre,
    required this.prix,
    required this.image,
    required this.stock,
    required this.quantite,
  });

  final String titre;
  final num prix;
  final String image;
  final int stock;
  int quantite;
}

// Le panier : la liste des articles ajoutés, partagée par toutes les pages.
final List<Article> panier = [];

// Ajoute un article. Renvoie false si le stock ne suffit pas.
bool ajouterArticle(Article nouveau) {
  for (final article in panier) {
    if (article.titre == nouveau.titre) {
      // Déjà dans le panier : on augmente seulement la quantité.
      if (article.quantite + nouveau.quantite > article.stock) return false;
      article.quantite += nouveau.quantite;
      return true;
    }
  }
  panier.add(nouveau);
  return true;
}

// Le total de tout le panier.
num totalPanier() {
  num total = 0;
  for (final article in panier) {
    total += article.prix * article.quantite;
  }
  return total;
}