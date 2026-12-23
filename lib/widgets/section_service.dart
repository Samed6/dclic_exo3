import 'package:flutter/material.dart';

// Les deux petites images de rubriques en bas de l'accueil
class SectionService extends StatelessWidget {
  final String image1;
  final String image2;

  const SectionService({super.key, required this.image1, required this.image2});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          Expanded(child: _vignette(image1)),
          const SizedBox(width: 12),
          Expanded(child: _vignette(image2)),
        ],
      ),
    );
  }

  // Une image avec des coins arrondis
  Widget _vignette(String chemin) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: Image.asset(chemin, height: 120, fit: BoxFit.cover),
    );
  }
}
