// Импортируем библиотеку Flutter для интерфейса
import 'package:flutter/material.dart';
// Импортируем Provider для работы с контроллерами
import 'package:provider/provider.dart';
// Импортируем модель товара
import '../models/product.dart';
// Импортируем карточку товара
import '../widgets/product_card.dart';
// Импортируем контроллер корзины
import '../controllers/cart_controller.dart';
// Импортируем контроллер избранного
import '../controllers/favorites_controller.dart';
// Импортируем экран подробной информации о товаре
import 'product_detail_screen.dart';
// Импортируем экран корзины
import 'cart_screen.dart';
// Импортируем экран профиля
import 'profile_screen.dart';


// Главный экран приложения
class HomeScreen extends StatefulWidget {
  // Функция для изменения темы
  final Function(bool) onThemeChanged;
  // Переменная показывает, включена ли тёмная тема
  final bool isDarkTheme;
  // Конструктор экрана HomeScreen
  const HomeScreen({
    super.key,
    required this.onThemeChanged, // сохраняет функцию в поле
    required this.isDarkTheme, // сохраняет значение в поле
  });
  //В этом объекте хранятся все данные экрана и логика их изменения.
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}
// СОСТОЯНИЕ ГЛАВНОГО ЭКРАНА
// Здесь хранятся данные: список товаров, выбранная категория и т.д.
class _HomeScreenState extends State<HomeScreen> with TickerProviderStateMixin {
  // ДАННЫЕ (переменные)
  late List<Product> allProducts; // ВСЕ товары (без фильтрации)
  List<Product> filteredProducts = []; // ОТФИЛЬТРОВАННЫЕ товары (показываем на экране)
  String selectedCategory = 'Все';// Какая категория сейчас выбрана
  // Список всех категорий
  List<String> categories = ['Все', 'Ноутбуки', 'Мониторы', 'Периферия', 'Комплектующие'];
  // Управляет вкладками категорий
  late TabController _tabController;
  // Сколько товаров в каждой категории
  Map<String, int> categoryCounts = {};
  //Метод вызывается один раз при создании экрана
  @override
  void initState() {
    // Вызываем initState родительского класса
    super.initState();
    // Получаем список тестовых товаров
    allProducts = Product.getSampleProducts();
     // Считаем количество товаров в категориях
    _calculateCategoryCounts();
    // Сначала показываем все товары
    filterProducts('Все');
    // Создаём контроллер вкладок
    _tabController = TabController(
      // Количество вкладок равно количеству категорий
      length: categories.length, 
      // Нужно для анимации вкладок
      vsync: this,
      // Начинаем с первой вкладки
      initialIndex: 0,
    );
    // Добавляем слушатель для вкладок
    _tabController.addListener(() {
      // Проверяем, меняется ли вкладка
      if (_tabController.indexIsChanging) {
        // Фильтруем товары по выбранной категории
        filterProducts(categories[_tabController.index]);
      }
    });
  }
  // Метод вызывается при закрытии экрана
  @override
  void dispose() {
    // Удаляем контроллер вкладок из памяти,чтобы очистить память, когда экран закрывается.
    _tabController.dispose();
    // Вызываем dispose родительского класса
    super.dispose();
  }
  // Метод считает количество товаров в каждой категории
  void _calculateCategoryCounts() {
    // Сначала ставим 0 для каждой категории
    for (var category in categories) {
      categoryCounts[category] = 0;
    }
    // Проходим по всем товарам
    for (var product in allProducts) {
      // Увеличиваем счётчик категории товара на 1
      categoryCounts[product.category] = (categoryCounts[product.category] ?? 0) + 1;
    }
    // В категории "Все" количество равно общему числу товаров
    categoryCounts['Все'] = allProducts.length;
  }
  // Метод фильтрует товары по категории
  void filterProducts(String category) {
    // Обновляем экран
    setState(() {
      // Сохраняем выбранную категорию
      selectedCategory = category;
      // Если выбрана категория "Все"
      if (category == 'Все') {
        // Показываем все товары
        filteredProducts = List.from(allProducts);
      } else {
        // Иначе показываем только товары выбранной категории
        filteredProducts = allProducts
            .where((product) => product.category == category)
            .toList();
      }
    });
  }
  // Метод возвращает иконку для категории
  IconData _getCategoryIcon(String category) {
    // Проверяем название категории
    switch(category) {
      // Если категория "Ноутбуки"
      case 'Ноутбуки': return Icons.laptop;
      case 'Мониторы': return Icons.monitor;
      case 'Периферия': return Icons.keyboard;
      case 'Комплектующие': return Icons.memory;
      default: return Icons.category;
    }
  }
  // Метод открывает корзину
  void _openCart(BuildContext context) {
    Navigator.push(
      context,
      // Переход на экран корзины
      MaterialPageRoute(
        builder: (context) => const CartScreen(),
      ),
    );
  }
  // Метод открывает профиль
  void _openProfile(BuildContext context) {
    Navigator.push(
      context,
      // Переход на экран профиля
      MaterialPageRoute(
        builder: (context) => ProfileScreen(
          onThemeChanged: widget.onThemeChanged,
          isDarkTheme: widget.isDarkTheme,
        ),
      ),
    );
  }
  // Метод добавляет товар в корзину
  void _addToCart(BuildContext context, Product product) {
    // Получаем контроллер корзины через Provider
    final cart = Provider.of<CartController>(context, listen: false);
    // Добавляем товар в корзину
    cart.addToCart(product);
    // Показываем сообщение внизу экрана
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${product.name} добавлен в корзину'),
        duration: const Duration(seconds: 2),
        // Кнопка действия в сообщении
        action: SnackBarAction(
          label: 'Корзина',
          textColor: widget.isDarkTheme ? Colors.black : Colors.white,
          onPressed: () => _openCart(context),
        ),
      ),
    );
  }
// Метод build рисует главный экран
  @override
  Widget build(BuildContext context) {
    // Получаем контроллер корзины
    final cart = Provider.of<CartController>(context);
    // Контроллер вкладок по умолчанию
    return DefaultTabController(
      // Количество вкладок
      length: categories.length,
      // Основной экран
      child: Scaffold(
        // Верхняя панель
        appBar: AppBar(
          // Название приложения
          title: const Text(
            'Godzilla Power',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 20,
            ),
          ),
          // Цвет AppBar зависит от темы
          backgroundColor: widget.isDarkTheme ? const Color(0xFF1A3C34) : const Color(0xFF4CAF50),
          // Цвет текста и иконок
          foregroundColor: Colors.white,
          elevation: 2,//тень
          // Кнопки справа в AppBar
          actions: [
            // Кнопка поиска
            IconButton(
              icon: const Icon(Icons.search),
              onPressed: () => _showSearchDialog(context),
            ),
            IconButton(
              icon: const Icon(Icons.person_outline),
              // При нажатии открывается окно поиска
              onPressed: () => _openProfile(context),
              // Подсказка при долгом нажатии
              tooltip: 'Профиль',
            ),
            // Stack нужен, чтобы наложить счётчик товаров поверх иконки корзины
            Stack(
              // Позволяет счётчику немного выходить за границы
              clipBehavior: Clip.none,
              children: [
                  // Кнопка корзины
                IconButton(
                  icon: const Icon(Icons.shopping_cart),
                  // При нажатии открывается корзина
                  onPressed: () => _openCart(context),
                  // Подсказка
                  tooltip: 'Корзина',
                ),
                // Если в корзине есть товары, показываем красный счётчик
                if (cart.totalQuantity > 0)
                  Positioned(
                    // Сдвиг справа
                    right: 4,
                    // Сдвиг сверху
                    top: 4,
                    // Красный кружок со счётчиком
                    child: Container(
                      // Внутренний отступ
                      padding: const EdgeInsets.all(2),
                      // Оформление кружка
                      decoration: const BoxDecoration(
                        color: Colors.red,
                        shape: BoxShape.circle,
                      ),
                      constraints: const BoxConstraints(
                        minWidth: 18,
                        minHeight: 18,
                      ),
                      // Текст с количеством товаров
                      child: Text(
                        cart.totalQuantity.toString(),
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ),
              ],
            ),
          ],
          // Нижняя часть AppBar — вкладки с категориями
          bottom: TabBar(
            // Подключаем наш контроллер вкладок
            controller: _tabController,
            // Вкладки можно прокручивать горизонтально
            isScrollable: true,
            // Цвет полоски под выбранной вкладкой
            indicatorColor: widget.isDarkTheme ? const Color(0xFFBFFF00) : const Color(0xFF2E7D64),
            indicatorWeight: 3,
            // Полоска будет по размеру текста
            indicatorSize: TabBarIndicatorSize.label,
            // Цвета для активной и неактивной вкладки
            labelColor: widget.isDarkTheme ? Colors.white : const Color(0xFF1A3C34), // тёмно-зелёный
             // Цвет невыбранных вкладок
            unselectedLabelColor: widget.isDarkTheme ? Colors.white70 : Colors.black54, // чётко видимый
            labelStyle: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 13,
            ),
            unselectedLabelStyle: const TextStyle(
              fontSize: 13,
            ),
            // Создаём вкладки из списка категорий
            tabs: categories.map((category) {
              return Tab(
                // Текст вкладки
                text: category,
                // Иконка вкладки
                icon: Icon(_getCategoryIcon(category), size: 18),
              );
            }).toList(),
          ),
        ),
        //Основная часть экрана
        body: filteredProducts.isEmpty
        // Если товаров нет, показываем пустое состояние
            ? _buildEmptyState()
            // Если товары есть, показываем список товаров
            : ListView.builder(
                padding: const EdgeInsets.all(8),
                // Количество товаров
                itemCount: filteredProducts.length,
                // Создаём карточку для каждого товара
                itemBuilder: (context, index) {
                  // Отступ вокруг карточки
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    // Карточка товара
                    child: ProductCard(
                      // Передаём товар в карточку
                      product: filteredProducts[index],
                      isDarkTheme: widget.isDarkTheme,
                      onTap: () {
                        Navigator.push(
                          context,
                          // Открываем экран подробностей товара
                          MaterialPageRoute(
                            builder: (context) => ProductDetailScreen(
                              product: filteredProducts[index],
                            ),
                          ),
                        );
                      },
                      // Действие при нажатии "добавить в корзину"
                      onAddToCart: () => _addToCart(context, filteredProducts[index]),
                    ),
                  );
                },
              ),
      ),
    );
  }
  // Метод показывает экран, если в категории нет товаров
  Widget _buildEmptyState() {
    return Center(
      // Размещаем элементы по центру
      child: Column(
        // Центрируем элементы по вертикали
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Иконка выбранной категории
          Icon(
            _getCategoryIcon(selectedCategory),
            size: 80,
            color: widget.isDarkTheme ? Colors.grey[600] : Colors.grey[400],
          ),
          const SizedBox(height: 16),
          Text(
            'В категории "$selectedCategory"',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: widget.isDarkTheme ? Colors.white70 : Colors.black87,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'нет доступных товаров',
            style: TextStyle(
              color: widget.isDarkTheme ? Colors.grey[600] : Colors.grey[500],
              fontSize: 14,
            ),
          ),
          const SizedBox(height: 24),
          // Кнопка для возврата ко всем товарам
          ElevatedButton(
            // При нажатии переходим на первую вкладку
            onPressed: () {
              _tabController.animateTo(0);
              filterProducts('Все');
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: widget.isDarkTheme ? const Color(0xFFBFFF00) : const Color(0xFF2E7D64),
              foregroundColor: widget.isDarkTheme ? Colors.black : Colors.white,
            ),
            child: const Text('Все товары'),
          ),
        ],
      ),
    );
  }
  // Метод открывает окно поиска товаров
  void _showSearchDialog(BuildContext context) {
    showDialog(
      // Контекст текущего экрана
      context: context,
      // Создаём диалоговое окно
      builder: (context) => AlertDialog(
        backgroundColor: widget.isDarkTheme ? const Color(0xFF1E2A2A) : Colors.white,
        // Заголовок окна
        title: Text(
          'Поиск товаров',
          style: TextStyle(color: widget.isDarkTheme ? const Color(0xFFBFFF00) : const Color(0xFF2E7D64)),
        ),
        // Поле ввода для поиска
        content: TextField(
          style: TextStyle(color: widget.isDarkTheme ? Colors.white : Colors.black),
          decoration: InputDecoration(
            hintText: 'Введите название...',
            hintStyle: TextStyle(color: widget.isDarkTheme ? Colors.white54 : Colors.black54),
            border: const OutlineInputBorder(),
            // Иконка поиска слева
            prefixIcon: Icon(Icons.search, color: widget.isDarkTheme ? const Color(0xFFBFFF00) : const Color(0xFF2E7D64)),
          ),
          // Срабатывает, когда пользователь нажал Enter/Готово
          onSubmitted: (query) {
            // Закрываем окно поиска
            Navigator.pop(context);
            // Показываем сообщение с поисковым запросом
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('Поиск: $query')),
            );
          },
        ),
         // Кнопки внизу окна
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
              'Отмена',
              style: TextStyle(color: widget.isDarkTheme ? const Color(0xFFBFFF00) : const Color(0xFF2E7D64)),
            ),
          ),
        ],
      ),
    );
  }
}