# 📚 BookHub

**BookHub** est une application Flutter moderne et élégante dédiée à la découverte et à l'achat de livres. Cette application offre une expérience utilisateur fluide avec un design soigné et une interface intuitive.

## 🎨 Design & Palette de Couleurs

Nous avons mis en place une identité visuelle cohérente avec une palette de couleurs moderne centrée sur le violet :

### Palette de Couleurs

| Couleur | Code Hex | Usage |
|---------|----------|-------|
| **Violet Foncé** | `#4b1d8f` | Couleur primaire, AppBar, boutons principaux |
| **Violet Clair** | `#9b5de5` | Boutons secondaires, accents, dégradés |
| **Blanc** | `#FFFFFF` | Fond de l'application |
| **Gris Texte** | `#1F2937` | Couleur du texte principal |

### Police de Caractères

L'application utilise la police **Poppins** (via `google_fonts`) pour une typographie moderne et lisible dans toute l'application.

## ✨ Fonctionnalités Implémentées

### 1. Splash Screen
- Écran de démarrage avec le logo BookHub
- Redirection automatique vers la page de connexion après 3 secondes
- Configuration native pour Android, iOS et Web via `flutter_native_splash`

### 2. Pages d'Authentification

#### Page de Connexion (`/connexion`)
- Design avec image de fond (`connexion.jpeg`) et overlay transparent
- Formulaire de connexion (email et mot de passe)
- Boutons de connexion sociale avec dégradé violet :
  - Connexion via Google (icône)
  - Connexion via Twitter (icône)
- Lien vers la page d'inscription

#### Page d'Inscription (`/inscription`)
- Même design que la page de connexion pour la cohérence
- Formulaire complet avec validation :
  - Nom complet
  - Email (avec validation)
  - Mot de passe (minimum 6 caractères)
  - Confirmation du mot de passe
- Boutons de connexion sociale identiques à la page de connexion
- Lien vers la page de connexion

### 3. Page d'Accueil (`/`)
- Affichage du logo de l'application (`app_icon.png`)
- Design responsive (adaptatif mobile/desktop)
- Navigation vers les différentes sections

### 4. Autres Pages
- **Articles** (`/articles`) : Catalogue de livres disponibles
- **Statistiques** (`/stats`) : Visualisation des données
- **Fermeture** (`/fermeture`) : Page de clôture avec vidéo

## 🛠️ Technologies & Packages Utilisés

### Dépendances Principales
- `flutter` : Framework de développement
- `google_fonts: ^6.1.0` : Intégration de la police Poppins
- `font_awesome_flutter: ^10.7.0` : Icônes pour les réseaux sociaux (Google, Twitter)
- `video_player: ^2.8.1` : Lecture de vidéos

### Outils de Développement
- `flutter_native_splash: ^2.4.0` : Génération du splash screen natif
- `flutter_launcher_icons: ^0.13.1` : Génération des icônes d'application

## 📁 Structure du Projet

```
lib/
├── main.dart                 # Point d'entrée de l'application
├── pages/
│   ├── splash_screen_page.dart    # Écran de démarrage
│   ├── connexion_page.dart        # Page de connexion
│   ├── inscription_page.dart      # Page d'inscription
│   ├── accueil_page.dart          # Page d'accueil
│   ├── articles_page.dart         # Catalogue de livres
│   ├── stats_page.dart            # Statistiques
│   └── fermeture_page.dart        # Page de fermeture
└── widgets/
    └── navigation_bar.dart         # Barre de navigation personnalisée

assets/
├── icon/
│   ├── app_icon.png         # Icône de l'application
│   └── app_icon_bg.png      # Icône pour le splash screen
└── images/
    ├── connexion.jpeg       # Image de fond pour les pages d'auth
    ├── exemples.jpeg        # Images d'exemples
    └── couverture_*.jpeg    # Couvertures de livres
```

## 🚀 Installation & Lancement

### Prérequis
- Flutter SDK (>= 3.0.0)
- Dart SDK (>= 3.0.0)
- Un émulateur ou un appareil physique

### Installation

1. **Cloner le projet** (si applicable) ou naviguer dans le dossier
```bash
cd BookHub
```

2. **Installer les dépendances**
```bash
flutter pub get
```

3. **Générer les icônes** (si vous avez modifié `app_icon.png`)
```bash
dart run flutter_launcher_icons
```

4. **Générer le splash screen** (si nécessaire)
```bash
flutter pub run flutter_native_splash:create
```

### Lancement

Pour lancer l'application :
```bash
flutter run
```

L'application démarre automatiquement sur le splash screen, puis redirige vers la page de connexion.

## 🎯 Points Clés du Design

### Design des Pages d'Authentification
- **Image de fond** : Utilisation de `connexion.jpeg` avec un overlay noir à 80% d'opacité pour améliorer la lisibilité
- **Cartes semi-transparentes** : Formulaires dans des conteneurs blancs à 95% d'opacité avec ombres portées
- **Boutons sociaux** : Design épuré avec uniquement les logos (FontAwesome), dégradé violet du clair vers le foncé
- **Bordures arrondies** : Rayon de 12px pour un aspect moderne

### Responsive Design
- Adaptation automatique pour mobile et desktop
- Utilisation de `LayoutBuilder` pour détecter la taille de l'écran
- Mise en page flexible avec `Expanded` et `Flex`

## 📝 Notes Importantes

### Icônes de l'Application
- L'icône principale est définie dans `assets/icon/app_icon.png`
- Pour changer l'icône, remplacez le fichier et exécutez :
  ```bash
  dart run flutter_launcher_icons
  ```
- Les icônes natives sont générées automatiquement pour Android, iOS et Web

### Navigation
- Route initiale : `/splash` (splash screen)
- Après le splash : redirection automatique vers `/connexion`
- Toutes les routes sont définies dans `main.dart`

### Personnalisation
- Les couleurs sont centralisées dans `main.dart` via le `ThemeData`
- La police Poppins est appliquée globalement via `fontFamily`
- Les styles de boutons sont définis dans `elevatedButtonTheme`

## 🤝 Contribution

Ce projet est un travail de groupe. N'hésitez pas à :
- Proposer des améliorations
- Signaler des bugs
- Partager vos idées pour les prochaines fonctionnalités

## 📄 Licence

Ce projet est développé dans le cadre d'un travail universitaire.

---

**Développé pour les amoureux des livres**
