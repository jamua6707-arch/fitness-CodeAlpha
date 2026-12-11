import 'package:sqflite/sqflite.dart';

import '../database/database_helper.dart';
import '../models/user_profile.dart';

/// Storage-agnostic contract for the user profile, goals and preferences.
abstract interface class ProfileRepository {
  /// The saved profile, or `null` before onboarding is completed.
  Future<UserProfile?> getProfile();

  /// Creates or replaces the profile.
  Future<void> saveProfile(UserProfile profile);
}

/// SQLite implementation of [ProfileRepository].
class SqliteProfileRepository implements ProfileRepository {
  /// Creates the repository on top of [DatabaseHelper].
  SqliteProfileRepository(this._helper);

  final DatabaseHelper _helper;

  @override
  Future<UserProfile?> getProfile() async {
    final db = await _helper.database;
    final rows = await db.query(
      UserProfile.table,
      where: '${UserProfile.columnId} = ?',
      whereArgs: [UserProfile.singletonId],
      limit: 1,
    );
    return rows.isEmpty ? null : UserProfile.fromMap(rows.first);
  }

  @override
  Future<void> saveProfile(UserProfile profile) async {
    final db = await _helper.database;
    await db.insert(
      UserProfile.table,
      profile.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }
}
