import 'package:flutter_animate/flutter_animate.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:material_ui/material_ui.dart';

import '../theme/app_spacing.dart';
import 'app_illustration.dart';

/// Friendly placeholder: illustration, title, message and optional action.
class EmptyState extends StatelessWidget {
  /// Creates an empty state.
  const EmptyState({
    super.key,
    required this.asset,
    required this.fallbackIcon,
    required this.title,
    required this.message,
    this.actionLabel,
    this.onAction,
    this.illustrationSize = AppSizes.illustration,
  });

  final String asset;
  final FaIconData fallbackIcon;
  final String title;
  final String message;
  final String? actionLabel;
  final VoidCallback? onAction;
  final double illustrationSize;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            AppIllustration(
              asset: asset,
              fallbackIcon: fallbackIcon,
              size: illustrationSize,
            ),
            AppSpacing.gapLg,
            Text(title, style: text.titleLarge, textAlign: TextAlign.center),
            AppSpacing.gapSm,
            Text(
              message,
              style: text.bodyMedium?.copyWith(
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
              textAlign: TextAlign.center,
            ),
            if (actionLabel != null) ...[
              AppSpacing.gapLg,
              FilledButton.icon(
                onPressed: onAction,
                icon: const Icon(Icons.add_rounded),
                label: Text(actionLabel!),
                style: FilledButton.styleFrom(
                  minimumSize: const Size(0, AppSizes.buttonHeight),
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.lg,
                  ),
                ),
              ),
            ],
          ],
        ),
      ).animate().fadeIn(duration: AppDurations.medium),
    );
  }
}
