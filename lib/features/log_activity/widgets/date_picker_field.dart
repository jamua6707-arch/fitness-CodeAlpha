import 'package:material_ui/material_ui.dart';

import '../../../core/constants/app_strings.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/date_utils.dart';

/// Read-only field that opens a date picker (past dates up to today only).
class DatePickerField extends StatelessWidget {
  /// Creates the field.
  const DatePickerField({
    super.key,
    required this.date,
    required this.onChanged,
  });

  final DateTime date;
  final ValueChanged<DateTime> onChanged;

  /// How far back activities can be logged.
  static const int _maxDaysBack = 365;

  Future<void> _pick(BuildContext context) async {
    final today = AppDateUtils.today();
    final picked = await showDatePicker(
      context: context,
      initialDate: date.isAfter(today) ? today : date,
      firstDate: today.subtract(const Duration(days: _maxDaysBack)),
      lastDate: today,
    );
    if (picked != null) onChanged(picked);
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: AppRadius.input,
      onTap: () => _pick(context),
      child: InputDecorator(
        decoration: const InputDecoration(
          labelText: AppStrings.date,
          prefixIcon: Icon(Icons.calendar_today_outlined),
          suffixIcon: Icon(Icons.arrow_drop_down_rounded),
        ),
        child: Text(
          AppDateUtils.relativeLabel(date),
          style: Theme.of(context).textTheme.bodyLarge,
        ),
      ),
    );
  }
}
