import 'package:flutter/material.dart';

import 'decor.dart';
import 'panier.dart';
import 'panier_page.dart';

class ProduitPage extends StatefulWidget {
  const ProduitPage({
    super.key,
    required this.titre,
    required this.prix,
    required this.image,
    required this.stock,
  });

  final String titre;
  final num prix;
  final String image;
  final int stock;

  @override
  State<ProduitPage> createState() => _ProduitPageState();
}

class _ProduitPageState extends State<ProduitPage> {
  int quantite = 1;

  void ajouterAuPanier() {
    final ajoute = ajouterArticle(
      Article(
        titre: widget.titre,
        prix: widget.prix,
        image: widget.image,
        stock: widget.stock,
        quantite: quantite,
      ),
    );

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          ajoute
              ? '$quantite × ${widget.titre} ajouté(s) au panier'
              : 'Stock insuffisant',
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final total = quantite * widget.prix;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Produit'),
        actions: const [BoutonPanier()],
      ),
      body: PageBoutique(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: babyPink,
                  borderRadius: BorderRadius.circular(32),
                ),
                child: Image.network(
                  widget.image,
                  height: 220,
                  width: 260,
                  webHtmlElementStrategy: WebHtmlElementStrategy.fallback,
                  errorBuilder: (context, erreur, pile) => const SizedBox(
                    height: 220,
                    width: 260,
                    child: Icon(Icons.image_outlined, size: 64),
                  ),
                ),
              ),
              const SizedBox(height: 24),
              Text(
                widget.titre,
                textAlign: TextAlign.center,
                style: const TextStyle(fontFamily: 'Playfair', fontSize: 28),
              ),
              const SizedBox(height: 8),
              Text('${widget.prix} USD', style: const TextStyle(fontSize: 18)),
              Text('Stock : ${widget.stock}'),
              const SizedBox(height: 24),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  IconButton.filledTonal(
                    tooltip: 'Enlever un',
                    // null désactive le bouton : pas moins de 1.
                    onPressed: quantite > 1
                        ? () => setState(() => quantite--)
                        : null,
                    icon: const Icon(Icons.remove),
                  ),
                  SizedBox(
                    width: 72,
                    child: Text(
                      '$quantite',
                      textAlign: TextAlign.center,
                      style: const TextStyle(fontSize: 24),
                    ),
                  ),
                  IconButton.filledTonal(
                    tooltip: 'Ajouter un',
                    // Pas plus que le stock.
                    onPressed: quantite < widget.stock
                        ? () => setState(() => quantite++)
                        : null,
                    icon: const Icon(Icons.add),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Text(
                'Total : ${total.toStringAsFixed(2)} USD',
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 24),
              FilledButton(
                // Un produit sans stock ne peut pas être ajouté.
                onPressed: widget.stock > 0 ? ajouterAuPanier : null,
                child: const Text('Ajouter au panier'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}