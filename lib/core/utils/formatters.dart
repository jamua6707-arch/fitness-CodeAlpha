import 'package:intl/intl.dart';

/// Number formatting helpers.
abstract final class Formatters {
  static final NumberFormat _decimal = NumberFormat.decimalPattern();
  static final NumberFormat _compact = NumberFormat.compact();

  /// e.g. 12,345.
  static String number(num value) => _decimal.format(value);

  /// e.g. 12K — used where space is tight (chart axes).
  static String compact(num value) => _compact.format(value);

  /// e.g. 75%.
  static String percent(double ratio) => '${(ratio * 100).round()}%';
}
