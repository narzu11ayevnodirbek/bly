import 'package:birthday_reminder_app/core/constants/app_colors.dart';
import 'package:birthday_reminder_app/features/birthdays/data/models/birthday_person.dart';
import 'package:birthday_reminder_app/features/birthdays/presentation/widgets/avatar_widget.dart';
import 'package:birthday_reminder_app/features/birthdays/presentation/widgets/days_left_widget.dart';
import 'package:birthday_reminder_app/features/birthdays/presentation/widgets/progress_widget.dart';
import 'package:flutter/material.dart';

class BirthdayCard extends StatelessWidget {
  final BirthdayPerson person;
  final VoidCallback onTap;

  const BirthdayCard({super.key, required this.person, required this.onTap});

  String _getMonthName(int month) {
    const months = [
      'yanvar',
      'fevral',
      'mart',
      'aprel',
      'may',
      'iyun',
      'iyul',
      'avgust',
      'sentyabr',
      'oktyabr',
      'noyabr',
      'dekabr',
    ];
    return months[month - 1];
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: isDark ? const Color(0xFF1E1E1E) : Colors.white,
          borderRadius: BorderRadius.circular(30),
          boxShadow: [
            BoxShadow(
              color: person.color.withOpacity(0.08),
              blurRadius: 24,
              offset: const Offset(0, 12),
            ),
          ],
        ),
        child: Column(
          children: [
            Row(
              children: [
                AvatarWidget(person: person),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        person.name,
                        style: const TextStyle(
                          fontFamily: "Montserrat",
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                        ),
                      ),

                      Text(
                        "${person.birthDate.day}-${_getMonthName(person.birthDate.month)} • ${person.turningAge} yosh",
                        style: const TextStyle(color: AppColors.textSecondary, fontSize: 13),
                      ),
                    ],
                  ),
                ),
                DaysLeftWidget(person: person),
              ],
            ),
            const SizedBox(height: 16),
            ProgressWidget(person: person, isDark: isDark),
          ],
        ),
      ),
    );
  }
}
