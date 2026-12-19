// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:hopalong_client/hopalong_client.dart';

import '../client.dart';
import '../theme/milkar_theme.dart';
import 'milkar_card.dart';

/// Bottom sheet to save a rider's Mon-Fri Morning Autopilot schedule.
class AutopilotPlanSheet extends StatefulWidget {
  const AutopilotPlanSheet({
    super.key,
    required this.riderUserId,
    required this.initialFrom,
    required this.initialTo,
    required this.initialMinutes,
    required this.initialFlex,
    required this.initialVehiclePref,
    required this.initialWomenOnly,
    required this.onSaved,
  });

  final int riderUserId;
  final String initialFrom;
  final String initialTo;
  final int initialMinutes;
  final int initialFlex;
  final String initialVehiclePref;
  final bool initialWomenOnly;
  final ValueChanged<RecurringRidePlan> onSaved;

  @override
  State<AutopilotPlanSheet> createState() => _AutopilotPlanSheetState();
}

class _AutopilotPlanSheetState extends State<AutopilotPlanSheet> {
  String _repeatDays = 'Mon,Tue,Wed,Thu,Fri';
  late bool _womenOnly;
  bool _isBusy = false;
  String? _errorText;

  static const _dayPresets = [
    'Mon,Tue,Wed,Thu,Fri',
    'Mon,Wed,Fri',
    'Mon,Tue,Wed,Thu,Fri,Sat',
  ];

  @override
  void initState() {
    super.initState();
    _womenOnly = widget.initialWomenOnly;
  }

  String _formatTime(int mins) {
    final h = (mins ~/ 60).toString().padLeft(2, '0');
    final m = (mins % 60).toString().padLeft(2, '0');
    return '$h:$m';
  }

  Future<void> _save() async {
    setState(() {
      _isBusy = true;
      _errorText = null;
    });
    try {
      final plan = await client.ride.saveRecurringPlan(
        riderUserId: widget.riderUserId,
        fromStop: widget.initialFrom,
        toStop: widget.initialTo,
        preferredMinutes: widget.initialMinutes,
        flexMinutes: widget.initialFlex,
        repeatDays: _repeatDays,
        vehiclePref: widget.initialVehiclePref,
        womenOnlyOnly: _womenOnly,
      );
      if (!mounted) return;
      widget.onSaved(plan);
      Navigator.of(context).pop();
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
        _errorText = 'Could not save autopilot plan.';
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
            Text('Save Daily Autopilot', style: textTheme.titleLarge),
            const SizedBox(height: 4),
            Text(
              '${widget.initialFrom} → ${widget.initialTo} · ${_formatTime(widget.initialMinutes)} (±${widget.initialFlex} min)',
              style: textTheme.bodyMedium,
            ),
            const SizedBox(height: 16),
            Text('Repeat days', style: textTheme.titleSmall),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: _dayPresets.map((preset) {
                final selected = _repeatDays == preset;
                final label = preset == 'Mon,Tue,Wed,Thu,Fri'
                    ? 'Mon–Fri'
                    : (preset == 'Mon,Wed,Fri' ? 'Mon / Wed / Fri' : 'Mon–Sat');
                return ChoiceChip(
                  label: Text(label),
                  selected: selected,
                  selectedColor: MilkarColors.mint,
                  backgroundColor: MilkarColors.background,
                  side: BorderSide(
                    color: selected
                        ? MilkarColors.primary
                        : MilkarColors.border,
                  ),
                  labelStyle: textTheme.bodySmall?.copyWith(
                    color: selected
                        ? MilkarColors.primary
                        : MilkarColors.textSecondary,
                    fontWeight: FontWeight.w600,
                  ),
                  onSelected: (_) => setState(() => _repeatDays = preset),
                );
              }).toList(),
            ),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
              decoration: BoxDecoration(
                color: MilkarColors.background,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: MilkarColors.border),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      'Women drivers only',
                      style: textTheme.titleSmall,
                    ),
                  ),
                  Switch(
                    value: _womenOnly,
                    activeThumbColor: MilkarColors.primary,
                    onChanged: (v) => setState(() => _womenOnly = v),
                  ),
                ],
              ),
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
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _isBusy ? null : _save,
              child: Text(_isBusy ? 'Saving...' : 'Save Autopilot Schedule'),
            ),
          ],
        ),
      ),
    );
  }
}
