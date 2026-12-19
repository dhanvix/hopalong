// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:hopalong_client/hopalong_client.dart';

import '../client.dart';
import '../theme/milkar_theme.dart';
import 'milkar_card.dart';

/// Modal bottom sheet with 2-card choice:
/// 1) DigiLocker (Demo) — clearly simulated synthetic consent
/// 2) Manual Upload (No DigiLocker) — masked refs only, zero raw IDs stored
class VerifyIdentitySheet extends StatefulWidget {
  const VerifyIdentitySheet({
    super.key,
    required this.user,
    required this.verification,
    required this.onUpdated,
  });

  final AppUser user;
  final VerificationRecord? verification;
  final ValueChanged<UserTrustProfile> onUpdated;

  @override
  State<VerifyIdentitySheet> createState() => _VerifyIdentitySheetState();
}

enum _VerifyView { choice, digilocker, manual }

class _VerifyIdentitySheetState extends State<VerifyIdentitySheet> {
  _VerifyView _view = _VerifyView.choice;
  bool _includeVehicleDocs = false;

  String _aadhaarMode = 'offline_ekyc';
  late final TextEditingController _aadhaarLast4Controller;
  late final TextEditingController _dlController;
  late final TextEditingController _rcController;
  bool _selfieConfirmed = true;

  bool _isBusy = false;
  String? _errorText;

  @override
  void initState() {
    super.initState();
    _includeVehicleDocs = widget.user.rolePreference != 'rider';
    _aadhaarLast4Controller = TextEditingController(
      text: widget.verification?.maskedAadhaarLast4 ?? '',
    );
    _dlController = TextEditingController(
      text: widget.verification?.dlNumberMasked ?? '',
    );
    _rcController = TextEditingController(
      text: widget.verification?.rcNumberMasked ?? '',
    );
    _selfieConfirmed = widget.verification?.selfieVerified ?? true;
  }

  @override
  void dispose() {
    _aadhaarLast4Controller.dispose();
    _dlController.dispose();
    _rcController.dispose();
    super.dispose();
  }

  Future<void> _submitDigiLocker() async {
    final userId = widget.user.id;
    if (userId == null) return;
    setState(() {
      _isBusy = true;
      _errorText = null;
    });
    try {
      final updated = await client.appUser.submitDigiLockerDemo(
        userId,
        _includeVehicleDocs,
      );
      if (!mounted) return;
      widget.onUpdated(updated);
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
        _errorText = 'Could not complete demo verification.';
      });
    }
  }

  Future<void> _submitManual() async {
    final userId = widget.user.id;
    if (userId == null) return;
    setState(() {
      _isBusy = true;
      _errorText = null;
    });
    try {
      final updated = await client.appUser.submitManualVerification(
        userId,
        _aadhaarMode,
        _aadhaarLast4Controller.text.trim(),
        _dlController.text.trim().isEmpty ? null : _dlController.text.trim(),
        _rcController.text.trim().isEmpty ? null : _rcController.text.trim(),
        _selfieConfirmed,
      );
      if (!mounted) return;
      widget.onUpdated(updated);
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
        _errorText = 'Could not save verification submission.';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final bottomInset = MediaQuery.of(context).viewInsets.bottom;

    return SafeArea(
      child: SingleChildScrollView(
        padding: EdgeInsets.fromLTRB(20, 4, 20, 24 + bottomInset),
        child: switch (_view) {
          _VerifyView.choice => _buildChoiceView(context),
          _VerifyView.digilocker => _buildDigiLockerView(context),
          _VerifyView.manual => _buildManualView(context),
        },
      ),
    );
  }

  Widget _buildChoiceView(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Verify Identity', style: textTheme.titleLarge),
        const SizedBox(height: 4),
        Text(
          'Choose how you want to add document checks.',
          style: textTheme.bodyMedium,
        ),
        const SizedBox(height: 16),
        _ChoiceCard(
          icon: Icons.verified_user_outlined,
          title: 'DigiLocker (Demo)',
          subtitle: 'Instant consent flow using synthetic data.',
          badgeLabel: 'Simulated Demo — Synthetic Data',
          onTap: () => setState(() => _view = _VerifyView.digilocker),
        ),
        const SizedBox(height: 12),
        _ChoiceCard(
          icon: Icons.upload_file_outlined,
          title: 'Manual Upload (No DigiLocker)',
          subtitle: 'Offline e-KYC or masked refs only. Never raw Aadhaar.',
          badgeLabel: 'Pending Review',
          isPendingStyle: true,
          onTap: () => setState(() => _view = _VerifyView.manual),
        ),
      ],
    );
  }

  Widget _buildDigiLockerView(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _BackHeader(
          title: 'DigiLocker (Demo)',
          onBack: () => setState(() {
            _view = _VerifyView.choice;
            _errorText = null;
          }),
        ),
        const SizedBox(height: 10),
        MilkarPill(
          label: 'Simulated Demo — Synthetic Data',
          icon: Icons.science_outlined,
          backgroundColor: MilkarColors.warning.withValues(alpha: 0.1),
          foregroundColor: MilkarColors.warning,
        ),
        const SizedBox(height: 12),
        Text(
          'Simulates verified Aadhaar and selfie checks using masked synthetic references.',
          style: textTheme.bodyMedium,
        ),
        const SizedBox(height: 14),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
          decoration: BoxDecoration(
            color: MilkarColors.background,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: MilkarColors.border),
          ),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Include Driving License & RC',
                      style: textTheme.titleSmall,
                    ),
                    Text(
                      'For car or bike drivers.',
                      style: textTheme.bodySmall,
                    ),
                  ],
                ),
              ),
              Switch(
                value: _includeVehicleDocs,
                activeThumbColor: MilkarColors.primary,
                onChanged: (value) {
                  setState(() => _includeVehicleDocs = value);
                },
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
          onPressed: _isBusy ? null : _submitDigiLocker,
          child: Text(_isBusy ? 'Verifying...' : 'Simulate DigiLocker Consent'),
        ),
      ],
    );
  }

  Widget _buildManualView(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _BackHeader(
          title: 'Manual Upload',
          onBack: () => setState(() {
            _view = _VerifyView.choice;
            _errorText = null;
          }),
        ),
        const SizedBox(height: 6),
        Text(
          'Only masked last-4 references are stored — never raw Aadhaar numbers or ID photos.',
          style: textTheme.bodySmall,
        ),
        const SizedBox(height: 14),
        Row(
          children: [
            Expanded(
              child: _ModePill(
                label: 'Offline e-KYC',
                isSelected: _aadhaarMode == 'offline_ekyc',
                onTap: () => setState(() => _aadhaarMode = 'offline_ekyc'),
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: _ModePill(
                label: 'Masked Photo',
                isSelected: _aadhaarMode == 'masked_photo',
                onTap: () => setState(() => _aadhaarMode = 'masked_photo'),
              ),
            ),
          ],
        ),
        const SizedBox(height: 14),
        TextField(
          controller: _aadhaarLast4Controller,
          keyboardType: TextInputType.number,
          maxLength: 4,
          decoration: _inputDecoration(
            label: 'Aadhaar last 4 digits',
            hint: 'e.g. 4821',
          ).copyWith(counterText: ''),
        ),
        const SizedBox(height: 12),
        TextField(
          controller: _dlController,
          textCapitalization: TextCapitalization.characters,
          decoration: _inputDecoration(
            label: 'Driving License (optional, masked)',
            hint: 'e.g. TS09••••3109',
          ),
        ),
        const SizedBox(height: 12),
        TextField(
          controller: _rcController,
          textCapitalization: TextCapitalization.characters,
          decoration: _inputDecoration(
            label: 'Vehicle RC (optional, masked)',
            hint: 'e.g. TS07••••2094',
          ),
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
              const Icon(
                Icons.face_retouching_natural_outlined,
                color: MilkarColors.primary,
                size: 20,
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  'Live Selfie check completed',
                  style: textTheme.titleSmall,
                ),
              ),
              Switch(
                value: _selfieConfirmed,
                activeThumbColor: MilkarColors.primary,
                onChanged: (value) => setState(() => _selfieConfirmed = value),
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
        const SizedBox(height: 18),
        ElevatedButton(
          onPressed: _isBusy ? null : _submitManual,
          child: Text(_isBusy ? 'Submitting...' : 'Submit Checks'),
        ),
      ],
    );
  }

  InputDecoration _inputDecoration({
    required String label,
    required String hint,
  }) {
    return InputDecoration(
      labelText: label,
      hintText: hint,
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
    );
  }
}

class _ChoiceCard extends StatelessWidget {
  const _ChoiceCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.badgeLabel,
    required this.onTap,
    this.isPendingStyle = false,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final String badgeLabel;
  final bool isPendingStyle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Material(
      color: MilkarColors.background,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: MilkarColors.border),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              MilkarIconBadge(icon: icon, size: 42, iconSize: 20),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: textTheme.titleSmall),
                    const SizedBox(height: 4),
                    Text(subtitle, style: textTheme.bodySmall),
                    const SizedBox(height: 10),
                    MilkarPill(
                      label: badgeLabel,
                      backgroundColor: isPendingStyle
                          ? MilkarColors.warning.withValues(alpha: 0.1)
                          : MilkarColors.mint,
                      foregroundColor: isPendingStyle
                          ? MilkarColors.warning
                          : MilkarColors.primary,
                    ),
                  ],
                ),
              ),
              const Icon(
                Icons.chevron_right_rounded,
                color: MilkarColors.textSecondary,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _BackHeader extends StatelessWidget {
  const _BackHeader({required this.title, required this.onBack});

  final String title;
  final VoidCallback onBack;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        IconButton(
          onPressed: onBack,
          visualDensity: VisualDensity.compact,
          padding: EdgeInsets.zero,
          constraints: const BoxConstraints(),
          icon: const Icon(
            Icons.arrow_back_rounded,
            color: MilkarColors.textPrimary,
            size: 20,
          ),
        ),
        const SizedBox(width: 10),
        Text(title, style: Theme.of(context).textTheme.titleLarge),
      ],
    );
  }
}

class _ModePill extends StatelessWidget {
  const _ModePill({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: isSelected ? MilkarColors.mint : MilkarColors.background,
      borderRadius: BorderRadius.circular(12),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 10),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: isSelected ? MilkarColors.primary : MilkarColors.border,
            ),
          ),
          child: Center(
            child: Text(
              label,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: isSelected
                    ? MilkarColors.primary
                    : MilkarColors.textSecondary,
                fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
