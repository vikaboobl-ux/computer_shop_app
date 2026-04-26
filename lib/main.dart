// Подключаем Flutter
import 'package:flutter/material.dart';
// Подключаем Provider для контроллеров
import 'package:provider/provider.dart';
// Подключаем контроллер корзины
import 'controllers/cart_controller.dart';
// Подключаем контроллер избранного
import 'controllers/favorites_controller.dart';
// Подключаем главный экран
import 'screens/home_screen.dart';

// Главная точка запуска приложения
void main() {
  runApp(const MyApp());
}

// Главное приложение
class MyApp extends StatefulWidget {
  // Создаём приложение
  const MyApp({super.key});

// Создаём состояние приложения
  @override
  State<MyApp> createState() => _MyAppState();
}
// Здесь хранится то, что может меняться во всём приложении
class _MyAppState extends State<MyApp> {
  // По умолчанию включена тёмная тема
  bool _isDarkTheme = true;

  // Метод меняет тему
  void toggleTheme(bool isDark) {
    // Обновляем приложение
    setState(() {
      // Запоминаем новую тему
      _isDarkTheme = isDark;
    });
  }

  // Здесь создаётся всё приложение
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      // Здесь подключаем контроллеры, чтобы ими могли пользоваться разные экраны
      providers: [
        // Контроллер корзины
        ChangeNotifierProvider(create: (_) => CartController()),
        // Контроллер избранного
        ChangeNotifierProvider(create: (_) => FavoritesController()),
      ],
      // Основная оболочка приложения
      child: MaterialApp(
         // Название приложения
        title: 'Godzilla Power',
        debugShowCheckedModeBanner: false,
        // Выбираем тему: тёмную или светлую
        theme: _isDarkTheme ? _darkTheme() : _lightTheme(),
        // Первый экран, который откроется
        home: HomeScreen(
          // Передаём функцию смены темы
          onThemeChanged: toggleTheme,
          // Передаём текущую тему
          isDarkTheme: _isDarkTheme,
        ),
      ),
    );
  }
  // Настройки тёмной темы
  ThemeData _darkTheme() {
    return ThemeData(
      // Говорим Flutter, что тема тёмная
      brightness: Brightness.dark,
      primaryColor: const Color(0xFF1A3C34), // Главный цвет приложения
      colorScheme: const ColorScheme.dark( // Набор основных цветов темы
        primary: Color(0xFF2E7D64), // Основной цвет
        secondary: Color(0xFFBFFF00),// Дополнительный яркий цвет
        surface: Color(0xFF1E2A2A), // Цвет карточек и блоков
        background: Color(0xFF0F1A1A), // Цвет фона
        onPrimary: Colors.white, // Цвет текста на основном цвете
        onSecondary: Colors.black, // Цвет текста на дополнительном цвете
      ),
      scaffoldBackgroundColor: const Color(0xFF0F1A1A), // Цвет фона экранов
      appBarTheme: const AppBarTheme(  // Настройки верхней панели AppBar
        elevation: 0,
        centerTitle: false, // Заголовок не по центру
        backgroundColor: Color(0xFF1A3C34), // Цвет верхней панели
        foregroundColor: Colors.white, // Цвет иконок и текста
        titleTextStyle: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.bold,
          color: Color(0xFFBFFF00),
          letterSpacing: 1,
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData( // Настройки обычных кнопок ElevatedButton
        style: ElevatedButton.styleFrom(
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
          backgroundColor: const Color(0xFFBFFF00),
          foregroundColor: Colors.black,
        ),
      ),
      textTheme: const TextTheme(
        bodyLarge: TextStyle(color: Colors.white70),
        bodyMedium: TextStyle(color: Colors.white60),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: Color(0xFF1E2A2A),
        // Рамка поля
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          // Убираем видимую линию рамки
          borderSide: BorderSide.none,
        ),
      ),
    );
  }

  // Настройки светлой темы
  ThemeData _lightTheme() {
    return ThemeData(
      brightness: Brightness.light, // Говорим Flutter, что тема светлая
      primaryColor: const Color(0xFF4CAF50),// Главный цвет приложения
      colorScheme: const ColorScheme.light( // Набор основных цветов темы
        primary: Color(0xFF4CAF50), // Основной цвет
        secondary: Color(0xFF2E7D64), // Дополнительный цвет
        surface: Color(0xFFF5F5F5), // Цвет карточек и блоков
        background: Color(0xFFF9F9F9),  // Цвет фона
        onPrimary: Colors.white, // Цвет текста на основном цвете
        onSecondary: Colors.white, // Цвет текста на дополнительном цвете
      ),
      scaffoldBackgroundColor: const Color(0xFFF9F9F9), // Цвет фона экранов
      appBarTheme: const AppBarTheme(
        elevation: 0,
        centerTitle: false, // Заголовок не по центру
        backgroundColor: Color(0xFF4CAF50), // Цвет верхней панели
        foregroundColor: Colors.white,
        titleTextStyle: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.bold,
          color: Colors.white,
          letterSpacing: 1,
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData( // Настройки кнопок ElevatedButton
        style: ElevatedButton.styleFrom(
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
          backgroundColor: const Color(0xFF2E7D64),
          foregroundColor: Colors.white,
        ),
      ),
      // Настройки обычного текста
      textTheme: const TextTheme(
        bodyLarge: TextStyle(color: Colors.black87), // Большой текст
        bodyMedium: TextStyle(color: Colors.black54), // Средний текст
      ),
      // Настройки полей ввода
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}