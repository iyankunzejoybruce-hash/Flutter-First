# 📌 VibeBoard — Application Flutter Multi-Écrans (Inspirée de Pinterest)

Une application Flutter moderne et responsive inspirée de Pinterest, construite dans le cadre du projet d'évaluation **App multi-écrans avec navigation**.

---

## 🚀 Fonctionnalités & Respect du Barème

### 📱 Fonctionnalités Obligatoires (100% Validées)
- **Au moins 4 écrans distincts** :
  1. `HomeScreen` : Grille de pins avec barre de recherche et filtres par catégorie.
  2. `PinDetailScreen` : Vue détaillée d'un pin avec passage de paramètres d'un écran à l'autre.
  3. `CreatePinScreen` : Formulaire de création de pin avec validation en temps réel.
  4. `ProfileScreen` : Gestion du profil et commutateur de thème.
- **Navigation Déclarative** : Utilisation de **GoRouter** (`/`, `/detail`, `/create`, `/profile`) avec transmission d'arguments via `state.extra`.
- **Recherche & Filtrage** : Filtrage dynamique des pins en temps réel par mot-clé et par badge de catégorie.
- **Formulaire avec Validation** : Validation de 3 champs obligatoires (Titre, URL d'image valide, Description >= 10 caractères).
- **Gestion du Thème Clair/Sombre** : Bascule dynamique à l'aide d'un `ValueNotifierTheme` (InheritedWidget).

### ⚙️ Exigences Techniques
- **8+ Widgets Flutter utilisés** : `ListView`, `GridView`, `Stack`, `Card`, `CircleAvatar`, `TextFormField`, `ChoiceChip`, `SwitchListTile`.
- **3 Widgets réutilisables** (`lib/widgets/`) :
  - `PinCard` : Affiche la carte d'un pin avec image et informations de l'auteur.
  - `CustomTextField` : Champ de saisie stylisé pour le formulaire.
  - `CategoryChip` : Badge sélectionnable pour filtrer les éléments.
- **Design Responsive** : Layout adaptatif basculant de 2 colonnes (mobile) à 4 colonnes (tablette/desktop) via `MediaQuery`.
- **Séparation UI/Données** : Aucune donnée hardcodée dans les widgets (Modèle `Pin` et données fictives isolées dans `lib/data/mock_pins.dart`).

---

## 📂 Structure du Projet

```text
lib/
├── data/
│   └── mock_pins.dart         # Données fictives (séparation UI/Données)
├── models/
│   └── pin_model.dart         # Modèle de données Pin
├── router/
│   └── app_router.dart        # Router centralisé GoRouter
├── screens/
│   ├── create_pin_screen.dart # Formulaire avec validation
│   ├── home_screen.dart       # Écran principal avec liste/grille et filtres
│   ├── pin_detail_screen.dart # Écran de détail
│   └── profile_screen.dart    # Écran de profil et commutateur de thème
├── theme/
│   └── app_theme.dart         # Configuration des thèmes Light & Dark
├── widgets/
│   ├── category_chip.dart     # Widget réutilisable 1
│   ├── custom_text_field.dart # Widget réutilisable 2
│   └── pin_card.dart          # Widget réutilisable 3
└── main.dart                  # Point d'entrée principal
