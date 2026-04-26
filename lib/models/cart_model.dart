// Импорт модели товара (Product) из соседнего файла
import 'product.dart';
/// Класс CartItem - представляет одну позицию в корзине
/// Хранит информацию о товаре и его количестве
class CartItem {
  /// Товар (название, цена, описание и т.д.)
  final Product product;
  /// Количество единиц этого товара в корзине
  /// Может изменяться (поэтому не final)
  int quantity;
  /// Конструктор класса CartItem
  /// product - обязательный параметр
  /// quantity - по умолчанию равен 1
  CartItem({
    required this.product, // товар (обязателен)
    this.quantity = 1, // количество (по умолчанию 1)
  });
  /// Геттер - вычисляет общую стоимость для этой позиции
  /// Цена одного товара × количество
  double get totalPrice => product.price * quantity;
}
/// Класс CartModel - управляет всей корзиной
/// Хранит список позиций и предоставляет методы для работы с ними
class CartModel {
  /// Приватное поле _items - список позиций в корзине
  /// Начинается с пустого списка
  List<CartItem> _items = [];
  /// Геттер - возвращает неизменяемый список позиций
  /// List.unmodifiable() - защищает от изменений извне
  List<CartItem> get items => List.unmodifiable(_items);
  /// Геттер - возвращает количество уникальных товаров в корзине
  /// (не общее количество единиц, а число разных товаров)
  int get itemCount => _items.length;
  /// Геттер - вычисляет общую стоимость всех товаров в корзине
  /// .fold() - проходит по всем элементам и суммирует их totalPrice
  /// Начинает с 0, затем прибавляет цену каждого товара
  double get totalPrice => _items.fold(0, (sum, item) => sum + item.totalPrice);
  /// Геттер - вычисляет общее количество единиц товара
  /// Суммирует quantity всех позиций
  int get totalQuantity => _items.fold(0, (sum, item) => sum + item.quantity);
  /// Метод: добавить товар в корзину
  void addItem(Product product) {
    // Ищем индекс товара с таким же id (если уже есть в корзине)
    final existingIndex = _items.indexWhere((item) => item.product.id == product.id);
    
    if (existingIndex >= 0) {
      // Если товар уже есть - увеличиваем его количество на 1
      _items[existingIndex].quantity++;
    } else {
      // Если товара нет - добавляем новую позицию с количеством 1
      _items.add(CartItem(product: product));
    }
  }
  /// Метод: удалить товар из корзины по его id
  void removeItem(String productId) {
    // removeWhere - удаляет все элементы, у которых id товара совпадает
    _items.removeWhere((item) => item.product.id == productId);
  }

  /// Метод: изменить количество товара в корзине
  /// productId - идентификатор товара
  /// newQuantity - новое количество (если 0 или меньше - товар удаляется)
  void updateQuantity(String productId, int newQuantity) {
    // Ищем индекс товара с нужным id
    final index = _items.indexWhere((item) => item.product.id == productId);
    if (index >= 0) {
      if (newQuantity <= 0) {
        // Если новое количество 0 или меньше - удаляем товар из корзины
        _items.removeAt(index);
      } else {
        // Иначе обновляем количество
        _items[index].quantity = newQuantity;
      }
    }
  }
  /// Метод: полностью очистить корзину
  /// Удаляет все позиции
  void clear() {
    _items.clear(); // очищаем список
  }
}