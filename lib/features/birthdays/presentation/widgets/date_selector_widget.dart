import 'package:flutter/material.dart';
import 'package:birthday_reminder_app/core/constants/app_text_styles.dart';

class DateSelectorWidget extends StatelessWidget {
  final DateTime? date;
  final Color color;
  final VoidCallback onTap;

  const DateSelectorWidget({
    super.key,
    required this.date,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)),
        child: Row(
          children: [
            Icon(Icons.calendar_today_rounded, color: color),
            const SizedBox(width: 16),
            Text(
              date == null ? "Sanani tanlang" : "${date!.day}.${date!.month}.${date!.year}",
              style: AppTextStyles.bodyMain,
            ),
          ],
        ),
      ),
    );
  }
}
