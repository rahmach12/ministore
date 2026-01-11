# 📱 Urban Gear (MiniStore) - Guide d'Examen README

**Nom de l'étudiante :** Rahma
**Projet :** Application E-Commerce Flutter
**Guide de révision complet**

---

## 1. Présentation du Projet 🎯

**Objectif :**
Cette application est une boutique en ligne appelée "Urban Gear". Elle permet aux utilisateurs de parcourir des produits, de filtrer par catégorie, de voir les détails, d'ajouter des articles au panier, de gérer des adresses de livraison et de passer des commandes.

**Public cible :**
Clients recherchant une expérience de shopping mobile moderne et intuitive.

**Fonctionnalités principales :**
- **Catalogue de produits :** Affichage en grille avec images et prix.
- **Détails du produit :** Description détaillée et note (rating).
- **Gestion du panier :** Ajouter/supprimer des articles, calcul du total.
- **Paiement (Checkout) :** Saisie des détails de livraison ou sélection d'une adresse enregistrée.
- **Historique des commandes :** Consultation des anciennes commandes.
- **Gestion des adresses :** Enregistrement de plusieurs adresses de livraison.
- **Design :** Look moderne couleur "Terracotta/Terre" (couleurs personnalisées).
- **Mode Sombre :** Support du mode sombre du système.

---

## 2. Architecture du Projet 🏗️

Le projet suit une architecture propre séparant l'**Interface (UI)**, la **Logique (Providers/Services)** et les **Données (Models)**.

### **Structure des dossiers :**

```
lib/
├── main.dart           # Point d'entrée. Configure les Providers et le Thème.
├── models/             # Structures de données (Les plans).
│   ├── product.dart    # Définit ce qu'est un Produit.
│   ├── order.dart      # Définit ce qu'est une Commande.
│   └── address.dart    # Définit ce qu'est une Adresse.
├── pages/              # Les Écrans (UI).
│   ├── home_page.dart  # Grille principale des produits.
│   ├── cart_page.dart  # Écran du panier.
│   ├── checkout_page.dart # Formulaire de paiement.
│   ├── product_details_page.dart # Vue d'un seul produit.
│   ├── login_page.dart # Page de connexion simple.
│   ├── main_screen.dart# Contrôleur de navigation (Barre du bas).
│   ├── orders_page.dart# Liste des commandes passées.
│   ├── profile_page.dart # Profil utilisateur avec liens.
│   ├── addresses_page.dart # Liste des adresses sauvegardées.
│   └── add_address_page.dart # Formulaire pour ajouter une adresse.
├── providers/          # Gestion de l'état (Le "Cerveau").
│   ├── cart_provider.dart    # Gère les articles du panier et le total.
│   ├── orders_provider.dart  # Gère la liste des commandes confirmées.
│   ├── theme_provider.dart   # Gère le mode Sombre/Clair.
│   └── addresses_provider.dart # Gère les adresses enregistrées.
├── services/           # Connexion aux données externes.
│   └── api_service.dart      # Récupère les données de FakeStoreAPI.
└── widgets/            # Composants UI réutilisables.
    ├── product_card.dart     # La carte qui affiche un produit.
    ├── category_chip.dart    # Bouton de filtre par catégorie.
    └── categories_drawer.dart # Menu latéral pour les catégories.
```

---

## 3. Concepts Flutter Clés pour l'Examen 🎓

### **StatelessWidget vs StatefulWidget**
* **StatelessWidget :** Statique. Ne change jamais une fois construit (ex: Icone simple).
* **StatefulWidget :** Dynamique. Peut se mettre à jour et rafraîchir l'écran quand les données changent (ex: un formulaire, une liste qui charge).

### **La méthode `build()`**
* Elle décrit **COMMENT** l'interface doit paraître.
* Flutter l'appelle à chaque fois que l'écran doit être redessiné (via `setState` ou un Provider).

### **`initState()` & `dispose()`**
* **initState() :** Appelé **UNE SEULE FOIS** au démarrage du widget. Utile pour charger les données.
* **dispose() :** Appelé quand le widget est détruit. **CRUCIAL** pour fermer les contrôleurs et libérer la mémoire.

### **Navigation**
* `Navigator.push` : Aller vers une nouvelle page.
* `Navigator.pop` : Revenir à la page précédente.

### **Async / Await & Future**
* **Future :** Une promesse que les données arriveront plus tard.
* **async/await :** Syntaxe pour attendre que les données arrivent sans bloquer l'application.

### **HTTP & JSON**
* **Package http :** Envoie des requêtes sur Internet.
* **JSON :** Le format de texte reçu. On doit le transformer en objets Dart (`fromJson`).

### **Gestion de l'état (Provider)**
* **But :** Partager des données (Panier, Commandes) entre plusieurs pages.
* **ChangeNotifier :** Une classe qui contient les données et prévient l'UI quand ça change (`notifyListeners()`).
* **MultiProvider :** Utilisé dans `main.dart` pour déclarer tous nos providers.

---

## 4. Explication du Code 📝

### **1. Chargement des produits (`ApiService` + `HomePage`)**
* Le service `ApiService` demande les données à l'URL.
* Le `FutureBuilder` dans `HomePage` attend la réponse :
    * En attente -> Affiche un chargement (`CircularProgressIndicator`).
    * Erreur -> Affiche un message d'erreur.
    * Succès -> Affiche la grille (`GridView.builder`).

### **2. Logique du Panier (`CartProvider`)**
* On a une liste `_items`.
* `addToCart` ajoute un produit et appelle `notifyListeners()`.
* `totalPrice` calcule la somme des prix en bouclant sur la liste.

### **3. Formulaires (`CheckoutPage`)**
* `TextEditingController` capture ce que l'utilisateur écrit.
* `validator` vérifie si le champ est vide.
* **Auto-remplissage :** Quand on choisit une adresse, on fait `_nameController.text = adresse.nom` pour remplir la case automatiquement.

---

## 5. Flux de Données (Data Flow) 🔄

**Exemple : Ajouter une adresse**

1. **UI :** L'utilisateur tape "Maison" dans le formulaire.
2. **Contrôleur :** `_nameController` récupère le texte.
3. **Action :** Clic sur "Sauvegarder".
4. **Provider :** On appelle `addAddress(nouvelleAdresse)`.
5. **Notification :** Le provider fait `notifyListeners()`.
6. **Mise à jour :** Toutes les pages qui affichent les adresses se rafraîchissent toutes seules.

---

## 6. Questions Typiques & Erreurs à Éviter ⚠️

### **Questions possibles du prof :**
* **Pourquoi utiliser un Provider au lieu de simples variables ?**
    * *Réponse : Pour éviter de passer les données manuellement de page en page et pour séparer la logique de l'interface.*
* **C'est quoi `notifyListeners()` ?**
    * *Réponse : C'est la fonction qui prévient Flutter que les données ont changé et qu'il faut redessiner les widgets.*
* **À quoi sert le fichier `product.dart` dans `models` ?**
    * *Réponse : C'est le "plan" (la structure) d'un produit. Il définit qu'un produit a un nom, un prix, une image, etc.*

### **Erreurs fréquentes :**
* ❌ Oublier `notifyListeners()` : les données changent mais l'écran ne bouge pas.
* ❌ Oublier `dispose()` : crée des fuites de mémoire.
* ❌ Faire des appels API lourds dans le `build()` (ça ralentit l'app).

---



## 8. Aide-Mémoire (Cheat Sheet) 📝

* **Stateless :** Interface fixe.
* **Stateful :** Interface qui bouge (formulaires, listes).
* **setState() :** Rafraîchit **une seule** page.
* **Provider :** Rafraîchit **toute** l'app où c'est nécessaire.
* **Scaffold :** Structure de base d'une page (Barre du haut, corps de page).
* **ListView.builder :** Pour afficher une liste efficace (ne charge que ce qui est visible).

**Bonne chance pour ton examen Rahma ! Tu vas assurer ! 💪**
