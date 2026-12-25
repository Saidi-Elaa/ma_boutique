import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'apropos_page.dart';
import 'decor.dart';
import 'login_page.dart';
import 'panier.dart';
import 'panier_page.dart';
import 'produits_page.dart';

class MyDrawer extends StatelessWidget {
  const MyDrawer({super.key, required this.nom});

  final String nom;

  // Ferme le tiroir, puis ouvre la page demandée.
  void ouvrir(BuildContext context, Widget page) {
    Navigator.pop(context);
    Navigator.push(context, MaterialPageRoute(builder: (context) => page));
  }

  Future<void> seDeconnecter(BuildContext context) async {
    final navigator = Navigator.of(context);
    navigator.pop();

    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('connecte');
    await prefs.remove('nom');
    panier.clear();

    navigator.pushReplacement(
      MaterialPageRoute(builder: (context) => const LoginPage()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: creme,
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          Container(
            color: babyPink,
            padding: const EdgeInsets.fromLTRB(16, 40, 16, 20),
            child: Column(
              children: [
                Image.asset('assets/logo.png', height: 96),
                const SizedBox(height: 12),
                Text(
                  nom,
                  style: const TextStyle(fontFamily: 'Playfair', fontSize: 24),
                ),
              ],
            ),
          ),
          const Store(),
          const SizedBox(height: 12),
          ListTile(
            leading: const Icon(Icons.home_outlined),
            title: const Text('Accueil'),
            // Le tiroir est déjà sur l'accueil : il suffit de le fermer.
            onTap: () => Navigator.pop(context),
          ),
          ListTile(
            leading: const Icon(Icons.shopping_bag_outlined),
            title: const Text('Produits'),
            onTap: () => ouvrir(context, const ProduitsPage()),
          ),
          ListTile(
            leading: const Icon(Icons.shopping_cart_outlined),
            title: const Text('Panier'),
            onTap: () => ouvrir(context, const PanierPage()),
          ),
          ListTile(
            leading: const Icon(Icons.info_outline),
            title: const Text('À propos'),
            onTap: () => ouvrir(context, const AproposPage()),
          ),
          const Divider(color: rose),
          ListTile(
            leading: const Icon(Icons.logout),
            title: const Text('Déconnexion'),
            onTap: () => seDeconnecter(context),
          ),
        ],
      ),
    );
  }
}