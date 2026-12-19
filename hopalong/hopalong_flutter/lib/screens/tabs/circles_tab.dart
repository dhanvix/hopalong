// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../../widgets/milkar_card.dart';

/// Circles tab placeholder screen for Phase 1.
class CirclesTab extends StatelessWidget {
  const CirclesTab({super.key});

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
              const MilkarIconBadge(icon: Icons.groups_outlined),
              const SizedBox(height: 18),
              Text(
                'MRCET Campus Circle',
                style: textTheme.headlineSmall,
              ),
              const SizedBox(height: 8),
              Text(
                'Secunderabad & Kompally daily commuters.',
                style: textTheme.bodyMedium,
              ),
              const SizedBox(height: 20),
              const MilkarPill(
                label: '4 demo members',
                icon: Icons.verified_outlined,
              ),
            ],
          ),
        ),
      ],
    );
  }
}
