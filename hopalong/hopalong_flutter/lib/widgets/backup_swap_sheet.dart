// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:hopalong_client/hopalong_client.dart';

import '../client.dart';
import '../theme/milkar_theme.dart';
import 'milkar_card.dart';

/// Sheet shown after a late driver cancellation with instant backup swap options
/// (excluding the cancelled driver) or a corridor waitlist fallback.
class BackupSwapSheet extends StatefulWidget {
  const BackupSwapSheet({
    super.key,
    required this.backupView,
    required this.riderUserId,
    required this.onSwapComplete,
  });

  final BackupSwapView backupView;
  final int riderUserId;
  final VoidCallback onSwapComplete;

  @override
  State<BackupSwapSheet> createState() => _BackupSwapSheetState();
}

class _BackupSwapSheetState extends State<BackupSwapSheet> {
  int? _requestingRouteId;
  String? _statusText;

  Future<void> _requestBackup(int routeId, String driverName) async {
    final eventId = widget.backupView.event.id;
    if (eventId == null || _requestingRouteId != null) return;
    setState(() {
      _requestingRouteId = routeId;
      _statusText = null;
    });
    try {
      await client.settlement.requestBackupMatch(
        eventId,
        widget.riderUserId,
        routeId,
      );
      if (!mounted) return;
      setState(() {
        _requestingRouteId = null;
        _statusText = 'Backup request sent to $driverName.';
      });
      widget.onSwapComplete();
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _requestingRouteId = null;
        _statusText = 'Could not request backup right now.';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final options = widget.backupView.backupOptions;

    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 4, 20, 24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            MilkarPill(
              label: 'Late Cancellation · -5 Reliability',
              icon: Icons.warning_amber_rounded,
              backgroundColor: MilkarColors.warning.withValues(alpha: 0.12),
              foregroundColor: MilkarColors.warning,
            ),
            const SizedBox(height: 12),
            Text(widget.backupView.message, style: textTheme.titleLarge),
            const SizedBox(height: 4),
            Text(
              widget.backupView.waitlistFallbackNote,
              style: textTheme.bodyMedium,
            ),
            const SizedBox(height: 16),
            if (options.isEmpty)
              MilkarCard(
                padding: const EdgeInsets.all(16),
                child: Text(
                  'No instant backup driver available right now.',
                  style: textTheme.bodyMedium,
                ),
              )
            else
              ...options.map(
                (match) => Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: MilkarCard(
                    padding: const EdgeInsets.all(14),
                    child: Row(
                      children: [
                        Container(
                          width: 40,
                          height: 40,
                          alignment: Alignment.center,
                          decoration: const BoxDecoration(
                            color: MilkarColors.mint,
                            shape: BoxShape.circle,
                          ),
                          child: Text(
                            match.driver.avatarInitials,
                            style: textTheme.titleSmall?.copyWith(
                              color: MilkarColors.primary,
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                match.driver.name,
                                style: textTheme.titleSmall,
                              ),
                              Text(
                                '${match.route.vehicleType} · ${match.pickupTimeLabel} · ₹${match.estimatedFareInr.toStringAsFixed(0)}',
                                style: textTheme.bodySmall,
                              ),
                            ],
                          ),
                        ),
                        OutlinedButton(
                          onPressed: _requestingRouteId != null
                              ? null
                              : () => _requestBackup(
                                  match.route.id!,
                                  match.driver.name,
                                ),
                          style: OutlinedButton.styleFrom(
                            foregroundColor: MilkarColors.primary,
                            side: const BorderSide(color: MilkarColors.primary),
                            minimumSize: Size.zero,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 8,
                            ),
                            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                          child: const Text('Request Backup'),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            if (_statusText != null) ...[
              const SizedBox(height: 8),
              MilkarPill(
                label: _statusText!,
                icon: Icons.check_circle_outline_rounded,
              ),
            ],
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Done'),
            ),
          ],
        ),
      ),
    );
  }
}
