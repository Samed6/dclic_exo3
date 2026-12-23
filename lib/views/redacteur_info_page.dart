import 'package:flutter/material.dart';

import '../controllers/redacteur_controller.dart';
import '../models/redacteur.dart';
import 'modifier_redacteur_page.dart';
import 'supprimer_redacteur_page.dart';

// Liste des redacteurs, mise a jour en direct grace au StreamBuilder
class RedacteurInfoPage extends StatelessWidget {
  final RedacteurController controller;

  const RedacteurInfoPage({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Informations des Rédacteurs'),
        backgroundColor: Colors.pink,
        foregroundColor: Colors.white,
      ),
      body: StreamBuilder(
        stream: controller.redacteursStream,
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return const Center(child: Text('Une erreur est survenue.'));
          }
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
            return const Center(child: Text('Aucun rédacteur trouvé.'));
          }

          final documents = snapshot.data!.docs;

          return ListView.builder(
            padding: const EdgeInsets.all(12),
            itemCount: documents.length,
            itemBuilder: (context, index) {
              final redacteur = Redacteur.fromFirestore(documents[index]);
              return _carteRedacteur(context, redacteur);
            },
          );
        },
      ),
    );
  }

  // Une carte blanche pour un redacteur
  Widget _carteRedacteur(BuildContext context, Redacteur redacteur) {
    // Premiere lettre du nom pour l'avatar
    final lettre = redacteur.nom.isEmpty ? '?' : redacteur.nom[0].toUpperCase();

    return Card(
      color: Colors.white,
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      margin: const EdgeInsets.symmetric(vertical: 6),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: Colors.blue,
          child: Text(lettre, style: const TextStyle(color: Colors.white)),
        ),
        title: Text(
          redacteur.nom,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text(redacteur.specialite),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            IconButton(
              icon: const Icon(Icons.edit, color: Colors.orange),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => ModifierRedacteurPage(
                      controller: controller,
                      redacteur: redacteur,
                    ),
                  ),
                );
              },
            ),
            IconButton(
              icon: const Icon(Icons.delete, color: Colors.red),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => SupprimerRedacteurPage(
                      controller: controller,
                      redacteur: redacteur,
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
