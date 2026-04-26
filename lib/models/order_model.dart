// Импорт модели товара (Product) из соседнего файла
import 'product.dart';
/// Класс OrderItem - представляет одну позицию в заказе
/// Отличается от CartItem тем, что сохраняет цену на момент покупки
/// (даже если цена товара изменится позже, в заказе останется старая)
class OrderItem {
  /// Товар (название, описание и т.д.)
  final Product product;
  /// Количество единиц товара в заказе
  final int quantity;
  /// Цена товара на момент оформления заказа
  /// Сохраняется отдельно, чтобы при изменении цены в каталоге
  /// цена в заказе не менялась
  final double price; // цена на момент покупки
  /// Конструктор класса OrderItem
  /// Все параметры обязательные (required)
  OrderItem({
    required this.product, // товар
    required this.quantity, // количество
    required this.price, // цена на момент покупки
  });
  /// Геттер - вычисляет общую стоимость для этой позиции
  /// Цена на момент покупки × количество
  double get totalPrice => price * quantity;
}
  /// Класс Order - представляет оформленный заказ
  /// Содержит информацию о заказе: номер, дата, список товаров, сумма, статус
class Order {
  /// Уникальный идентификатор заказа
  /// Обычно формируется из временной метки (millisecondsSinceEpoch)
  final String id;
  /// Дата и время оформления заказа
  final DateTime date;
  /// Список товаров в заказе (OrderItem)
  final List<OrderItem> items;
  /// Общая сумма заказа
  final double totalPrice;
  final String status; //отслеживает этапы обработки 'ожидает', 'подтвержден', 'доставлен', 'отменен'
  /// Конструктор класса Order
  /// id, date, items, totalPrice - обязательные параметры
  /// status - необязательный, по умолчанию 'ожидает'
  Order({
    required this.id,
    required this.date,
    required this.items,
    required this.totalPrice,
    this.status = 'ожидает',
  });
  /// Метод: преобразует объект Order в формат JSON
  /// Используется для сохранения заказа в базу данных или отправки на сервер
  Map<String, dynamic> toJson() {
    return {
      'id': id, // идентификатор заказа
      'date': date.toIso8601String(), // дата в ISO формате (2024-04-26T10:30:00)
      'items': items.map((item) => {  // список товаров в заказе
        'productId': item.product.id, // ID товара
        'productName': item.product.name, // название товара
        'productPrice': item.price, // цена на момент покупки
        'quantity': item.quantity, // количество
      }).toList(),
      'totalPrice': totalPrice, // общая сумма заказа
      'status': status,  // статус заказа
    };
  }
}