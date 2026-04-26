// Импортируем библиотеку Flutter для создания интерфейса
import 'package:flutter/material.dart';
// Импортируем Provider, чтобы получать данные избранных товаров
import 'package:provider/provider.dart';
// Импортируем контроллер избранного
import '../controllers/favorites_controller.dart';
// Импортируем экран подробной информации о товаре
import 'product_detail_screen.dart';
// Экран избранных товаров
class FavoritesScreen extends StatelessWidget {
  final bool isDarkTheme; // Переменная показывает, включена ли тёмная тема
  // Конструктор экрана, принимает значение темы
  const FavoritesScreen({
    super.key,
    required this.isDarkTheme,
  });
  // Метод build рисует интерфейс экрана
  @override
  Widget build(BuildContext context) {
    // Получаем контроллер избранного через Provider
    final favorites = Provider.of<FavoritesController>(context);
    // Возвращаем основной каркас экрана
    return Scaffold(
      // Цвет фона экрана
      backgroundColor: isDarkTheme ? const Color(0xFF0F1A1A) : const Color(0xFFF9F9F9),
      // Верхняя панель экрана
      appBar: AppBar(
        // Заголовок в шапке
        title: const Text('Избранное'),
        // Цвет шапки
        backgroundColor: isDarkTheme ? const Color(0xFF1A3C34) : const Color(0xFF4CAF50),
        foregroundColor: Colors.white, // Цвет текста и иконок в шапке
        elevation: 0, // Убираем тень под шапкой
      ),
      //ЕСТЬ ЛИ ТОВАРЫ В ИЗБРАННОМ?
      body: favorites.favorites.isEmpty
          //ИЗБРАННОЕ ПУСТОЕ
          ? Center( // Центрируем содержимое
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center, // по центру по вертикали
                children: [
                  // Иконка пустого сердечка
                  Icon(
                    Icons.favorite_border,
                    size: 80,
                    color: isDarkTheme ? Colors.grey[600] : Colors.grey[400],
                  ),
                  const SizedBox(height: 16),// Отступ между иконкой и текстом
                  // Основной текст
                  Text(
                    'Избранное пусто',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: isDarkTheme ? Colors.white70 : Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 8),
                  // Текст-подсказка
                  Text(
                    'Добавляйте товары в избранное',
                    style: TextStyle(
                      color: isDarkTheme ? Colors.grey[600] : Colors.grey[500],
                    ),
                  ),
                ],
              ),
            )
           //В ИЗБРАННОМ ЕСТЬ ТОВАРЫ
          : ListView.builder( // Список, который можно прокручивать
              padding: const EdgeInsets.all(12),
              // Количество элементов в списке
              itemCount: favorites.favorites.length, // сколько товаров — столько раз повторяем
              itemBuilder: (context, index) {
                // Получаем товар по его номеру в списке
                final product = favorites.favorites[index];
                // Возвращаем карточку товара
                return Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  color: isDarkTheme ? const Color(0xFF1E2A2A) : Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  // Внутренние отступы карточки
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    // Горизонтальное расположение изображения и информации
                    child: Row(
                      children: [
                        GestureDetector(
                          // При нажатии открывается экран товара
                          onTap: () {
                            Navigator.push(
                              context,
                              // Переход на экран ProductDetailScreen
                              MaterialPageRoute(
                                builder: (context) => ProductDetailScreen(
                                  // Передаём выбранный товар на экран деталей
                                  product: product,
                                ),
                              ),
                            );
                          },
                          // Контейнер для изображения товара
                          child: Container(
                            width: 80,
                            height: 80,
                            // Оформление фона изображения
                            decoration: BoxDecoration(
                              color: isDarkTheme ? Colors.grey[800] : Colors.grey[200],
                              borderRadius: BorderRadius.circular(12),
                            ),
                            // Обрезаем изображение по скруглённым углам
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(12),
                              child: Image.network(
                                product.imageUrl,
                                // Изображение заполняет весь контейнер
                                fit: BoxFit.cover,
                                // Если изображение не загрузилось, показываем иконку
                                errorBuilder: (context, error, stackTrace) {
                                  return Icon(
                                    Icons.image_not_supported,
                                    color: isDarkTheme ? Colors.grey[600] : Colors.grey[400],
                                  );
                                },
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        // Блок с информацией занимает всё свободное место
                        Expanded(
                          child: Column(
                            // Выравниваем текст по левому краю
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // Название товара
                              Text(
                                product.name,
                                // Стиль названия товара
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 14,
                                  color: isDarkTheme ? Colors.white : Colors.black87,
                                ),
                                maxLines: 2,
                                // Если текст длинный, ставим троеточие
                                overflow: TextOverflow.ellipsis,
                              ),
                              // Отступ
                              const SizedBox(height: 4),
                              // Категория товара
                              Text(
                                product.category,
                                style: TextStyle(
                                  fontSize: 12,
                                  color: isDarkTheme ? Colors.grey[500] : Colors.grey[600],
                                ),
                              ),
                              const SizedBox(height: 8),
                              Row(
                                // Строка с ценой и кнопкой удаления
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    '${product.price} ₽',
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 16,
                                      color: isDarkTheme ? const Color(0xFFBFFF00) : const Color(0xFF2E7D64),
                                    ),
                                  ),
                                   // Кнопка удаления из избранного
                                  IconButton(
                                    icon: const Icon(Icons.delete, color: Colors.red),
                                    // При нажатии удаляем товар из избранного
                                    onPressed: () {
                                      favorites.toggleFavorite(product);
                                      // Показываем сообщение внизу экрана
                                      ScaffoldMessenger.of(context).showSnackBar(
                                        const SnackBar(
                                          content: Text('Удалено из избранного'),
                                          duration: Duration(seconds: 1),
                                        ),
                                      );
                                    },
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
    );
  }
}