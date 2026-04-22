import 'package:birthday_reminder_app/features/birthdays/presentation/screens/birthday_form_screen.dart';
import 'package:flutter/material.dart';

class GenderButtonWidget extends StatelessWidget {
  final bool isSelected;
  final Gender gender;
  final Color selectedColor;
  final IconData icon;
  final String title;
  final VoidCallback onTap;

  const GenderButtonWidget({
    super.key,
    required this.isSelected,
    required this.gender,
    required this.selectedColor,
    required this.icon,
    required this.title,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            color: isSelected ? selectedColor : Colors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: isSelected ? selectedColor : Colors.grey.shade300),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, color: isSelected ? Colors.white : Colors.grey, size: 20),
              const SizedBox(width: 8),
              Text(
                title,
                style: TextStyle(
                  color: isSelected ? Colors.white : Colors.grey,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
