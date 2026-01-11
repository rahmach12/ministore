import 'package:flutter/material.dart';
import '../models/address.dart';

// Provider pour gérer mes adresses de livraison.
class AddressesProvider with ChangeNotifier {
  // Liste privée pour stocker les adresses
  final List<Address> _addresses = [];

  // Je retourne une copie de la liste pour protéger mes données
  List<Address> get addresses => [..._addresses];

  // Ajouter une adresse
  void addAddress(Address address) {
    _addresses.add(address);
    // Très important : notifyListeners() prévient les widgets que les données ont changé
    notifyListeners();
  }

  // Supprimer une adresse
  void removeAddress(String id) {
    _addresses.removeWhere((addr) => addr.id == id);
    notifyListeners();
  }

  // Modifier une adresse
  void updateAddress(String id, Address newAddress) {
    final index = _addresses.indexWhere((addr) => addr.id == id);
    if (index >= 0) {
      _addresses[index] = newAddress;
      notifyListeners();
    }
  }
}
