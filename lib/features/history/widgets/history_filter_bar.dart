import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/constants/app_strings.dart';
import '../../../core/theme/activity_visuals.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../data/models/activity_type.dart';

/// Horizontally scrolling filter chips: "All" plus one per activity type.
class HistoryFilterBar extends StatelessWidget {
  /// Creates the bar. `null` means "All".
  const HistoryFilterBar({
    super.key,
    required this.selected,
    required this.onSelected,
  });

  final ActivityType? selected;
  final ValueChanged<ActivityType?> onSelected;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: AppSizes.buttonHeight,
      child: ListView(
        scrollDirection: Axis.horizontal,
        padding: AppSpacing.page,
        children: [
          _chip(
            label: AppStrings.all,
            isSelected: selected == null,
            onTap: () => onSelected(null),
          ),
          for (final type in ActivityType.values)
            _chip(
              label: type.label,
              avatar: FaIcon(
                type.icon,
                size: AppSizes.iconSm,
                color: type.color,
              ),
              isSelected: selected == type,
              onTap: () => onSelected(type),
            ),
        ],
      ),
    );
  }

  Widget _chip({
    required String label,
    required bool isSelected,
    required VoidCallback onTap,
    Widget? avatar,
  }) {
    return Padding(
      padding: const EdgeInsets.only(right: AppSpacing.sm),
      child: Center(
        child: FilterChip(
          label: Text(label),
          avatar: avatar,
          selected: isSelected,
          showCheckmark: avatar == null,
          onSelected: (_) => onTap(),
        ),
      ),
    );
  }
}
