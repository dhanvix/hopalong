import 'dart:ui';

// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:hopalong_client/hopalong_client.dart';

import '../theme/milkar_theme.dart';
import 'document_badge_chip.dart';
import 'milkar_card.dart';

/// Side-by-side horizontally scrollable sheet for comparing accepted drivers
/// and confirming one atomically.
class CompareDriversSheet extends StatefulWidget {
  const CompareDriversSheet({
    super.key,
    required this.funnel,
    required this.onConfirm,
  });

  final FunnelUpdateView funnel;
  final Future<void> Function(int requestId) onConfirm;

  @override
  State<CompareDriversSheet> createState() => _CompareDriversSheetState();
}

class _CompareDriversSheetState extends State<CompareDriversSheet> {
  final _scrollController = ScrollController();
  int? _confirmingRequestId;
  String? _errorText;

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  Future<void> _handleConfirm(int requestId) async {
    if (_confirmingRequestId != null) return;
    setState(() {
      _confirmingRequestId = requestId;
      _errorText = null;
    });
    try {
      await widget.onConfirm(requestId);
      if (!mounted) return;
      Navigator.of(context).pop();
    } on VerificationException catch (e) {
      if (!mounted) return;
      setState(() {
        _confirmingRequestId = null;
        _errorText = e.message;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _confirmingRequestId = null;
        _errorText = 'Could not confirm this seat. Try another driver.';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final accepted = widget.funnel.requests
        .where((item) => item.request.status == 'accepted')
        .toList();

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(0, 4, 0, 24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Compare & Confirm', style: textTheme.titleLarge),
                  const SizedBox(height: 4),
                  Text(
                    '${accepted.length} accepted driver${accepted.length == 1 ? '' : 's'} for ${widget.funnel.batch.fromStop} → ${widget.funnel.batch.toStop}',
                    style: textTheme.bodyMedium,
                  ),
                ],
              ),
            ),
            if (_errorText != null) ...[
              const SizedBox(height: 12),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: MilkarPill(
                  label: _errorText!,
                  icon: Icons.info_outline_rounded,
                  backgroundColor: MilkarColors.warning.withValues(alpha: 0.1),
                  foregroundColor: MilkarColors.warning,
                ),
              ),
            ],
            const SizedBox(height: 16),
            if (accepted.isEmpty)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Text(
                  'No accepted drivers waiting right now.',
                  style: textTheme.bodyMedium,
                ),
              )
            else
              SizedBox(
                height: 382,
                child: ScrollConfiguration(
                  behavior: ScrollConfiguration.of(context).copyWith(
                    dragDevices: const {
                      PointerDeviceKind.touch,
                      PointerDeviceKind.mouse,
                      PointerDeviceKind.trackpad,
                      PointerDeviceKind.stylus,
                    },
                  ),
                  child: Scrollbar(
                    controller: _scrollController,
                    thumbVisibility: true,
                    child: ListView.separated(
                      controller: _scrollController,
                      scrollDirection: Axis.horizontal,
                      padding: const EdgeInsets.fromLTRB(20, 0, 20, 14),
                      itemCount: accepted.length,
                      separatorBuilder: (_, _) => const SizedBox(width: 12),
                      itemBuilder: (context, index) {
                        final item = accepted[index];
                        final isConfirming =
                            _confirmingRequestId == item.request.id;
                        return _CompareDriverCard(
                          item: item,
                          isBusy: _confirmingRequestId != null,
                          isConfirming: isConfirming,
                          onConfirm: () {
                            final id = item.request.id;
                            if (id != null) _handleConfirm(id);
                          },
                        );
                      },
                    ),
                  ),
                ),
              ),
            const SizedBox(height: 14),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Text(
                'Confirming one driver automatically releases your other requests.',
                style: textTheme.bodySmall?.copyWith(
                  fontWeight: FontWeight.w400,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CompareDriverCard extends StatelessWidget {
  const _CompareDriverCard({
    required this.item,
    required this.isBusy,
    required this.isConfirming,
    required this.onConfirm,
  });

  final FunnelRequestItemView item;
  final bool isBusy;
  final bool isConfirming;
  final VoidCallback onConfirm;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final req = item.request;
    final vehicleLabel = item.vehicleType == 'bike' ? 'Bike' : 'Car';

    return SizedBox(
      width: 256,
      child: MilkarCard(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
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
                    item.driver.avatarInitials,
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
                        item.driver.name,
                        style: textTheme.titleMedium,
                        overflow: TextOverflow.ellipsis,
                      ),
                      Text(
                        '$vehicleLabel · ${req.pickupTimeLabel}',
                        style: textTheme.bodySmall,
                      ),
                    ],
                  ),
                ),
                Text(
                  '₹${req.estimatedFare.round()}',
                  style: textTheme.titleMedium?.copyWith(
                    color: MilkarColors.primary,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Wrap(
              spacing: 6,
              runSpacing: 6,
              children: [
                MilkarPill(
                  label: item.driver.orgName.isEmpty
                      ? 'MRCET'
                      : item.driver.orgName,
                  icon: Icons.verified_rounded,
                ),
                MilkarPill(
                  label: '${item.driver.reliabilityScore}% Reliable',
                  backgroundColor: MilkarColors.background,
                  foregroundColor: MilkarColors.textSecondary,
                ),
              ],
            ),
            const SizedBox(height: 10),
            Text(
              'Pickup: ${req.pickupStop} → ${req.dropStop}',
              style: textTheme.bodySmall?.copyWith(
                color: MilkarColors.textPrimary,
                fontWeight: FontWeight.w600,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            if (req.meetPointNote != null && req.meetPointNote!.isNotEmpty) ...[
              const SizedBox(height: 4),
              Text(
                req.meetPointNote!,
                style: textTheme.bodySmall?.copyWith(
                  color: MilkarColors.warning,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ],
            if (item.isRelaySeat && item.relayNote != null) ...[
              const SizedBox(height: 6),
              MilkarPill(
                label: 'Relay · ${item.relayNote}',
                icon: Icons.swap_horiz_rounded,
              ),
            ],
            const SizedBox(height: 10),
            Expanded(
              child: SingleChildScrollView(
                child: Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  children: item.documents
                      .map((doc) => DocumentBadgeChip(item: doc))
                      .toList(),
                ),
              ),
            ),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: isBusy ? null : onConfirm,
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(double.infinity, 44),
              ),
              child: Text(isConfirming ? 'Confirming...' : 'Confirm Ride'),
            ),
          ],
        ),
      ),
    );
  }
}
