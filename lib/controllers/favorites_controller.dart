// Импорт пакета Flutter для создания виджетов и работы с UI
import 'package:flutter/material.dart';
// Импорт модели товара (Product)
import '../models/product.dart';

/// Класс управления избранными товарами
/// Управляет списком товаров, добавленных пользователем в избранное
/// ChangeNotifier - позволяет уведомлять виджеты об изменениях данных
class FavoritesController extends ChangeNotifier {
  /// Приватное поле _favorites - список избранных товаров
  /// Хранит товары, которые пользователь отметил сердечком
  List<Product> _favorites = [];
  /// Геттер - возвращает неизменяемый список избранных товаров
  /// List.unmodifiable() - защищает список от случайного изменения извне
  List<Product> get favorites => List.unmodifiable(_favorites);
  /// Геттер - проверяет, пуст ли список избранного
  /// Возвращает true, если в избранном нет товаров
  bool get isEmpty => _favorites.isEmpty;
  int get count => _favorites.length;/// Геттер - возвращает количество товаров в избранном
  /// Метод: переключить статус избранного (добавить/удалить)
  /// Если товар уже в избранном - удаляет, если нет - добавляет
  void toggleFavorite(Product product) {
    // Проверяем, есть ли уже товар в избранном по его id
    if (_favorites.any((p) => p.id == product.id)) {
      // Если товар есть - удаляем его
      _favorites.removeWhere((p) => p.id == product.id);
    } else {
      // Если товара нет - добавляем
      _favorites.add(product);
    }
    // Уведомляем UI об изменении (чтобы перерисовать иконку сердечка)
    notifyListeners();
  }
  /// Метод: проверить, находится ли товар в избранном
  /// Возвращает true, если товар уже добавлен в избранное
  bool isFavorite(Product product) {
    // .any() - проверяет, есть ли хотя бы один товар с таким id
    return _favorites.any((p) => p.id == product.id);
  }
  /// Метод: полностью очистить список избранного
  /// Удаляет все товары из избранного
  void clearFavorites() {
    _favorites.clear(); // очищаем список
    notifyListeners(); // уведомляем UI об изменении
  }
}