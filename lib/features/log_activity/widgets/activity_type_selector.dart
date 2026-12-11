import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/theme/activity_visuals.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../data/models/activity_type.dart';

/// Wrap of choice chips, one per [ActivityType], each with its icon/colour.
class ActivityTypeSelector extends StatelessWidget {
  /// Creates the selector.
  const ActivityTypeSelector({
    super.key,
    required this.selected,
    required this.onChanged,
  });

  final ActivityType selected;
  final ValueChanged<ActivityType> onChanged;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Wrap(
      spacing: AppSpacing.sm,
      runSpacing: AppSpacing.sm,
      children: [
        for (final type in ActivityType.values)
          ChoiceChip(
            selected: type == selected,
            onSelected: (_) => onChanged(type),
            showCheckmark: false,
            avatar: FaIcon(type.icon, size: AppSizes.iconSm, color: type.color),
            label: Text(type.label),
            selectedColor: AppColors.tint(type.color, 0.2),
            side: BorderSide(
              color: type == selected ? type.color : scheme.outline,
              width: type == selected ? 1.5 : 1,
            ),
          ),
      ],
    );
  }
}
