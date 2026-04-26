// Подключаем Flutter
import 'package:flutter/material.dart';
// Подключаем Provider, чтобы работать с избранным
import 'package:provider/provider.dart';
// Подключаем модель товара
import '../models/product.dart';
// Подключаем контроллер избранного
import '../controllers/favorites_controller.dart';

// Это карточка товара
class ProductCard extends StatelessWidget {
  final Product product; // Сам товар, который показываем в карточке
  final VoidCallback onTap; // Что делать при нажатии на карточку
  final VoidCallback onAddToCart; // Что делать при нажатии на кнопку корзины
  final bool isDarkTheme; // Какая тема сейчас включена

  // Создаём карточку товара
  const ProductCard({
    super.key,
    required this.product,
    required this.onTap,
    required this.onAddToCart,
    required this.isDarkTheme,
  });

  // Здесь создаётся внешний вид карточки
  @override
  Widget build(BuildContext context) {
    // Получаем доступ к избранному
    final favorites = Provider.of<FavoritesController>(context);
    // Проверяем, находится ли этот товар в избранном
    final isFavorite = favorites.isFavorite(product);

    return GestureDetector(
      // При нажатии на карточку открывается товар
      onTap: onTap,
      // Основной блок карточки
      child: Container(
        height: 120,
        // Оформление карточки
        decoration: BoxDecoration(
          color: isDarkTheme ? const Color(0xFF1E2A2A) : Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            // Добавляем лёгкую тень
            BoxShadow(
              color: Colors.black.withOpacity(isDarkTheme ? 0.2 : 0.05),
              blurRadius: 4,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        // Внутри карточки элементы идут слева направо
        child: Row(
          children: [
            // Блок с изображением товара
            Container(
              width: 120,
              height: 120,
              // Фон блока изображения
              decoration: BoxDecoration(
                color: isDarkTheme ? const Color(0xFF0F1A1A) : Colors.grey[100],
                // Скругляем только левую сторону
                borderRadius: const BorderRadius.horizontal(left: Radius.circular(12)),
              ),
              // Обрезаем изображение по скруглённым углам
              child: ClipRRect(
                borderRadius: const BorderRadius.horizontal(left: Radius.circular(12)),
                // Stack нужен, чтобы поверх картинки можно было написать "НЕТ В НАЛИЧИИ"
                child: Stack(
                  children: [
                    // Загружаем картинку товара из интернета
                    Image.network(
                      product.imageUrl,
                      fit: BoxFit.cover,
                      width: 120,
                      height: 120,
                      // Если картинка не загрузилась, показываем иконку
                      errorBuilder: (_, __, ___) => Icon(
                        Icons.image_not_supported,
                        color: isDarkTheme ? Colors.grey[600] : Colors.grey[400],
                      ),
                    ),
                    // Если товара нет в наличии, затемняем картинку
                    if (!product.inStock)
                      Container(
                        color: Colors.black.withOpacity(0.6),
                        // Текст по центру картинки
                        child: const Center(
                          child: Text(
                            'НЕТ В НАЛИЧИИ',
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 12,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ),
            // Правая часть карточки занимает всё свободное место
            Expanded(
              child: Padding(
                // Отступы внутри правой части
                padding: const EdgeInsets.all(8),
                // Информация о товаре идёт сверху вниз
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  // Верхняя информация сверху, цена и кнопки снизу
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // Верхний блок: название, категория, рейтинг
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Название товара
                        Text(
                          product.name,
                          maxLines: 2,
                          // Если текст длинный, ставим троеточие
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: isDarkTheme ? Colors.white : Colors.black87,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          product.category,
                          style: TextStyle(
                            fontSize: 12,
                            color: isDarkTheme ? Colors.grey[500] : Colors.grey[600],
                          ),
                        ),
                        // Маленький отступ
                        const SizedBox(height: 4),
                        // Строка с рейтингом
                        Row(
                          children: [
                            // Иконка звезды
                            Icon(
                              Icons.star,
                              size: 12,
                              color: isDarkTheme ? const Color(0xFFBFFF00) : const Color(0xFF2E7D64),
                            ),
                            // Отступ между звездой и числом
                            const SizedBox(width: 4),
                            // Число рейтинга
                            Text(
                              product.rating.toString(),
                              style: TextStyle(
                                fontSize: 12,
                                color: isDarkTheme ? Colors.grey[400] : Colors.grey[600],
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    // Нижняя строка: цена и кнопки
                    Row(
                      // Цена слева, кнопки справа
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          // Цена товара
                          '${product.price} ₽',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                            color: isDarkTheme ? const Color(0xFFBFFF00) : const Color(0xFF2E7D64),
                          ),
                        ),
                        // Кнопки справа
                        Row(
                          children: [
                            // Кнопка избранного
                            IconButton(
                              // Если товар в избранном — сердечко закрашено,если нет — пустое сердечко
                              icon: Icon(
                                isFavorite ? Icons.favorite : Icons.favorite_border,
                                // Красный цвет, если товар уже в избранном
                                color: isFavorite ? Colors.red : (isDarkTheme ? Colors.white70 : Colors.grey),
                                size: 20,
                              ),
                              // При нажатии добавляем или убираем товар из избранного
                              onPressed: () => favorites.toggleFavorite(product),
                              // Минимальный размер кнопки
                              constraints: const BoxConstraints(minWidth: 32, minHeight: 32),
                              // Убираем лишние внутренние отступы
                              padding: EdgeInsets.zero,
                            ),
                            //Если товар есть в наличии — показываем кнопку корзины
                            if (product.inStock)
                              IconButton(
                                icon: Icon(
                                  Icons.add_shopping_cart,
                                  color: isDarkTheme ? Colors.black : Colors.white,
                                  size: 20,
                                ),
                                // При нажатии добавляем товар в корзину
                                onPressed: onAddToCart,
                                // Цвет круглой кнопки
                                style: IconButton.styleFrom(
                                  backgroundColor: isDarkTheme ? const Color(0xFFBFFF00) : const Color(0xFF2E7D64),
                                ),
                                // Размер кнопки
                                constraints: const BoxConstraints(minWidth: 32, minHeight: 32),
                                // Убираем лишние отступы
                                padding: EdgeInsets.zero,
                              )
                            // Если товара нет в наличии — вместо корзины показываем “НЕТ”
                            else
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                // Оформление плашки
                                decoration: BoxDecoration(
                                  color: Colors.red.withOpacity(0.2),
                                  borderRadius: BorderRadius.circular(4),
                                ),
                                child: const Text(
                                  'НЕТ',
                                  style: TextStyle(
                                    color: Colors.red,
                                    fontSize: 10,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}