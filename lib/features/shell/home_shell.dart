import 'package:material_ui/material_ui.dart';

import '../../core/constants/app_strings.dart';
import '../dashboard/dashboard_screen.dart';
import '../history/history_screen.dart';
import '../log_activity/log_activity_screen.dart';
import '../progress/progress_screen.dart';
import '../settings/settings_screen.dart';

/// Main scaffold: bottom navigation with a central "+" button.
class HomeShell extends StatefulWidget {
  /// Creates the shell.
  const HomeShell({super.key});

  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  /// Index of the empty slot under the floating "+" button.
  static const int _fabSlot = 2;

  int _tab = 0;

  void _selectTab(int tab) => setState(() => _tab = tab);

  /// Maps a screen index to a destination index (skipping the FAB slot).
  int get _destinationIndex => _tab >= _fabSlot ? _tab + 1 : _tab;

  void _onDestinationSelected(int index) {
    if (index == _fabSlot) return;
    _selectTab(index > _fabSlot ? index - 1 : index);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _tab,
        children: [
          DashboardScreen(onSeeAll: () => _selectTab(1)),
          const HistoryScreen(),
          const ProgressScreen(),
          const SettingsScreen(),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        tooltip: AppStrings.logActivity,
        onPressed: () => LogActivityScreen.open(context),
        child: const Icon(Icons.add_rounded),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      bottomNavigationBar: NavigationBar(
        selectedIndex: _destinationIndex,
        onDestinationSelected: _onDestinationSelected,
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home_rounded),
            label: AppStrings.navHome,
          ),
          NavigationDestination(
            icon: Icon(Icons.history_outlined),
            selectedIcon: Icon(Icons.history_rounded),
            label: AppStrings.navHistory,
          ),
          // Empty slot reserved for the docked "+" button.
          NavigationDestination(
            enabled: false,
            icon: SizedBox.shrink(),
            label: '',
          ),
          NavigationDestination(
            icon: Icon(Icons.insights_outlined),
            selectedIcon: Icon(Icons.insights_rounded),
            label: AppStrings.navProgress,
          ),
          NavigationDestination(
            icon: Icon(Icons.settings_outlined),
            selectedIcon: Icon(Icons.settings_rounded),
            label: AppStrings.navSettings,
          ),
        ],
      ),
    );
  }
}
