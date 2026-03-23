# PokéCardex 📱

PokéCardex est une application mobile Flutter permettant de consulter le catalogue de cartes Pokémon du jeu de cartes à collectionner (JCC), en utilisant l'API [TCGDex v2](https://www.tcgdex.net/).

## 🌟 Fonctionnalités

*   **Navigation** : Parcourez les cartes via l'API TCGDex.
*   **Détails des cartes** :
    *   Affichage des cartes en haute qualité (format WebP).
    *   Informations complètes : Rareté, Illustrateur, Série et Set.
    *   Affichage des prix (estimations du marché).
*   **Visualisation** :
    *   **Mode Plein Écran** : Zoomez sur les cartes pour voir tous les détails.
    *   **Optimisation** : Chargement fluide des images avec mise en cache locale.
*   **Langue** : Contenu et interface localisés en Français 🇫🇷.

## 🛠 Technologies utilisées

*   **Framework** : [Flutter](https://flutter.dev/)
*   **Langage** : Dart
*   **Gestion d'état** : [Provider](https://pub.dev/packages/provider)
*   **Requêtes HTTP** : [http](https://pub.dev/packages/http)
*   **Images & Cache** : [cached_network_image](https://pub.dev/packages/cached_network_image)

## 🚀 Installation et Lancement

Pour lancer ce projet sur votre machine locale, assurez-vous d'avoir installé le [SDK Flutter](https://docs.flutter.dev/get-started/install).

1.  **Cloner le dépôt** (si applicable) ou naviguer dans le dossier du projet.

2.  **Installer les dépendances** :
    ```bash
    flutter pub get
    ```

3.  **Lancer l'application** :
    Connectez votre téléphone ou lancez un émulateur, puis exécutez :
    ```bash
    flutter run
    ```

## 📂 Structure du projet

*   `lib/models/` : Définitions des objets (Card, Set, etc.).
*   `lib/providers/` : Logique métier et gestion de l'état (CardsProvider pour les appels API).
*   `lib/screens/` : Les différentes pages de l'application.
*   `lib/widgets/` : Composants d'interface réutilisables.
*   `lib/constants/` : Constantes globales (thèmes, clés API, urls).

## 📄 Licence

Ce projet utilise l'API publique de TCGDex. Toutes les images et noms liés à Pokémon sont la propriété de The Pokémon Company International.
