import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'decor.dart';
import 'home_page.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final nomController = TextEditingController();
  final motDePasseController = TextEditingController();

  @override
  void dispose() {
    nomController.dispose();
    motDePasseController.dispose();
    super.dispose();
  }

  Future<void> seConnecter() async {
    final nom = nomController.text.trim();

    if (nom.isEmpty || motDePasseController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Remplissez tous les champs')),
      );
      return;
    }

    // E6 : on mémorise la connexion (jamais le mot de passe).
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('connecte', true);
    await prefs.setString('nom', nom);

    if (!mounted) return;
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const HomePage()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Connexion')),
      body: PageBoutique(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              Image.asset('assets/logo.png', height: 150),
              const SizedBox(height: 16),
              const Text(
                'Ma Boutique',
                style: TextStyle(fontFamily: 'Playfair', fontSize: 36),
              ),
              const Text('Connectez-vous pour continuer'),
              const SizedBox(height: 32),
              TextField(
                controller: nomController,
                decoration: const InputDecoration(
                  labelText: 'Nom d’utilisateur',
                  prefixIcon: Icon(Icons.person_outline),
                ),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: motDePasseController,
                obscureText: true,
                decoration: const InputDecoration(
                  labelText: 'Mot de passe',
                  prefixIcon: Icon(Icons.lock_outline),
                ),
              ),
              const SizedBox(height: 24),
              FilledButton(
                onPressed: seConnecter,
                child: const Text('Se connecter'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}