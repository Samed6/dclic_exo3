import 'package:cloud_firestore/cloud_firestore.dart';

import '../models/redacteur.dart';

// Controleur : c'est le seul endroit qui parle a Firestore
class RedacteurController {
  final FirebaseFirestore _firestore;

  // Par defaut on prend la vraie base, mais on peut en donner une autre (pour les tests)
  RedacteurController({FirebaseFirestore? firestore})
      : _firestore = firestore ?? FirebaseFirestore.instance;

  // Flux qui se met a jour tout seul quand la collection change
  Stream<QuerySnapshot> get redacteursStream =>
      _firestore.collection('redacteurs').snapshots();

  // Ajouter un redacteur
  Future<void> ajouterRedacteur(String nom, String specialite) async {
    final redacteur = Redacteur(id: '', nom: nom, specialite: specialite);
    await _firestore.collection('redacteurs').add(redacteur.toMap());
  }

  // Modifier un redacteur existant
  Future<void> modifierRedacteur(String id, String nom, String specialite) async {
    final redacteur = Redacteur(id: id, nom: nom, specialite: specialite);
    await _firestore.collection('redacteurs').doc(id).update(redacteur.toMap());
  }

  // Supprimer un redacteur
  Future<void> supprimerRedacteur(String id) async {
    await _firestore.collection('redacteurs').doc(id).delete();
  }
}
