import 'package:flutter/material.dart';
import 'package:hive/hive.dart';

@HiveType(typeId: 0)
class Habit extends HiveObject {
  @HiveField(0)
  String title;

  @HiveField(1)
  String category;

  @HiveField(2)
  int iconCodePoint;

  @HiveField(3)
  String iconFontFamily;

  @HiveField(4)
  int streak;

  @HiveField(5)
  List<bool> weekProgress;

  @HiveField(6)
  bool isCompletedToday;

  @HiveField(7)
  double overallProgress;

  // ===== Конструктор для Flutter-кода =====
  Habit({
    required this.title,
    required this.category,
    required IconData icon,
    this.streak = 0,
    required this.weekProgress,
    this.isCompletedToday = false,
    this.overallProgress = 0.0,
  })  : iconCodePoint = icon.codePoint,
        iconFontFamily = icon.fontFamily ?? 'MaterialIcons';

  // ===== Конструктор Hive-friendly =====
  Habit.hive({
    required this.title,
    required this.category,
    required this.iconCodePoint,
    required this.iconFontFamily,
    this.streak = 0,
    required this.weekProgress,
    this.isCompletedToday = false,
    this.overallProgress = 0.0,
  });

  // Геттер для использования IconData
  IconData get icon => IconData(iconCodePoint, fontFamily: iconFontFamily);
}