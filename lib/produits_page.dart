import 'package:flutter/material.dart';

import 'api.dart';
import 'decor.dart';
import 'produit_page.dart';

class ProduitsPage extends StatefulWidget {
  const ProduitsPage({super.key});

  @override
  State<ProduitsPage> createState() => _ProduitsPageState();
}

class _ProduitsPageState extends State<ProduitsPage> {
  final rechercheController = TextEditingController();
  late Future<List<dynamic>> produits;

  @override
  void initState() {
    super.initState();
    // Une seule fois, à l'ouverture de la page.
    produits = chargerProduits();
  }

  @override
  void dispose() {
    rechercheController.dispose();
    super.dispose();
  }

  // Bonus : lance la recherche. Un champ vide remontre les 20 produits.
  void rechercher() {
    final texte = rechercheController.text.trim();
    setState(() {
      produits = texte.isEmpty ? chargerProduits() : chercherProduits(texte);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Produits')),
      body: PageBoutique(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
              child: TextField(
                controller: rechercheController,
                // La touche Entrée lance la recherche.
                onSubmitted: (texte) => rechercher(),
                decoration: InputDecoration(
                  labelText: 'Rechercher un produit',
                  suffixIcon: IconButton(
                    tooltip: 'Rechercher',
                    icon: const Icon(Icons.search),
                    onPressed: rechercher,
                  ),
                ),
              ),
            ),
            Expanded(
              child: FutureBuilder<List<dynamic>>(
                future: produits,
                builder: (context, snapshot) {
                  // 1. Le téléchargement est en cours.
                  if (snapshot.connectionState != ConnectionState.done) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  // 2. Il y a eu une erreur.
                  if (snapshot.hasError) {
                    return const Center(
                      child: Text('Impossible de charger les produits.'),
                    );
                  }
                  // 3. La liste est arrivée.
                  final liste = snapshot.data!;
                  if (liste.isEmpty) {
                    return const Center(child: Text('Aucun produit trouvé.'));
                  }
                  return construireListe(liste);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget construireListe(List<dynamic> liste) {
    return ListView.builder(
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