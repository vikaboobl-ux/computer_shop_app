// Импортируем Flutter для создания интерфейса
import 'package:flutter/material.dart';
// Импортируем Provider, чтобы работать с корзиной
import 'package:provider/provider.dart';
// Импортируем модель товара
import '../models/product.dart';
// Импортируем контроллер корзины
import '../controllers/cart_controller.dart';

// Экран подробной информации о товаре
class ProductDetailScreen extends StatefulWidget {
  // Товар, информацию о котором будем показывать
  final Product product;

  // Конструктор экрана
  const ProductDetailScreen({
    super.key,
    required this.product,
  });
  // Создаём состояние экрана
  @override
  State<ProductDetailScreen> createState() => _ProductDetailScreenState();
}

// Состояние экрана товара
class _ProductDetailScreenState extends State<ProductDetailScreen> {
  // Количество товара, которое пользователь хочет добавить в корзину
  int quantity = 1;

  // Метод build рисует экран
  @override
  Widget build(BuildContext context) {
    // Проверяем, включена ли тёмная тема
    final isDarkTheme = Theme.of(context).brightness == Brightness.dark;
    
    // Возвращаем основной экран
    return Scaffold(
      // Верхняя панель
      appBar: AppBar(
        title: Text(widget.product.name),
        backgroundColor: isDarkTheme ? const Color(0xFF1A3C34) : const Color(0xFF4CAF50),
        foregroundColor: Colors.white,
      ),
      // Основное содержимое экрана с прокруткой
      body: SingleChildScrollView(
        // Располагаем элементы вертикально
        child: Column(
          // Выравниваем элементы по левому краю
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Блок с изображением товара
            Container(
              height: 250,
              width: double.infinity,
              color: isDarkTheme ? const Color(0xFF0F1A1A) : Colors.grey[100],
              child: Image.network(
                widget.product.imageUrl,
                // Картинка помещается внутри блока полностью
                fit: BoxFit.contain,
                errorBuilder: (context, error, stackTrace) {
                  return Center(
                    child: Column(
                      // Центрируем заглушку по вертикали
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        // Иконка ошибки изображения
                        Icon(Icons.image_not_supported, size: 50, color: Colors.grey[400]),
                        const SizedBox(height: 8),
                        Text('Изображение недоступно', style: TextStyle(color: Colors.grey[600])),
                      ],
                    ),
                  );
                },
              ),
            ),
             // Отступы вокруг информации о товаре
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                // Выравниваем текст по левому краю
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Название товара
                  Text(
                    widget.product.name,
                    style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  // Строка с категорией и наличием
                  Row(
                    children: [
                      // Бейдж категории товара
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: isDarkTheme ? const Color(0xFFBFFF00).withOpacity(0.1) : const Color(0xFF2E7D64).withOpacity(0.1),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        // Название категории
                        child: Text(
                          widget.product.category,
                          style: TextStyle(
                            color: isDarkTheme ? const Color(0xFFBFFF00) : const Color(0xFF2E7D64),
                          ),
                        ),
                      ),
                      // Отступ между бейджами
                      const SizedBox(width: 8),
                      // Если товара нет в наличии, показываем красную надпись
                      if (!widget.product.inStock)
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                          decoration: BoxDecoration(
                            color: Colors.red.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: const Text('Нет в наличии', style: TextStyle(color: Colors.red)),
                        ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  // Цена товара
                  Text(
                    '${widget.product.price} ₽',
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: isDarkTheme ? const Color(0xFFBFFF00) : const Color(0xFF2E7D64),
                    ),
                  ),
                  const SizedBox(height: 16),
                   // Заголовок описания
                  const Text('Описание', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  // Текст описания товара
                  Text(widget.product.description, style: const TextStyle(fontSize: 14)),
                  const SizedBox(height: 16),
                  // Заголовок характеристик
                  const Text('Характеристики', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  // Блок с характеристиками товара
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: isDarkTheme ? const Color(0xFF1E2A2A) : Colors.grey[100],
                      borderRadius: BorderRadius.circular(8),
                    ),
                    // Текст характеристик
                    child: Text(widget.product.specifications, style: const TextStyle(fontSize: 14)),
                  ),
                  const SizedBox(height: 24),
                  // Если товар есть в наличии, показываем выбор количества
                  if (widget.product.inStock) ...[
                    // Заголовок количества
                    const Text('Количество', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 8),
                    // Строка с кнопками минус и плюс
                    Row(
                      children: [
                        // Кнопка уменьшения количества
                        IconButton(
                          icon: const Icon(Icons.remove),
                          // При нажатии уменьшаем количество, но не ниже 1
                          onPressed: () => setState(() => quantity = quantity > 1 ? quantity - 1 : 1),
                        ),
                        // Текст с текущим количеством
                        Container(
                          width: 50,
                          alignment: Alignment.center,
                          child: Text(quantity.toString(), style: const TextStyle(fontSize: 18)),
                        ),
                        // Кнопка увеличения количества
                        IconButton(
                          icon: const Icon(Icons.add),
                          onPressed: () => setState(() => quantity++),
                        ),
                      ],
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
      // Нижняя кнопка показывается только если товар есть в наличии
      bottomNavigationBar: widget.product.inStock
          ? Container(
              padding: const EdgeInsets.all(16),
              // Кнопка добавления в корзину
              child: ElevatedButton(
                // При нажатии добавляем товар в корзину
                onPressed: () {
                  // Получаем контроллер корзины
                  final cart = Provider.of<CartController>(context, listen: false);
                  // Добавляем товар столько раз, сколько выбрал пользователь
                  for (int i = 0; i < quantity; i++) {
                    cart.addToCart(widget.product);
                  }
                  // Показываем сообщение, что товар добавлен
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('${widget.product.name} добавлен в корзину ($quantity шт.)'),
                      duration: const Duration(seconds: 2),
                    ),
                  );
                  // Закрываем экран товара и возвращаемся назад
                  Navigator.pop(context);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: isDarkTheme ? const Color(0xFFBFFF00) : const Color(0xFF2E7D64),
                  foregroundColor: isDarkTheme ? Colors.black : Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                child: const Text('В корзину', style: TextStyle(fontSize: 16)),
              ),
            )
            // Если товара нет в наличии, нижнюю кнопку не показываем
          : null,
    );
  }
}