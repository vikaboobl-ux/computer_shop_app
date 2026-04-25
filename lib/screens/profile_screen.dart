import 'package:flutter/material.dart';
import 'order_history_screen.dart';
import 'delivery_address_screen.dart';
import 'settings_screen.dart';
import 'help_screen.dart';
import 'favorites_screen.dart';

class ProfileScreen extends StatelessWidget {
  final Function(bool) onThemeChanged;
  final bool isDarkTheme;

  const ProfileScreen({
    super.key,
    required this.onThemeChanged,
    required this.isDarkTheme,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: isDarkTheme ? const Color(0xFF0F1A1A) : const Color(0xFFF9F9F9),
      appBar: AppBar(
        title: const Text(
          'ПРОФИЛЬ',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 20,
            letterSpacing: 1,
          ),
        ),
        backgroundColor: isDarkTheme ? const Color(0xFF1A3C34) : const Color(0xFF4CAF50),
        foregroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
      ),
      body: ListView(
        children: [
          // Информация о пользователе
          Container(
            padding: const EdgeInsets.all(24),
            child: Column(
              children: [
                Container(
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: isDarkTheme ? const Color(0xFFBFFF00) : const Color(0xFF2E7D64),
                      width: 3,
                    ),
                  ),
                  child: CircleAvatar(
                    radius: 45,
                    backgroundColor: isDarkTheme ? const Color(0xFF2E7D64) : const Color(0xFF4CAF50),
                    child: Icon(
                      Icons.person,
                      size: 50,
                      color: isDarkTheme ? const Color(0xFFBFFF00) : Colors.white,
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  'guest@example.com',
                  style: TextStyle(
                    fontSize: 16,
                    color: isDarkTheme ? Colors.white70 : Colors.black87,
                  ),
                ),
                const SizedBox(height: 12),
                OutlinedButton(
                  onPressed: () {},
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
              onPressed: () {
                showDialog(
                  context: context,
                  builder: (context) => AlertDialog(
                    backgroundColor: isDarkTheme ? const Color(0xFF1E2A2A) : Colors.white,
                    title: const Text(
                      'Выход',
                      style: TextStyle(color: Colors.white),
                    ),
                    content: const Text(
                      'Вы уверены, что хотите выйти?',
                      style: TextStyle(color: Colors.white70),
                    ),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.pop(context),
                        child: Text(
                          'Отмена',
                          style: TextStyle(
                            color: isDarkTheme ? const Color(0xFFBFFF00) : const Color(0xFF2E7D64),
                          ),
                        ),
                      ),
                      TextButton(
                        onPressed: () {
                          Navigator.pop(context);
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
              style: OutlinedButton.styleFrom(
                foregroundColor: Colors.red,
                side: const BorderSide(color: Colors.red),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                padding: const EdgeInsets.symmetric(vertical: 14),
              ),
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

  Widget _buildMenuItem({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return ListTile(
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
      title: Text(
        title,
        style: TextStyle(
          fontWeight: FontWeight.w600,
          fontSize: 16,
          color: isDarkTheme ? Colors.white : Colors.black87,
        ),
      ),
      subtitle: Text(
        subtitle,
        style: TextStyle(
          fontSize: 13,
          color: isDarkTheme ? Colors.grey[500] : Colors.grey[600],
        ),
      ),
      trailing: const Icon(
        Icons.chevron_right,
        color: Colors.grey,
        size: 20,
      ),
      onTap: onTap,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
    );
  }
}