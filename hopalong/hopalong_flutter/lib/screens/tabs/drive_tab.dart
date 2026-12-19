// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../../widgets/milkar_card.dart';

/// Drive tab placeholder screen for Phase 1.
class DriveTab extends StatelessWidget {
  const DriveTab({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
      children: [
        MilkarCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const MilkarIconBadge(icon: Icons.alt_route_rounded),
              const SizedBox(height: 18),
              Text(
                'Offer your daily route',
                style: textTheme.headlineSmall,
              ),
              const SizedBox(height: 8),
              Text(
                'Share empty car or bike seats along your regular path.',
                style: textTheme.bodyMedium,
              ),
              const SizedBox(height: 20),
              const MilkarPill(
                label: 'Coming soon',
                icon: Icons.schedule_rounded,
              ),
            ],
          ),
        ),
      ],
    );
  }
}
