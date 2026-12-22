import 'package:flutter/material.dart';

import '../../core/theme/app_theme.dart';
import '../../features/home/home_screen.dart';
import '../../features/profile/profile_screen.dart';
import '../../features/progress/progress_screen.dart';
import '../../features/roadmap/roadmap_screen.dart';
import '../../features/schedule/schedule_screen.dart';
import '../../features/settings/settings_screen.dart';
import '../../core/services/user_prefs.dart';

class MainNavigationShell extends StatefulWidget {
  const MainNavigationShell({super.key, this.onThemeChanged});

  final ValueChanged<AppThemeMode>? onThemeChanged;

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
  bool _drawerOpen = false;
  late Future<(String, String)> _drawerInfo;
  final _scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _drawerInfo = _loadDrawerInfo();
  }

  Future<(String, String)> _loadDrawerInfo() async =>
      (await UserPrefs.getName(), await UserPrefs.getCareer());

  void _selectPage(int index) {
    if (_drawerOpen) _scaffoldKey.currentState?.closeDrawer();
    setState(() {
      _selectedIndex = index;
      if (index == 0) _homeRefresh++;
      if (index == 1) _roadmapRefresh++;
      if (index == 2) _scheduleRefresh++;
      if (index == 3) _progressRefresh++;
      if (index == 4) _profileRefresh++;
    });
  }

  void _onCareerChanged() {
    setState(() {
      _homeRefresh++;
      _roadmapRefresh++;
      _scheduleRefresh++;
      _progressRefresh++;
      _drawerInfo = _loadDrawerInfo();
    });
  }

  @override
  Widget build(BuildContext context) {
    final screens = <Widget>[
      HomeScreen(
        key: ValueKey('home-$_homeRefresh'),
        onMenuPressed: _openDrawer,
      ),
      RoadmapScreen(refreshToken: _roadmapRefresh, onMenuPressed: _openDrawer),
      ScheduleScreen(
        key: ValueKey('schedule-$_scheduleRefresh'),
        onMenuPressed: _openDrawer,
      ),
      ProgressScreen(
        key: ValueKey('progress-$_progressRefresh'),
        onMenuPressed: _openDrawer,
      ),
      ProfileScreen(
        key: ValueKey('profile-$_profileRefresh'),
        onMenuPressed: _openDrawer,
        onCareerChanged: _onCareerChanged,
      ),
      SettingsScreen(
        key: ValueKey('settings-$_selectedIndex'),
        onMenuPressed: _openDrawer,
        onThemeChanged: widget.onThemeChanged,
      ),
    ];

    return PopScope(
      canPop: _selectedIndex == 0 && !_drawerOpen,
      onPopInvokedWithResult: (didPop, _) {
        if (didPop) return;
        if (_drawerOpen) {
          _scaffoldKey.currentState?.closeDrawer();
        } else if (_selectedIndex != 0) {
          _selectPage(0);
        }
      },
      child: Scaffold(
        key: _scaffoldKey,
        onDrawerChanged: (isOpen) => setState(() => _drawerOpen = isOpen),
        drawer: _buildDrawer(),
        body: IndexedStack(index: _selectedIndex, children: screens),
      ),
    );
  }

  void _openDrawer() {
    setState(() {
      _drawerInfo = _loadDrawerInfo();
    });
    _scaffoldKey.currentState?.openDrawer();
  }

  Widget _buildDrawer() {
    const destinations = [
      (label: 'Home', icon: Icons.home_outlined),
      (label: 'Roadmap', icon: Icons.route_outlined),
      (label: 'Schedule', icon: Icons.calendar_month_outlined),
      (label: 'Progress', icon: Icons.insights_outlined),
      (label: 'Profile', icon: Icons.person_outline),
      (label: 'Settings', icon: Icons.settings_outlined),
    ];

    return Drawer(
      child: SafeArea(
        child: Column(
          children: [
            SizedBox(
              width: double.infinity,
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: FutureBuilder<(String, String)>(
                  future: _drawerInfo,
                  builder: (context, snapshot) {
                    if (snapshot.hasError) {
                      return Text(
                        'Unable to load your profile: ${snapshot.error}',
                      );
                    }
                    final info = snapshot.data;
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CircleAvatar(
                          child: Text(
                            info?.$1.isNotEmpty == true
                                ? info!.$1[0].toUpperCase()
                                : '…',
                          ),
                        ),
                        const SizedBox(height: 12),
                        Text(
                          info?.$1 ?? 'Loading profile…',
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        if (info != null)
                          Text(
                            info.$2,
                            style: Theme.of(context).textTheme.bodySmall,
                          ),
                      ],
                    );
                  },
                ),
              ),
            ),
            const Divider(height: 1),
            for (var index = 0; index < destinations.length; index++)
              ListTile(
                leading: Icon(destinations[index].icon),
                title: Text(destinations[index].label),
                selected: _selectedIndex == index,
                onTap: () => _selectPage(index),
              ),
          ],
        ),
      ),
    );
  }
}
