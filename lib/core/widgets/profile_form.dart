import 'package:material_ui/material_ui.dart';

import '../../data/models/daily_goal.dart';
import '../constants/app_strings.dart';
import '../theme/activity_visuals.dart';
import '../theme/app_spacing.dart';
import '../utils/validators.dart';
import 'number_field.dart';
import 'primary_button.dart';

/// Called with the validated name and goals.
typedef ProfileSubmit = Future<void> Function(String name, DailyGoal goal);

/// Name + daily-goal form shared by onboarding and settings.
class ProfileForm extends StatefulWidget {
  /// Creates the form, pre-filled with [initialName] and [initialGoal].
  const ProfileForm({
    super.key,
    required this.submitLabel,
    required this.onSubmit,
    this.initialName = '',
    this.initialGoal = DailyGoal.defaults,
  });

  final String submitLabel;
  final ProfileSubmit onSubmit;
  final String initialName;
  final DailyGoal initialGoal;

  @override
  State<ProfileForm> createState() => _ProfileFormState();
}

class _ProfileFormState extends State<ProfileForm> {
  final _formKey = GlobalKey<FormState>();
  late final _name = TextEditingController(text: widget.initialName);
  late final _steps = TextEditingController(
    text: '${widget.initialGoal.steps}',
  );
  late final _calories = TextEditingController(
    text: '${widget.initialGoal.calories}',
  );
  late final _minutes = TextEditingController(
    text: '${widget.initialGoal.minutes}',
  );
  bool _saving = false;

  @override
  void dispose() {
    for (final c in [_name, _steps, _calories, _minutes]) {
      c.dispose();
    }
    super.dispose();
  }

  Future<void> _submit() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    setState(() => _saving = true);
    try {
      await widget.onSubmit(
        _name.text.trim(),
        DailyGoal(
          steps: int.parse(_steps.text),
          calories: int.parse(_calories.text),
          minutes: int.parse(_minutes.text),
        ),
      );
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      autovalidateMode: AutovalidateMode.onUserInteraction,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          TextFormField(
            controller: _name,
            textCapitalization: TextCapitalization.words,
            textInputAction: TextInputAction.next,
            validator: Validators.name,
            decoration: const InputDecoration(
              labelText: AppStrings.yourName,
              prefixIcon: Icon(Icons.person_outline_rounded),
            ),
          ),
          AppSpacing.gapLg,
          Text(
            AppStrings.dailyGoals,
            style: Theme.of(context).textTheme.titleMedium,
          ),
          AppSpacing.gapSm,
          NumberField(
            controller: _steps,
            label: AppStrings.stepGoal,
            icon: Metric.steps.icon,
            iconColor: Metric.steps.color,
            validator: (v) =>
                Validators.positiveInt(v, max: Validators.maxSteps),
          ),
          AppSpacing.gapMd,
          NumberField(
            controller: _calories,
            label: AppStrings.calorieGoal,
            icon: Metric.calories.icon,
            iconColor: Metric.calories.color,
            validator: (v) =>
                Validators.positiveInt(v, max: Validators.maxCalories),
          ),
          AppSpacing.gapMd,
          NumberField(
            controller: _minutes,
            label: AppStrings.minutesGoal,
            icon: Metric.minutes.icon,
            iconColor: Metric.minutes.color,
            textInputAction: TextInputAction.done,
            validator: (v) =>
                Validators.positiveInt(v, max: Validators.maxDuration),
          ),
          AppSpacing.gapLg,
          PrimaryButton(
            label: widget.submitLabel,
            isLoading: _saving,
            onPressed: _submit,
          ),
        ],
      ),
    );
  }
}
