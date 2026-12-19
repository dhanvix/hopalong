// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:hopalong_client/hopalong_client.dart';

import '../../models/demo_role.dart';
import '../../theme/milkar_theme.dart';
import '../../widgets/milkar_card.dart';

/// Profile tab showing the live Serverpod user header and trust placeholder.
class ProfileTab extends StatelessWidget {
  const ProfileTab({
    super.key,
    required this.selectedRole,
    required this.user,
    required this.isLoading,
    required this.errorMessage,
    required this.onRefresh,
  });

  final DemoRole selectedRole;
  final AppUser? user;
  final bool isLoading;
  final String? errorMessage;
  final Future<void> Function() onRefresh;

  String _formatRoleLabel(String rolePreference) {
    return switch (rolePreference) {
      'driver_car' => 'Driver · Car',
      'driver_bike' => 'Driver · Bike',
      _ => 'Rider',
    };
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final currentUser = user;

    return RefreshIndicator(
      onRefresh: onRefresh,
      color: MilkarColors.primary,
      backgroundColor: MilkarColors.surface,
      child: ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
        children: [
          MilkarCard(
            padding: const EdgeInsets.all(20),
            child: Row(
              children: [
                Container(
                  width: 56,
                  height: 56,
                  alignment: Alignment.center,
                  decoration: const BoxDecoration(
                    color: MilkarColors.mint,
                    shape: BoxShape.circle,
                  ),
                  child: Text(
                    currentUser?.avatarInitials ?? selectedRole.initials,
                    style: textTheme.titleMedium?.copyWith(
                      color: MilkarColors.primary,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (isLoading && currentUser == null) ...[
                        Container(
                          width: 96,
                          height: 18,
                          decoration: BoxDecoration(
                            color: MilkarColors.disabledSurface,
                            borderRadius: BorderRadius.circular(6),
                          ),
                        ),
                        const SizedBox(height: 8),
                        Container(
                          width: 132,
                          height: 13,
                          decoration: BoxDecoration(
                            color: MilkarColors.disabledSurface,
                            borderRadius: BorderRadius.circular(6),
                          ),
                        ),
                      ] else ...[
                        Text(
                          currentUser?.name ?? selectedRole.shortName,
                          style: textTheme.titleLarge,
                        ),
                        const SizedBox(height: 2),
                        Text(
                          currentUser?.orgName ?? 'MRCET Campus',
                          style: textTheme.bodyMedium,
                        ),
                        const SizedBox(height: 8),
                        Wrap(
                          spacing: 6,
                          runSpacing: 6,
                          children: [
                            MilkarPill(
                              label: currentUser != null
                                  ? _formatRoleLabel(currentUser.rolePreference)
                                  : selectedRole.roleTag,
                            ),
                            if (currentUser?.womenOnlyPreference ??
                                selectedRole.womenOnly)
                              const MilkarPill(
                                label: 'Women-Only',
                                icon: Icons.shield_outlined,
                              ),
                          ],
                        ),
                      ],
                    ],
                  ),
                ),
                IconButton(
                  tooltip: 'Refresh profile',
                  onPressed: isLoading ? null : onRefresh,
                  icon: isLoading
                      ? const SizedBox(
                          width: 18,
                          height: 18,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: MilkarColors.primary,
                          ),
                        )
                      : const Icon(
                          Icons.refresh_rounded,
                          color: MilkarColors.textSecondary,
                          size: 20,
                        ),
                ),
              ],
            ),
          ),
          if (errorMessage != null) ...[
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              decoration: BoxDecoration(
                color: MilkarColors.warning.withValues(alpha: 0.08),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: MilkarColors.warning.withValues(alpha: 0.3),
                ),
              ),
              child: Row(
                children: [
                  const Icon(
                    Icons.info_outline_rounded,
                    size: 16,
                    color: MilkarColors.warning,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      errorMessage!,
                      style: textTheme.bodySmall?.copyWith(
                        color: MilkarColors.warning,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
          const SizedBox(height: 16),
          MilkarCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const MilkarIconBadge(icon: Icons.verified_user_outlined),
                const SizedBox(height: 18),
                Text(
                  'Verification & Trust',
                  style: textTheme.headlineSmall,
                ),
                const SizedBox(height: 8),
                Text(
                  'Campus checks and safety scores live here.',
                  style: textTheme.bodyMedium,
                ),
                if (currentUser != null) ...[
                  const SizedBox(height: 18),
                  Row(
                    children: [
                      Expanded(
                        child: _ScoreChip(
                          label: 'Genuinity',
                          value: '${currentUser.genuinityScore}/100',
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: _ScoreChip(
                          label: 'Reliability',
                          value: '${currentUser.reliabilityScore}%',
                        ),
                      ),
                    ],
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ScoreChip extends StatelessWidget {
  const _ScoreChip({
    required this.label,
    required this.value,
  });

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: MilkarColors.background,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: MilkarColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: textTheme.bodySmall),
          const SizedBox(height: 4),
          Text(
            value,
            style: textTheme.titleMedium?.copyWith(
              color: MilkarColors.primary,
            ),
          ),
        ],
      ),
    );
  }
}
