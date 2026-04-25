import 'package:flutter/material.dart';

class HelpScreen extends StatelessWidget {
  const HelpScreen({super.key});

  final List<Map<String, String>> faq = const [
    {'q': 'Как сделать заказ?', 'a': 'Выберите товар, нажмите "В корзину", перейдите в корзину и нажмите "Оформить заказ".'},
    {'q': 'Как отследить заказ?', 'a': 'Перейдите в "Профиль" → "История заказов", там будет статус вашего заказа.'},
    {'q': 'Как изменить адрес доставки?', 'a': 'Перейдите в "Профиль" → "Адреса доставки" и добавьте новый адрес.'},
    {'q': 'Как отменить заказ?', 'a': 'Свяжитесь с поддержкой по телефону или через форму обратной связи.'},
    {'q': 'Какие способы оплаты доступны?', 'a': 'Оплата картой онлайн или наличными при получении.'},
    {'q': 'Как добавить товар в избранное?', 'a': 'Нажмите на сердечко на карточке товара.'},
    {'q': 'Как изменить тему?', 'a': 'Перейдите в "Профиль" → "Настройки" и выберите тему.'},
  ];

  @override
  Widget build(BuildContext context) {
    final isDarkTheme = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDarkTheme ? const Color(0xFF0F1A1A) : const Color(0xFFF9F9F9),
      appBar: AppBar(
        title: const Text('Помощь'),
        backgroundColor: isDarkTheme ? const Color(0xFF1A3C34) : const Color(0xFF4CAF50),
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: ListView(
        children: [
          // Контакты поддержки
          Container(
            padding: const EdgeInsets.all(20),
            margin: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: isDarkTheme ? const Color(0xFF1E2A2A) : Colors.white,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 8,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Column(
              children: [
                Container(
                  width: 70,
                  height: 70,
                  decoration: BoxDecoration(
                    color: (isDarkTheme ? const Color(0xFFBFFF00) : const Color(0xFF2E7D64)).withOpacity(0.1),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.support_agent,
                    size: 40,
                    color: isDarkTheme ? const Color(0xFFBFFF00) : const Color(0xFF2E7D64),
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  'Служба поддержки',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: isDarkTheme ? Colors.white : Colors.black87,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Ответим на ваши вопросы',
                  style: TextStyle(
                    color: isDarkTheme ? Colors.grey[400] : Colors.grey[600],
                  ),
                ),
                const SizedBox(height: 20),
                _buildContactTile(
                  icon: Icons.phone,
                  title: '+7 (999) 123-45-67',
                  subtitle: 'Ежедневно с 9:00 до 21:00',
                  isDarkTheme: isDarkTheme,
                ),
                const SizedBox(height: 12),
                _buildContactTile(
                  icon: Icons.email,
                  title: 'support@godzilla-power.ru',
                  subtitle: 'Ответ в течение 24 часов',
                  isDarkTheme: isDarkTheme,
                ),
              ],
            ),
          ),

          // FAQ
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Text(
              'Часто задаваемые вопросы',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: isDarkTheme ? Colors.white : Colors.black87,
              ),
            ),
          ),
          const SizedBox(height: 8),
          ...faq.map((item) => _buildFaqTile(
            question: item['q']!,
            answer: item['a']!,
            isDarkTheme: isDarkTheme,
          )),
          const SizedBox(height: 30),
        ],
      ),
    );
  }

  Widget _buildContactTile({
    required IconData icon,
    required String title,
    required String subtitle,
    required bool isDarkTheme,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: isDarkTheme ? const Color(0xFF0F1A1A) : Colors.grey[50],
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Container(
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
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    color: isDarkTheme ? Colors.white : Colors.black87,
                  ),
                ),
                Text(
                  subtitle,
                  style: TextStyle(
                    fontSize: 12,
                    color: isDarkTheme ? Colors.grey[500] : Colors.grey[600],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFaqTile({
    required String question,
    required String answer,
    required bool isDarkTheme,
  }) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      color: isDarkTheme ? const Color(0xFF1E2A2A) : Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: ExpansionTile(
        title: Text(
          question,
          style: TextStyle(
            fontWeight: FontWeight.w500,
            color: isDarkTheme ? Colors.white : Colors.black87,
          ),
        ),
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Text(
              answer,
              style: TextStyle(
                color: isDarkTheme ? Colors.grey[400] : Colors.grey[600],
                height: 1.4,
              ),
            ),
          ),
        ],
      ),
    );
  }
}