// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:hopalong_client/hopalong_client.dart';

import '../theme/milkar_theme.dart';
import 'document_badge_chip.dart';
import 'milkar_card.dart';

/// Mutual Digital ID Card showing counterpart's verified/submitted document
/// names (Phase 2 badges) with ZERO genuinity score and ZERO raw IDs.
class DigitalIdSheet extends StatelessWidget {
  const DigitalIdSheet({
    super.key,
    required this.trip,
    required this.isViewerDriver,
  });

  final TripSessionView trip;
  final bool isViewerDriver;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final name = isViewerDriver ? trip.riderName : trip.driverName;
    final initials = isViewerDriver ? trip.riderInitials : trip.driverInitials;
    final orgName = isViewerDriver ? trip.riderOrgName : trip.driverOrgName;
    final reliability = isViewerDriver
        ? trip.riderReliabilityScore
        : trip.driverReliabilityScore;
    final documents = isViewerDriver
        ? trip.riderDocuments
        : trip.driverDocuments;
    final roleLabel = isViewerDriver
        ? 'Rider'
        : 'Driver · ${trip.vehicleLabel}';

    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 4, 20, 24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Mutual Digital ID', style: textTheme.titleLarge),
            const SizedBox(height: 4),
            Text(
              'Confirm identity before boarding.',
              style: textTheme.bodyMedium,
            ),
            const SizedBox(height: 16),
            MilkarCard(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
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
                          initials,
                          style: textTheme.titleLarge?.copyWith(
                            color: MilkarColors.primary,
                          ),
                        ),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(name, style: textTheme.titleLarge),
                            const SizedBox(height: 4),
                            Text(roleLabel, style: textTheme.bodySmall),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  Wrap(
                    spacing: 6,
                    runSpacing: 6,
                    children: [
                      MilkarPill(
                        label: orgName.isEmpty ? 'MRCET' : orgName,
                        icon: Icons.verified_rounded,
                      ),
                      MilkarPill(
                        label: '$reliability% Reliable',
                        backgroundColor: MilkarColors.background,
                        foregroundColor: MilkarColors.textSecondary,
                      ),
                      if (!isViewerDriver &&
                          trip.vehiclePlateMasked != null &&
                          trip.vehiclePlateMasked!.isNotEmpty)
                        MilkarPill(
                          label: trip.vehiclePlateMasked!,
                          icon: trip.vehicleLabel == 'Bike'
                              ? Icons.two_wheeler_rounded
                              : Icons.directions_car_rounded,
                          backgroundColor: MilkarColors.background,
                          foregroundColor: MilkarColors.textPrimary,
                        ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Text('Documents & Checks', style: textTheme.titleSmall),
                  const SizedBox(height: 10),
                  if (documents.isEmpty)
                    Text(
                      'No documents submitted yet.',
                      style: textTheme.bodyMedium,
                    )
                  else
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: documents
                          .map((doc) => DocumentBadgeChip(item: doc))
                          .toList(),
                    ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            Text(
              'Document badges confirm completed or pending document checks, not a background check.',
              style: textTheme.bodySmall?.copyWith(fontWeight: FontWeight.w400),
            ),
            const SizedBox(height: 18),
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
