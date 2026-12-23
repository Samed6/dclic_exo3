import 'package:cloud_firestore/cloud_firestore.dart';

// Modele : represente un redacteur du magazine
class Redacteur {
  final String id;
  final String nom;
  final String specialite;

  Redacteur({
    required this.id,
    required this.nom,
    required this.specialite,
  });

  // Cree un Redacteur a partir d'un document Firestore
  factory Redacteur.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return Redacteur(
      id: doc.id,
      nom: data['nom'] ?? '',
      specialite: data['specialite'] ?? '',
    );
  }

  // Transforme le redacteur en Map pour l'envoyer a Firestore
  // (l'id n'est pas dedans, c'est Firestore qui le gere)
  Map<String, dynamic> toMap() {
    return {
      'nom': nom,
      'specialite': specialite,
    };
  }
}
