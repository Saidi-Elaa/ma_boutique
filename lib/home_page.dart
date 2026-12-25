import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'decor.dart';
import 'my_drawer.dart';
import 'produits_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String nom = '';

  @override
  void initState() {
    super.initState();
    lireNom();
  }

  Future<void> lireNom() async {
    final prefs = await SharedPreferences.getInstance();
    if (!mounted) return;
    setState(() {
      nom = prefs.getString('nom') ?? '';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Ma Boutique')),
      drawer: MyDrawer(nom: nom),
      body: PageBoutique(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              Image.asset('assets/logo.png', height: 220),
              const SizedBox(height: 24),
              Text(
                'Bonjour, $nom !',
                textAlign: TextAlign.center,
                style: const TextStyle(fontFamily: 'Playfair', fontSize: 34),
              ),
              const SizedBox(height: 8),
              const Text(
                'Découvrez nos produits',
                style: TextStyle(fontSize: 16),
              ),
              const SizedBox(height: 32),
              FilledButton(
                style: FilledButton.styleFrom(
                  backgroundColor: framboise,
                  foregroundColor: Colors.white,
                ),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const ProduitsPage(),
                    ),
                  );
                },
                child: const Text('Voir les produits'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}