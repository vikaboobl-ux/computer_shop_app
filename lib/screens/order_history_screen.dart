// Импортируем Flutter для создания интерфейса
import 'package:flutter/material.dart';
// Импортируем Provider, чтобы получить доступ к контроллеру корзины
import 'package:provider/provider.dart';
// Импортируем контроллер корзины, где хранятся заказы
import '../controllers/cart_controller.dart';
// Импортируем модель заказа
import '../models/order_model.dart';
// Импортируем экран подробной информации о товаре
import 'product_detail_screen.dart';

// Экран истории заказов
class OrderHistoryScreen extends StatelessWidget {
  // Конструктор экрана
  const OrderHistoryScreen({super.key});

  // Метод build рисует экран
  @override
  Widget build(BuildContext context) {
    // Получаем контроллер корзины через Provider
    final cartController = Provider.of<CartController>(context);
    // Получаем список заказов из контроллера
    final orders = cartController.orders;
    // Проверяем, включена ли тёмная тема
    final isDarkTheme = Theme.of(context).brightness == Brightness.dark;
    // Возвращаем основной экран
    return Scaffold(
      backgroundColor: isDarkTheme ? const Color(0xFF0F1A1A) : const Color(0xFFF9F9F9),
      appBar: AppBar(
        title: const Text('История заказов'),
        backgroundColor: isDarkTheme ? const Color(0xFF1A3C34) : const Color(0xFF4CAF50),
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      // Основная часть экрана
      body: orders.isEmpty
      // Если заказов нет, показываем пустую историю
          ? _buildEmptyHistory(isDarkTheme)
          // Если заказы есть, показываем список заказов
          : ListView.builder(
            // Отступы списка
              padding: const EdgeInsets.all(12),
              // Количество заказов
              itemCount: orders.length,
              // Создаём карточку для каждого заказа
              itemBuilder: (context, index) {
                // Получаем заказ по индексу
                final order = orders[index];
                // Возвращаем карточку заказа
                return _buildOrderCard(context, order, isDarkTheme);
              },
            ),
    );
  }
  // Метод показывает экран, если история заказов пустая
  Widget _buildEmptyHistory(bool isDarkTheme) {
    return Center(
       // Размещаем элементы по центру
      child: Column(
        // Центрируем по вертикали
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Иконка истории
          Icon(
            Icons.history,
            size: 80,
            color: isDarkTheme ? Colors.grey[600] : Colors.grey[400],
          ),
          const SizedBox(height: 16),
          Text(
            'История заказов пуста',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: isDarkTheme ? Colors.white70 : Colors.black87,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Сделайте первый заказ',
            style: TextStyle(
              color: isDarkTheme ? Colors.grey[600] : Colors.grey[500],
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }
 // Метод создаёт карточку одного заказа
  Widget _buildOrderCard(BuildContext context, Order order, bool isDarkTheme) {
    return Card(
      // Отступ снизу между карточками
      margin: const EdgeInsets.only(bottom: 16),
      color: isDarkTheme ? const Color(0xFF1E2A2A) : Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      elevation: 2,
      // Раскрывающаяся карточка
      child: ExpansionTile(
        // Цвет карточки, когда она закрыта
        collapsedBackgroundColor: isDarkTheme ? const Color(0xFF1E2A2A) : Colors.white,
        //открыта
        backgroundColor: isDarkTheme ? const Color(0xFF1E2A2A) : Colors.white,
        // Заголовок карточки
        title: Column(
          // Выравниваем содержимое по левому краю
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Верхняя строка: номер заказа и статус
            Row(
              // Размещаем номер заказа слева, статус справа
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Номер заказа,где мы показываем только первые 6 символов id заказа
                Text(
                  'Заказ #${order.id.substring(order.id.length - 6)}',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                    color: isDarkTheme ? const Color(0xFFBFFF00) : const Color(0xFF2E7D64),
                  ),
                ),
                // Контейнер со статусом заказа
                Container(
                  // Внутренние отступы статуса
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: _getStatusColor(order.status).withOpacity(0.15),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  // Текст статуса
                  child: Text(
                    _getStatusText(order.status),
                    style: TextStyle(
                      fontSize: 12,
                      color: _getStatusColor(order.status),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 6),
            // Дата заказа и количество товаров
            Text(
              '${_formatDate(order.date)} • ${order.items.length} ${_getItemsText(order.items.length)}',
              // Стиль строки с датой
              style: TextStyle(
                fontSize: 13,
                color: isDarkTheme ? Colors.grey[400] : Colors.grey[600],
              ),
            ),
          ],
        ),
        // Подзаголовок карточки - сумма заказ
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 8),
          child: Text(
            'Сумма: ${order.totalPrice} ₽',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 15,
              color: isDarkTheme ? const Color(0xFFBFFF00) : const Color(0xFF2E7D64),
            ),
          ),
        ),
        // То, что появляется при раскрытии заказа
        children: [
          // Разделительная линия
          const Divider(height: 1),
           // Создаём строки товаров внутри заказа
          ...order.items.map((item) => _buildOrderItemTile(context, item, isDarkTheme)),
          const Divider(height: 1),
          // Блок с итоговой суммой
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              // Размещаем "Итого" слева, сумму справа
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Итого:',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: isDarkTheme ? Colors.white : Colors.black87,
                  ),
                ),
                // Итоговая цена
                Text(
                  '${order.totalPrice} ₽',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: isDarkTheme ? const Color(0xFFBFFF00) : const Color(0xFF2E7D64),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
  // Метод создаёт строку товара внутри заказа
  Widget _buildOrderItemTile(BuildContext context, OrderItem item, bool isDarkTheme) {
    return ListTile(
       // Левая часть строки — картинка товара
      leading: Container(
        width: 55,
        height: 55,
        decoration: BoxDecoration(
          color: isDarkTheme ? Colors.grey[800] : Colors.grey[200],
          borderRadius: BorderRadius.circular(12),
        ),
        // Обрезаем картинку по скруглённым углам
        child: ClipRRect(
          borderRadius: BorderRadius.circular(12),
          // Загружаем изображение товара из интернета
          child: Image.network(
            item.product.imageUrl,
            // Картинка заполняет контейнер
            fit: BoxFit.cover,
            // Если картинка не загрузилась, показываем иконку
            errorBuilder: (context, error, stackTrace) {
              return Icon(
                Icons.image_not_supported,
                color: isDarkTheme ? Colors.grey[600] : Colors.grey[400],
              );
            },
          ),
        ),
      ),
      // Название товара
      title: Text(
        item.product.name,
        // Стиль названия
        style: TextStyle(
          fontWeight: FontWeight.w600,
          fontSize: 14,
          color: isDarkTheme ? Colors.white : Colors.black87,
        ),
        maxLines: 1,
        // Если название длинное, ставим троеточие
        overflow: TextOverflow.ellipsis,
      ),
      // Количество товара и цена за штуку
      subtitle: Text(
        '${item.quantity} шт × ${item.price} ₽',
        style: TextStyle(
          fontSize: 12,
          color: isDarkTheme ? Colors.grey[500] : Colors.grey[600],
        ),
      ),
      // Справа показываем общую стоимость этого товара
      trailing: Text(
        '${item.totalPrice} ₽',
        style: TextStyle(
          fontWeight: FontWeight.bold,
          fontSize: 15,
          color: isDarkTheme ? const Color(0xFFBFFF00) : const Color(0xFF2E7D64),
        ),
      ),
      // При нажатии на товар открываем его подробную страницу
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => ProductDetailScreen(
              product: item.product,
            ),
          ),
        );
      },
    );
  }
  // Метод переводит дату в удобный текст
  String _formatDate(DateTime date) {
    return '${date.day}.${date.month}.${date.year} ${date.hour.toString().padLeft(2, '0')}:${date.minute.toString().padLeft(2, '0')}';
  }
  // Метод подбирает правильное слово: товар / товара / товаров
  String _getItemsText(int count) {
    // Например: 1 товар, 21 товар
    if (count % 10 == 1 && count % 100 != 11) return 'товар';
    // Например: 2 товара, 3 товара, 4 товара
    if (count % 10 >= 2 && count % 10 <= 4 && (count % 100 < 10 || count % 100 >= 20)) return 'товара';
    return 'товаров';
  }
  // Метод возвращает цвет для статуса заказа
  Color _getStatusColor(String status) {
    switch (status) {
      case 'оформлен':
        return Colors.orange;
      case 'подтвержден':
        return Colors.blue;
      case 'доставлен':
        return Colors.green;
      case 'отменен':
        return Colors.red;
      default:
        return Colors.grey;
    }
  }
  // Метод возвращает красивый текст статуса
  String _getStatusText(String status) {
    switch (status) {
      case 'оформлен':
        return 'Оформлен';
      case 'подтвержден':
        return 'Подтвержден';
      case 'доставлен':
        return 'Доставлен';
      case 'отменен':
        return 'Отменен';
      default:
        return status;
    }
  }
}