import 'package:birthday_reminder_app/features/birthdays/data/models/birthday_person.dart';
import 'package:flutter/material.dart';

class AvatarWidget extends StatelessWidget {
  final BirthdayPerson person;
  const AvatarWidget({super.key, required this.person});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 60,
      height: 60,
      decoration: BoxDecoration(
        color: person.color.withOpacity(0.12),
        borderRadius: BorderRadius.circular(20),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: Image.asset(person.avatar, fit: BoxFit.cover),
      ),
    );
  }
}
