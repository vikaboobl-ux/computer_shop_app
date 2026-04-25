import 'package:flutter/material.dart';
import '../models/cart_model.dart';
import '../models/product.dart';
import '../models/order_model.dart';

class CartController extends ChangeNotifier {
  final CartModel _cart = CartModel();
  List<Order> _orders = [];

  CartModel get cart => _cart;
  
  List<CartItem> get items => _cart.items;
  
  int get itemCount => _cart.itemCount;
  
  int get totalQuantity => _cart.totalQuantity;
  
  double get totalPrice => _cart.totalPrice;
  
  List<Order> get orders => List.unmodifiable(_orders);

  void addToCart(Product product) {
    _cart.addItem(product);
    notifyListeners();
  }

  void removeFromCart(String productId) {
    _cart.removeItem(productId);
    notifyListeners();
  }

  void updateQuantity(String productId, int newQuantity) {
    _cart.updateQuantity(productId, newQuantity);
    notifyListeners();
  }

  void clearCart() {
    _cart.clear();
    notifyListeners();
  }

  // Новый метод: оформление заказа
  Order createOrder() {
    if (_cart.items.isEmpty) {
      throw Exception('Корзина пуста');
    }

    // Создаем элементы заказа
    final orderItems = _cart.items.map((item) => OrderItem(
      product: item.product,
      quantity: item.quantity,
      price: item.product.price,
    )).toList();

    // Создаем заказ
    final order = Order(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      date: DateTime.now(),
      items: orderItems,
      totalPrice: _cart.totalPrice,
      status: 'оформлен',
    );

    // Добавляем в историю
    _orders.insert(0, order); // новый заказ в начало списка
    
    // Очищаем корзину
    _cart.clear();
    
    notifyListeners();
    return order;
  }

  // Получить заказы по статусу
  List<Order> getOrdersByStatus(String status) {
    return _orders.where((order) => order.status == status).toList();
  }

  // Обновить статус заказа (для администратора)
  void updateOrderStatus(String orderId, String newStatus) {
    final index = _orders.indexWhere((order) => order.id == orderId);
    if (index != -1) {
      _orders[index] = Order(
        id: _orders[index].id,
        date: _orders[index].date,
        items: _orders[index].items,
        totalPrice: _orders[index].totalPrice,
        status: newStatus,
      );
      notifyListeners();
    }
  }

  // Очистить всю историю (опционально)
  void clearAllOrders() {
    _orders.clear();
    notifyListeners();
  }
}