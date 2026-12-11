import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/constants/app_strings.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/widgets/app_card.dart';
import '../../core/widgets/confirm_dialog.dart';
import '../../core/widgets/responsive_center.dart';
import '../../core/widgets/section_header.dart';
import '../../providers/activity_providers.dart';
import '../../providers/profile_providers.dart';
import 'edit_profile_screen.dart';
import 'widgets/profile_summary_card.dart';
import 'widgets/settings_tile.dart';
import 'widgets/theme_selector.dart';

/// Profile, theme and data management.
class SettingsScreen extends ConsumerWidget {
  /// Creates the screen.
  const SettingsScreen({super.key});

  Future<void> _clearData(BuildContext context, WidgetRef ref) async {
    final messenger = ScaffoldMessenger.of(context);
    final confirmed = await showConfirmDialog(
      context,
      title: AppStrings.clearDataTitle,
      message: AppStrings.clearDataBody,
      confirmLabel: AppStrings.clear,
    );
    if (!confirmed) return;
    await ref.read(activityControllerProvider.notifier).clearAll();
    messenger.showSnackBar(
      const SnackBar(content: Text(AppStrings.dataCleared)),
    );
  }

  Future<void> _loadSample(BuildContext context, WidgetRef ref) async {
    final messenger = ScaffoldMessenger.of(context);
    await ref.read(activityControllerProvider.notifier).loadSampleData();
    messenger.showSnackBar(
      const SnackBar(content: Text(AppStrings.sampleLoaded)),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final profile = ref.watch(profileProvider).value;
    final themeMode = ref.watch(themeModeProvider);
    final scheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(title: const Text(AppStrings.settings)),
      body: ListView(
        padding: AppSpacing.page.copyWith(bottom: AppSpacing.fabClearance),
        children: [
          ResponsiveCenter(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const SectionHeader(title: AppStrings.profile),
                if (profile != null)
                  ProfileSummaryCard(
                    profile: profile,
                    onEdit: () => EditProfileScreen.open(context),
                  ),
                AppSpacing.gapLg,
                const SectionHeader(title: AppStrings.appearance),
                ThemeSelector(
                  selected: themeMode,
                  onChanged: ref.read(profileProvider.notifier).setThemeMode,
                ),
                AppSpacing.gapLg,
                const SectionHeader(title: AppStrings.data),
                AppCard(
                  padding: EdgeInsets.zero,
                  child: Column(
                    children: [
                      if (kDebugMode) ...[
                        SettingsTile(
                          icon: Icons.auto_awesome_rounded,
                          color: scheme.primary,
                          title: AppStrings.loadSample,
                          subtitle: AppStrings.loadSampleSubtitle,
                          onTap: () => _loadSample(context, ref),
                        ),
                        const Divider(),
                      ],
                      SettingsTile(
                        icon: Icons.delete_forever_rounded,
                        color: scheme.error,
                        title: AppStrings.clearData,
                        onTap: () => _clearData(context, ref),
                      ),
                    ],
                  ),
                ),
                AppSpacing.gapLg,
                const SectionHeader(title: AppStrings.about),
                AppCard(
                  padding: EdgeInsets.zero,
                  child: SettingsTile(
                    icon: Icons.info_outline_rounded,
                    color: scheme.onSurfaceVariant,
                    title: AppStrings.appName,
                    subtitle: AppStrings.aboutBody,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
