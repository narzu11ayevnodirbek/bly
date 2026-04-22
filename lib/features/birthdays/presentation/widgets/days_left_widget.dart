import 'package:birthday_reminder_app/features/birthdays/data/models/birthday_person.dart';
import 'package:flutter/material.dart';

class DaysLeftWidget extends StatelessWidget {
  final BirthdayPerson person;
  const DaysLeftWidget({super.key, required this.person});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: person.color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        person.daysUntil == 0 ? "Bugun!" : "${person.daysUntil} kun",
        style: TextStyle(color: person.color, fontWeight: FontWeight.bold, fontFamily: "Outfit"),
      ),
    );
  }
}
