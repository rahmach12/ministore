import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/product.dart';

/// Service pour gérer toutes les interactions avec l'API FakeStore
class ProductService {
  // URL de base de l'API FakeStore
  static const String baseUrl = 'https://fakestoreapi.com';

  /// Récupère tous les produits depuis l'API
  /// Retourne une liste de produits ou lance une exception en cas d'erreur
  Future<List<Product>> fetchProducts() async {
    try {
      final response = await http.get(Uri.parse('$baseUrl/products'));

      if (response.statusCode == 200) {
        // Décode le JSON et convertit en liste de produits
        final List<dynamic> jsonList = json.decode(response.body);
        return jsonList.map((json) => Product.fromJson(json)).toList();
      } else {
        throw Exception('Échec du chargement des produits');
      }
    } catch (e) {
      throw Exception('Erreur de connexion: $e');
    }
  }

  /// Récupère un produit spécifique par son ID
  /// [id] - L'identifiant du produit
  Future<Product> fetchProductById(int id) async {
    try {
      final response = await http.get(Uri.parse('$baseUrl/products/$id'));

      if (response.statusCode == 200) {
        return Product.fromJson(json.decode(response.body));
      } else {
        throw Exception('Échec du chargement du produit');
      }
    } catch (e) {
      throw Exception('Erreur de connexion: $e');
    }
  }

  /// Récupère toutes les catégories disponibles
  /// Retourne une liste de noms de catégories
  Future<List<String>> fetchCategories() async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/products/categories'),
      );

      if (response.statusCode == 200) {
        final List<dynamic> jsonList = json.decode(response.body);
        return jsonList.map((category) => category.toString()).toList();
      } else {
        throw Exception('Échec du chargement des catégories');
      }
    } catch (e) {
      throw Exception('Erreur de connexion: $e');
    }
  }

  /// Récupère les produits d'une catégorie spécifique
  /// [category] - Le nom de la catégorie
  Future<List<Product>> fetchProductsByCategory(String category) async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/products/category/$category'),
      );

      if (response.statusCode == 200) {
        final List<dynamic> jsonList = json.decode(response.body);
        return jsonList.map((json) => Product.fromJson(json)).toList();
      } else {
        throw Exception('Échec du chargement des produits par catégorie');
      }
    } catch (e) {
      throw Exception('Erreur de connexion: $e');
    }
  }
}
