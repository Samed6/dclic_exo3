import 'package:fake_cloud_firestore/fake_cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:activite_firebase/controllers/redacteur_controller.dart';
import 'package:activite_firebase/models/redacteur.dart';
import 'package:activite_firebase/views/ajout_redacteur_page.dart';

void main() {
  late FakeFirebaseFirestore base;
  late RedacteurController controller;

  setUp(() {
    // Fausse base en memoire : pas besoin d'internet
    base = FakeFirebaseFirestore();
    controller = RedacteurController(firestore: base);
  });

  test('toMap contient le nom et la specialite', () {
    final r = Redacteur(id: '1', nom: 'Awa', specialite: 'Sport');
    expect(r.toMap(), {'nom': 'Awa', 'specialite': 'Sport'});
  });

  test('fromFirestore relit un document', () async {
    final ref = await base
        .collection('redacteurs')
        .add({'nom': 'Moussa', 'specialite': 'Politique'});
    final doc = await ref.get();
    final r = Redacteur.fromFirestore(doc);
    expect(r.id, ref.id);
    expect(r.nom, 'Moussa');
    expect(r.specialite, 'Politique');
  });

  test('ajouter puis lire dans le flux', () async {
    await controller.ajouterRedacteur('Awa', 'Sport');
    final snapshot = await controller.redacteursStream.first;
    expect(snapshot.docs.length, 1);
    expect(snapshot.docs.first['nom'], 'Awa');
  });

  test('modifier un redacteur', () async {
    await controller.ajouterRedacteur('Awa', 'Sport');
    final id = (await base.collection('redacteurs').get()).docs.first.id;

    await controller.modifierRedacteur(id, 'Awa Diallo', 'Culture');

    final doc = await base.collection('redacteurs').doc(id).get();
    expect(doc['nom'], 'Awa Diallo');
    expect(doc['specialite'], 'Culture');
  });

  test('supprimer un redacteur', () async {
    await controller.ajouterRedacteur('Awa', 'Sport');
    final id = (await base.collection('redacteurs').get()).docs.first.id;

    await controller.supprimerRedacteur(id);

    expect((await base.collection('redacteurs').get()).docs, isEmpty);
  });

  testWidgets('le formulaire refuse les champs vides', (tester) async {
    await tester.pumpWidget(
      MaterialApp(home: AjoutRedacteurPage(controller: controller)),
    );

    await tester.tap(find.text('Ajouter le rédacteur'));
    await tester.pump();

    expect(find.text('Veuillez entrer le nom'), findsOneWidget);
    expect(find.text('Veuillez entrer la spécialité'), findsOneWidget);
    expect((await base.collection('redacteurs').get()).docs, isEmpty);
  });

  testWidgets('le formulaire ajoute un redacteur', (tester) async {
    await tester.pumpWidget(
      MaterialApp(home: AjoutRedacteurPage(controller: controller)),
    );

    await tester.enterText(find.byType(TextFormField).at(0), 'Awa');
    await tester.enterText(find.byType(TextFormField).at(1), 'Sport');
    await tester.tap(find.text('Ajouter le rédacteur'));
    await tester.pumpAndSettle();

    expect(find.text('Rédacteur ajouté avec succès !'), findsOneWidget);
    expect((await base.collection('redacteurs').get()).docs.length, 1);
  });
}
