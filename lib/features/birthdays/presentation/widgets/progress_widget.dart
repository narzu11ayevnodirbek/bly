import 'package:birthday_reminder_app/features/birthdays/data/models/birthday_person.dart';
import 'package:flutter/material.dart';

class ProgressWidget extends StatelessWidget {
  final BirthdayPerson person;
  final bool isDark;
  const ProgressWidget({super.key, required this.person, required this.isDark});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(8),
      child: LinearProgressIndicator(
        value: person.progress.clamp(0.0, 1.0),
        minHeight: 6,
        backgroundColor: isDark ? Colors.white10 : Colors.grey[100],
        valueColor: AlwaysStoppedAnimation<Color>(person.color),
      ),
    );
  }
}
