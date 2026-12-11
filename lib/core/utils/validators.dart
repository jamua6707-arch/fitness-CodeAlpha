import '../constants/app_strings.dart';

/// Form validators. Each returns `null` when the value is valid, otherwise a
/// user-friendly error message.
abstract final class Validators {
  static const int maxDuration = 1440; // minutes in a day
  static const int maxCalories = 10000;
  static const int maxSteps = 100000;
  static const int maxNoteLength = 200;
  static const int minNameLength = 2;
  static const int maxNameLength = 30;

  /// A name between [minNameLength] and [maxNameLength] characters.
  static String? name(String? value) {
    final text = value?.trim() ?? '';
    if (text.isEmpty) return AppStrings.errRequired;
    if (text.length < minNameLength) return AppStrings.errNameShort;
    if (text.length > maxNameLength) return AppStrings.errNameLong;
    return null;
  }

  /// A required whole number in `1..max`.
  static String? positiveInt(String? value, {required int max}) {
    final text = value?.trim() ?? '';
    if (text.isEmpty) return AppStrings.errRequired;
    final number = int.tryParse(text);
    if (number == null) return AppStrings.errNumber;
    if (number <= 0) return AppStrings.errPositive;
    if (number > max) return AppStrings.errMax(max);
    return null;
  }

  /// An optional whole number in `0..max`; empty is allowed.
  static String? optionalInt(String? value, {required int max}) {
    final text = value?.trim() ?? '';
    if (text.isEmpty) return null;
    final number = int.tryParse(text);
    if (number == null) return AppStrings.errNumber;
    if (number < 0) return AppStrings.errNotNegative;
    if (number > max) return AppStrings.errMax(max);
    return null;
  }

  /// An optional note of at most [maxNoteLength] characters.
  static String? note(String? value) {
    if ((value?.trim().length ?? 0) > maxNoteLength) {
      return AppStrings.errNoteLong;
    }
    return null;
  }
}
