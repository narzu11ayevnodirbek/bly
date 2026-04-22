import 'package:birthday_reminder_app/core/constants/app_text_styles.dart';
import 'package:flutter/cupertino.dart';

class SectionTitleWidget extends StatelessWidget {
  final String title;
  const SectionTitleWidget({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: Text(title, style: AppTextStyles.bodySecondary),
    );
  }
}
