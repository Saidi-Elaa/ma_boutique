import 'package:flutter/material.dart';

// Les couleurs de la boutique, au même endroit.
const babyPink = Color(0xFFFBDCE4);
const rose = Color(0xFFF4A6BC);
const framboise = Color(0xFFC2386B);
const prune = Color(0xFF6B2340);
const creme = Color(0xFFFFF8F5);

// Le store rayé, comme au-dessus de la vitrine d'une boutique.
class Store extends StatelessWidget {
  const Store({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        for (int i = 0; i < 13; i++)
          Expanded(
            child: Container(
              height: 26,
              decoration: BoxDecoration(
                color: i.isEven ? rose : babyPink,
                borderRadius: const BorderRadius.vertical(
                  bottom: Radius.circular(20),
                ),
              ),
            ),
          ),
      ],
    );
  }
}

// Place le store en haut et garde le contenu au centre sur un grand écran.
class PageBoutique extends StatelessWidget {
  const PageBoutique({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const Store(),
        Expanded(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 480),
              child: child,
            ),
          ),
        ),
      ],
    );
  }
}