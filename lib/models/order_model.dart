import 'product.dart';

class OrderItem {
  final Product product;
  final int quantity;
  final double price; // цена на момент покупки

  OrderItem({
    required this.product,
    required this.quantity,
    required this.price,
  });

  double get totalPrice => price * quantity;
}

class Order {
  final String id;
  final DateTime date;
  final List<OrderItem> items;
  final double totalPrice;
  final String status; // 'ожидает', 'подтвержден', 'доставлен', 'отменен'

  Order({
    required this.id,
    required this.date,
    required this.items,
    required this.totalPrice,
    this.status = 'ожидает',
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'date': date.toIso8601String(),
      'items': items.map((item) => {
        'productId': item.product.id,
        'productName': item.product.name,
        'productPrice': item.price,
        'quantity': item.quantity,
      }).toList(),
      'totalPrice': totalPrice,
      'status': status,
    };
  }
}