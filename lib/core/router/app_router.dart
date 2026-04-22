import 'package:birthday_reminder_app/features/birthdays/data/models/birthday_person.dart';
import 'package:birthday_reminder_app/features/birthdays/presentation/screens/birthday_form_screen.dart';
import 'package:birthday_reminder_app/features/birthdays/presentation/screens/birthdays_screen.dart';
import 'package:birthday_reminder_app/features/birthdays/presentation/screens/splash_screen.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

final routerProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: '/splash',
    routes: [
      GoRoute(path: '/splash', builder: (context, state) => const SplashScreen()),
      GoRoute(
        path: '/',
        builder: (context, state) => const BirthdaysScreen(),
        routes: [
          GoRoute(path: 'add', builder: (context, state) => const BirthdayFormScreen()),
          GoRoute(
            path: 'edit',
            builder: (context, state) {
              final person = state.extra as BirthdayPerson;
              return BirthdayFormScreen(existing: person);
            },
          ),
        ],
      ),
    ],
  );
});
