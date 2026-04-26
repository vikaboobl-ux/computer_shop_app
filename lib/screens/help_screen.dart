// Импортируем библиотеку Flutter для создания интерфейса
import 'package:flutter/material.dart';
// Экран помощи
class HelpScreen extends StatelessWidget {
  // Конструктор экрана
  const HelpScreen({super.key});
  // СПИСОК ЧАСТЫХ ВОПРОСОВ (FAQ)
  final List<Map<String, String>> faq = const [
    {'q': 'Как сделать заказ?', 'a': 'Выберите товар, нажмите "В корзину", перейдите в корзину и нажмите "Оформить заказ".'},
    {'q': 'Как отследить заказ?', 'a': 'Перейдите в "Профиль" → "История заказов", там будет статус вашего заказа.'},
    {'q': 'Как изменить адрес доставки?', 'a': 'Перейдите в "Профиль" → "Адреса доставки" и добавьте новый адрес.'},
    {'q': 'Как отменить заказ?', 'a': 'Свяжитесь с поддержкой по телефону или через форму обратной связи.'},
    {'q': 'Какие способы оплаты доступны?', 'a': 'Оплата картой онлайн или наличными при получении.'},
    {'q': 'Как добавить товар в избранное?', 'a': 'Нажмите на сердечко на карточке товара.'},
    {'q': 'Как изменить тему?', 'a': 'Перейдите в "Профиль" → "Настройки" и выберите тему.'},
  ];

  // Метод build рисует экран
  @override
  Widget build(BuildContext context) {
    // Определяем, какая сейчас тема (тёмная или светлая) — для цветов
    final isDarkTheme = Theme.of(context).brightness == Brightness.dark;
    // Возвращаем основной каркас экрана
    return Scaffold(
      backgroundColor: isDarkTheme ? const Color(0xFF0F1A1A) : const Color(0xFFF9F9F9),
      // Верхняя панель приложения
      appBar: AppBar(
        title: const Text('Помощь'),
        backgroundColor: isDarkTheme ? const Color(0xFF1A3C34) : const Color(0xFF4CAF50),
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      // Основное содержимое экрана
      body: ListView(
        children: [
          // Контакты поддержки
          Container(
            padding: const EdgeInsets.all(20), // Внутренние отступы блока
            margin: const EdgeInsets.all(16), // Внешние отступы блока
            // Оформление блока
            decoration: BoxDecoration( 
              color: isDarkTheme ? const Color(0xFF1E2A2A) : Colors.white,
              borderRadius: BorderRadius.circular(20),
              // Тень блока
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 8,
                  offset: const Offset(0, 2), // Смещение тени вниз
                ),
              ],
            ),
            // Располагаем элементы вертикально
            child: Column(
              children: [
                // Оформление круга
                Container(
                  width: 70,
                  height: 70,
                  // Оформление круга
                  decoration: BoxDecoration(
                    color: (isDarkTheme ? const Color(0xFFBFFF00) : const Color(0xFF2E7D64)).withOpacity(0.1),
                    // Делаем форму круглой
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.support_agent,
                    size: 40,
                    color: isDarkTheme ? const Color(0xFFBFFF00) : const Color(0xFF2E7D64),
                  ),
                ),
                const SizedBox(height: 12),
                // Заголовок блока поддержки
                Text(
                  'Служба поддержки',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: isDarkTheme ? Colors.white : Colors.black87,
                  ),
                ),
                const SizedBox(height: 8),
                // Подзаголовок блока поддержки
                Text(
                  'Ответим на ваши вопросы',
                  style: TextStyle(
                    color: isDarkTheme ? Colors.grey[400] : Colors.grey[600],
                  ),
                ),
                const SizedBox(height: 20),
                // Строка с телефоном поддержки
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

          // Заголовок блока FAQ
          Padding(
            // Горизонтальные отступы
            padding: const EdgeInsets.symmetric(horizontal: 16),
            // Текст заголовка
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
          // Перебираем список вопросов и создаём раскрывающиеся карточки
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
  // Метод создаёт строку контакта поддержки
  Widget _buildContactTile({
    required IconData icon, // Иконка контакта
    required String title, // Основной текст, например телефон или email
    required String subtitle, // Дополнительный текст под основным
    required bool isDarkTheme,
  }) {
    // Возвращаем контейнер контакта
    return Container(
      // Внутренние отступы строки контакта
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: isDarkTheme ? const Color(0xFF0F1A1A) : Colors.grey[50],
        borderRadius: BorderRadius.circular(12),
      ),
      // Горизонтальное расположение иконки и текста
      child: Row(
        children: [
          // Контейнер для иконки контакта
          Container(
            width: 44,
            height: 44,
            // Оформление контейнера с иконкой
            decoration: BoxDecoration(
              color: (isDarkTheme ? const Color(0xFFBFFF00) : const Color(0xFF2E7D64)).withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            // Сама иконка
            child: Icon(
              icon,
              color: isDarkTheme ? const Color(0xFFBFFF00) : const Color(0xFF2E7D64),
              size: 24,
            ),
          ),
          const SizedBox(width: 12),
          // Текст занимает всё свободное место
          Expanded(
            // Располагаем title и subtitle вертикально
            child: Column(
              // Выравниваем текст по левому краю
              crossAxisAlignment: CrossAxisAlignment.start,
              // Основной текст контакта
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    color: isDarkTheme ? Colors.white : Colors.black87,
                  ),
                ),
                // Дополнительный текст контакта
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
  // Метод создаёт раскрывающуюся карточку вопрос-ответ
  Widget _buildFaqTile({
    required String question, // Вопрос
    required String answer, // Ответ
    required bool isDarkTheme,
  }) {
     // Возвращаем карточку
    return Card(
      // Внешние отступы карточки
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      color: isDarkTheme ? const Color(0xFF1E2A2A) : Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      // Раскрывающийся элемент
      child: ExpansionTile(
        // Заголовок карточки — вопрос
        title: Text(
          question,
          // Стиль вопроса
          style: TextStyle(
            fontWeight: FontWeight.w500,
            color: isDarkTheme ? Colors.white : Colors.black87,
          ),
        ),
        // Элементы, которые показываются при раскрытии
        children: [
          // Отступы вокруг ответа
          Padding(
            padding: const EdgeInsets.all(16),
            // Текст ответа
            child: Text(
              answer,
              style: TextStyle(
                color: isDarkTheme ? Colors.grey[400] : Colors.grey[600],
                // Высота строки текста
                height: 1.4,
              ),
            ),
          ),
        ],
      ),
    );
  }
}