import 'package:birthday_reminder_app/core/constants/app_colors.dart';
import 'package:birthday_reminder_app/core/constants/app_text_styles.dart';
import 'package:flutter/material.dart';

class SaveButtonWidget extends StatelessWidget {
  final bool isEditing;
  final VoidCallback onPressed;

  const SaveButtonWidget({super.key, required this.isEditing, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 60,
      child: FilledButton(
        style: FilledButton.styleFrom(
          backgroundColor: AppColors.textPrimary,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
        ),
        onPressed: onPressed,
        child: Text(isEditing ? "Saqlash" : "Qo'shish", style: AppTextStyles.button),
      ),
    );
  }
}
