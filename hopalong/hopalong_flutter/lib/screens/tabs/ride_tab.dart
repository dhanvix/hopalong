// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../../models/demo_role.dart';
import '../../widgets/milkar_card.dart';

/// Ride tab placeholder screen for Phase 1.
class RideTab extends StatelessWidget {
  const RideTab({
    super.key,
    required this.selectedRole,
  });

  final DemoRole selectedRole;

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
              const MilkarIconBadge(icon: Icons.directions_car_outlined),
              const SizedBox(height: 18),
              Text(
                'Ready for your commute?',
                style: textTheme.headlineSmall,
              ),
              const SizedBox(height: 8),
              Text(
                selectedRole.route,
                style: textTheme.bodyMedium,
              ),
              if (selectedRole.womenOnly) ...[
                const SizedBox(height: 12),
                const MilkarPill(
                  label: 'Women-Only preference',
                  icon: Icons.verified_user_outlined,
                ),
              ],
              const SizedBox(height: 24),
              ElevatedButton.icon(
                onPressed: null,
                icon: const Icon(Icons.search_rounded, size: 18),
                label: const Text('Search rides · Coming soon'),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
