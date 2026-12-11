import 'package:material_ui/material_ui.dart';

import 'daily_goal.dart';

/// The single local user: name, goals and app preferences.
@immutable
class UserProfile {
  /// Creates a profile.
  const UserProfile({
    required this.name,
    required this.goal,
    this.themeMode = ThemeMode.system,
  });

  /// Builds a profile from the `user_profile` row.
  factory UserProfile.fromMap(Map<String, Object?> map) => UserProfile(
    name: map[columnName] as String? ?? '',
    goal: DailyGoal.fromMap(map),
    themeMode: ThemeMode.values.firstWhere(
      (mode) => mode.name == map[columnThemeMode],
      orElse: () => ThemeMode.system,
    ),
  );

  static const String table = 'user_profile';
  static const String columnId = 'id';
  static const String columnName = 'name';
  static const String columnThemeMode = 'theme_mode';

  /// The profile table holds exactly one row with this id.
  static const int singletonId = 1;

  final String name;
  final DailyGoal goal;
  final ThemeMode themeMode;

  /// Converts the profile to a database row.
  Map<String, Object?> toMap() => {
    columnId: singletonId,
    columnName: name.trim(),
    columnThemeMode: themeMode.name,
    ...goal.toMap(),
  };

  /// Returns a copy with the given fields replaced.
  UserProfile copyWith({String? name, DailyGoal? goal, ThemeMode? themeMode}) =>
      UserProfile(
        name: name ?? this.name,
        goal: goal ?? this.goal,
        themeMode: themeMode ?? this.themeMode,
      );

  @override
  bool operator ==(Object other) =>
      other is UserProfile &&
      other.name == name &&
      other.goal == goal &&
      other.themeMode == themeMode;

  @override
  int get hashCode => Object.hash(name, goal, themeMode);
}
