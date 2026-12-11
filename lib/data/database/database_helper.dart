import 'package:path/path.dart' as p;
import 'package:sqflite/sqflite.dart';

import '../models/activity.dart';
import '../models/daily_goal.dart';
import '../models/user_profile.dart';

/// Opens the SQLite database and owns its schema and migrations.
///
/// A custom [factory] and [path] can be injected so tests can run against an
/// in-memory database via `sqflite_common_ffi`.
class DatabaseHelper {
  /// Creates a helper. Defaults to the platform sqflite factory.
  DatabaseHelper({DatabaseFactory? factory, String? path})
    : _factory = factory,
      _path = path;

  static const String fileName = 'fittrack.db';

  /// Bump this and add a step in [_onUpgrade] when the schema changes.
  static const int schemaVersion = 1;

  final DatabaseFactory? _factory;
  final String? _path;
  Future<Database>? _database;

  /// The open database (opened lazily, only once).
  Future<Database> get database => _database ??= _open();

  Future<Database> _open() async {
    final factory = _factory ?? databaseFactory;
    final path = _path ?? p.join(await factory.getDatabasesPath(), fileName);
    return factory.openDatabase(
      path,
      options: OpenDatabaseOptions(
        version: schemaVersion,
        onCreate: _onCreate,
        onUpgrade: _onUpgrade,
      ),
    );
  }

  Future<void> _onCreate(Database db, int version) async {
    final batch = db.batch()
      ..execute('''
        CREATE TABLE ${Activity.table} (
          ${Activity.columnId} INTEGER PRIMARY KEY AUTOINCREMENT,
          ${Activity.columnType} TEXT NOT NULL,
          ${Activity.columnDuration} INTEGER NOT NULL,
          ${Activity.columnCalories} INTEGER NOT NULL,
          ${Activity.columnSteps} INTEGER NOT NULL DEFAULT 0,
          ${Activity.columnDate} TEXT NOT NULL,
          ${Activity.columnNote} TEXT,
          ${Activity.columnCreatedAt} INTEGER NOT NULL
        )
      ''')
      ..execute(
        'CREATE INDEX idx_activities_date '
        'ON ${Activity.table}(${Activity.columnDate})',
      )
      ..execute('''
        CREATE TABLE ${UserProfile.table} (
          ${UserProfile.columnId} INTEGER PRIMARY KEY,
          ${UserProfile.columnName} TEXT NOT NULL,
          ${DailyGoal.columnSteps} INTEGER NOT NULL,
          ${DailyGoal.columnCalories} INTEGER NOT NULL,
          ${DailyGoal.columnMinutes} INTEGER NOT NULL,
          ${UserProfile.columnThemeMode} TEXT NOT NULL DEFAULT 'system'
        )
      ''');
    await batch.commit(noResult: true);
  }

  /// Runs every migration between [oldVersion] and [newVersion] in order.
  Future<void> _onUpgrade(Database db, int oldVersion, int newVersion) async {
    for (var version = oldVersion + 1; version <= newVersion; version++) {
      switch (version) {
        // Example for a future schema change:
        // case 2:
        //   await db.execute('ALTER TABLE activities ADD COLUMN heart_rate INTEGER');
        default:
          break;
      }
    }
  }

  /// Closes the database (used by tests).
  Future<void> close() async {
    final db = await _database;
    await db?.close();
    _database = null;
  }
}
