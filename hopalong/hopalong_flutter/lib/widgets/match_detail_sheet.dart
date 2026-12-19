// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:hopalong_client/hopalong_client.dart';

import '../theme/milkar_theme.dart';
import 'document_badge_chip.dart';
import 'milkar_card.dart';

/// Calm bottom sheet displaying full match details and all exact verified /
/// submitted document badges (ready for Phase 4 Request Funnel).
class MatchDetailSheet extends StatelessWidget {
  const MatchDetailSheet({
    super.key,
    required this.match,
  });

  final RideMatchItem match;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final isMeetPoint = match.matchTier == 'smart_meet_point';
    final vehicleLabel = match.route.vehicleType == 'bike' ? 'Bike' : 'Car';

    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 4, 20, 24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 48,
                  height: 48,
                  alignment: Alignment.center,
                  decoration: const BoxDecoration(
                    color: MilkarColors.mint,
                    shape: BoxShape.circle,
                  ),
                  child: Text(
                    match.driver.avatarInitials,
                    style: textTheme.titleMedium?.copyWith(
                      color: MilkarColors.primary,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(match.driver.name, style: textTheme.titleLarge),
                      const SizedBox(height: 4),
                      Wrap(
                        spacing: 6,
                        runSpacing: 6,
                        children: [
                          MilkarPill(
                            label: match.driver.orgName.isEmpty
                                ? 'MRCET'
                                : match.driver.orgName,
                            icon: Icons.verified_rounded,
                          ),
                          MilkarPill(
                            label: '${match.driver.reliabilityScore}% Reliable',
                            backgroundColor: MilkarColors.background,
                            foregroundColor: MilkarColors.textSecondary,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 18),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: MilkarColors.background,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: MilkarColors.border),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(
                        match.route.vehicleType == 'bike'
                            ? Icons.two_wheeler_rounded
                            : Icons.directions_car_rounded,
                        size: 18,
                        color: MilkarColors.primary,
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          '${match.boardingStop} → ${match.dropStop}',
                          style: textTheme.titleSmall,
                        ),
                      ),
                      Text(
                        '₹${match.estimatedFareInr.round()}',
                        style: textTheme.titleMedium?.copyWith(
                          color: MilkarColors.primary,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '$vehicleLabel · Pickup ${match.pickupTimeLabel} · ${match.distanceKm} km · ${match.availableSeats} open seat${match.availableSeats == 1 ? '' : 's'}',
                    style: textTheme.bodySmall,
                  ),
                  if (match.isRelaySeat && match.relayNote != null) ...[
                    const SizedBox(height: 8),
                    MilkarPill(
                      label: 'Relay Seat · ${match.relayNote}',
                      icon: Icons.swap_horiz_rounded,
                    ),
                  ],
                  if (isMeetPoint && match.meetPointWalkKm != null) ...[
                    const SizedBox(height: 8),
                    MilkarPill(
                      label:
                          'Meet-Point · ~${match.meetPointWalkKm} km (~${match.meetPointMinutes ?? 10} min)',
                      icon: Icons.place_outlined,
                      backgroundColor: MilkarColors.warning.withValues(
                        alpha: 0.1,
                      ),
                      foregroundColor: MilkarColors.warning,
                    ),
                  ],
                  const SizedBox(height: 6),
                  Text(
                    'Non-commercial fuel cost share estimate.',
                    style: textTheme.bodySmall?.copyWith(
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 18),
            Text(
              'Documents & Checks',
              style: textTheme.titleSmall,
            ),
            const SizedBox(height: 10),
            if (match.documents.isEmpty)
              Text(
                'No documents submitted yet.',
                style: textTheme.bodyMedium,
              )
            else
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: match.documents
                    .map((doc) => DocumentBadgeChip(item: doc))
                    .toList(),
              ),
            const SizedBox(height: 10),
            Text(
              'Shows which documents were verified or submitted — not a background check or guarantee of behavior.',
              style: textTheme.bodySmall?.copyWith(fontWeight: FontWeight.w400),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Close'),
            ),
          ],
        ),
      ),
    );
  }
}
