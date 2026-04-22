import 'package:birthday_reminder_app/core/constants/app_colors.dart';
import 'package:birthday_reminder_app/core/constants/app_text_styles.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:lottie/lottie.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _navigateToHome();
  }

  _navigateToHome() async {
    await Future.delayed(const Duration(seconds: 3));
    if (mounted) context.go('/');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SizedBox(
        width: double.infinity,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Spacer(flex: 3),

            Lottie.asset('assets/lotties/splash.json', width: 220, repeat: false),
            const SizedBox(height: 20),
            Text(
              'Bly',
              style: AppTextStyles.h1.copyWith(fontSize: 40, color: AppColors.textPrimary),
            ),
            const Spacer(flex: 2),
            Text(
              'Yaqinlaringiz yodingizda',
              style: AppTextStyles.bodySecondary.copyWith(letterSpacing: 1.2),
            ),
            const SizedBox(height: 50),
          ],
        ),
      ),
    );
  }
}
