import 'package:flutter/material.dart';

import '../controllers/redacteur_controller.dart';
import '../widgets/section_icone.dart';
import '../widgets/section_service.dart';
import '../widgets/section_texte.dart';
import '../widgets/section_titre.dart';
import 'ajout_redacteur_page.dart';
import 'redacteur_info_page.dart';

// Page d'accueil du Magazine Infos
class PageAccueil extends StatelessWidget {
  // Controleur facultatif : sert surtout pour les tests
  final RedacteurController? controleur;

  const PageAccueil({super.key, this.controleur});

  @override
  Widget build(BuildContext context) {
    // On cree le controleur ici et on le passe aux autres pages
    final controller = controleur ?? RedacteurController();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Magazine Infos'),
        backgroundColor: Colors.pink,
        foregroundColor: Colors.white,
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(color: Colors.pink),
              child: Align(
                alignment: Alignment.bottomLeft,
                child: Text(
                  'Menu',
                  style: TextStyle(color: Colors.white, fontSize: 24),
                ),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.person_add, color: Colors.pink),
              title: const Text('Ajouter un Rédacteur'),
              onTap: () {
                Navigator.pop(context); // ferme le menu
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => AjoutRedacteurPage(controller: controller),
                  ),
                );
              },
            ),
            ListTile(
              leading: const Icon(Icons.people, color: Colors.pink),
              title: const Text('Informations des Rédacteurs'),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => RedacteurInfoPage(controller: controller),
                  ),
                );
              },
            ),
          ],
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Image.asset(
              'assets/images/couverture.jpg',
              width: double.infinity,
              height: 220,
              fit: BoxFit.cover,
            ),
            const SectionTitre(titre: 'Bienvenue au Magazine Infos'),
            const SectionTexte(
              texte: 'Retrouvez chaque jour l\'actualité, les reportages et '
                  'les analyses de notre équipe de rédacteurs.',
            ),
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  SectionIcone(icone: Icons.call, libelle: 'TEL'),
                  SectionIcone(icone: Icons.email, libelle: 'MAIL'),
                  SectionIcone(icone: Icons.share, libelle: 'PARTAGE'),
                ],
              ),
            ),
            const SectionService(
              image1: 'assets/images/rubrique1.jpg',
              image2: 'assets/images/rubrique2.jpg',
            ),
          ],
        ),
      ),
    );
  }
}
