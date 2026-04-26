// Импорт пакета Flutter для создания виджетов и работы с UI
import 'package:flutter/material.dart';
/// Класс ThemeProvider - управляет темой оформления приложения
/// Позволяет переключаться между тёмной и светлой темой
/// ChangeNotifier - уведомляет все виджеты о смене темы
class ThemeProvider extends ChangeNotifier {
  /// Приватное поле _isDarkTheme - состояние текущей темы
  /// true = тёмная тема (Godzilla Dark)
  /// false = светлая тема (Godzilla Light)
  /// По умолчанию true (тёмная тема)
  bool _isDarkTheme = true;
  /// Геттер - возвращает текущее состояние темы
  /// Используется в приложении, чтобы определить, какие цвета показывать
  bool get isDarkTheme => _isDarkTheme;

  /// Метод: переключить тему (тёмная ↔ светлая)
  /// Меняет состояние на противоположное
  void toggleTheme() {
    _isDarkTheme = !_isDarkTheme; // инвертируем значение (true→false, false→true)
    notifyListeners();  // уведомляем UI об изменении
  }

  /// Метод: установить конкретную тему
  /// isDark = true → тёмная тема
  /// isDark = false → светлая тема
  void setTheme(bool isDark) {
    _isDarkTheme = isDark; // устанавливаем переданное значение
    notifyListeners(); // уведомляем UI об изменении
  }
}