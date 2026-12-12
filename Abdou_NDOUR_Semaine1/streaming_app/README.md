# streaming_app

A new Flutter project.

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Lab: Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Cookbook: Useful Flutter samples](https://docs.flutter.dev/cookbook)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.
# Application d'émissions de streaming (Flutter, architecture MVC)

Application Flutter affichant une grille réactive d'émissions de streaming, avec une page de détail (animation Hero) listant des diffusions aléatoires.

## Structure du projet

```
lib/
├── main.dart                        # Point d'entrée : crée le contrôleur et lance l'app
├── models/
│   ├── emission.dart                # Données d'une émission
│   ├── diffusion.dart               # Données d'une diffusion + format de date
│   └── diffusion_service.dart       # Génération aléatoire de diffusions
├── controllers/
│   └── emission_controller.dart     # Coordination Vue <-> Modèle
└── views/
    ├── home_page.dart               # Écran principal + navigation
    ├── grille_emissions.dart        # Grille réactive
    ├── carte_emission.dart          # Carte visuelle d'une émission
    └── detail_page.dart             # Écran de détail
```

## Répartition des responsabilités

| Couche | Rôle | Règles respectées |
|---|---|---|
| **Modèle** | Classes de données (`Emission`, `Diffusion`) et logique métier (`DiffusionService`, format de date) | Aucun import Flutter, ni `BuildContext`, ni `setState` |
| **Vue** | Affichage uniquement : `HomePage`, `GrilleEmissions`, `CarteEmission`, `DetailPage` | Données reçues par constructeur, interactions remontées par callback, aucune logique métier |
| **Contrôleur** | `EmissionController` : charge les émissions (`loadEmissions`), les expose (`getEmissions`), fournit les diffusions (`getDiffusions`) et traite la sélection (`onEmissionSelected`) | Aucun widget, aucun `Navigator` : la navigation est faite par la vue |

## Schéma des échanges

```
                 1. tap sur une carte (callback onTap)
        +--------------------------------------------------+
        |                                                  v
  +-----------+   2. onEmissionSelected(e)           +--------------+
  |   VUE     | -----------------------------------> | CONTRÔLEUR   |
  | HomePage  |   3. getDiffusions(e)                | Emission-    |
  | Grille    | <----------------------------------- | Controller   |
  | Carte     |   retourne émission + diffusions     +--------------+
  | Detail    |                                             |
  +-----------+                                             | 4. lit / génère
        |                                                   v
        | 5. Navigator.push(DetailPage)              +--------------+
        |    (la vue navigue)                        |   MODÈLE     |
        v                                            | Emission     |
  Affichage du détail                                | Diffusion    |
                                                     | Diffusion-   |
                                                     | Service      |
                                                     +--------------+
```

## Exécuter l'application

```bash
flutter pub get
flutter run
```

Les 6 images doivent être présentes dans `assets/images/` : `documentaires.jpg`, `mode.jpg`, `enquetes.jpg`, `foot.jpg`, `meteo.jpg`, `news.jpg`.

## Tester l'application

1. Lancer `flutter analyze` : aucune erreur attendue.
2. Vérifier que la grille affiche 6 émissions et s'adapte à la largeur de l'écran.
3. Appuyer sur une émission : la page de détail s'ouvre avec l'animation Hero.
4. Revenir puis rouvrir la même émission : les diffusions et dates sont identiques (mises en cache par le contrôleur).
5. Vérifier que `models/` et `controllers/` ne contiennent aucun `import 'package:flutter/...'`.