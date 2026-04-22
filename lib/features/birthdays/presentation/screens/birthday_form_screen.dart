import 'package:birthday_reminder_app/core/constants/app_colors.dart';
import 'package:birthday_reminder_app/core/constants/app_text_styles.dart';
import 'package:birthday_reminder_app/features/birthdays/data/models/birthday_person.dart';
import 'package:birthday_reminder_app/features/birthdays/presentation/widgets/avatar_picker_widget.dart';
import 'package:birthday_reminder_app/features/birthdays/presentation/widgets/color_picker_widget.dart';
import 'package:birthday_reminder_app/features/birthdays/presentation/widgets/date_picker_widget.dart';
import 'package:birthday_reminder_app/features/birthdays/presentation/widgets/date_selector_widget.dart';
import 'package:birthday_reminder_app/features/birthdays/presentation/widgets/gender_selector_widget.dart';
import 'package:birthday_reminder_app/features/birthdays/presentation/widgets/reminder_switch_widget.dart';
import 'package:birthday_reminder_app/features/birthdays/presentation/widgets/save_button_widget.dart';
import 'package:birthday_reminder_app/features/birthdays/presentation/widgets/section_title_widget.dart';
import 'package:birthday_reminder_app/features/birthdays/presentation/widgets/text_field_widget.dart';
import '../controllers/birthdays_controller.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

enum Gender { male, female }

class BirthdayFormScreen extends StatefulWidget {
  final BirthdayPerson? existing;
  const BirthdayFormScreen({super.key, this.existing});

  @override
  State<BirthdayFormScreen> createState() => _BirthdayFormScreenState();
}

class _BirthdayFormScreenState extends State<BirthdayFormScreen> {
  late final TextEditingController _nameController;
  DateTime? _birthDate;
  bool _reminderEnabled = true;
  Color _selectedColor = AppColors.primary;

  Gender _selectedGender = Gender.male;
  late String _selectedAvatar;

  final Map<Gender, List<String>> _avatarOptions = {
    Gender.male: [
      'assets/images/male/male1.png',
      'assets/images/male/male2.png',
      'assets/images/male/male3.png',
      'assets/images/male/male4.png',
      'assets/images/male/male5.png',
      'assets/images/male/male6.png',
    ],
    Gender.female: [
      'assets/images/female/female1.png',
      'assets/images/female/female2.png',
      'assets/images/female/female3.png',
      'assets/images/female/female4.png',
      'assets/images/female/female5.png',
      'assets/images/female/female6.png',
    ],
  };

  final List<Color> _colorOptions = [
    const Color(0xFFFF6B6B),
    const Color(0xFF4ECDC4),
    const Color(0xFF45B7AF),
    const Color(0xFF96CEB4),
    const Color(0xFFFFE66D),
    const Color(0xFF6C5CE7),
  ];

  @override
  void initState() {
    super.initState();

    _nameController = TextEditingController(text: widget.existing?.name ?? '');

    _birthDate = widget.existing?.birthDate;
    _reminderEnabled = widget.existing?.isReminderEnabled ?? true;
    _selectedColor = widget.existing?.color ?? AppColors.primary;

    _selectedAvatar = widget.existing?.avatar ?? 'assets/images/male/male1.png';
  }

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  Widget _buildSaveButton() {
    return Consumer(
      builder: (context, ref, child) {
        return SaveButtonWidget(
          isEditing: widget.existing != null,
          onPressed: () => _handleSave(ref),
        );
      },
    );
  }

  void _showDatePicker() {
    showCupertinoModalPopup(
      context: context,
      builder: (_) {
        return DatePickerWidget(
          initialDate: _birthDate,
          onChanged: (date) {
            setState(() {
              _birthDate = date;
            });
          },
        );
      },
    );
  }

  void _handleSave(WidgetRef ref) {
    final name = _nameController.text.trim();
    if (name.isEmpty || _birthDate == null) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Ism va sana majburiy")));
      return;
    }

    final person =
        (widget.existing ??
                BirthdayPerson(
                  id: DateTime.now().millisecondsSinceEpoch.toString(),
                  name: name,
                  birthDate: _birthDate!,
                  createdAt: DateTime.now(),
                  avatar: _selectedAvatar,
                ))
            .copyWith(
              name: name,
              birthDate: _birthDate!,
              isReminderEnabled: _reminderEnabled,
              color: _selectedColor,
              avatar: _selectedAvatar,
            );

    if (widget.existing == null) {
      ref.read(birthdaysControllerProvider.notifier).add(person);
    } else {
      ref.read(birthdaysControllerProvider.notifier).updatePerson(person);
    }
    context.pop();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        systemOverlayStyle: const SystemUiOverlayStyle(
          statusBarColor: Colors.transparent,
          statusBarIconBrightness: Brightness.dark,
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: AppColors.textPrimary),
          onPressed: () => context.pop(),
        ),
        title: Text(
          widget.existing == null ? 'Yangi qo\'shish' : 'Tahrirlash',
          style: AppTextStyles.h2,
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SectionTitleWidget(title: "Ismi"),
            TextFieldWidget(nameController: _nameController),
            const SizedBox(height: 24),
            SectionTitleWidget(title: "Avatar tanlash"),
            // _buildGenderSelector(),
            GenderSelectorWidget(
              selectedGender: _selectedGender,
              selectedColor: _selectedColor,
              onChanged: (value) {
                setState(() {
                  _selectedGender = value;
                });
              },
            ),
            const SizedBox(height: 16),
            AvatarPickerWidget(
              avatars: _avatarOptions[_selectedGender]!,
              selectedAvatar: _selectedAvatar,
              selectedColor: _selectedColor,
              onChanged: (value) {
                setState(() {
                  _selectedAvatar = value;
                });
              },
            ),
            const SizedBox(height: 24),
            SectionTitleWidget(title: "Tug'ilgan sanasi"),

            DateSelectorWidget(date: _birthDate, color: _selectedColor, onTap: _showDatePicker),
            const SizedBox(height: 24),
            SectionTitleWidget(title: "Karta ranggi"),
            ColorPickerWidget(
              colors: _colorOptions,
              selectedColor: _selectedColor,
              onChanged: (color) {
                setState(() {
                  _selectedColor = color;
                });
              },
            ),
            const SizedBox(height: 24),
            ReminderSwitchWidget(
              value: _reminderEnabled,
              onChanged: (value) {
                setState(() {
                  _reminderEnabled = value;
                });
              },
            ),
            const SizedBox(height: 40),

            _buildSaveButton(),
          ],
        ),
      ),
    );
  }
}
