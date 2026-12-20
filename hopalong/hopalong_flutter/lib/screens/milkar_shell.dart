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

/// Main 4-tab shell for Milkar with Demo Role switcher and live Serverpod
/// trust profiles.
class MilkarShell extends StatefulWidget {
  const MilkarShell({super.key});

  @override
  State<MilkarShell> createState() => _MilkarShellState();
}

class _MilkarShellState extends State<MilkarShell> {
  int _currentIndex = 0;
  DemoRole _selectedRole = DemoRole.arjun;

  Map<String, AppUser> _usersByEmail = const {};
  Map<int, UserTrustProfile> _profilesByUserId = const {};
  Map<int, UserHabitProfile> _habitsByUserId = const {};
  bool _isLoadingUsers = false;
  bool _isUpdatingSafety = false;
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
      if (autoSeed &&
          (users.isEmpty ||
              !users.any((u) => u.email == _selectedRole.email))) {
        users = await client.appUser.seedDemoData();
      } else if (autoSeed) {
        // Ensure existing Phase 1 demo users also have VerificationRecord rows.
        users = await client.appUser.seedDemoData();
      }

      final activeUser = users
          .where((u) => u.email == _selectedRole.email)
          .firstOrNull;
      UserTrustProfile? activeProfile;
      UserHabitProfile? activeHabit;
      if (activeUser?.id != null) {
        activeProfile = await client.appUser.getUserTrustProfile(
          activeUser!.id!,
        );
        try {
          final circles = await client.community.getCirclesOverview(
            activeUser.id!,
          );
          activeHabit = circles.habitProfile;
        } catch (_) {
          // Optional stats strip.
        }
      }

      if (!mounted) return;
      setState(() {
        _usersByEmail = {for (final user in users) user.email: user};
        if (activeProfile != null && activeProfile.user.id != null) {
          _profilesByUserId = {
            ..._profilesByUserId,
            activeProfile.user.id!: activeProfile,
          };
        }
        if (activeHabit != null && activeUser?.id != null) {
          _habitsByUserId = {
            ..._habitsByUserId,
            activeUser!.id!: activeHabit,
          };
        }
        _isLoadingUsers = false;
      });
    } catch (e) {
      if (!mounted) return;
      final detail = '$e'.replaceAll('\n', ' ').trim();
      final shortDetail = detail.length > 120
          ? '${detail.substring(0, 120)}...'
          : detail;
      setState(() {
        _isLoadingUsers = false;
        _loadError = 'Could not load demo user ($shortDetail).';
      });
    }
  }

  Future<void> _loadActiveTrustProfile() async {
    final user = _usersByEmail[_selectedRole.email];
    final userId = user?.id;
    if (userId == null) {
      await _syncDemoUsers(autoSeed: true);
      return;
    }

    setState(() {
      _isLoadingUsers = true;
      _loadError = null;
    });
    try {
      final profile = await client.appUser.getUserTrustProfile(userId);
      UserHabitProfile? habit;
      try {
        final circles = await client.community.getCirclesOverview(userId);
        habit = circles.habitProfile;
      } catch (_) {
        // Optional stats strip.
      }
      if (!mounted) return;
      setState(() {
        _usersByEmail = {..._usersByEmail, profile.user.email: profile.user};
        _profilesByUserId = {..._profilesByUserId, userId: profile};
        if (habit != null) {
          _habitsByUserId = {..._habitsByUserId, userId: habit};
        }
        _isLoadingUsers = false;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _isLoadingUsers = false;
        _loadError = 'Could not refresh profile. Tap to retry.';
      });
    }
  }

  void _handleRoleChanged(DemoRole role) {
    setState(() {
      _selectedRole = role;
      _loadError = null;
    });
    _loadActiveTrustProfile();
  }

  void _handleProfileUpdated(UserTrustProfile updated) {
    final userId = updated.user.id;
    setState(() {
      _usersByEmail = {..._usersByEmail, updated.user.email: updated.user};
      if (userId != null) {
        _profilesByUserId = {..._profilesByUserId, userId: updated};
      }
      _loadError = null;
    });
  }

  Future<void> _handleToggleWomenOnly(bool value) async {
    final activeUser = _usersByEmail[_selectedRole.email];
    final userId = activeUser?.id;
    if (activeUser == null || userId == null || _isUpdatingSafety) return;

    setState(() => _isUpdatingSafety = true);
    try {
      final updated = await client.appUser.updateSafetySettings(
        userId,
        value,
        activeUser.emergencyContactName,
        activeUser.emergencyContactPhone,
      );
      if (!mounted) return;
      _handleProfileUpdated(updated);
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _loadError = 'Could not update Women-Only setting.';
      });
    } finally {
      if (mounted) {
        setState(() => _isUpdatingSafety = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final activeUser = _usersByEmail[_selectedRole.email];
    final activeProfile = activeUser?.id != null
        ? _profilesByUserId[activeUser!.id!]
        : null;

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
              'HopAlong',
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
                RideTab(
                  selectedRole: _selectedRole,
                  activeUser: activeUser,
                  serverError: _loadError,
                  onRetryLoadUser: () => _syncDemoUsers(autoSeed: true),
                ),
                DriveTab(activeUser: activeUser),
                CirclesTab(activeUser: activeUser),
                ProfileTab(
                  selectedRole: _selectedRole,
                  profile: activeProfile,
                  habitProfile: activeUser?.id != null
                      ? _habitsByUserId[activeUser!.id!]
                      : null,
                  isLoading: _isLoadingUsers,
                  isUpdatingSafety: _isUpdatingSafety,
                  errorMessage: _loadError,
                  onRefresh: _loadActiveTrustProfile,
                  onProfileUpdated: _handleProfileUpdated,
                  onToggleWomenOnly: _handleToggleWomenOnly,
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
            if (index == 3 && activeProfile == null && !_isLoadingUsers) {
              _loadActiveTrustProfile();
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
