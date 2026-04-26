// Импортируем Flutter для создания интерфейса
import 'package:flutter/material.dart';
// Импортируем экран истории заказов
import 'order_history_screen.dart';
// Импортируем экран адресов доставки
import 'delivery_address_screen.dart';
// Импортируем экран настроек
import 'settings_screen.dart';
// Импортируем экран помощи
import 'help_screen.dart';
// Импортируем экран избранного
import 'favorites_screen.dart';

// Экран профиля пользователя
class ProfileScreen extends StatelessWidget {
  // Функция для смены темы
  final Function(bool) onThemeChanged;
  final bool isDarkTheme;

  // Конструктор экрана
  const ProfileScreen({
    super.key,
    required this.onThemeChanged,
    required this.isDarkTheme,
  });
  // Метод build рисует экран
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Цвет фона экрана
      backgroundColor: isDarkTheme ? const Color(0xFF0F1A1A) : const Color(0xFFF9F9F9),
      // Верхняя панель
      appBar: AppBar(
        // Заголовок экрана
        title: const Text(
          'ПРОФИЛЬ',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 20,
            letterSpacing: 1,
          ),
        ),
        // Цвет верхней панели
        backgroundColor: isDarkTheme ? const Color(0xFF1A3C34) : const Color(0xFF4CAF50),
        foregroundColor: Colors.white,
        elevation: 0,
        // Ставим заголовок по центру
        centerTitle: true,
      ),
      
      // Основная часть экрана
      body: ListView(
        children: [
          // Информация о пользователе
          Container(
            padding: const EdgeInsets.all(24),
            // Располагаем элементы вертикально
            child: Column(
              children: [
                // Контейнер вокруг аватарки
                Container(
                  // Оформление рамки вокруг аватарки
                  decoration: BoxDecoration(
                    // Делаем форму круглой
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: isDarkTheme ? const Color(0xFFBFFF00) : const Color(0xFF2E7D64),
                      width: 3,
                    ),
                  ),
                  // Круглая аватарка пользователя
                  child: CircleAvatar(
                    radius: 45,
                    backgroundColor: isDarkTheme ? const Color(0xFF2E7D64) : const Color(0xFF4CAF50),
                    // Иконка пользователя внутри аватарки
                    child: Icon(
                      Icons.person,
                      size: 50,
                      color: isDarkTheme ? const Color(0xFFBFFF00) : Colors.white,
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                // Email пользователя
                Text(
                  'guest@example.com',
                  style: TextStyle(
                    fontSize: 16,
                    color: isDarkTheme ? Colors.white70 : Colors.black87,
                  ),
                ),
                const SizedBox(height: 12),
                // Кнопка редактирования профиля
                OutlinedButton(
                  onPressed: () {},
                  // Стиль кнопки
                  style: OutlinedButton.styleFrom(
                    foregroundColor: isDarkTheme ? const Color(0xFFBFFF00) : const Color(0xFF2E7D64),
                    side: BorderSide(
                      color: isDarkTheme ? const Color(0xFFBFFF00) : const Color(0xFF2E7D64),
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 24,
                      vertical: 8,
                    ),
                  ),
                  // Текст кнопки
                  child: const Text(
                    'РЕДАКТИРОВАТЬ',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
                      letterSpacing: 1,
                    ),
                  ),
                ),
              ],
            ),
          ),
          // Разделительная линия
          const Divider(
            color: Color(0xFF2E7D64),
            thickness: 1,
            indent: 16,
            endIndent: 16,
          ),
          // История заказов
          _buildMenuItem(
            icon: Icons.history,
            title: 'История заказов',
            subtitle: 'Посмотреть все заказы',
            onTap: () {
              // Открываем экран истории заказов
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const OrderHistoryScreen(),
                ),
              );
            },
          ),
          // Избранное - ПЕРЕДАЁМ isDarkTheme
          _buildMenuItem(
            icon: Icons.favorite_border,
            title: 'Избранное',
            subtitle: 'Сохраненные товары',
            onTap: () {
              // Открываем экран избранного
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => FavoritesScreen(
                    isDarkTheme: isDarkTheme,
                  ),
                ),
              );
            },
          ),
          // Адреса доставки
          _buildMenuItem(
            icon: Icons.location_on_outlined,
            title: 'Адреса доставки',
            subtitle: 'Управление адресами',
            onTap: () {
              // Открываем экран адресов доставки
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const DeliveryAddressScreen(),
                ),
              );
            },
          ),
          // Настройки
          _buildMenuItem(
            icon: Icons.settings_outlined,
            title: 'Настройки',
            subtitle: 'Язык, уведомления',
            // Открываем экран настроек
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => SettingsScreen(
                    onThemeChanged: onThemeChanged,
                    isDarkTheme: isDarkTheme,
                  ),
                ),
              );
            },
          ),
          // Помощь
          _buildMenuItem(
            icon: Icons.help_outline,
            title: 'Помощь',
            subtitle: 'Часто задаваемые вопросы',
            // Открываем экран помощи
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const HelpScreen(),
                ),
              );
            },
          ),
          const SizedBox(height: 20),
          // Кнопка выхода
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: OutlinedButton(
              // При нажатии показываем окно подтверждения выхода
              onPressed: () {
                showDialog(
                  context: context,
                  builder: (context) => AlertDialog(
                    backgroundColor: isDarkTheme ? const Color(0xFF1E2A2A) : Colors.white,
                    title: const Text(
                      'Выход',
                      style: TextStyle(color: Colors.white),
                    ),
                    // Текст вопроса
                    content: const Text(
                      'Вы уверены, что хотите выйти?',
                      style: TextStyle(color: Colors.white70),
                    ),
                    // Кнопки в окне
                    actions: [
                      // Кнопка отмены
                      TextButton(
                        onPressed: () => Navigator.pop(context),
                        child: Text(
                          'Отмена',
                          style: TextStyle(
                            color: isDarkTheme ? const Color(0xFFBFFF00) : const Color(0xFF2E7D64),
                          ),
                        ),
                      ),
                       // Кнопка выхода
                      TextButton(
                        onPressed: () {
                          // Закрываем окно
                          Navigator.pop(context);
                          // Показываем сообщение о выходе
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Вы вышли из аккаунта'),
                              backgroundColor: Colors.red,
                            ),
                          );
                        },
                        child: const Text(
                          'Выйти',
                          style: TextStyle(color: Colors.red),
                        ),
                      ),
                    ],
                  ),
                );
              },
              // Стиль кнопки выхода
              style: OutlinedButton.styleFrom(
                foregroundColor: Colors.red,
                side: const BorderSide(color: Colors.red),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                padding: const EdgeInsets.symmetric(vertical: 14),
              ),
              // Текст кнопки выхода
              child: const Text(
                'ВЫЙТИ',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                  letterSpacing: 1,
                ),
              ),
            ),
          ),
          const SizedBox(height: 30),
          // Текст версии приложения
          Center(
            child: Text(
              'Версия 1.0.0',
              style: TextStyle(
                fontSize: 12,
                color: isDarkTheme ? Colors.grey[600] : Colors.grey[500],
              ),
            ),
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }
  // Метод создаёт один пункт меню профиля
  Widget _buildMenuItem({
    required IconData icon,// Иконка пункта меню
    required String title,// Название пункта меню
    required String subtitle,// Описание под названием
    required VoidCallback onTap, // Что делать при нажатии
  }) {
    return ListTile(
       // Левая иконка
      leading: Container(
        width: 44,
        height: 44,
        decoration: BoxDecoration(
          color: (isDarkTheme ? const Color(0xFFBFFF00) : const Color(0xFF2E7D64)).withOpacity(0.1),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Icon(
          icon,
          color: isDarkTheme ? const Color(0xFFBFFF00) : const Color(0xFF2E7D64),
          size: 24,
        ),
      ),
      // Основной текст пункта меню
      title: Text(
        title,
        style: TextStyle(
          fontWeight: FontWeight.w600,
          fontSize: 16,
          color: isDarkTheme ? Colors.white : Colors.black87,
        ),
      ),
      // Дополнительный текст пункта меню
      subtitle: Text(
        subtitle,
        style: TextStyle(
          fontSize: 13,
          color: isDarkTheme ? Colors.grey[500] : Colors.grey[600],
        ),
      ),
      // Стрелка справа
      trailing: const Icon(
        Icons.chevron_right,
        color: Colors.grey,
        size: 20,
      ),
      // Действие при нажатии на пункт меню
      onTap: onTap,
      // Отступы внутри пункта меню
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
    );
  }
}