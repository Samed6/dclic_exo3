import 'package:flutter/material.dart';

// Paragraphe de description
class SectionTexte extends StatelessWidget {
  final String texte;

  const SectionTexte({super.key, required this.texte});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      child: Text(
        texte,
        textAlign: TextAlign.center,
        style: const TextStyle(fontSize: 16, height: 1.4),
      ),
    );
  }
}
