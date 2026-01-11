import 'package:flutter/material.dart';
import '../models/order.dart';
import '../models/product.dart';

// Provider pour gérer l'historique de mes commandes.
class OrdersProvider with ChangeNotifier {
  final List<Order> _orders = [];

  // Je récupère mes commandes (copie de la liste)
  List<Order> get orders {
    return [..._orders];
  }

  // Ajouter une nouvelle commande
  void addOrder(List<Product> cartProducts, double total) {
    // J'ajoute la nouvelle commande au début de la liste (index 0)
    _orders.insert(
      0,
      Order(
        id: DateTime.now().toString(), // ID unique basique
        amount: total,
        dateTime: DateTime.now(),
        products:
            List.from(cartProducts), // Je sauvegarde les produits commandés
      ),
    );
    notifyListeners();
  }
}
