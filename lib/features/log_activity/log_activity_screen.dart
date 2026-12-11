import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/constants/app_strings.dart';
import '../../core/theme/activity_visuals.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/utils/validators.dart';
import '../../core/widgets/number_field.dart';
import '../../core/widgets/primary_button.dart';
import '../../core/widgets/responsive_center.dart';
import '../../data/models/activity.dart';
import '../../data/models/activity_type.dart';
import '../../providers/activity_providers.dart';
import 'widgets/activity_type_selector.dart';
import 'widgets/date_picker_field.dart';
import 'widgets/note_field.dart';

/// Form to add a new activity or edit an existing one.
class LogActivityScreen extends ConsumerStatefulWidget {
  /// Creates the screen. Pass [activity] to edit it.
  const LogActivityScreen({super.key, this.activity});

  /// The activity being edited, or `null` when adding.
  final Activity? activity;

  /// Pushes the screen.
  static Future<void> open(BuildContext context, {Activity? activity}) =>
      Navigator.of(context).push(
        MaterialPageRoute<void>(
          builder: (_) => LogActivityScreen(activity: activity),
        ),
      );

  @override
  ConsumerState<LogActivityScreen> createState() => _LogActivityScreenState();
}

class _LogActivityScreenState extends ConsumerState<LogActivityScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _duration;
  late final TextEditingController _calories;
  late final TextEditingController _steps;
  late final TextEditingController _note;
  late ActivityType _type;
  late DateTime _date;
  bool _saving = false;

  bool get _isEditing => widget.activity != null;

  @override
  void initState() {
    super.initState();
    final a = widget.activity;
    _type = a?.type ?? ActivityType.running;
    _date = a?.date ?? DateTime.now();
    _duration = TextEditingController(text: a?.durationMin.toString());
    _calories = TextEditingController(text: a?.calories.toString());
    _steps = TextEditingController(
      text: (a?.steps ?? 0) > 0 ? a!.steps.toString() : null,
    );
    _note = TextEditingController(text: a?.note);
  }

  @override
  void dispose() {
    _duration.dispose();
    _calories.dispose();
    _steps.dispose();
    _note.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    setState(() => _saving = true);

    final activity = Activity(
      id: widget.activity?.id,
      type: _type,
      durationMin: int.parse(_duration.text.trim()),
      calories: int.parse(_calories.text.trim()),
      steps: int.tryParse(_steps.text.trim()) ?? 0,
      date: _date,
      note: _note.text.trim().isEmpty ? null : _note.text.trim(),
      createdAt: widget.activity?.createdAt ?? DateTime.now(),
    );

    final controller = ref.read(activityControllerProvider.notifier);
    final messenger = ScaffoldMessenger.of(context);
    final navigator = Navigator.of(context);
    try {
      if (_isEditing) {
        await controller.edit(activity);
      } else {
        await controller.add(activity);
      }
      messenger.showSnackBar(
        SnackBar(
          content: Text(
            _isEditing ? AppStrings.activityUpdated : AppStrings.activitySaved,
          ),
        ),
      );
      navigator.pop();
    } on Exception catch (error) {
      if (!mounted) return;
      setState(() => _saving = false);
      messenger.showSnackBar(SnackBar(content: Text('$error')));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          _isEditing ? AppStrings.editActivity : AppStrings.addActivity,
        ),
      ),
      body: SafeArea(
        child: Form(
          key: _formKey,
          autovalidateMode: AutovalidateMode.onUserInteraction,
          child: ListView(
            padding: const EdgeInsets.all(AppSpacing.md),
            children: [
              ResponsiveCenter(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(
                      AppStrings.activityType,
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    AppSpacing.gapSm,
                    ActivityTypeSelector(
                      selected: _type,
                      onChanged: (type) => setState(() => _type = type),
                    ),
                    AppSpacing.gapLg,
                    NumberField(
                      controller: _duration,
                      label: AppStrings.duration,
                      icon: Metric.minutes.icon,
                      iconColor: Metric.minutes.color,
                      validator: (v) => Validators.positiveInt(
                        v,
                        max: Validators.maxDuration,
                      ),
                    ),
                    AppSpacing.gapMd,
                    NumberField(
                      controller: _calories,
                      label: AppStrings.caloriesBurned,
                      icon: Metric.calories.icon,
                      iconColor: Metric.calories.color,
                      validator: (v) => Validators.positiveInt(
                        v,
                        max: Validators.maxCalories,
                      ),
                    ),
                    AppSpacing.gapMd,
                    NumberField(
                      controller: _steps,
                      label: AppStrings.stepsOptional,
                      icon: Metric.steps.icon,
                      iconColor: Metric.steps.color,
                      validator: (v) =>
                          Validators.optionalInt(v, max: Validators.maxSteps),
                    ),
                    AppSpacing.gapMd,
                    DatePickerField(
                      date: _date,
                      onChanged: (date) => setState(() => _date = date),
                    ),
                    AppSpacing.gapMd,
                    NoteField(controller: _note),
                    AppSpacing.gapLg,
                    PrimaryButton(
                      label: _isEditing ? AppStrings.update : AppStrings.save,
                      icon: Icons.check_rounded,
                      isLoading: _saving,
                      onPressed: _save,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
