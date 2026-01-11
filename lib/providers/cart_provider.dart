import 'package:flutter/material.dart';
import '../models/product.dart';

// Mon Provider pour gérer le panier.
class CartProvider with ChangeNotifier {
  // Les articles dans mon panier
  final List<Product> _items = [];

  // Pour récupérer mes articles
  List<Product> get items => _items;

  // Je calcule le total en additionnant le prix de tous les articles
  double get totalPrice {
    return _items.fold(0.0, (sum, item) => sum + item.price);
  }

  // Ajouter au panier
  void addToCart(Product product) {
    _items.add(product);
    // Je notifie l'UI pour mettre à jour l'affichage
    notifyListeners();
  }

  // Retirer du panier
  void removeFromCart(Product product) {
    _items.remove(product);
    notifyListeners();
  }

  // Vider tout le panier
  void clearCart() {
    _items.clear();
    notifyListeners();
  }
}
