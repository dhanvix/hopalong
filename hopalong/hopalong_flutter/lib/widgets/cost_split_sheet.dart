// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:hopalong_client/hopalong_client.dart';

import '../client.dart';
import '../theme/milkar_theme.dart';
import 'milkar_card.dart';
import 'qr_code_view.dart';

/// Phase 6 Cost Split & P2P UPI QR sheet (pure-Dart QR, Chrome/Web safe).
class CostSplitSheet extends StatefulWidget {
  const CostSplitSheet({
    super.key,
    required this.tripId,
    required this.currentUserId,
  });

  final int tripId;
  final int currentUserId;

  @override
  State<CostSplitSheet> createState() => _CostSplitSheetState();
}

class _CostSplitSheetState extends State<CostSplitSheet> {
  CostSplitView? _view;
  bool _isLoading = true;
  bool _isBusy = false;
  bool _showDisputeForm = false;
  String? _statusMessage;
  String? _errorText;

  final _refController = TextEditingController();
  final _distanceController = TextEditingController();
  String _disputeReason = 'Actual route was shorter';

  static const _disputeReasons = [
    'Actual route was shorter',
    'Pickup shifted',
    'GPS drift at drop',
  ];

  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  void dispose() {
    _refController.dispose();
    _distanceController.dispose();
    super.dispose();
  }

  Future<void> _load() async {
    try {
      final view = await client.settlement.getOrCreateSettlement(
        widget.tripId,
        widget.currentUserId,
      );
      if (!mounted) return;
      setState(() {
        _view = view;
        _distanceController.text = view.settlement.distanceKm.toStringAsFixed(
          1,
        );
        _isLoading = false;
      });
    } on VerificationException catch (e) {
      if (!mounted) return;
      setState(() {
        _isLoading = false;
        _errorText = e.message;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _isLoading = false;
        _errorText = 'Could not load cost split.';
      });
    }
  }

  Future<void> _copyText(String value, String label) async {
    await Clipboard.setData(ClipboardData(text: value));
    if (!mounted) return;
    setState(() => _statusMessage = '$label copied.');
  }

  Future<void> _addDemoPassenger() async {
    final settlementId = _view?.settlement.id;
    if (settlementId == null || _isBusy) return;
    setState(() {
      _isBusy = true;
      _errorText = null;
      _statusMessage = null;
    });
    try {
      final updated = await client.settlement.simulateAddPassenger(
        settlementId,
        widget.currentUserId,
      );
      if (!mounted) return;
      setState(() {
        _view = updated;
        _isBusy = false;
        _statusMessage =
            'Split updated for ${updated.settlement.passengerCount} passengers.';
      });
    } on VerificationException catch (e) {
      if (!mounted) return;
      setState(() {
        _isBusy = false;
        _errorText = e.message;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _isBusy = false;
        _errorText = 'Could not add passenger.';
      });
    }
  }

  Future<void> _markPaid() async {
    final settlementId = _view?.settlement.id;
    if (settlementId == null || _isBusy) return;
    setState(() {
      _isBusy = true;
      _errorText = null;
      _statusMessage = null;
    });
    try {
      final updated = await client.settlement.markSettlementPaid(
        settlementId,
        widget.currentUserId,
        _refController.text.trim().isEmpty ? null : _refController.text.trim(),
      );
      if (!mounted) return;
      setState(() {
        _view = updated;
        _isBusy = false;
        _statusMessage = 'Marked as paid.';
      });
    } on VerificationException catch (e) {
      if (!mounted) return;
      setState(() {
        _isBusy = false;
        _errorText = e.message;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _isBusy = false;
        _errorText = 'Could not mark payment.';
      });
    }
  }

  Future<void> _confirmReceived() async {
    final settlementId = _view?.settlement.id;
    if (settlementId == null || _isBusy) return;
    setState(() {
      _isBusy = true;
      _errorText = null;
      _statusMessage = null;
    });
    try {
      final updated = await client.settlement.confirmSettlementReceived(
        settlementId,
        widget.currentUserId,
      );
      if (!mounted) return;
      setState(() {
        _view = updated;
        _isBusy = false;
        _statusMessage = 'Payment confirmed received.';
      });
    } on VerificationException catch (e) {
      if (!mounted) return;
      setState(() {
        _isBusy = false;
        _errorText = e.message;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _isBusy = false;
        _errorText = 'Could not confirm receipt.';
      });
    }
  }

  Future<void> _raiseDispute() async {
    final settlementId = _view?.settlement.id;
    if (settlementId == null || _isBusy) return;
    final claimed = double.tryParse(_distanceController.text.trim());
    setState(() {
      _isBusy = true;
      _errorText = null;
      _statusMessage = null;
    });
    try {
      final updated = await client.settlement.raiseFareDispute(
        settlementId,
        widget.currentUserId,
        _disputeReason,
        claimed,
      );
      if (!mounted) return;
      setState(() {
        _view = updated;
        _isBusy = false;
        _showDisputeForm = false;
        _statusMessage = 'GPS dispute logged.';
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _isBusy = false;
        _errorText = 'Could not raise dispute.';
      });
    }
  }

  Future<void> _resolveDispute(String outcome) async {
    final disputeId = _view?.latestDispute?.id;
    if (disputeId == null || _isBusy) return;
    setState(() {
      _isBusy = true;
      _errorText = null;
    });
    try {
      final updated = await client.settlement.resolveFareDispute(
        disputeId,
        widget.currentUserId,
        outcome,
        outcome == 'adjust'
            ? 'Adjusted to claimed GPS distance.'
            : 'Confirmed original planned distance.',
      );
      if (!mounted) return;
      setState(() {
        _view = updated;
        _isBusy = false;
        _statusMessage = 'Dispute resolved.';
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _isBusy = false;
        _errorText = 'Could not resolve dispute.';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final bottomInset = MediaQuery.of(context).viewInsets.bottom;

    if (_isLoading) {
      return const SafeArea(
        child: SizedBox(
          height: 220,
          child: Center(
            child: CircularProgressIndicator(
              color: MilkarColors.primary,
              strokeWidth: 2,
            ),
          ),
        ),
      );
    }

    final view = _view;
    if (view == null) {
      return SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Text(
            _errorText ?? 'Settlement unavailable.',
            style: textTheme.bodyMedium,
          ),
        ),
      );
    }

    final s = view.settlement;
    final isRider = widget.currentUserId == s.riderUserId;
    final isDriver = widget.currentUserId == s.driverUserId;
    final isCar = s.vehicleType == 'car';
    final statusColor = switch (s.paymentStatus) {
      'confirmed' => MilkarColors.primary,
      'marked_paid' => MilkarColors.primary,
      'disputed' => MilkarColors.warning,
      _ => MilkarColors.textSecondary,
    };

    return SafeArea(
      child: SingleChildScrollView(
        padding: EdgeInsets.fromLTRB(20, 4, 20, 24 + bottomInset),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Cost Split & UPI', style: textTheme.titleLarge),
                      Text(view.routeLabel, style: textTheme.bodySmall),
                    ],
                  ),
                ),
                MilkarPill(
                  label: s.paymentStatus.replaceAll('_', ' ').toUpperCase(),
                  backgroundColor: s.paymentStatus == 'disputed'
                      ? MilkarColors.warning.withValues(alpha: 0.12)
                      : (s.paymentStatus == 'pending'
                            ? MilkarColors.background
                            : MilkarColors.mint),
                  foregroundColor: statusColor,
                ),
              ],
            ),
            const SizedBox(height: 14),

            // Itemized Fare Breakdown card
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: MilkarColors.background,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: MilkarColors.border),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _BreakdownRow(
                    label: isCar
                        ? 'Vehicle rate (Car)'
                        : 'Vehicle rate (Bike avg)',
                    value: '₹${s.vehicleCostPerKm.toStringAsFixed(2)}/km',
                  ),
                  _BreakdownRow(
                    label: 'People sharing',
                    value:
                        '1 driver + ${s.passengerCount} passenger${s.passengerCount == 1 ? '' : 's'}',
                  ),
                  _BreakdownRow(
                    label: 'Distance',
                    value: '${s.distanceKm.toStringAsFixed(2)} km',
                  ),
                  _BreakdownRow(
                    label: 'Base share / km',
                    value: '₹${s.baseCostPerKm.toStringAsFixed(2)}',
                  ),
                  _BreakdownRow(
                    label: '+ 10% Platform fee / km',
                    value: '₹${s.platformFeePerKm.toStringAsFixed(2)}',
                  ),
                  const Divider(height: 18),
                  Row(
                    children: [
                      Expanded(
                        child: Text('Your Fare', style: textTheme.titleMedium),
                      ),
                      Text(
                        '₹${s.totalTripFarePerPassenger.toStringAsFixed(2)}',
                        style: textTheme.headlineSmall?.copyWith(
                          color: MilkarColors.primary,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  _BreakdownRow(
                    label: 'Driver receives (all passengers)',
                    value: '₹${s.totalDriverPayout.toStringAsFixed(2)}',
                    isSubtle: true,
                  ),
                  _BreakdownRow(
                    label: 'Total platform fee',
                    value: '₹${s.totalPlatformFee.toStringAsFixed(2)}',
                    isSubtle: true,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Driver never pays on the platform.',
                    style: textTheme.bodySmall?.copyWith(
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 12),

            // Dynamic car passenger preview OR bike limit chip
            if (isCar && s.nextPassengerPreviewFare != null) ...[
              Wrap(
                spacing: 8,
                runSpacing: 8,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  MilkarPill(
                    label:
                        'Add 1 More Passenger → ₹${s.nextPassengerPreviewFare!.toStringAsFixed(2)}',
                    icon: Icons.group_add_outlined,
                  ),
                  OutlinedButton(
                    onPressed: _isBusy ? null : _addDemoPassenger,
                    style: OutlinedButton.styleFrom(
                      foregroundColor: MilkarColors.primary,
                      side: const BorderSide(color: MilkarColors.primary),
                      minimumSize: Size.zero,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 7,
                      ),
                      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    child: const Text('Demo: +1 Passenger'),
                  ),
                ],
              ),
              const SizedBox(height: 14),
            ] else if (!isCar) ...[
              const MilkarPill(
                label: 'Bike · max 1 passenger + 1 rider',
                icon: Icons.two_wheeler_rounded,
                backgroundColor: MilkarColors.background,
                foregroundColor: MilkarColors.textSecondary,
              ),
              const SizedBox(height: 14),
            ],

            // Scannable UPI QR card
            MilkarCard(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  QrCodeView(data: s.upiPayUri, size: 152),
                  const SizedBox(height: 10),
                  Text(
                    s.upiIdDemo,
                    style: textTheme.titleSmall?.copyWith(
                      color: MilkarColors.primary,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    alignment: WrapAlignment.center,
                    children: [
                      OutlinedButton.icon(
                        onPressed: () => _copyText(s.upiIdDemo, 'UPI ID'),
                        style: OutlinedButton.styleFrom(
                          minimumSize: Size.zero,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 8,
                          ),
                          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                          side: const BorderSide(color: MilkarColors.border),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        icon: const Icon(Icons.copy_rounded, size: 15),
                        label: const Text('Copy UPI ID'),
                      ),
                      OutlinedButton.icon(
                        onPressed: () => _copyText(s.upiPayUri, 'UPI Link'),
                        style: OutlinedButton.styleFrom(
                          minimumSize: Size.zero,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 8,
                          ),
                          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                          side: const BorderSide(color: MilkarColors.border),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        icon: const Icon(Icons.link_rounded, size: 15),
                        label: const Text('Copy UPI Link'),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'P2P demo UPI link — payment status updates via manual confirmation or optional 4-digit ref ID.',
                    style: textTheme.bodySmall?.copyWith(
                      fontWeight: FontWeight.w400,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),

            if (_statusMessage != null) ...[
              const SizedBox(height: 10),
              MilkarPill(
                label: _statusMessage!,
                icon: Icons.check_circle_outline_rounded,
              ),
            ],
            if (_errorText != null) ...[
              const SizedBox(height: 10),
              MilkarPill(
                label: _errorText!,
                icon: Icons.info_outline_rounded,
                backgroundColor: MilkarColors.warning.withValues(alpha: 0.1),
                foregroundColor: MilkarColors.warning,
              ),
            ],

            const SizedBox(height: 14),

            // Rider payment action OR Driver confirmation action
            if (isRider && s.paymentStatus != 'confirmed') ...[
              TextField(
                controller: _refController,
                keyboardType: TextInputType.number,
                maxLength: 4,
                decoration: InputDecoration(
                  counterText: '',
                  labelText: 'UPI ref last 4 digits (optional)',
                  hintText: 'e.g. 4821',
                  filled: true,
                  fillColor: MilkarColors.background,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: const BorderSide(color: MilkarColors.border),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: const BorderSide(color: MilkarColors.border),
                  ),
                ),
              ),
              const SizedBox(height: 10),
              ElevatedButton(
                onPressed: _isBusy ? null : _markPaid,
                child: Text(
                  s.paymentStatus == 'marked_paid'
                      ? 'Update Payment Ref'
                      : "I've Paid",
                ),
              ),
            ] else if (isDriver && s.paymentStatus != 'confirmed') ...[
              ElevatedButton(
                onPressed: _isBusy ? null : _confirmReceived,
                child: const Text('Confirm Received'),
              ),
            ],

            // Open dispute resolution controls
            if (view.latestDispute != null &&
                view.latestDispute!.status == 'open') ...[
              const SizedBox(height: 12),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: MilkarColors.warning.withValues(alpha: 0.08),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: MilkarColors.warning.withValues(alpha: 0.25),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Open Dispute: ${view.latestDispute!.reason}',
                      style: textTheme.bodySmall?.copyWith(
                        color: MilkarColors.warning,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    Text(
                      'Planned ${view.latestDispute!.plannedDistanceKm} km vs GPS ${view.latestDispute!.actualDistanceKm} km',
                      style: textTheme.bodySmall,
                    ),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 8,
                      children: [
                        OutlinedButton(
                          onPressed: _isBusy
                              ? null
                              : () => _resolveDispute('adjust'),
                          style: OutlinedButton.styleFrom(
                            minimumSize: Size.zero,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 6,
                            ),
                            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                          ),
                          child: const Text('Resolve: Adjust'),
                        ),
                        OutlinedButton(
                          onPressed: _isBusy
                              ? null
                              : () => _resolveDispute('no_change'),
                          style: OutlinedButton.styleFrom(
                            minimumSize: Size.zero,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 6,
                            ),
                            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                          ),
                          child: const Text('No Change'),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],

            const SizedBox(height: 8),
            Center(
              child: TextButton(
                onPressed: () =>
                    setState(() => _showDisputeForm = !_showDisputeForm),
                style: TextButton.styleFrom(
                  foregroundColor: MilkarColors.textSecondary,
                  visualDensity: VisualDensity.compact,
                ),
                child: const Text('Raise GPS Dispute'),
              ),
            ),

            if (_showDisputeForm) ...[
              const SizedBox(height: 8),
              Wrap(
                spacing: 6,
                runSpacing: 6,
                children: _disputeReasons
                    .map(
                      (r) => ChoiceChip(
                        label: Text(r),
                        selected: _disputeReason == r,
                        selectedColor: MilkarColors.mint,
                        onSelected: (_) => setState(() => _disputeReason = r),
                      ),
                    )
                    .toList(),
              ),
              const SizedBox(height: 8),
              TextField(
                controller: _distanceController,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                decoration: InputDecoration(
                  labelText: 'Claimed GPS distance (km)',
                  filled: true,
                  fillColor: MilkarColors.background,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: const BorderSide(color: MilkarColors.border),
                  ),
                ),
              ),
              const SizedBox(height: 8),
              OutlinedButton(
                onPressed: _isBusy ? null : _raiseDispute,
                style: OutlinedButton.styleFrom(
                  minimumSize: const Size(double.infinity, 42),
                ),
                child: const Text('Submit Dispute'),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _BreakdownRow extends StatelessWidget {
  const _BreakdownRow({
    required this.label,
    required this.value,
    this.isSubtle = false,
  });

  final String label;
  final String value;
  final bool isSubtle;

  @override
  Widget build(BuildContext context) {
    final style = Theme.of(context).textTheme.bodySmall?.copyWith(
      color: isSubtle ? MilkarColors.textSecondary : MilkarColors.textPrimary,
      fontWeight: isSubtle ? FontWeight.w400 : FontWeight.w600,
    );
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Row(
        children: [
          Expanded(
            child: Text(label, style: style),
          ),
          const SizedBox(width: 8),
          Text(value, style: style),
        ],
      ),
    );
  }
}
