import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:school_erp/data/database/app_database.dart';

// Placeholder providers throw until the composition root overrides them with
// real instances (see bootstrap). This keeps the dependency graph testable.
final appDatabaseProvider = Provider<AppDatabase>((ref) {
  throw UnimplementedError(
    'AppDatabase not bootstrapped. Call bootstrap() before runApp.',
  );
});

/// Returns ProviderScope overrides wiring real infra after bootstrap().
List<Override> databaseOverrides(AppDatabase database) => [
  appDatabaseProvider.overrideWithValue(database),
];
