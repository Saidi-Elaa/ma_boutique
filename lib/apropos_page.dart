import 'package:flutter/material.dart';

import 'decor.dart';

class AproposPage extends StatelessWidget {
  const AproposPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('À propos')),
      body: const PageBoutique(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircleAvatar(
              radius: 86,
              backgroundColor: rose,
              child: CircleAvatar(
                radius: 80,
                backgroundImage: AssetImage('assets/photo.png'),
              ),
            ),
            SizedBox(height: 24),
            Text(
              'SAIDI elaa',
              style: TextStyle(fontFamily: 'Playfair', fontSize: 32),
            ),
            SizedBox(height: 4),
            Text('Groupe A', style: TextStyle(fontSize: 16)),
          ],
        ),
      ),
    );
  }
}