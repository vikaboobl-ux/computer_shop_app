// Импорт пакета Flutter для создания интерфейса
import 'package:flutter/material.dart';
// Импорт пакета Provider для управления состоянием
import 'package:provider/provider.dart';
// Импорт контроллера корзины (логика работы с корзиной)
import '../controllers/cart_controller.dart';
// Импорт модели корзины (CartItem и другие)
import '../models/cart_model.dart';
// Импорт экрана истории заказов
import 'order_history_screen.dart';
// Импорт экрана детальной информации о товаре
import 'product_detail_screen.dart';

/// Отображает список добавленных товаров, позволяет изменять количество,
/// удалять товары и оформлять заказ
class CartScreen extends StatelessWidget {
  const CartScreen({super.key});
  // @override означает, что мы переписываем метод родительского класса
  // Widget build возвращает элемент интерфейса (экран, кнопку, текст...)
  // BuildContext context — это объект, который знает, где находится виджет на экране
  @override
  Widget build(BuildContext context) {
    // Provider.of — забираем контроллер корзины, чтобы читать из него данные
    final cart = Provider.of<CartController>(context);
    // Theme.of(context).brightness — узнаём, какая тема сейчас включена
    final isDarkTheme = Theme.of(context).brightness == Brightness.dark;
    // Он создаёт структуру: верхнюю панель (AppBar) и основное содержимое (body).
    // Похож на "скелет", на который мы вешаем всё остальное. 
    return Scaffold(
      appBar: AppBar(
        title: const Text('Корзина'), // заголовок шапки
        // цвет шапки зависит от темы: если тёмная — тёмно-зелёный, если светлая — зелёный
        backgroundColor: isDarkTheme ? const Color(0xFF1A3C34) : const Color(0xFF4CAF50),
        foregroundColor: Colors.white,  // цвет иконок и текста в шапке — белый
      ),
      // Проверяем: есть ли товары в корзине?
      body: cart.items.isEmpty
      // СЛУЧАЙ 1: КОРЗИНА ПУСТАЯ
          ? Center( // Center - центрирует всё содержимое по середине экрана
              child: Column( // Column - располагает элементы вертикально (сверху вниз)
                mainAxisAlignment: MainAxisAlignment.center, // выравнивание по центру по вертикали
                children: [
                  // иконка корзины с контуром,размер иконки, цвет от темы
                  Icon(Icons.shopping_cart_outlined, size: 100, color: isDarkTheme ? Colors.grey[600] : Colors.grey[400]),
                  const SizedBox(height: 16), // отступ в 16 пикселей,
                  // цвет текста зависит от темы,если тёмная тема → белый цвет (немного прозрачный, 70%), если светлая тема → чёрный цвет (немного прозрачный, 87%)
                  Text('Корзина пуста', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: isDarkTheme ? Colors.white70 : Colors.black87)),
                  const SizedBox(height: 8), // маленький отступ
                  // цвет текста зависит от темы,если тёмная тема → тёмно-серый (почти не виден на тёмном фоне, но читается),
                  // если светлая тема → средне-серый (хорошо видно на белом фоне)
                  Text('Добавьте товары в корзину', style: TextStyle(color: isDarkTheme ? Colors.grey[600] : Colors.grey[500])),
                  const SizedBox(height: 24),
                   // 4. Кнопка "Продолжить покупки"
                  ElevatedButton(
                    onPressed: () => Navigator.pop(context), // закрыть корзину, вернуться назад
                    child: const Text('Продолжить покупки'),
                  ),
                ],
              ),
            )
            //СЛУЧАЙ 2: В КОРЗИНЕ ЕСТЬ ТОВАРЫ
            // Column — вертикальное расположение (список + нижняя панель)
          : Column(
              children: [
                // СПИСОК ТОВАРОВ (с прокруткой)
                Expanded( // Expanded — занимает всё свободное место, а нижняя панель будет прижата вниз
                  child: ListView.builder( // ListView.builder — создаёт список, который можно прокручивать
                    padding: const EdgeInsets.all(8),  // отступы вокруг списка
                    itemCount: cart.items.length,  // сколько товаров — столько раз повторить
                    itemBuilder: (context, index) { // для каждого товара рисуем карточку
                      final item = cart.items[index]; // берём один товар из корзины по индексу
                      //КАРТОЧКА ОДНОГО ТОВАРА
                      return Card( // Card — карточка (белый/тёмный прямоугольник с тенью)
                        margin: const EdgeInsets.only(bottom: 8), // отступ снизу между карточками
                        // Цвет фона карточки зависит от темы:
                        color: isDarkTheme ? const Color(0xFF1E2A2A) : Colors.white,
                        child: Padding(
                          padding: const EdgeInsets.all(12), // отступы внутри карточки со всех сторон по 12 пикселей
                          child: Row( // Row — горизонтальное расположение (картинка + информация + крестик)
                            children: [
                              //КАРТИНКА ТОВАРА (кликабельная)
                              GestureDetector( // GestureDetector — делает картинку нажимаемой
                                // при нажатии переходим на экран деталей
                                // Navigator.push - открывает новый экран поверх текущего
                                // context - текущее местов   приложении (знает, где открыть новый экран)
                                // MaterialPageRoute — анимация перехода (выезжает справа)
                                // builder - описывает, какой экран создать
                                // ProductDetailScreen(product: item.product) — создаём экран деталей и передаём ему выбранный товар
                                onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => ProductDetailScreen(product: item.product))),
                                child: Container( // Container — контейнер для картинки
                                  width: 80,
                                  height: 80,
                                  decoration: BoxDecoration(
                                    color: isDarkTheme ? Colors.grey[800] : Colors.grey[200],
                                    borderRadius: BorderRadius.circular(8), // скруглённые углы
                                  ),
                                  child: ClipRRect(
                                    borderRadius: BorderRadius.circular(8),
                                    // загружаем картинку из интернета,
                                    child: Image.network(item.product.imageUrl, 
                                    fit: BoxFit.cover, // картинка заполняет контейнер целиком
                                    errorBuilder: (_, __, ___) => const Icon(Icons.image_not_supported)),// если картинка не загрузилась — показываем иконку 
                                  ),
                                ),
                              ),
                              const SizedBox(width: 12), // отступ после картинки
                              //ИНФОРМАЦИЯ О ТОВАРЕ (название, цена, кнопки +/-)
                              Expanded( // Expanded - занимает всё оставшееся место
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    // Название товара
                                    Text(item.product.name, style: TextStyle(fontWeight: FontWeight.bold, color: isDarkTheme ? Colors.white : Colors.black87)),
                                    // Цена товара
                                    Text('${item.product.price} ₽', style: TextStyle(color: isDarkTheme ? const Color(0xFFBFFF00) : const Color(0xFF2E7D64))),
                                    const SizedBox(height: 8),
                                    //здесь мы даём возможность изменить кол-во товара в корзине с помощью "+" и "-"
                                    Row(
                                      children: [
                                        IconButton(
                                          icon: const Icon(Icons.remove),
                                          onPressed: () => cart.updateQuantity(item.product.id, item.quantity - 1),
                                        ),
                                        // Текущее количество (цифра)
                                        Text(item.quantity.toString()),
                                        IconButton(
                                          icon: const Icon(Icons.add),
                                          onPressed: () => cart.updateQuantity(item.product.id, item.quantity + 1),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                              //КНОПКА УДАЛИТЬ ТОВАР (крестик)
                              IconButton(
                                icon: const Icon(Icons.close),
                                onPressed: () => cart.removeFromCart(item.product.id),/// удаляем товар
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
                Container( // Container — контейнер с отступами
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      // Строка "Итого: сумма"
                      Row(
                        //здесь мы распределяем "детей" по горизонтали и раскидываем элементы по краям
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text('Итого:', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                          Text('${cart.totalPrice} ₽', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.blue)),
                        ],
                      ),
                      const SizedBox(height: 16),
                      //Кнопка "ОФОРМИТЬ ЗАКАЗ"
                      ElevatedButton(
                        onPressed: () {
                          //Создаём заказ (корзина очищается, заказ сохраняется в историю)
                          final order = cart.createOrder();
                          //Показываем диалоговое окно с подтверждением
                          showDialog(
                            context: context,
                            builder: (context) => AlertDialog(
                              title: const Text('Заказ оформлен!'),
                              content: Text('Номер заказа: #${order.id.substring(order.id.length - 6)}\nСумма: ${order.totalPrice} ₽'),
                              actions: [
                                TextButton(
                                  onPressed: () => Navigator.pop(context),// закрыть диалог
                                  child: const Text('OK'),
                                ),
                              ],
                            ),
                          );
                        },
                        child: const Text('Оформить заказ'),
                      ),
                    ],
                  ),
                ),
              ],
            ),
    );
  }
}