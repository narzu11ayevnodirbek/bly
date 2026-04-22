import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../utils/birthday_date_service.dart';
import '../../features/birthdays/data/datasources/birthday_local_datasource.dart';
import '../../features/birthdays/data/repositories/birthday_repository.dart';
import '../../features/notifications/birthday_scheduler.dart';
import '../../features/notifications/notification_service.dart';

final birthdayDateServiceProvider = Provider<BirthdayDateService>((ref) {
  return BirthdayDateService();
});

final birthdayLocalDatasourceProvider = Provider<BirthdayLocalDatasource>((ref) {
  return BirthdayLocalDatasource();
});

final birthdayRepositoryProvider = Provider<BirthdayRepository>((ref) {
  return BirthdayRepository(
    local: ref.watch(birthdayLocalDatasourceProvider),
    dateService: ref.watch(birthdayDateServiceProvider),
  );
});

final notificationServiceProvider = Provider<NotificationService>((ref) {
  return NotificationService();
});

final birthdaySchedulerProvider = Provider<BirthdayScheduler>((ref) {
  return BirthdayScheduler(
    repo: ref.watch(birthdayRepositoryProvider),
    dateService: ref.watch(birthdayDateServiceProvider),
    notifications: ref.watch(notificationServiceProvider),
  );
});
