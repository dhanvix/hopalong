// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:hopalong_client/hopalong_client.dart';

import '../../client.dart';
import '../../theme/milkar_theme.dart';
import '../../widgets/milkar_card.dart';

/// Phase 6 upgraded Circles tab with 3 compact sections:
/// My Circle · Leaderboard · Streaks.
class CirclesTab extends StatefulWidget {
  const CirclesTab({
    super.key,
    required this.activeUser,
  });

  final AppUser? activeUser;

  @override
  State<CirclesTab> createState() => _CirclesTabState();
}

class _CirclesTabState extends State<CirclesTab> {
  int _sectionIndex = 0;
  CirclesOverviewView? _overview;
  bool _isLoading = false;
  bool _isBusy = false;
  String? _message;
  String? _errorText;

  final _codeController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  void didUpdateWidget(covariant CirclesTab oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.activeUser?.id != widget.activeUser?.id) {
      _load();
    }
  }

  @override
  void dispose() {
    _codeController.dispose();
    super.dispose();
  }

  Future<void> _load() async {
    final userId = widget.activeUser?.id;
    if (userId == null) return;
    setState(() {
      _isLoading = true;
      _errorText = null;
    });
    try {
      final view = await client.community.getCirclesOverview(userId);
      if (!mounted) return;
      setState(() {
        _overview = view;
        _isLoading = false;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _isLoading = false;
        _errorText = 'Could not load circles yet.';
      });
    }
  }

  Future<void> _redeemCode() async {
    final userId = widget.activeUser?.id;
    if (userId == null || _isBusy) return;
    final code = _codeController.text.trim();
    if (code.isEmpty) {
      setState(() => _errorText = 'Enter a referral code.');
      return;
    }

    setState(() {
      _isBusy = true;
      _errorText = null;
      _message = null;
    });
    try {
      final updated = await client.community.redeemReferralCode(userId, code);
      if (!mounted) return;
      _codeController.clear();
      setState(() {
        _overview = updated;
        _isBusy = false;
        _message = '+50 points added to both accounts!';
      });
    } on VerificationException catch (e) {
      if (!mounted) return;
      setState(() {
        _isBusy = false;
        _errorText = e.message;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _isBusy = false;
        _errorText = 'Could not apply referral code.';
      });
    }
  }

  Future<void> _toggleReminder(bool enabled) async {
    final userId = widget.activeUser?.id;
    final current = _overview;
    if (userId == null || current == null || _isBusy) return;

    setState(() => _isBusy = true);
    try {
      final updatedHabit = await client.community.updateRepeatReminder(
        userId,
        enabled,
      );
      if (!mounted) return;
      setState(() {
        _overview = current.copyWith(habitProfile: updatedHabit);
        _isBusy = false;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() => _isBusy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final overview = _overview;

    return RefreshIndicator(
      onRefresh: _load,
      color: MilkarColors.primary,
      backgroundColor: MilkarColors.surface,
      child: ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 32),
        children: [
          // 3 compact top section pills
          Container(
            padding: const EdgeInsets.all(4),
            decoration: BoxDecoration(
              color: MilkarColors.surface,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: MilkarColors.border),
            ),
            child: Row(
              children: [
                _SectionTab(
                  label: 'My Circle',
                  isSelected: _sectionIndex == 0,
                  onTap: () => setState(() => _sectionIndex = 0),
                ),
                _SectionTab(
                  label: 'Leaderboard',
                  isSelected: _sectionIndex == 1,
                  onTap: () => setState(() => _sectionIndex = 1),
                ),
                _SectionTab(
                  label: 'Streaks',
                  isSelected: _sectionIndex == 2,
                  onTap: () => setState(() => _sectionIndex = 2),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),

          if (_isLoading && overview == null)
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 40),
              child: Center(
                child: CircularProgressIndicator(
                  color: MilkarColors.primary,
                  strokeWidth: 2,
                ),
              ),
            )
          else if (overview == null)
            MilkarCard(
              child: Text(
                _errorText ?? 'Loading circle data...',
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            )
          else if (_sectionIndex == 0)
            _buildMyCircle(context, overview)
          else if (_sectionIndex == 1)
            _buildLeaderboard(context, overview)
          else
            _buildStreaks(context, overview),
        ],
      ),
    );
  }

  Widget _buildMyCircle(BuildContext context, CirclesOverviewView overview) {
    final textTheme = Theme.of(context).textTheme;
    final active = overview.activeCircle;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        MilkarCard(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              MilkarPill(
                label: active.domainSuffix,
                icon: Icons.verified_rounded,
              ),
              const SizedBox(height: 12),
              Text(active.name, style: textTheme.headlineSmall),
              const SizedBox(height: 14),
              Row(
                children: [
                  Expanded(
                    child: _StatBox(
                      label: 'Rides',
                      value: '${active.totalRides}',
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: _StatBox(
                      label: 'Est. CO₂',
                      value:
                          '${active.estimatedCo2SavedKg.toStringAsFixed(1)}kg',
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: _StatBox(
                      label: 'Members',
                      value: '${active.verifiedMemberCount}',
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),

        // Circles preview
        Text('Verified Circles', style: textTheme.titleSmall),
        const SizedBox(height: 8),
        ...overview.allCircles.map(
          (circle) => Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: MilkarCard(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: Row(
                children: [
                  MilkarIconBadge(
                    icon: circle.circleType == 'campus'
                        ? Icons.school_outlined
                        : Icons.apartment_outlined,
                    size: 36,
                    iconSize: 18,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(circle.name, style: textTheme.titleSmall),
                        Text(
                          '${circle.totalRides} rides · ${circle.verifiedMemberCount} verified',
                          style: textTheme.bodySmall,
                        ),
                      ],
                    ),
                  ),
                  if (circle.id == active.id) const MilkarPill(label: 'Joined'),
                ],
              ),
            ),
          ),
        ),
        const SizedBox(height: 10),

        // Referral Code card
        MilkarCard(
          padding: const EdgeInsets.all(18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Invite Peers (+50 pts each)', style: textTheme.titleMedium),
              const SizedBox(height: 8),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 10,
                ),
                decoration: BoxDecoration(
                  color: MilkarColors.mint,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        overview.referralCode,
                        style: textTheme.titleSmall?.copyWith(
                          color: MilkarColors.primary,
                          letterSpacing: 0.6,
                        ),
                      ),
                    ),
                    TextButton.icon(
                      onPressed: () async {
                        await Clipboard.setData(
                          ClipboardData(text: overview.referralCode),
                        );
                        if (!mounted) return;
                        setState(() => _message = 'Referral code copied.');
                      },
                      style: TextButton.styleFrom(
                        foregroundColor: MilkarColors.primary,
                        minimumSize: Size.zero,
                        padding: const EdgeInsets.symmetric(horizontal: 8),
                        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      ),
                      icon: const Icon(Icons.copy_rounded, size: 15),
                      label: const Text('Copy'),
                    ),
                  ],
                ),
              ),
              if (!overview.hasRedeemedReferral) ...[
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _codeController,
                        textCapitalization: TextCapitalization.characters,
                        decoration: InputDecoration(
                          hintText: 'MRCET-RIDE',
                          labelText: 'Redeem code',
                          filled: true,
                          fillColor: MilkarColors.background,
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 10,
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: const BorderSide(
                              color: MilkarColors.border,
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    ElevatedButton(
                      onPressed: _isBusy ? null : _redeemCode,
                      style: ElevatedButton.styleFrom(
                        minimumSize: const Size(0, 46),
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                      ),
                      child: const Text('Apply'),
                    ),
                  ],
                ),
              ] else ...[
                const SizedBox(height: 8),
                Text(
                  'Referral bonus redeemed · ${overview.referralCount} peer${overview.referralCount == 1 ? '' : 's'} invited.',
                  style: textTheme.bodySmall,
                ),
              ],
              if (_message != null) ...[
                const SizedBox(height: 8),
                MilkarPill(label: _message!, icon: Icons.check_circle_rounded),
              ],
              if (_errorText != null) ...[
                const SizedBox(height: 8),
                MilkarPill(
                  label: _errorText!,
                  icon: Icons.info_outline_rounded,
                  backgroundColor: MilkarColors.warning.withValues(alpha: 0.1),
                  foregroundColor: MilkarColors.warning,
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildLeaderboard(BuildContext context, CirclesOverviewView overview) {
    final textTheme = Theme.of(context).textTheme;

    return MilkarCard(
      padding: const EdgeInsets.all(14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(4, 2, 4, 10),
            child: Text(
              'Campus Rankings · Privacy-safe',
              style: textTheme.titleSmall,
            ),
          ),
          ...overview.leaderboard.map(
            (row) => Container(
              margin: const EdgeInsets.only(bottom: 8),
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
              decoration: BoxDecoration(
                color: row.isCurrentUser
                    ? MilkarColors.mint.withValues(alpha: 0.7)
                    : MilkarColors.background,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: row.isCurrentUser
                      ? MilkarColors.primary.withValues(alpha: 0.3)
                      : MilkarColors.border,
                ),
              ),
              child: Row(
                children: [
                  SizedBox(
                    width: 24,
                    child: Text(
                      '#${row.rank}',
                      style: textTheme.bodySmall?.copyWith(
                        color: row.rank <= 3
                            ? MilkarColors.primary
                            : MilkarColors.textSecondary,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  Container(
                    width: 34,
                    height: 34,
                    alignment: Alignment.center,
                    decoration: const BoxDecoration(
                      color: MilkarColors.mint,
                      shape: BoxShape.circle,
                    ),
                    child: Text(
                      row.initials,
                      style: textTheme.bodySmall?.copyWith(
                        color: MilkarColors.primary,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          row.isCurrentUser ? '${row.name} (You)' : row.name,
                          style: textTheme.titleSmall,
                          overflow: TextOverflow.ellipsis,
                        ),
                        Text(
                          '${row.sharedRides} rides · ${row.estimatedCo2SavedKg.toStringAsFixed(1)} kg CO₂',
                          style: textTheme.bodySmall,
                        ),
                      ],
                    ),
                  ),
                  MilkarPill(
                    label: '${row.streakDays}d',
                    icon: Icons.local_fire_department_outlined,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStreaks(BuildContext context, CirclesOverviewView overview) {
    final textTheme = Theme.of(context).textTheme;
    final h = overview.habitProfile;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        MilkarCard(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const MilkarIconBadge(
                    icon: Icons.local_fire_department_outlined,
                    size: 42,
                    iconSize: 22,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '${h.currentWeekdayStreak}-day weekday streak',
                          style: textTheme.titleLarge,
                        ),
                        Text(
                          'Best: ${h.longestWeekdayStreak} days',
                          style: textTheme.bodySmall,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: _StatBox(
                      label: 'Rides',
                      value: '${h.totalCompletedRides}',
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: _StatBox(
                      label: 'Points',
                      value: '${h.totalPoints}',
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: _StatBox(
                      label: 'Est. CO₂',
                      value: '${h.estimatedCo2SavedKg.toStringAsFixed(1)}kg',
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Text('Earned Badges', style: textTheme.titleSmall),
              const SizedBox(height: 8),
              if (overview.badges.isEmpty)
                Text(
                  'Complete a shared ride to unlock badges.',
                  style: textTheme.bodySmall,
                )
              else
                Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  children: overview.badges
                      .map(
                        (b) => MilkarPill(
                          label: b,
                          icon: Icons.workspace_premium_outlined,
                        ),
                      )
                      .toList(),
                ),
            ],
          ),
        ),
        const SizedBox(height: 14),
        MilkarCard(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          child: Row(
            children: [
              const MilkarIconBadge(
                icon: Icons.notifications_none_rounded,
                size: 36,
                iconSize: 18,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Tomorrow's Repeat Reminder",
                      style: textTheme.titleSmall,
                    ),
                    Text(
                      h.repeatRouteLabel != null
                          ? '${h.repeatRouteLabel} · ${h.repeatTimeLabel ?? '08:30'}'
                          : 'Keep your weekday streak going.',
                      style: textTheme.bodySmall,
                    ),
                  ],
                ),
              ),
              Switch(
                value: h.repeatReminderEnabled,
                activeThumbColor: MilkarColors.primary,
                onChanged: _isBusy ? null : _toggleReminder,
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _SectionTab extends StatelessWidget {
  const _SectionTab({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Material(
        color: isSelected ? MilkarColors.mint : Colors.transparent,
        borderRadius: BorderRadius.circular(10),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(10),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 9),
            child: Center(
              child: Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: isSelected
                      ? MilkarColors.primary
                      : MilkarColors.textSecondary,
                  fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _StatBox extends StatelessWidget {
  const _StatBox({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      decoration: BoxDecoration(
        color: MilkarColors.background,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: MilkarColors.border),
      ),
      child: Column(
        children: [
          Text(
            value,
            style: textTheme.titleMedium?.copyWith(
              color: MilkarColors.primary,
            ),
          ),
          const SizedBox(height: 2),
          Text(label, style: textTheme.bodySmall),
        ],
      ),
    );
  }
}
