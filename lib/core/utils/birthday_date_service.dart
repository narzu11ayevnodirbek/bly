class BirthdayDateService {
  DateTime computeNextBirthday({required DateTime birthDate, required DateTime now}) {
    final today = DateTime(now.year, now.month, now.day);
    var candidate = DateTime(today.year, birthDate.month, birthDate.day);

    if (candidate.isBefore(today)) {
      candidate = DateTime(today.year + 1, birthDate.month, birthDate.day);
    }
    return candidate;
  }

  int daysUntil({required DateTime target, required DateTime now}) {
    final start = DateTime(now.year, now.month, now.day);
    final end = DateTime(target.year, target.month, target.day);
    return end.difference(start).inDays;
  }
}
