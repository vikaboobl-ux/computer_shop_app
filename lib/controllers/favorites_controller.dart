import 'package:flutter/material.dart';
import '../models/product.dart';

class FavoritesController extends ChangeNotifier {
  List<Product> _favorites = [];

  List<Product> get favorites => List.unmodifiable(_favorites);
  
  bool get isEmpty => _favorites.isEmpty;
  
  int get count => _favorites.length;

  void toggleFavorite(Product product) {
    if (_favorites.any((p) => p.id == product.id)) {
      _favorites.removeWhere((p) => p.id == product.id);
    } else {
      _favorites.add(product);
    }
    notifyListeners();
  }

  bool isFavorite(Product product) {
    return _favorites.any((p) => p.id == product.id);
  }

  void clearFavorites() {
    _favorites.clear();
    notifyListeners();
  }
}