// Импорт пакета Flutter для создания виджетов и работы с UI
import 'package:flutter/material.dart';
// Импорт модели корзины (CartItem, CartModel)
import '../models/cart_model.dart';
// Импорт модели товара (Product)
import '../models/product.dart';
// Импорт модели заказа (Order, OrderItem)
import '../models/order_model.dart';

// CartController - класс управления корзиной и заказами
// ChangeNotifier - позволяет уведомлять виджеты об изменениях данных
class CartController extends ChangeNotifier {
  // Приватное поле _cart - хранит данные корзины (модель CartModel)
  final CartModel _cart = CartModel();
  List<Order> _orders = [];
  // Геттер - возвращает модель корзины (только для чтения)
  CartModel get cart => _cart;
   // Геттер - возвращает список товаров в корзине
  List<CartItem> get items => _cart.items;
  // Геттер - возвращает количество уникальных товаров в корзине
  int get itemCount => _cart.itemCount;
  // Геттер - возвращает общее количество единиц товара (сумма quantity)
  int get totalQuantity => _cart.totalQuantity;
  // Геттер - возвращает общую стоимость всех товаров в корзине
  double get totalPrice => _cart.totalPrice;
  // Геттер - возвращает неизменяемый список заказов (для безопасности)
  List<Order> get orders => List.unmodifiable(_orders);
  // Метод: добавить товар в корзину
  void addToCart(Product product) {
    _cart.addItem(product);
    notifyListeners();
  }
  // Метод: удалить товар из корзины по его id
  void removeFromCart(String productId) {
    _cart.removeItem(productId); // удаляем товар из модели
    notifyListeners(); // обновляем UI
  }
  // Метод: изменить количество товара в корзине
  void updateQuantity(String productId, int newQuantity) {
    _cart.updateQuantity(productId, newQuantity); // обновляем количество
    notifyListeners(); // обновляем UI
  }
  // Метод: полностью очистить корзину
  void clearCart() {
    _cart.clear(); // очищаем модель корзины
    notifyListeners(); // обновляем UI
  }

  // Метод: оформление заказа (создаёт заказ из содержимого корзины)
  Order createOrder() {
    // Проверка: если корзина пуста, выбрасываем исключение
    if (_cart.items.isEmpty) {
      throw Exception('Корзина пуста');
    }

      //Создаем элементы заказа на основе товаров в корзине
      // .map() - преобразует каждый CartItem в OrderItem
    final orderItems = _cart.items.map((item) => OrderItem(
      product: item.product, // товар
      quantity: item.quantity, // количество
      price: item.product.price, // цена на момент покупки
    )).toList();

      // Создаем новый заказ
    final order = Order(
      id: DateTime.now().millisecondsSinceEpoch.toString(), // уникальный ID (время в мс)
      date: DateTime.now(), // текущая дата и время
      items: orderItems, // список товаров в заказе
      totalPrice: _cart.totalPrice, // общая сумма заказа
      status: 'оформлен',  // начальный статус
    );

    // Добавляем заказ в историю (в начало списка)
    _orders.insert(0, order); // новый заказ в начало списка
    
    // Очищаем корзину после оформления заказа
    _cart.clear();
    
    notifyListeners(); // Уведомляем UI об изменениях
    return order; // Возвращаем созданный заказ
  }

    // Метод: получить заказы по определённому статусу
    // (оформлен, подтвержден, доставлен, отменен)
  List<Order> getOrdersByStatus(String status) {
    // .where() - фильтрует заказы, оставляя только с нужным статусом
    return _orders.where((order) => order.status == status).toList();
  }

    // Метод: обновить статус заказа (для администратора)
  void updateOrderStatus(String orderId, String newStatus) {
    // Ищем индекс заказа по id
    final index = _orders.indexWhere((order) => order.id == orderId);
    // Если заказ найден (index != -1)
    if (index != -1) {
      // Создаём новый заказ с обновлённым статусом
      _orders[index] = Order(
        id: _orders[index].id,
        date: _orders[index].date,
        items: _orders[index].items,
        totalPrice: _orders[index].totalPrice,
        status: newStatus, // новый статус
      );
      notifyListeners(); // обновляем UI
    }
  }

  // Очистить всю историю (опционально)
  void clearAllOrders() {
    _orders.clear(); // очищаем список заказов
    notifyListeners(); // обновляем UI
  }
}