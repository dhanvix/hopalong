// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:hopalong_client/hopalong_client.dart';

import '../client.dart';
import '../models/demo_role.dart';
import '../theme/milkar_theme.dart';
import '../widgets/demo_role_switcher.dart';
import 'tabs/circles_tab.dart';
import 'tabs/drive_tab.dart';
import 'tabs/profile_tab.dart';
import 'tabs/ride_tab.dart';

/// Main 4-tab shell for Milkar Phase 1.
class MilkarShell extends StatefulWidget {
  const MilkarShell({super.key});

  @override
  State<MilkarShell> createState() => _MilkarShellState();
}

class _MilkarShellState extends State<MilkarShell> {
  int _currentIndex = 0;
  DemoRole _selectedRole = DemoRole.arjun;

  Map<String, AppUser> _usersByEmail = const {};
  bool _isLoadingUsers = false;
  String? _loadError;

  static const _tabTitles = ['Ride', 'Drive', 'Circles', 'Profile'];

  @override
  void initState() {
    super.initState();
    _syncDemoUsers(autoSeed: true);
  }

  Future<void> _syncDemoUsers({bool autoSeed = false}) async {
    if (_isLoadingUsers) return;
    setState(() {
      _isLoadingUsers = true;
      _loadError = null;
    });

    try {
      var users = await client.appUser.getDemoUsers();
      if (users.isEmpty && autoSeed) {
        users = await client.appUser.seedDemoData();
      } else if (autoSeed &&
          !users.any((u) => u.email == _selectedRole.email)) {
        users = await client.appUser.seedDemoData();
      }

      if (!mounted) return;
      setState(() {
        _usersByEmail = {for (final user in users) user.email: user};
        _isLoadingUsers = false;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _isLoadingUsers = false;
        _loadError = 'Could not reach server. Tap refresh to retry.';
      });
    }
  }

  void _handleRoleChanged(DemoRole role) {
    setState(() {
      _selectedRole = role;
    });
    if (!_usersByEmail.containsKey(role.email)) {
      _syncDemoUsers(autoSeed: true);
    }
  }

  @override
  Widget build(BuildContext context) {
    final activeUser = _usersByEmail[_selectedRole.email];

    return Scaffold(
      appBar: AppBar(
        titleSpacing: 20,
        title: Row(
          children: [
            Container(
              width: 8,
              height: 8,
              decoration: const BoxDecoration(
                color: MilkarColors.primary,
                shape: BoxShape.circle,
              ),
            ),
            const SizedBox(width: 8),
            Text(
              'Milkar',
              style: Theme.of(context).textTheme.titleLarge,
            ),
          ],
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: DemoRoleSwitcherChip(
              selectedRole: _selectedRole,
              onRoleChanged: _handleRoleChanged,
            ),
          ),
        ],
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 6),
            child: Text(
              _tabTitles[_currentIndex],
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                fontSize: 26,
                letterSpacing: -0.6,
              ),
            ),
          ),
          Expanded(
            child: IndexedStack(
              index: _currentIndex,
              children: [
                RideTab(selectedRole: _selectedRole),
                const DriveTab(),
                const CirclesTab(),
                ProfileTab(
                  selectedRole: _selectedRole,
                  user: activeUser,
                  isLoading: _isLoadingUsers,
                  errorMessage: _loadError,
                  onRefresh: () => _syncDemoUsers(autoSeed: true),
                ),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: DecoratedBox(
        decoration: const BoxDecoration(
          border: Border(
            top: BorderSide(color: MilkarColors.border),
          ),
        ),
        child: NavigationBar(
          selectedIndex: _currentIndex,
          onDestinationSelected: (index) {
            setState(() => _currentIndex = index);
            if (index == 3 && activeUser == null && !_isLoadingUsers) {
              _syncDemoUsers(autoSeed: true);
            }
          },
          destinations: const [
            NavigationDestination(
              icon: Icon(Icons.directions_car_outlined),
              selectedIcon: Icon(Icons.directions_car_rounded),
              label: 'Ride',
            ),
            NavigationDestination(
              icon: Icon(Icons.alt_route_outlined),
              selectedIcon: Icon(Icons.alt_route_rounded),
              label: 'Drive',
            ),
            NavigationDestination(
              icon: Icon(Icons.groups_outlined),
              selectedIcon: Icon(Icons.groups_rounded),
              label: 'Circles',
            ),
            NavigationDestination(
              icon: Icon(Icons.person_outline_rounded),
              selectedIcon: Icon(Icons.person_rounded),
              label: 'Profile',
            ),
          ],
        ),
      ),
    );
  }
}
