import 'package:flutter/foundation.dart';
import 'package:school_erp/data/database/app_database.dart';

AppDatabase? _database;

/// Composition root: constructs real infra before runApp so the first frame
/// paints with dependencies already in place. Warm-up is non-blocking.
Future<AppDatabase> bootstrap() async {
  _database = AppDatabase();
  // Non-blocking warm-up: verify the connection can open.
  await _database!.customStatement('SELECT 1');
  if (kDebugMode) {
    debugPrint('bootstrap: AppDatabase opened');
  }
  return _database!;
}

AppDatabase get appDatabase {
  if (_database == null) {
    throw StateError('bootstrap() must run before accessing appDatabase');
  }
  return _database!;
}
