import 'package:flutter/material.dart';

class AvatarPickerWidget extends StatelessWidget {
  final List<String>? avatars;
  final String selectedAvatar;
  final Color selectedColor;
  final ValueChanged<String> onChanged;

  const AvatarPickerWidget({
    super.key,
    required this.avatars,
    required this.selectedAvatar,
    required this.selectedColor,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 90,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: avatars!.length,
        itemBuilder: (context, index) {
          final avatar = avatars![index];
          final isSelected = selectedAvatar == avatar;

          return GestureDetector(
            onTap: () => onChanged(avatar),
            child: Container(
              margin: const EdgeInsets.only(right: 12),
              width: 80,
              decoration: BoxDecoration(
                color: isSelected ? selectedColor.withOpacity(0.1) : Colors.white,
                borderRadius: BorderRadius.circular(20),
                border: isSelected ? Border.all(color: selectedColor, width: 3) : null,
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: Image.asset(avatar, fit: BoxFit.contain),
              ),
            ),
          );
        },
      ),
    );
  }
}
