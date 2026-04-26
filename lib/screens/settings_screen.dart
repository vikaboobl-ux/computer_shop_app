// Подключаем Flutter
import 'package:flutter/material.dart';

// Подключаем Provider, чтобы получить доступ к корзине
import 'package:provider/provider.dart';

// Подключаем контроллер корзины
import '../controllers/cart_controller.dart';

// Это экран настроек
class SettingsScreen extends StatefulWidget {
  // Функция, которая меняет тему во всём приложении
  final Function(bool) onThemeChanged;

  // Текущая тема: true — тёмная, false — светлая
  final bool isDarkTheme;

  // Создаём экран настроек
  const SettingsScreen({
    super.key,
    required this.onThemeChanged,
    required this.isDarkTheme,
  });

  // Создаём состояние экрана
  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

// Здесь хранится то, что может меняться на экране
class _SettingsScreenState extends State<SettingsScreen> {
  // Запоминаем, какая тема сейчас включена
  late bool _isDarkTheme;

  // Этот метод запускается один раз при открытии экрана
  @override
  void initState() {
    super.initState();
    // Берём тему, которая была передана на этот экран
    _isDarkTheme = widget.isDarkTheme;
  }
  // Этот метод меняет тему
  void _toggleTheme(bool value) {
    // Обновляем экран
    setState(() {
      // Сохраняем новую тему
      _isDarkTheme = value;
    });
    // Передаём новую тему в приложение
    widget.onThemeChanged(value);
  }

  // Здесь создаётся внешний вид экрана
  @override
  Widget build(BuildContext context) {
    // Получаем доступ к контроллеру корзины
    // listen: false значит: этот экран не будет обновляться из-за изменений корзины
    final cartController = Provider.of<CartController>(context, listen: false);
    return Scaffold(
      backgroundColor:
          _isDarkTheme ? const Color(0xFF0F1A1A) : const Color(0xFFF9F9F9),
      // Верхняя панель
      appBar: AppBar(
        // Название экрана
        title: const Text(
          'Настройки',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        // Цвет верхней панели
        backgroundColor:
            _isDarkTheme ? const Color(0xFF1A3C34) : const Color(0xFF4CAF50),
        // Цвет текста и иконок сверху
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      // Основная часть экрана
      body: ListView(
        children: [
          const SizedBox(height: 24),

          // Большой блок с переключателем темы
          Container(
            // Отступы слева и справа
            margin: const EdgeInsets.symmetric(horizontal: 16),
            padding: const EdgeInsets.all(20),
            // Оформление блока
            decoration: BoxDecoration(
              // Красивый переход цветов
              gradient: LinearGradient(
                // Начало градиента
                begin: Alignment.topLeft,
                // Конец градиента
                end: Alignment.bottomRight,
                colors: _isDarkTheme
                    ? [const Color(0xFF1A3C34), const Color(0xFF2E7D64)]
                    : [const Color(0xFF4CAF50), const Color(0xFF66BB6A)],
              ),

              // Скругляем углы блока
              borderRadius: BorderRadius.circular(24),
            ),

            // Всё внутри блока идёт сверху вниз
            child: Column(
              children: [
                // Первая строка: текст "Оформление" и переключатель
                Row(
                  // Разносим текст и переключатель по краям
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,

                  children: [
                    // Название блока
                    const Text(
                      'Оформление',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    // Нажимаемая область переключателя
                    GestureDetector(
                      // При нажатии меняем тему на противоположную
                      onTap: () => _toggleTheme(!_isDarkTheme),
                      // Сам переключатель с анимацией
                      child: AnimatedContainer(
                        // Длительность анимации
                        duration: const Duration(milliseconds: 300),
                        width: 60,
                        height: 32,

                        // Внешний вид переключателя
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(30),
                          // Полупрозрачный белый фон
                          color: Colors.white.withOpacity(0.3),
                        ),

                        // Stack нужен, чтобы кружок двигался внутри переключателя
                        child: Stack(
                          children: [
                            // Плавно двигаем кружок влево или вправо
                            AnimatedAlign(
                              // Длительность движения
                              duration: const Duration(milliseconds: 300),
                              // Если тёмная тема — кружок слева.Если светлая тема — кружок справа
                              alignment: _isDarkTheme
                                  ? Alignment.centerLeft
                                  : Alignment.centerRight,
                              // Белый кружок внутри переключателя
                              child: Container(
                                width: 28,
                                height: 28,
                                // Отступ от краёв переключателя
                                margin: const EdgeInsets.all(2),

                                // Оформление кружка
                                decoration: BoxDecoration(
                                  // Делаем форму круга
                                  shape: BoxShape.circle,
                                  color: Colors.white,
                                  // Небольшая тень
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.black.withOpacity(0.2),
                                      blurRadius: 4,
                                    ),
                                  ],
                                ),
                                // Иконка внутри кружка
                                child: Icon(
                                  // В тёмной теме показываем луну,а в светлой теме показываем солнце
                                  _isDarkTheme
                                      ? Icons.nightlight_round
                                      : Icons.wb_sunny,
                                  size: 18,
                                  color: _isDarkTheme
                                      ? const Color(0xFF1A3C34)
                                      : const Color(0xFF4CAF50),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
                
                const SizedBox(height: 12),
                // Вторая строка: название темы и маленькая плашка
                Row(
                  // Один текст слева, другой справа
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // Показываем текущую тему
                    Text(
                      _isDarkTheme ? 'Тёмная тема' : 'Светлая тема',
                      style: const TextStyle(
                        color: Colors.white70,
                        fontSize: 14,
                      ),
                    ),

                    // Маленькая плашка с названием темы
                    Container(
                      // Отступы внутри плашки
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 4,
                      ),
                      // Оформление плашки
                      decoration: BoxDecoration(
                        // Полупрозрачный фон
                        color: Colors.white.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      // Текст внутри плашки
                      child: Text(
                        _isDarkTheme ? 'Godzilla Dark' : 'Godzilla Light',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 11,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 32),

          // Разделительная линия
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Divider(
              color: _isDarkTheme ? Colors.grey[800] : Colors.grey[300],
              // Толщина линии
              thickness: 1,
            ),
          ),
          const SizedBox(height: 16),
          // Пункт "Очистить историю заказов"
          _buildActionTile(
            // Иконка удаления
            icon: Icons.delete_outline,
            // Главный текст
            title: 'Очистить историю заказов',
            subtitle: 'Все заказы будут удалены без возможности восстановления',
            iconColor: Colors.red,
            // При нажатии показываем окно подтверждения
            onTap: () => _showClearHistoryDialog(context, cartController),
            // Передаём текущую тему
            isDarkTheme: _isDarkTheme,
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  // Этот метод создаёт одну строку действия в настройках
  Widget _buildActionTile({
    required IconData icon, // Иконка слева
    required String title, // Главный текст строки
    required String subtitle,// Маленькое описание под главным текстом
    required Color iconColor,// Цвет иконки
    required VoidCallback onTap,// Что произойдёт при нажатии
    required bool isDarkTheme, // Какая тема сейчас включена
  }) {
    return ListTile(
      // Левая часть строки — иконка в квадрате
      leading: Container(
        // Размер квадрата
        width: 44,
        height: 44,
        // Оформление квадрата
        decoration: BoxDecoration(
          // Цвет фона иконки
          color: iconColor.withOpacity(0.1),
          // Скругляем углы
          borderRadius: BorderRadius.circular(12),
        ),
        // Сама иконка
        child: Icon(
          icon,
          color: iconColor,
          size: 24,
        ),
      ),
      // Главный текст
      title: Text(
        title,
        style: TextStyle(
          fontWeight: FontWeight.w600,
          fontSize: 16,
          color: isDarkTheme ? Colors.white : Colors.black87,
        ),
      ),
      // Описание под главным текстом
      subtitle: Text(
        subtitle,
        style: TextStyle(
          fontSize: 13,
          color: isDarkTheme ? Colors.grey[500] : Colors.grey[600],
        ),
      ),
      // Действие при нажатии на строку
      onTap: onTap,
    );
  }

  // Этот метод показывает окно подтверждения очистки истории заказов
  void _showClearHistoryDialog(
    BuildContext context,
    CartController cartController,
  ) {
    // Показываем всплывающее окно
    showDialog(
      context: context,
      // Создаём окно
      builder: (context) => AlertDialog(
        backgroundColor:
            _isDarkTheme ? const Color(0xFF1E2A2A) : Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        // Заголовок окна
        title: const Text(
          'Очистить историю?',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        // Текст предупреждения
        content: const Text(
          'Все заказы будут удалены без возможности восстановления.',
        ),
        actions: [
          TextButton(
            // Просто закрываем окно
            onPressed: () => Navigator.pop(context),
            // Текст кнопки
            child: Text(
              'Отмена',
              style: TextStyle(
                color: _isDarkTheme
                    ? const Color(0xFFBFFF00)
                    : const Color(0xFF2E7D64),
              ),
            ),
          ),

          // Кнопка "Очистить"
          TextButton(
            onPressed: () {
              // Очищаем все заказы через контроллер корзины
              cartController.clearAllOrders();
              // Закрываем окно подтверждения
              Navigator.pop(context);
              // Показываем сообщение снизу экрана
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  // Текст сообщения
                  content: Text('История заказов очищена'),

                  // Красный фон сообщения
                  backgroundColor: Colors.red,
                ),
              );
            },
            child: const Text(
              'Очистить',
              style: TextStyle(color: Colors.red),
            ),
          ),
        ],
      ),
    );
  }
}