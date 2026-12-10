import 'package:flutter/material.dart';

import '../../features/home/home_screen.dart';
import '../../features/profile/profile_screen.dart';
import '../../features/progress/progress_screen.dart';
import '../../features/roadmap/roadmap_screen.dart';
import '../../features/schedule/schedule_screen.dart';

class MainNavigationShell extends StatefulWidget {
  const MainNavigationShell({super.key});

  @override
  State<MainNavigationShell> createState() => _MainNavigationShellState();
}

class _MainNavigationShellState extends State<MainNavigationShell> {
  int _selectedIndex = 0;
  int _homeRefresh = 0;
  int _roadmapRefresh = 0;
  int _scheduleRefresh = 0;
  int _progressRefresh = 0;
  int _profileRefresh = 0;

  @override
  Widget build(BuildContext context) {
    final screens = <Widget>[
      HomeScreen(key: ValueKey('home-$_homeRefresh')),
      RoadmapScreen(refreshToken: _roadmapRefresh),
      ScheduleScreen(key: ValueKey('schedule-$_scheduleRefresh')),
      ProgressScreen(key: ValueKey('progress-$_progressRefresh')),
      ProfileScreen(key: ValueKey('profile-$_profileRefresh')),
    ];

    return Scaffold(
      body: IndexedStack(index: _selectedIndex, children: screens),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (index) {
          setState(() {
            _selectedIndex = index;
            if (index == 0) _homeRefresh++;
            if (index == 1) _roadmapRefresh++;
            if (index == 2) _scheduleRefresh++;
            if (index == 3) _progressRefresh++;
            if (index == 4) _profileRefresh++;
          });
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home_rounded),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.route_outlined),
            selectedIcon: Icon(Icons.route_rounded),
            label: 'Roadmap',
          ),
          NavigationDestination(
            icon: Icon(Icons.calendar_month_outlined),
            selectedIcon: Icon(Icons.calendar_month_rounded),
            label: 'Schedule',
          ),
          NavigationDestination(
            icon: Icon(Icons.insights_outlined),
            selectedIcon: Icon(Icons.insights_rounded),
            label: 'Progress',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline_rounded),
            selectedIcon: Icon(Icons.person_rounded),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}