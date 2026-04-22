import 'package:birthday_reminder_app/features/birthdays/presentation/screens/birthday_form_screen.dart';
import 'package:birthday_reminder_app/features/birthdays/presentation/widgets/gender_button_widget.dart';
import 'package:flutter/material.dart';
// import 'gender_button_widget.dart';

// enum Gender { male, female }

class GenderSelectorWidget extends StatelessWidget {
  final Gender selectedGender;
  final Color selectedColor;
  final ValueChanged<Gender> onChanged;

  const GenderSelectorWidget({
    super.key,
    required this.selectedGender,
    required this.selectedColor,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        GenderButtonWidget(
          gender: Gender.male,
          isSelected: selectedGender == Gender.male,
          selectedColor: selectedColor,
          icon: Icons.male,
          title: "Erkak",
          onTap: () => onChanged(Gender.male),
        ),
        const SizedBox(width: 12),
        GenderButtonWidget(
          gender: Gender.female,
          isSelected: selectedGender == Gender.female,
          selectedColor: selectedColor,
          icon: Icons.female,
          title: "Ayol",
          onTap: () => onChanged(Gender.female),
        ),
      ],
    );
  }
}