import 'package:material_ui/material_ui.dart';

import '../../../core/constants/app_strings.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/widgets/activity_tile.dart';
import '../../../core/widgets/confirm_dialog.dart';
import '../../../data/models/activity.dart';

/// [ActivityTile] that can be swiped left to delete (after confirmation).
class DismissibleActivityTile extends StatelessWidget {
  /// Creates the tile.
  const DismissibleActivityTile({
    super.key,
    required this.activity,
    required this.onDelete,
    required this.onTap,
  });

  final Activity activity;
  final VoidCallback onDelete;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Dismissible(
      key: ValueKey('activity-${activity.id}'),
      direction: DismissDirection.endToStart,
      confirmDismiss: (_) => showConfirmDialog(
        context,
        title: AppStrings.deleteTitle,
        message: AppStrings.deleteBody,
        confirmLabel: AppStrings.delete,
      ),
      onDismissed: (_) => onDelete(),
      background: Container(
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: AppSpacing.lg),
        decoration: BoxDecoration(
          color: scheme.error,
          borderRadius: AppRadius.card,
        ),
        child: Icon(Icons.delete_outline_rounded, color: scheme.onError),
      ),
      child: ActivityTile(activity: activity, onTap: onTap, showDate: false),
    );
  }
}
