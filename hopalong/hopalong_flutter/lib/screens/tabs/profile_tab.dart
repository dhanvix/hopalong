// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:hopalong_client/hopalong_client.dart';

import '../../models/demo_role.dart';
import '../../theme/milkar_theme.dart';
import '../../widgets/document_badge_chip.dart';
import '../../widgets/milkar_card.dart';
import '../../widgets/phone_email_otp_sheet.dart';
import '../../widgets/trusted_contact_sheet.dart';
import '../../widgets/verify_identity_sheet.dart';
import '../milkar_sign_in_screen.dart';

/// Profile tab: clean header card, exact verified/submitted document badges,
/// 4 tidy action rows (progressive disclosure), and Sign-In Screen preview link.
class ProfileTab extends StatelessWidget {
  const ProfileTab({
    super.key,
    required this.selectedRole,
    required this.profile,
    this.habitProfile,
    required this.isLoading,
    required this.isUpdatingSafety,
    required this.errorMessage,
    required this.onRefresh,
    required this.onProfileUpdated,
    required this.onToggleWomenOnly,
  });

  final DemoRole selectedRole;
  final UserTrustProfile? profile;
  final UserHabitProfile? habitProfile;
  final bool isLoading;
  final bool isUpdatingSafety;
  final String? errorMessage;
  final Future<void> Function() onRefresh;
  final ValueChanged<UserTrustProfile> onProfileUpdated;
  final ValueChanged<bool> onToggleWomenOnly;

  String _formatRoleLabel(String rolePreference) {
    return switch (rolePreference) {
      'driver_car' => 'Driver · Car',
      'driver_bike' => 'Driver · Bike',
      _ => 'Rider',
    };
  }

  String _orgChipLabel(AppUser? user, VerificationRecord? verification) {
    final domain = verification?.orgDomain?.toLowerCase();
    if (domain == 'mrcet.ac.in' || domain == 'mrcet.edu.in') {
      return 'MRCET';
    }
    final rawOrg = user?.orgName ?? 'MRCET';
    if (rawOrg.toLowerCase().contains('mrcet')) {
      return 'MRCET';
    }
    return rawOrg;
  }

  void _openOtpSheet(BuildContext context, AppUser user) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (_) => PhoneEmailOtpSheet(
        user: user,
        onVerified: onProfileUpdated,
      ),
    );
  }

  void _openVerifySheet(
    BuildContext context,
    AppUser user,
    VerificationRecord? verification,
  ) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (_) => VerifyIdentitySheet(
        user: user,
        verification: verification,
        onUpdated: onProfileUpdated,
      ),
    );
  }

  void _openTrustedContactSheet(BuildContext context, AppUser user) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (_) => TrustedContactSheet(
        user: user,
        onSaved: onProfileUpdated,
      ),
    );
  }

  void _openSignInPreview(BuildContext context) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => MilkarSignInScreen(
          onSignedIn: onProfileUpdated,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final user = profile?.user;
    final verification = profile?.verification;
    final documents = profile?.documents ?? const <DocumentBadgeItem>[];

    final contactSubtitle = user == null || user.emergencyContactName.isEmpty
        ? 'Not added yet'
        : '${user.emergencyContactName} · ${user.emergencyContactPhone}';

    return RefreshIndicator(
      onRefresh: onRefresh,
      color: MilkarColors.primary,
      backgroundColor: MilkarColors.surface,
      child: ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 32),
        children: [
          // 1. Clean header card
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
                    user?.avatarInitials ?? selectedRole.initials,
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
                      if (isLoading && user == null) ...[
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
                          width: 140,
                          height: 14,
                          decoration: BoxDecoration(
                            color: MilkarColors.disabledSurface,
                            borderRadius: BorderRadius.circular(6),
                          ),
                        ),
                      ] else ...[
                        Text(
                          user?.name ?? selectedRole.shortName,
                          style: textTheme.titleLarge,
                        ),
                        const SizedBox(height: 8),
                        Wrap(
                          spacing: 6,
                          runSpacing: 6,
                          children: [
                            MilkarPill(
                              label: _orgChipLabel(user, verification),
                              icon: (verification?.emailVerified ?? false)
                                  ? Icons.verified_rounded
                                  : Icons.apartment_rounded,
                            ),
                            MilkarPill(
                              label: user != null
                                  ? _formatRoleLabel(user.rolePreference)
                                  : selectedRole.roleTag,
                              backgroundColor: MilkarColors.background,
                              foregroundColor: MilkarColors.textSecondary,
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
                  color: MilkarColors.warning.withValues(alpha: 0.25),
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

          if (user != null) ...[
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: _ProfileStatTile(
                    label: 'Streak',
                    value: '${habitProfile?.currentWeekdayStreak ?? 0}d',
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: _ProfileStatTile(
                    label: 'Points',
                    value: '${habitProfile?.totalPoints ?? user.points}',
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: _ProfileStatTile(
                    label: 'Reliability',
                    value: '${user.reliabilityScore}%',
                  ),
                ),
              ],
            ),
          ],

          const SizedBox(height: 16),

          // 2. Documents & Checks card (no genuinity score!)
          MilkarCard(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        'Documents & Checks',
                        style: textTheme.titleMedium,
                      ),
                    ),
                    if (user != null)
                      MilkarPill(
                        label: '${user.reliabilityScore}% Reliable',
                        icon: Icons.event_available_rounded,
                        backgroundColor: MilkarColors.background,
                        foregroundColor: MilkarColors.textSecondary,
                      ),
                  ],
                ),
                const SizedBox(height: 14),
                if (isLoading && profile == null)
                  Text(
                    'Loading checks...',
                    style: textTheme.bodyMedium,
                  )
                else if (documents.isEmpty)
                  Text(
                    'No documents submitted yet.',
                    style: textTheme.bodyMedium,
                  )
                else
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: documents
                        .map((item) => DocumentBadgeChip(item: item))
                        .toList(),
                  ),
                const SizedBox(height: 14),
                Text(
                  'Shows which documents were verified or submitted — not a background check or guarantee of behavior.',
                  style: textTheme.bodySmall?.copyWith(
                    fontWeight: FontWeight.w400,
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 16),

          // 3. 4 tidy tappable rows (progressive disclosure)
          MilkarCard(
            padding: EdgeInsets.zero,
            child: Column(
              children: [
                _ActionRow(
                  icon: Icons.phone_android_rounded,
                  title: 'Login / Link Phone or Email',
                  subtitle: verification == null
                      ? 'Verify with demo OTP'
                      : (verification.phoneVerified &&
                                verification.emailVerified
                            ? 'Phone & email verified'
                            : 'Tap to link or verify'),
                  onTap: user == null
                      ? null
                      : () => _openOtpSheet(context, user),
                ),
                const Divider(height: 1, indent: 64),
                _ActionRow(
                  icon: Icons.badge_outlined,
                  title: 'Verify Identity',
                  subtitle: 'DigiLocker demo or manual upload',
                  onTap: user == null
                      ? null
                      : () => _openVerifySheet(context, user, verification),
                ),
                const Divider(height: 1, indent: 64),
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 12,
                  ),
                  child: Row(
                    children: [
                      const MilkarIconBadge(
                        icon: Icons.shield_outlined,
                        size: 36,
                        iconSize: 18,
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Women-Only Rides',
                              style: textTheme.titleSmall,
                            ),
                            const SizedBox(height: 2),
                            Text(
                              'Prefer women-only matches',
                              style: textTheme.bodySmall?.copyWith(
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Switch(
                        value:
                            user?.womenOnlyPreference ?? selectedRole.womenOnly,
                        activeThumbColor: MilkarColors.primary,
                        onChanged: user == null || isUpdatingSafety
                            ? null
                            : onToggleWomenOnly,
                      ),
                    ],
                  ),
                ),
                const Divider(height: 1, indent: 64),
                _ActionRow(
                  icon: Icons.sos_rounded,
                  iconColor: MilkarColors.sos,
                  iconBackground: MilkarColors.sos.withValues(alpha: 0.1),
                  title: 'Trusted Contact (SOS)',
                  subtitle: contactSubtitle,
                  onTap: user == null
                      ? null
                      : () => _openTrustedContactSheet(context, user),
                ),
              ],
            ),
          ),

          const SizedBox(height: 16),

          // 4. Subtle Sign-In Screen preview link
          Center(
            child: TextButton.icon(
              onPressed: () => _openSignInPreview(context),
              style: TextButton.styleFrom(
                foregroundColor: MilkarColors.textSecondary,
              ),
              icon: const Icon(Icons.login_rounded, size: 16),
              label: const Text('Preview Sign-In Screen'),
            ),
          ),
        ],
      ),
    );
  }
}

class _ActionRow extends StatelessWidget {
  const _ActionRow({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
    this.iconColor = MilkarColors.primary,
    this.iconBackground = MilkarColors.mint,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback? onTap;
  final Color iconColor;
  final Color iconBackground;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        child: Row(
          children: [
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: iconBackground,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(icon, size: 18, color: iconColor),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: textTheme.titleSmall),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    style: textTheme.bodySmall?.copyWith(
                      fontWeight: FontWeight.w400,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
            const Icon(
              Icons.chevron_right_rounded,
              color: MilkarColors.textSecondary,
              size: 20,
            ),
          ],
        ),
      ),
    );
  }
}

class _ProfileStatTile extends StatelessWidget {
  const _ProfileStatTile({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      decoration: BoxDecoration(
        color: MilkarColors.surface,
        borderRadius: BorderRadius.circular(14),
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
