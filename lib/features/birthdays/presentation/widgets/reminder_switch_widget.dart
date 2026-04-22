import 'package:birthday_reminder_app/core/constants/app_colors.dart';
import 'package:birthday_reminder_app/core/constants/app_text_styles.dart';
import 'package:flutter/material.dart';

class ReminderSwitchWidget extends StatelessWidget {
  final bool value;
  final ValueChanged<bool> onChanged;

  const ReminderSwitchWidget({super.key, required this.value, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text("Eslatma yoqilgan", style: AppTextStyles.bodyMain),
          Switch.adaptive(value: value, activeColor: AppColors.accent, onChanged: onChanged),
        ],
      ),
    );
  }
}
