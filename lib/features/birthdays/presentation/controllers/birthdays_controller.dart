import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:birthday_reminder_app/core/providers/providers.dart';
import 'package:birthday_reminder_app/features/birthdays/data/models/birthday_person.dart';

final birthdaysControllerProvider =
    AsyncNotifierProvider<BirthdaysController, List<BirthdayPerson>>(BirthdaysController.new);

class BirthdaysController extends AsyncNotifier<List<BirthdayPerson>> {
  @override
  Future<List<BirthdayPerson>> build() async {
    final repo = ref.watch(birthdayRepositoryProvider);
    return repo.fetchUpcoming(DateTime.now());
  }

  Future<void> refresh() async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      final repo = ref.read(birthdayRepositoryProvider);
      return repo.fetchUpcoming(DateTime.now());
    });
  }

  Future<void> add(BirthdayPerson p) async {
    await ref.read(birthdayRepositoryProvider).create(p);
    await ref
        .read(birthdaySchedulerProvider)
        .rescheduleForPerson(personId: p.id, now: DateTime.now());
    await refresh();
  }

  Future<void> updatePerson(BirthdayPerson p) async {
    await ref.read(birthdayRepositoryProvider).edit(p);
    await ref
        .read(birthdaySchedulerProvider)
        .rescheduleForPerson(personId: p.id, now: DateTime.now());
    await refresh();
  }

  Future<void> remove(String id) async {
    await ref.read(birthdayRepositoryProvider).remove(id);
    await ref.read(birthdaySchedulerProvider).cancelForPerson(id);
    await refresh();
  }

  Future<void> toggleReminder(BirthdayPerson p, bool enabled) async {
    final updated = p.copyWith(isReminderEnabled: enabled);
    await updatePerson(updated);
  }
}
