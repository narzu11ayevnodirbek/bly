import 'package:flutter/material.dart';

class BirthdayPerson {
  final String id;
  final String name;
  final DateTime birthDate;
  final bool isReminderEnabled;
  final DateTime createdAt;
  final Color color;
  final String avatar;

  BirthdayPerson({
    required this.id,
    required this.name,
    required this.birthDate,
    required this.createdAt,
    this.isReminderEnabled = true,
    this.color = const Color(0xFFFF6B6B),
    this.avatar = 'assets/images/male/male1.png',
  });

  int get daysUntil {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    var next = DateTime(today.year, birthDate.month, birthDate.day);
    if (next.isBefore(today)) next = DateTime(today.year + 1, birthDate.month, birthDate.day);
    return next.difference(today).inDays;
  }

  int get turningAge {
    final now = DateTime.now();
    return (now.year - birthDate.year) +
        (DateTime(now.year, birthDate.month, birthDate.day).isBefore(now) ? 1 : 0);
  }

  double get progress => 1 - (daysUntil / 365);
}
