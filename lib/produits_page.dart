import 'package:flutter/material.dart';

import 'api.dart';
import 'decor.dart';
import 'panier_page.dart';
import 'produit_page.dart';

// Le nom de chaque catégorie dans l'API, et son nom en français.
const categories = {
  'tout': 'Tout',
  'beauty': 'Maquillage',
  'fragrances': 'Parfums',
  'groceries': 'Alimentation',
  'furniture': 'Meubles',
};

class ProduitsPage extends StatefulWidget {
  const ProduitsPage({super.key});

  @override
  State<ProduitsPage> createState() => _ProduitsPageState();
}

class _ProduitsPageState extends State<ProduitsPage> {
  late Future<List<dynamic>> produits;
  String categorie = 'tout';

  @override
  void initState() {
    super.initState();
    // Une seule fois, à l'ouverture de la page.
    produits = chargerProduits();
  }

  // Bonus : relance le téléchargement.
  Future<void> recharger() async {
    setState(() {
      produits = chargerProduits();
    });
    try {
      await produits;
    } catch (erreur) {
      // Le FutureBuilder affiche déjà le message d'erreur.
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Produits'),
        actions: const [BoutonPanier()],
      ),
      body: PageBoutique(
        child: FutureBuilder<List<dynamic>>(
          future: produits,
          builder: (context, snapshot) {
            // 1. La liste est arrivée.
            if (snapshot.hasData) {
              return Column(
                children: [
                  construireCategories(),
                  Expanded(
                    child: RefreshIndicator(
                      onRefresh: recharger,
                      child: construireListe(filtrer(snapshot.data!)),
                    ),
                  ),
                ],
              );
            }
            // 2. Le téléchargement est en cours.
            if (snapshot.connectionState != ConnectionState.done) {
              return const CircularProgressIndicator();
            }
            // 3. Il y a eu une erreur.
            return Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text('Impossible de charger les produits.'),
                const SizedBox(height: 16),
                FilledButton(
                  onPressed: recharger,
                  child: const Text('Réessayer'),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  // Garde seulement les produits de la catégorie choisie.
  List<dynamic> filtrer(List<dynamic> liste) {
    if (categorie == 'tout') return liste;
    return liste.where((p) => p['category'] == categorie).toList();
  }

  // Un bouton par catégorie.
  Widget construireCategories() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
      child: Wrap(
        spacing: 8,
        runSpacing: 8,
        alignment: WrapAlignment.center,
        children: [
          for (final c in categories.entries)
            ChoiceChip(
              label: Text(c.value),
              selected: categorie == c.key,
              showCheckmark: false,
              backgroundColor: Colors.white,
              selectedColor: rose,
              side: const BorderSide(color: rose),
              shape: const StadiumBorder(),
              onSelected: (choisi) => setState(() => categorie = c.key),
            ),
        ],
      ),
    );
  }

  Widget construireListe(List<dynamic> liste) {
    return ListView.builder(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: const EdgeInsets.all(16),
      itemCount: liste.length,
      itemBuilder: (context, index) {
        final produit = liste[index];

        return Card(
          color: Colors.white,
          elevation: 0,
          margin: const EdgeInsets.only(bottom: 12),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
            side: const BorderSide(color: babyPink, width: 2),
          ),
          clipBehavior: Clip.antiAlias,
          child: ListTile(
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 8,
            ),
            leading: Image.network(
              produit['thumbnail'],
              width: 56,
              webHtmlElementStrategy: WebHtmlElementStrategy.fallback,
              errorBuilder: (context, erreur, pile) =>
                  const SizedBox(width: 56, child: Icon(Icons.image_outlined)),
            ),
            title: Text(produit['title']),
            subtitle: Text('${produit['price']} USD'),
            // Bonus : la note avec une étoile.
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.star, color: framboise, size: 18),
                const SizedBox(width: 4),
                Text('${produit['rating']}'),
              ],
            ),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => ProduitPage(
                    titre: produit['title'],
                    prix: produit['price'],
                    image: produit['thumbnail'],
                    stock: produit['stock'],
                  ),
                ),
              );
            },
          ),
        );
      },
    );
  }
}