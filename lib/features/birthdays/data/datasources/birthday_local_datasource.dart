import '../models/birthday_person.dart';

import 'dart:convert';
import 'dart:io';

import 'package:path_provider/path_provider.dart';

class BirthdayLocalDatasource {
  static const _fileName = 'birthdays.json';

  Future<File> _getFile() async {
    final dir = await getApplicationDocumentsDirectory();
    return File('${dir.path}/$_fileName');
  }

  Future<List<BirthdayPerson>> _readAllUnsafe() async {
    final file = await _getFile();
    if (!await file.exists()) {
      return <BirthdayPerson>[];
    }
    final raw = await file.readAsString();
    if (raw.trim().isEmpty) {
      return <BirthdayPerson>[];
    }
    final decoded = jsonDecode(raw);
    if (decoded is! List) {
      return <BirthdayPerson>[];
    }
    return decoded
        .whereType<Map<String, dynamic>>()
        .map(BirthdayPerson.fromJson)
        .toList(growable: false);
  }

  Future<void> _writeAll(List<BirthdayPerson> items) async {
    final file = await _getFile();
    final encoded = jsonEncode(items.map((e) => e.toJson()).toList(growable: false));
    await file.writeAsString(encoded);
  }

  Future<void> addPerson(BirthdayPerson p) async {
    final all = await _readAllUnsafe();
    final updated = <BirthdayPerson>[p, ...all.where((e) => e.id != p.id)];
    await _writeAll(updated);
  }

  Future<void> updatePerson(BirthdayPerson p) async {
    final all = await _readAllUnsafe();
    final updated = all.map((e) => e.id == p.id ? p : e).toList(growable: false);
    await _writeAll(updated);
  }

  Future<void> deletePerson(String id) async {
    final all = await _readAllUnsafe();
    final updated = all.where((e) => e.id != id).toList(growable: false);
    await _writeAll(updated);
  }

  Future<List<BirthdayPerson>> getAll() async {
    final all = await _readAllUnsafe();
    all.sort((a, b) => b.createdAt.compareTo(a.createdAt));
    return all;
  }

  Future<BirthdayPerson?> getById(String id) async {
    final all = await _readAllUnsafe();
    for (final p in all) {
      if (p.id == id) return p;
    }
    return null;
  }
}
