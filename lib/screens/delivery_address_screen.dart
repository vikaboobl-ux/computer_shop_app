// Импорт библиотеки для создания интерфейса
import 'package:flutter/material.dart';
/// StatefulWidget — потому что экран может менять состояние (список адресов)
class DeliveryAddressScreen extends StatefulWidget {
  const DeliveryAddressScreen({super.key});
  // Создаём состояние для этого экрана
  @override
  State<DeliveryAddressScreen> createState() => _DeliveryAddressScreenState();
}
/// Здесь хранятся все данные и логика работы с адресами
class _DeliveryAddressScreenState extends State<DeliveryAddressScreen> {
  ///здесь мы указываем уникальный идентификатор формы,которой позволить обратиться к ней и проверить,что все поля заполнены верно.
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController(); // ФИО получателя
  final _phoneController = TextEditingController(); // Телефон
  final _addressController = TextEditingController(); // Адрес
  final _cityController = TextEditingController();  //Город
  final _postalCodeController = TextEditingController(); // Почтовый индекс
  //Каждый адрес — это как карточка с полями: имя, телефон, город, улица, индекс
  final List<Map<String, String>> _savedAddresses = [];

  @override
  void dispose() {
    // Удаляем контроллеры, чтобы они не занимали память
    _nameController.dispose();
    _phoneController.dispose();
    _addressController.dispose();
    _cityController.dispose();
    _postalCodeController.dispose();
    super.dispose();
  }
  //здесь мы используем метод сохранения адресп
  void _saveAddress() {
      // Спрашиваем у формы: "Все поля заполнены правильно?"
    if (_formKey.currentState!.validate()) {
      // Если всё правильно — обновляем экран
      setState(() {
        // Добавляем новый адрес в список сохранённых адресов
        _savedAddresses.add({
          // Сохраняем ФИО из поля ввода
          'name': _nameController.text, // берём, что написал пользователь в поле "ФИО"
          'phone': _phoneController.text,
          'city': _cityController.text,
          'address': _addressController.text,
          'postalCode': _postalCodeController.text,
        });
        // Очищаем все поля, чтобы пользователь мог сразу добавить следующий адрес
        _nameController.clear();
        _phoneController.clear();
        _addressController.clear();
        _cityController.clear();
        _postalCodeController.clear();
      });
      // Показываем всплывающее уведомление "Адрес сохранён"
      ScaffoldMessenger.of(context).showSnackBar(
        // Текст уведомления
        const SnackBar(content: Text('Адрес сохранён')),
      );
    }
  }
  //в этом методе пользователь может удалить раннее добавленный адрес
  void _deleteAddress(int index) {
    setState(() {
      _savedAddresses.removeAt(index); // удаляем адрес из списка по его номеру (индексу)
    });
  }
  //Здесь мы можно сказать рисуем экран.
  @override
  Widget build(BuildContext context) {
    //определяем тему для подбора цветов
    final isDarkTheme = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      //определяем цвет всего экрана(фона)
      backgroundColor: isDarkTheme ? const Color(0xFF0F1A1A) : const Color(0xFFF9F9F9),
      //Шапка 
      appBar: AppBar(
        title: const Text('Адреса доставки'),
        backgroundColor: isDarkTheme ? const Color(0xFF1A3C34) : const Color(0xFF4CAF50),
        foregroundColor: Colors.white, // Цвет текста и иконок в шапке
        elevation: 0, // убираем тень под шапко
      ),
      //Основное содержимое экрана
      body: ListView(
        padding: const EdgeInsets.all(16), // отступы от краёв экрана
        children: [
          // Форма добавления НОВОГО адреса
          Container(
            padding: const EdgeInsets.all(16), // отступы внутри карточки
            // Оформление контейнера
            decoration: BoxDecoration(
              color: isDarkTheme ? const Color(0xFF1E2A2A) : Colors.white,
              borderRadius: BorderRadius.circular(16), // скруглённые углы
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05), // 0.05 = 5% чёрного (почти прозрачная)
                  blurRadius: 8, // 8 = размытие на 8 пикселей
                  offset: const Offset(0, 2), // 0 = не сдвигаем по горизонтали, 2 = сдвигаем вниз
                ),
              ],
            ),
            //Это своего рода форма/анкета в которую собраны все поля,и этот контейнер проверяет поля на пустоту 
            child: Form(
              key: _formKey, // привязываем ключ, чтобы потом проверить поля
              // Располагаем элементы формы вертикально
              child: Column(
                // Прижимаем элементы к левому краю
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Добавить новый адрес',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: isDarkTheme ? const Color(0xFFBFFF00) : const Color(0xFF2E7D64),
                    ),
                  ),
                  const SizedBox(height: 16), // отступ вниз
                  //Поле "ФИО Пользователя"
                  _buildTextField(
                    controller: _nameController,//привязываем контроллер к полю ввода(храним здесь введенный текст)
                    label: 'ФИО получателя',
                    icon: Icons.person_outline,
                    isDarkTheme: isDarkTheme,
                  ),
                  const SizedBox(height: 12),
                  _buildTextField(
                    controller: _phoneController,
                    label: 'Телефон',
                    icon: Icons.phone_outlined,
                    keyboardType: TextInputType.phone, // цифровая клавиатура(т.е. для ввода сразу открывается цифровая клавиатура)
                    isDarkTheme: isDarkTheme,
                  ),
                  const SizedBox(height: 12),
                  _buildTextField(
                    controller: _cityController,
                    label: 'Город',
                    icon: Icons.location_city,
                    isDarkTheme: isDarkTheme,
                  ),
                  const SizedBox(height: 12),
                  _buildTextField(
                    controller: _addressController,
                    label: 'Улица, дом, квартира',
                    icon: Icons.home_outlined,
                    isDarkTheme: isDarkTheme,
                  ),
                  const SizedBox(height: 12),
                  _buildTextField(
                    controller: _postalCodeController,
                    label: 'Почтовый индекс',
                    icon: Icons.mail_outline,
                    keyboardType: TextInputType.number, // цифровая клавиатура
                    isDarkTheme: isDarkTheme,
                  ),
                  const SizedBox(height: 16),
                  //Кнопка сохранения адреса
                  SizedBox(
                    width: double.infinity, // кнопка на всю ширину
                    child: ElevatedButton(
                      onPressed: _saveAddress, // при нажатии — сохраняем
                      style: ElevatedButton.styleFrom(
                        backgroundColor: isDarkTheme ? const Color(0xFFBFFF00) : const Color(0xFF2E7D64),
                        foregroundColor: isDarkTheme ? Colors.black : Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 14),//внутренние отступы
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),//загругление краев у кнопки
                        ),
                      ),
                      child: const Text('СОХРАНИТЬ АДРЕС'),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 24),
          // Список сохранённых адресов.Показываем, только если адреса есть
          if (_savedAddresses.isNotEmpty) ...[
            Text(
              //заголовок
              'Мои адреса',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: isDarkTheme ? Colors.white : Colors.black87,
              ),
            ),
            const SizedBox(height: 12),
            //перебираем все адреса и показываем каждый в отдельной карточке
            ..._savedAddresses.asMap().entries.map((entry) {
              // Получаем индекс адреса
              int index = entry.key; // номер адреса (0, 1, 2...)
              Map<String, String> addr = entry.value; // сам адрес (имя, телефон, город...)
              // Возвращаем карточку адресаа
              return Card(
                // Отступ снизу у карточки
                margin: const EdgeInsets.only(bottom: 12),
                color: isDarkTheme ? const Color(0xFF1E2A2A) : Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                child: ListTile(
                  leading: Container(
                    // Ширина контейнера с иконкой
                    width: 44,
                    // Высота контейнера с иконкой
                    height: 44,
                    // Оформление контейнера с иконкой
                    decoration: BoxDecoration(
                      color: (isDarkTheme ? const Color(0xFFBFFF00) : const Color(0xFF2E7D64)).withOpacity(0.1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    //Иконка местоположения
                    child: Icon(
                      Icons.location_on,
                      color: isDarkTheme ? const Color(0xFFBFFF00) : const Color(0xFF2E7D64),
                    ),
                  ),
                  // Основной текст карточки - имя получателя
                  title: Text(
                    addr['name']!,
                    style: TextStyle(
                      color: isDarkTheme ? Colors.white : Colors.black87,
                    ),
                  ),
                  // Дополнительная информация под именем
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Город и адрес
                      Text(
                        '${addr['city']}, ${addr['address']}',
                        style: TextStyle(
                          color: isDarkTheme ? Colors.grey[500] : Colors.grey[600],
                        ),
                      ),
                      // Телефон
                      Text(
                        addr['phone']!,
                        style: TextStyle(
                          color: isDarkTheme ? Colors.grey[500] : Colors.grey[600],
                        ),
                      ),
                    ],
                  ),
                  // Кнопка удаления справа
                  trailing: IconButton(
                    // Иконка корзины
                    icon: const Icon(Icons.delete_outline, color: Colors.red),
                    // При нажатии удаляем адрес по индексу
                    onPressed: () => _deleteAddress(index),
                  ),
                ),
              );
            }),
          ],
        ],
      ),
    );
  }

  // Метод создаёт поле ввода, чтобы не повторять один и тот же код много раз
  Widget _buildTextField({
    // Контроллер, который хранит введённый текст
    required TextEditingController controller,
    // Название поля
    required String label,
    // Иконка слева в поле
    required IconData icon,
    // Тип клавиатуры, по умолчанию обычный текст
    TextInputType keyboardType = TextInputType.text,
    // Информация о том, включена ли тёмная тема
    required bool isDarkTheme,
  }) {
    // Возвращаем поле ввода с проверкой
    return TextFormField(
      // Подключаем контроллер к полю
      controller: controller,
      style: TextStyle(
        color: isDarkTheme ? Colors.white : Colors.black87,
      ),
      // Внешний вид поля ввода
      decoration: InputDecoration(
        // Подпись поля
        labelText: label,
        // Стиль подписи
        labelStyle: TextStyle(
          color: isDarkTheme ? Colors.grey[400] : Colors.grey[600],
        ),
        // Иконка слева
        prefixIcon: Icon(
          icon,
          // Цвет иконки
          color: isDarkTheme ? const Color(0xFFBFFF00) : const Color(0xFF2E7D64),
        ),
        // Включаем заливку поля
        filled: true,
        // Цвет заливки поля
        fillColor: isDarkTheme ? const Color(0xFF0F1A1A) : Colors.grey[50],
        // Основная рамка поля
        border: OutlineInputBorder(
          // Скругление углов
          borderRadius: BorderRadius.circular(12),
          // Убираем стандартную границу
          borderSide: BorderSide.none,
        ),
        // Рамка поля в обычном состоянии
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          // Цвет рамки
          borderSide: BorderSide(
            color: isDarkTheme ? Colors.grey[800]! : Colors.grey[200]!,
          ),
        ),
        // Рамка поля, когда пользователь нажал на него
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          // Цвет и толщина активной рамки
          borderSide: BorderSide(
            color: isDarkTheme ? const Color(0xFFBFFF00) : const Color(0xFF2E7D64),
            width: 2,
          ),
        ),
      ),
      // Проверка: если поле пустое, показываем ошибку
      validator: (value) => value!.isEmpty ? 'Введите $label' : null,
      // Тип клавиатуры для этого поля
      keyboardType: keyboardType,
    );
  }
}