import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'home/home_screen.dart';
import 'directors/director_list_screen.dart';
import 'settlement/settlement_screen.dart';
import 'settings/settings_screen.dart';
import '../providers/schedule_provider.dart';
import '../providers/director_provider.dart';
import '../providers/navigation_provider.dart';

class MainScreen extends ConsumerStatefulWidget {
  const MainScreen({super.key});

  @override
  ConsumerState<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends ConsumerState<MainScreen> {
  final List<Widget> _screens = [
    const HomeScreen(),
    const DirectorListScreen(),
    const SettlementScreen(),
    const SettingsScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    final selectedIndex = ref.watch(selectedTabProvider);

    return Scaffold(
      body: IndexedStack(
        index: selectedIndex,
        children: _screens,
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: selectedIndex,
        onDestinationSelected: (index) {
          if (selectedIndex == index) {
            // Re-selected current tab: Trigger refresh
            switch (index) {
              case 0:
                ref.invalidate(scheduleListProvider);
                break;
              case 1:
                ref.invalidate(directorListProvider);
                break;
              case 2:
                ref.invalidate(scheduleListProvider);
                ref.invalidate(directorListProvider);
                break;
              case 3:
                // Settings might not need refresh
                break;
            }
          } else {
            ref.read(selectedTabProvider.notifier).state = index;
          }
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.calendar_month_outlined),
            selectedIcon: Icon(Icons.calendar_month),
            label: '일정',
          ),
          NavigationDestination(
            icon: Icon(Icons.people_outline),
            selectedIcon: Icon(Icons.people),
            label: '디렉터',
          ),
          NavigationDestination(
            icon: Icon(Icons.analytics_outlined),
            selectedIcon: Icon(Icons.analytics),
            label: '결산',
          ),
          NavigationDestination(
            icon: Icon(Icons.settings_outlined),
            selectedIcon: Icon(Icons.settings),
            label: '설정',
          ),
        ],
      ),
    );
  }
}
