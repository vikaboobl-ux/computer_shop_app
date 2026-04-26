// Подключаем Flutter
import 'package:flutter/material.dart';

// Это маленькая кнопка-категория
class CategoryChip extends StatelessWidget {
  final String label; // Название категории
  final int count; // Количество товаров в категории
  final bool isSelected; // Выбрана ли сейчас эта категория
  final Color color; // Основной цвет категории
  final VoidCallback onTap; // Что произойдёт при нажатии
  final bool isDarkTheme; // Какая тема сейчас включена

  // Создаём кнопку категории
  const CategoryChip({
    super.key,
    required this.label,
    required this.count,
    required this.isSelected,
    required this.color,
    required this.onTap,
    required this.isDarkTheme,
  });

// Здесь создаётся внешний вид кнопки
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      // Когда нажимаем на категорию, выполняется onTap
      onTap: onTap,
      // Внешний вид категории
      child: Container(
        // Отступы внутри кнопки
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        // Оформление кнопки
        decoration: BoxDecoration(
          // Если категория выбрана — фон цветной,если не выбрана — фон зависит от темы
          color: isSelected 
              ? color 
              : (isDarkTheme ? const Color(0xFF1E2A2A) : Colors.grey.shade100),
          borderRadius: BorderRadius.circular(24),
          border: Border.all(
            // Если выбрана — рамка цветная,если не выбрана — рамка серая
            color: isSelected 
                ? color 
                : (isDarkTheme ? Colors.grey.shade800 : Colors.grey.shade300),
            width: 1,
          ),
        ),
        // Внутри кнопки текст и число стоят в одну строку
        child: Row(
          // Ширина строки будет только по содержимому
          mainAxisSize: MainAxisSize.min,
          children: [
            // Название категории
            Text(
              label,
              style: TextStyle(
                // Если категория выбрана — текст белый,если не выбрана — цвет зависит от темы
                color: isSelected 
                    ? Colors.white 
                    : (isDarkTheme ? Colors.white70 : Colors.black87),
                    // Если выбрана — текст жирный
                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                fontSize: 13,
              ),
            ),
          ],
        ),
      ),
    );
  }
}