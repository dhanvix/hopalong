// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:hopalong_client/hopalong_client.dart';

import '../client.dart';
import '../theme/milkar_theme.dart';
import 'milkar_card.dart';

/// SOS Safety sheet — reserves coral-red (#DC2626) strictly for SOS.
class SosSheet extends StatefulWidget {
  const SosSheet({
    super.key,
    required this.trip,
    required this.currentUser,
    required this.onAlertChanged,
  });

  final TripSessionView trip;
  final AppUser currentUser;
  final VoidCallback onAlertChanged;

  @override
  State<SosSheet> createState() => _SosSheetState();
}

class _SosSheetState extends State<SosSheet> {
  SafetyAlert? _activeAlert;
  bool _isBusy = false;
  String? _statusMessage;

  @override
  void initState() {
    super.initState();
    _activeAlert = widget.trip.activeAlert;
  }

  Future<void> _triggerSos() async {
    final userId = widget.currentUser.id;
    if (userId == null || _isBusy) return;

    setState(() {
      _isBusy = true;
      _statusMessage = null;
    });
    try {
      final response = await client.trip.triggerSosAlert(
        widget.trip.tripId,
        userId,
        'SOS triggered during HopAlong trip.',
      );
      if (!mounted) return;
      setState(() {
        _activeAlert = response.alert;
        _statusMessage = response.message;
        _isBusy = false;
      });
      widget.onAlertChanged();
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _isBusy = false;
        _statusMessage = 'Could not log SOS alert. Call 112 directly.';
      });
    }
  }

  Future<void> _resolveSos() async {
    final alertId = _activeAlert?.id;
    final userId = widget.currentUser.id;
    if (alertId == null || userId == null || _isBusy) return;

    setState(() => _isBusy = true);
    try {
      await client.trip.resolveSosAlert(alertId, userId);
      if (!mounted) return;
      setState(() {
        _activeAlert = null;
        _statusMessage = 'Alert marked safe & resolved.';
        _isBusy = false;
      });
      widget.onAlertChanged();
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _isBusy = false;
        _statusMessage = 'Could not resolve alert.';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final hasContact = widget.currentUser.emergencyContactName.isNotEmpty;
    final alert = _activeAlert;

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
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                    color: MilkarColors.sos.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Icon(
                    Icons.sos_rounded,
                    color: MilkarColors.sos,
                    size: 20,
                  ),
                ),
                const SizedBox(width: 10),
                Text('Emergency SOS', style: textTheme.titleLarge),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              'Logs your live stop & coordinates and notifies your trusted contact (simulated in demo mode).',
              style: textTheme.bodySmall,
            ),
            const SizedBox(height: 16),

            // Trusted Contact card
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: MilkarColors.background,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: MilkarColors.border),
              ),
              child: Row(
                children: [
                  const Icon(
                    Icons.contact_phone_outlined,
                    size: 18,
                    color: MilkarColors.textSecondary,
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Trusted Contact', style: textTheme.titleSmall),
                        Text(
                          hasContact
                              ? '${widget.currentUser.emergencyContactName} · ${widget.currentUser.emergencyContactPhone}'
                              : 'Add a trusted contact in Profile.',
                          style: textTheme.bodySmall,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 12),

            // Emergency Helplines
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
                  Text('Emergency Helplines', style: textTheme.titleSmall),
                  const SizedBox(height: 6),
                  Text(
                    '112 — Police / Fire / Ambulance',
                    style: textTheme.bodySmall?.copyWith(
                      color: MilkarColors.textPrimary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    '181 — 24×7 Women Helpline',
                    style: textTheme.bodySmall?.copyWith(
                      color: MilkarColors.textPrimary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),

            if (alert != null) ...[
              const SizedBox(height: 12),
              MilkarPill(
                label: 'Active SOS logged near ${alert.nearestStop}',
                icon: Icons.warning_amber_rounded,
                backgroundColor: MilkarColors.sos.withValues(alpha: 0.1),
                foregroundColor: MilkarColors.sos,
              ),
            ],
            if (_statusMessage != null) ...[
              const SizedBox(height: 8),
              Text(_statusMessage!, style: textTheme.bodySmall),
            ],

            const SizedBox(height: 18),
            if (alert == null)
              ElevatedButton(
                onPressed: _isBusy ? null : _triggerSos,
                style: ElevatedButton.styleFrom(
                  backgroundColor: MilkarColors.sos,
                  foregroundColor: Colors.white,
                ),
                child: Text(_isBusy ? 'Sending...' : 'Send SOS Alert'),
              )
            else
              ElevatedButton(
                onPressed: _isBusy ? null : _resolveSos,
                style: ElevatedButton.styleFrom(
                  backgroundColor: MilkarColors.primary,
                  foregroundColor: Colors.white,
                ),
                child: Text(_isBusy ? 'Resolving...' : 'Mark Safe / Resolve'),
              ),
          ],
        ),
      ),
    );
  }
}
