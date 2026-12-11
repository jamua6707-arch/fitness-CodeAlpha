/// The kinds of activity a user can log.
///
/// The enum [name] is what gets stored in the database, so renaming a value
/// requires a migration.
enum ActivityType {
  running,
  walking,
  cycling,
  gym,
  swimming,
  yoga,
  other;

  /// Parses a stored value, falling back to [ActivityType.other].
  static ActivityType fromName(String? value) => ActivityType.values.firstWhere(
    (type) => type.name == value,
    orElse: () => ActivityType.other,
  );
}
