// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:hopalong_client/hopalong_client.dart';

import '../client.dart';
import '../theme/milkar_theme.dart';
import 'milkar_card.dart';
import 'qr_code_view.dart';

/// Phase 6 & 7 Cost Split sheet:
/// - Primary Instant Checkout (Built-in Demo Gateway with server-side HMAC-SHA256)
/// - Secondary manual UPI QR + copyable ID/link tucked neatly underneath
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
  bool _showManualUpi = false;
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

  Future<void> _openInstantCheckout() async {
    final view = _view;
    final settlementId = view?.settlement.id;
    if (view == null || settlementId == null || _isBusy) return;

    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (_) => _DemoCheckoutModal(
        amountInr: view.settlement.totalTripFarePerPassenger,
        settlementId: settlementId,
        riderUserId: widget.currentUserId,
        onVerified: (updated) {
          if (!mounted) return;
          setState(() {
            _view = updated;
            _errorText = null;
            _statusMessage = 'Paid & Verified via Demo Checkout.';
          });
        },
      ),
    );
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
    final isPaidVerified = s.paymentStatus == 'confirmed';
    final statusBadgeLabel = s.gatewayStatus == 'paid_verified'
        ? 'Paid & Verified'
        : s.paymentStatus.replaceAll('_', ' ').toUpperCase();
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
                      Text(
                        'Cost Split & Checkout',
                        style: textTheme.titleLarge,
                      ),
                      Text(view.routeLabel, style: textTheme.bodySmall),
                    ],
                  ),
                ),
                MilkarPill(
                  label: statusBadgeLabel,
                  icon: isPaidVerified ? Icons.verified_rounded : null,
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

            // Receipt card when paid & verified via Demo Gateway
            if (s.gatewayStatus == 'paid_verified' &&
                s.gatewayPaymentId != null) ...[
              MilkarCard(
                padding: const EdgeInsets.all(14),
                child: Row(
                  children: [
                    const MilkarIconBadge(
                      icon: Icons.verified_rounded,
                      size: 38,
                      iconSize: 20,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Paid & Verified', style: textTheme.titleSmall),
                          Text(
                            'Receipt: ${s.gatewayPaymentId}',
                            style: textTheme.bodySmall,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),
            ],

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

            // Primary Instant Checkout button (rider, when not yet confirmed)
            if (isRider && !isPaidVerified) ...[
              ElevatedButton.icon(
                onPressed: _isBusy ? null : _openInstantCheckout,
                icon: const Icon(Icons.bolt_rounded, size: 18),
                label: Text(
                  'Pay ₹${s.totalTripFarePerPassenger.toStringAsFixed(2)} · Instant Checkout (Test)',
                ),
              ),
              const SizedBox(height: 6),
              Center(
                child: Text(
                  'Test payment — no real money charged.',
                  style: textTheme.bodySmall?.copyWith(
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ),
              const SizedBox(height: 10),
            ] else if (isDriver && !isPaidVerified) ...[
              ElevatedButton(
                onPressed: _isBusy ? null : _confirmReceived,
                child: const Text('Confirm Received'),
              ),
              const SizedBox(height: 10),
            ],

            // Secondary collapsible Manual UPI QR section
            InkWell(
              onTap: () => setState(() => _showManualUpi = !_showManualUpi),
              borderRadius: BorderRadius.circular(10),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 6),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      _showManualUpi
                          ? Icons.expand_less_rounded
                          : Icons.expand_more_rounded,
                      size: 18,
                      color: MilkarColors.textSecondary,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      'Or pay manually via UPI QR',
                      style: textTheme.bodySmall?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            if (_showManualUpi) ...[
              const SizedBox(height: 8),
              MilkarCard(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    QrCodeView(data: s.upiPayUri, size: 148),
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
                    if (isRider && !isPaidVerified) ...[
                      const SizedBox(height: 12),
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
                            borderSide: const BorderSide(
                              color: MilkarColors.border,
                            ),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: const BorderSide(
                              color: MilkarColors.border,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 8),
                      OutlinedButton(
                        onPressed: _isBusy ? null : _markPaid,
                        style: OutlinedButton.styleFrom(
                          minimumSize: const Size(double.infinity, 42),
                        ),
                        child: const Text("I've Paid (Manual)"),
                      ),
                    ],
                  ],
                ),
              ),
            ],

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

class _DemoCheckoutModal extends StatefulWidget {
  const _DemoCheckoutModal({
    required this.amountInr,
    required this.settlementId,
    required this.riderUserId,
    required this.onVerified,
  });

  final double amountInr;
  final int settlementId;
  final int riderUserId;
  final ValueChanged<CostSplitView> onVerified;

  @override
  State<_DemoCheckoutModal> createState() => _DemoCheckoutModalState();
}

class _DemoCheckoutModalState extends State<_DemoCheckoutModal> {
  String _method = 'UPI';
  bool _isProcessing = false;
  String? _errorText;

  Future<void> _pay() async {
    if (_isProcessing) return;
    setState(() {
      _isProcessing = true;
      _errorText = null;
    });
    try {
      final order = await client.settlement.createDemoCheckoutOrder(
        widget.settlementId,
        widget.riderUserId,
      );
      await Future<void>.delayed(const Duration(milliseconds: 700));
      final updated = await client.settlement.completeAndVerifyDemoPayment(
        widget.settlementId,
        widget.riderUserId,
        order.orderId,
        _method,
      );
      if (!mounted) return;
      widget.onVerified(updated);
      Navigator.of(context).pop();
    } on VerificationException catch (e) {
      if (!mounted) return;
      setState(() {
        _isProcessing = false;
        _errorText = e.message;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _isProcessing = false;
        _errorText = 'Checkout verification failed. Try again.';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 4, 20, 24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Instant Checkout (Test)', style: textTheme.titleLarge),
            const SizedBox(height: 4),
            Text(
              'Test payment — no real money charged.',
              style: textTheme.bodySmall?.copyWith(color: MilkarColors.warning),
            ),
            const SizedBox(height: 16),
            MilkarCard(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  Expanded(
                    child: Text('Amount to pay', style: textTheme.bodyMedium),
                  ),
                  Text(
                    '₹${widget.amountInr.toStringAsFixed(2)}',
                    style: textTheme.headlineSmall?.copyWith(
                      color: MilkarColors.primary,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),
            Row(
              children: [
                Expanded(
                  child: ChoiceChip(
                    label: const Center(child: Text('Simulated UPI')),
                    selected: _method == 'UPI',
                    selectedColor: MilkarColors.mint,
                    onSelected: (_) => setState(() => _method = 'UPI'),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: ChoiceChip(
                    label: const Center(child: Text('Simulated Card')),
                    selected: _method == 'Card',
                    selectedColor: MilkarColors.mint,
                    onSelected: (_) => setState(() => _method = 'Card'),
                  ),
                ),
              ],
            ),
            if (_errorText != null) ...[
              const SizedBox(height: 10),
              MilkarPill(
                label: _errorText!,
                icon: Icons.info_outline_rounded,
                backgroundColor: MilkarColors.warning.withValues(alpha: 0.1),
                foregroundColor: MilkarColors.warning,
              ),
            ],
            const SizedBox(height: 18),
            ElevatedButton(
              onPressed: _isProcessing ? null : _pay,
              child: _isProcessing
                  ? const Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        SizedBox(
                          width: 16,
                          height: 16,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: Colors.white,
                          ),
                        ),
                        SizedBox(width: 10),
                        Text('Verifying HMAC signature...'),
                      ],
                    )
                  : Text(
                      'Complete Test Payment · ₹${widget.amountInr.toStringAsFixed(2)}',
                    ),
            ),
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
