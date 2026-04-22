import 'package:birthday_reminder_app/features/birthdays/data/models/birthday_person.dart';

import 'package:birthday_reminder_app/core/utils/birthday_date_service.dart';
import '../datasources/birthday_local_datasource.dart';

class BirthdayRepository {
  BirthdayRepository({
    required BirthdayLocalDatasource local,
    required BirthdayDateService dateService,
  }) : _local = local,
       _dateService = dateService;

  final BirthdayLocalDatasource _local;
  final BirthdayDateService _dateService;

  Future<List<BirthdayPerson>> fetchAll() async {
    return _local.getAll();
  }

  Future<List<BirthdayPerson>> fetchUpcoming(DateTime now) async {
    final all = await _local.getAll();
    final items = [...all];
    items.sort((a, b) {
      final an = _dateService.computeNextBirthday(birthDate: a.birthDate, now: now);
      final bn = _dateService.computeNextBirthday(birthDate: b.birthDate, now: now);
      return an.compareTo(bn);
    });
    return items;
  }

  Future<void> create(BirthdayPerson p) async {
    await _local.addPerson(p);
  }

  Future<void> edit(BirthdayPerson p) async {
    await _local.updatePerson(p);
  }

  Future<void> remove(String id) async {
    await _local.deletePerson(id);
  }
}
