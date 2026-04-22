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
    this.isReminderEnabled = true,
    required this.createdAt,
    this.color = const Color(0xFFFF6B6B),
    this.avatar = "assets/images/male/male1.png",
  });

  int get daysUntil {
    final now = DateTime.now();

    final today = DateTime(now.year, now.month, now.day);
    var nextBirthday = DateTime(today.year, birthDate.month, birthDate.day);

    if (nextBirthday.isBefore(today)) {
      nextBirthday = DateTime(today.year + 1, birthDate.month, birthDate.day);
    }

    return nextBirthday.difference(today).inDays;
  }

  int get turningAge {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    // final thisYearBirthday = DateTime(today.year, birthDate.month, birthDate.day);

    int age = today.year - birthDate.year;

    return age;
  }

  double get progress {
    if (daysUntil == 0) return 1.0;
    return (365 - daysUntil) / 365;
  }

  BirthdayPerson copyWith({
    String? id,
    String? name,
    DateTime? birthDate,
    bool? isReminderEnabled,
    DateTime? createdAt,
    Color? color,
    String? avatar,
  }) {
    return BirthdayPerson(
      id: id ?? this.id,
      name: name ?? this.name,
      birthDate: birthDate ?? this.birthDate,
      isReminderEnabled: isReminderEnabled ?? this.isReminderEnabled,
      createdAt: createdAt ?? this.createdAt,
      color: color ?? this.color,
      avatar: avatar ?? this.avatar,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'birthDate': birthDate.toIso8601String(),
      'isReminderEnabled': isReminderEnabled,
      'createdAt': createdAt.toIso8601String(),
      'color': color.value,
      'avatar': avatar,
    };
  }

  static BirthdayPerson fromJson(Map<String, dynamic> json) {
    return BirthdayPerson(
      id: json['id'] as String,
      name: json['name'] as String,
      birthDate: DateTime.parse(json['birthDate'] as String),
      isReminderEnabled: (json['isReminderEnabled'] as bool?) ?? true,
      createdAt: DateTime.parse(json['createdAt'] as String),
      color: Color(json['color'] as int? ?? 0xFFFF6B6B),
      avatar: (json['avatar'] as String?) ?? "assets/images/male/male1.png",
    );
  }
}
