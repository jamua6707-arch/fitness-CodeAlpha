import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/database/database_helper.dart';
import '../data/repositories/activity_repository.dart';
import '../data/repositories/profile_repository.dart';

/// The shared SQLite helper.
final databaseHelperProvider = Provider<DatabaseHelper>((ref) {
  final helper = DatabaseHelper();
  ref.onDispose(helper.close);
  return helper;
});

/// Activity storage. Override this in tests or to switch to another backend.
final activityRepositoryProvider = Provider<ActivityRepository>(
  (ref) => SqliteActivityRepository(ref.watch(databaseHelperProvider)),
);

/// Profile storage. Override this in tests or to switch to another backend.
final profileRepositoryProvider = Provider<ProfileRepository>(
  (ref) => SqliteProfileRepository(ref.watch(databaseHelperProvider)),
);
