import 'package:birthday_reminder_app/core/utils/birthday_date_service.dart';
import 'package:birthday_reminder_app/features/birthdays/data/models/birthday_person.dart';
import 'package:birthday_reminder_app/features/birthdays/data/repositories/birthday_repository.dart';
import 'package:birthday_reminder_app/features/notifications/notification_service.dart';

class BirthdayScheduler {
  BirthdayScheduler({
    required BirthdayRepository repo,
    required BirthdayDateService dateService,
    required NotificationService notifications,
  }) : _repo = repo,
       _dateService = dateService,
       _notifications = notifications;

  final BirthdayRepository _repo;
  final BirthdayDateService _dateService;
  final NotificationService _notifications;

  int _notifIdFor(String personId) => personId.hashCode & 0x7fffffff;

  Future<void> rescheduleAll({required DateTime now}) async {
    final all = await _repo.fetchAll();
    for (final p in all) {
      await _rescheduleForPerson(p: p, now: now);
    }
  }

  Future<void> rescheduleForPerson({required String personId, required DateTime now}) async {
    final all = await _repo.fetchAll();
    for (final p in all) {
      if (p.id == personId) {
        await _rescheduleForPerson(p: p, now: now);
        return;
      }
    }
  }

  Future<void> _rescheduleForPerson({required BirthdayPerson p, required DateTime now}) async {
    final notifId = _notifIdFor(p.id);
    if (!p.isReminderEnabled) {
      await _notifications.cancel(notifId);
      return;
    }
    final next = _dateService.computeNextBirthday(birthDate: p.birthDate, now: now);
    await _notifications.scheduleBirthday(
      notifId: notifId,
      dateTime: next,
      title: "${p.name}'s birthday",
      body: 'Today is ${p.name}\'s birthday!',
      payload: p.id,
    );
  }

  Future<void> cancelForPerson(String personId) async {
    await _notifications.cancel(_notifIdFor(personId));
  }
}
