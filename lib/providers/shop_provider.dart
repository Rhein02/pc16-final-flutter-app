import 'package:flutter/material.dart';
import '../models/product.dart';

class ShopProvider extends ChangeNotifier {
  final List<Product> _cart = [];
  final List<Product> _favorites = [];

  List<Product> get cart => _cart;
  List<Product> get favorites => _favorites;

  void addToCart(Product product) {
    _cart.add(product);
    notifyListeners();
  }

  void toggleFavorite(Product product) {
    if (_favorites.contains(product)) {
      _favorites.remove(product);
    } else {
      _favorites.add(product);
    }
    notifyListeners();
  }
}