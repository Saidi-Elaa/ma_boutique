import 'package:flutter/material.dart';

import 'decor.dart';
import 'panier.dart';

class PanierPage extends StatefulWidget {
  const PanierPage({super.key});

  @override
  State<PanierPage> createState() => _PanierPageState();
}

class _PanierPageState extends State<PanierPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Mon panier')),
      body: PageBoutique(
        child: panier.isEmpty
            ? const Text(
                'Votre panier est vide',
                style: TextStyle(fontSize: 18),
              )
            : Column(
                children: [
                  Expanded(child: construireListe()),
                  Padding(
                    padding: const EdgeInsets.all(24),
                    child: Text(
                      'Total : ${totalPanier().toStringAsFixed(2)} USD',
                      style: const TextStyle(
                        fontFamily: 'Playfair',
                        fontSize: 28,
                      ),
                    ),
                  ),
                ],
              ),
      ),
    );
  }

  Widget construireListe() {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: panier.length,
      itemBuilder: (context, index) {
        final article = panier[index];
        final sousTotal = article.prix * article.quantite;

        return Card(
          color: Colors.white,
          elevation: 0,
          margin: const EdgeInsets.only(bottom: 12),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
            side: const BorderSide(color: babyPink, width: 2),
          ),
          child: ListTile(
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 8,
            ),
            leading: Image.network(
              article.image,
              width: 56,
              webHtmlElementStrategy: WebHtmlElementStrategy.fallback,
              errorBuilder: (context, erreur, pile) =>
                  const SizedBox(width: 56, child: Icon(Icons.image_outlined)),
            ),
            title: Text(article.titre),
            subtitle: Text(
              '${article.quantite} × ${article.prix} USD'
              ' = ${sousTotal.toStringAsFixed(2)} USD',
            ),
            trailing: IconButton(
              tooltip: 'Retirer',
              icon: const Icon(Icons.delete_outline, color: framboise),
              onPressed: () => setState(() => panier.removeAt(index)),
            ),
          ),
        );
      },
    );
  }
}

// Le bouton qui ouvre le panier, à placer dans une AppBar.
class BoutonPanier extends StatelessWidget {
  const BoutonPanier({super.key});

  @override
  Widget build(BuildContext context) {
    return IconButton(
      tooltip: 'Mon panier',
      icon: const Icon(Icons.shopping_cart_outlined),
      onPressed: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const PanierPage()),
        );
      },
    );
  }
}