# Magazine Infos : gestion des rédacteurs

Activité 3 de la formation Flutter (Dclic) : application mobile Flutter connectée à **Firebase Cloud Firestore**, organisée en **MVC**.

L'application « Magazine Infos » permet de gérer les rédacteurs du magazine : ajouter, afficher, modifier et supprimer (CRUD). Les données sont enregistrées dans la collection `redacteurs` de Firestore et la liste se met à jour toute seule grâce à un `StreamBuilder`.

## Fonctionnalités

- Page d'accueil avec image de couverture, texte de bienvenue, icônes TEL, MAIL, PARTAGE et deux images de rubriques.
- Menu latéral (Drawer) avec deux entrées : « Ajouter un Rédacteur » et « Informations des Rédacteurs ».
- Ajout d'un rédacteur (nom et spécialité) avec un formulaire qui refuse les champs vides.
- Liste des rédacteurs en temps réel, chaque carte a un bouton modifier (orange) et supprimer (rouge).
- Modification avec les champs déjà remplis.
- Suppression avec une page de confirmation.
- Messages de succès après chaque opération, et message si la liste est vide ou si Firestore renvoie une erreur.

## Architecture MVC

```
lib/
├── main.dart                         # initialise Firebase et lance l'application
├── models/
│   └── redacteur.dart                # Modèle : classe Redacteur, fromFirestore() et toMap()
├── controllers/
│   └── redacteur_controller.dart     # Contrôleur : seul fichier qui parle à Firestore
├── views/
│   ├── page_accueil.dart             # accueil + Drawer, crée le contrôleur
│   ├── ajout_redacteur_page.dart     # formulaire d'ajout
│   ├── redacteur_info_page.dart      # liste en temps réel (StreamBuilder)
│   ├── modifier_redacteur_page.dart  # formulaire de modification
│   └── supprimer_redacteur_page.dart # confirmation de suppression
└── widgets/
    ├── section_titre.dart            # titre de l'accueil
    ├── section_texte.dart            # texte de description
    ├── section_icone.dart            # une icône avec son libellé
    └── section_service.dart          # les deux images de rubriques
```

- **Modèle** (`Redacteur`) : contient `id`, `nom` et `specialite`. `fromFirestore()` transforme un document Firestore en objet, `toMap()` fait l'inverse.
- **Contrôleur** (`RedacteurController`) : contient `redacteursStream`, `ajouterRedacteur()`, `modifierRedacteur()` et `supprimerRedacteur()`. Les vues n'appellent jamais Firestore directement.
- **Vues** : elles affichent les données et appellent le contrôleur. Le contrôleur est créé dans `PageAccueil` puis passé aux autres pages par leur constructeur.

## Structure dans Firestore

```
redacteurs (collection)
└── <id généré par Firestore> (document)
    ├── nom: "Awa Diallo"        (string)
    └── specialite: "Sport"      (string)
```

## Technologies

- Flutter 3.50 / Dart 3.14
- `firebase_core` et `cloud_firestore`
- `fake_cloud_firestore` (seulement pour les tests)
- Plugin Gradle `com.google.gms.google-services`

## Installation

1. Cloner le dépôt :
   ```
   git clone https://github.com/Samed6/dclic_exo3.git
   cd dclic_exo3
   ```
2. Créer un projet sur la [console Firebase](https://console.firebase.google.com), puis une base Firestore en mode test avec une collection `redacteurs`.
3. Ajouter une application Android avec le nom de package `com.example.activite_firebase`.
4. Télécharger le fichier `google-services.json` et le placer dans `android/app/`.
   Ce fichier n'est pas dans le dépôt car il contient la clé du projet Firebase (il est dans le `.gitignore`).
5. Installer les paquets et lancer l'application sur un téléphone Android :
   ```
   flutter pub get
   flutter run
   ```

## Tests

```
flutter test
```

7 tests : le modèle (`toMap`, `fromFirestore`), le contrôleur (ajout, lecture du flux, modification, suppression) et le formulaire d'ajout (champs vides refusés, ajout réussi). Ils utilisent une fausse base Firestore en mémoire, donc pas besoin d'internet.

## Remarques

- La base est en **mode test** : tout le monde peut lire et écrire pendant 30 jours. C'est suffisant pour l'exercice, mais pour une vraie application il faudrait des règles de sécurité et une authentification.
- Les boutons TEL, MAIL et PARTAGE de l'accueil sont décoratifs.

## Crédits des images

Photos libres de droits (domaine public) venant de Wikimedia Commons :

- `couverture.jpg` : [Bozen 1 (232).JPG](https://commons.wikimedia.org/wiki/File:Bozen_1_(232).JPG)
- `rubrique1.jpg` : [CBC journalists in Montreal.jpg](https://commons.wikimedia.org/wiki/File:CBC_journalists_in_Montreal.jpg)
- `rubrique2.jpg` : [Helsingin-Sanomat-1965.jpg](https://commons.wikimedia.org/wiki/File:Helsingin-Sanomat-1965.jpg)
