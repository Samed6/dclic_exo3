import 'package:flutter/material.dart';

// Une icone avec son texte en dessous (TEL, MAIL, PARTAGE)
class SectionIcone extends StatelessWidget {
  final IconData icone;
  final String libelle;

  const SectionIcone({super.key, required this.icone, required this.libelle});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icone, color: Colors.pink, size: 32),
        const SizedBox(height: 6),
        Text(
          libelle,
          style: const TextStyle(
            color: Colors.pink,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }
}
