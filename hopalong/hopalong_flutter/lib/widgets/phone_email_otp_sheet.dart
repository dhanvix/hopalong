// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:hopalong_client/hopalong_client.dart';

import '../client.dart';
import '../theme/milkar_theme.dart';
import 'milkar_card.dart';

/// Modal bottom sheet for linking or verifying a Phone OTP or Gmail/Org Email.
class PhoneEmailOtpSheet extends StatefulWidget {
  const PhoneEmailOtpSheet({
    super.key,
    required this.user,
    required this.onVerified,
  });

  final AppUser user;
  final ValueChanged<UserTrustProfile> onVerified;

  @override
  State<PhoneEmailOtpSheet> createState() => _PhoneEmailOtpSheetState();
}

class _PhoneEmailOtpSheetState extends State<PhoneEmailOtpSheet> {
  String _channel = 'phone';
  late final TextEditingController _identifierController;
  final _otpController = TextEditingController();

  OtpRequestResponse? _otpResponse;
  bool _isBusy = false;
  String? _errorText;

  @override
  void initState() {
    super.initState();
    _identifierController = TextEditingController(text: widget.user.phone);
  }

  @override
  void dispose() {
    _identifierController.dispose();
    _otpController.dispose();
    super.dispose();
  }

  void _switchChannel(String channel) {
    if (_channel == channel) return;
    setState(() {
      _channel = channel;
      _otpResponse = null;
      _otpController.clear();
      _errorText = null;
      _identifierController.text = channel == 'phone'
          ? widget.user.phone
          : widget.user.email;
    });
  }

  Future<void> _sendOtp() async {
    final identifier = _identifierController.text.trim();
    if (identifier.isEmpty) {
      setState(() {
        _errorText = _channel == 'phone'
            ? 'Enter a phone number.'
            : 'Enter an email address.';
      });
      return;
    }

    setState(() {
      _isBusy = true;
      _errorText = null;
    });

    try {
      final response = await client.appUser.requestOtp(identifier, _channel);
      if (!mounted) return;
      setState(() {
        _otpResponse = response;
        _otpController.clear();
        _isBusy = false;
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
        _errorText = 'Could not send OTP right now.';
      });
    }
  }

  Future<void> _verifyOtp() async {
    final userId = widget.user.id;
    if (userId == null) return;
    final code = _otpController.text.trim();
    if (code.length != 6) {
      setState(() => _errorText = 'Enter the 6-digit OTP code.');
      return;
    }

    setState(() {
      _isBusy = true;
      _errorText = null;
    });

    try {
      final updated = await client.appUser.verifyOtp(
        userId,
        _identifierController.text.trim(),
        _channel,
        code,
      );
      if (!mounted) return;
      widget.onVerified(updated);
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
        _errorText = 'Verification failed. Try again.';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final bottomInset = MediaQuery.of(context).viewInsets.bottom;

    return SafeArea(
      child: SingleChildScrollView(
        padding: EdgeInsets.fromLTRB(20, 4, 20, 24 + bottomInset),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Login / Link Contact', style: textTheme.titleLarge),
            const SizedBox(height: 4),
            Text(
              'Verify your phone or campus email with a demo OTP.',
              style: textTheme.bodyMedium,
            ),
            const SizedBox(height: 16),
            _SegmentedTabs(
              leftLabel: 'Phone OTP',
              rightLabel: 'Gmail / Org Email',
              isLeftSelected: _channel == 'phone',
              onChanged: (isLeft) => _switchChannel(isLeft ? 'phone' : 'email'),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _identifierController,
              keyboardType: _channel == 'phone'
                  ? TextInputType.phone
                  : TextInputType.emailAddress,
              decoration: InputDecoration(
                labelText: _channel == 'phone'
                    ? 'Mobile number'
                    : 'Campus or Gmail address',
                hintText: _channel == 'phone'
                    ? '+91 98480 11201'
                    : 'you@mrcet.ac.in',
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
            if (_otpResponse != null) ...[
              const SizedBox(height: 12),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 10,
                ),
                decoration: BoxDecoration(
                  color: MilkarColors.mint,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: MilkarColors.primary.withValues(alpha: 0.2),
                  ),
                ),
                child: Row(
                  children: [
                    const Icon(
                      Icons.science_outlined,
                      size: 16,
                      color: MilkarColors.primary,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        'Demo OTP: ${_otpResponse!.demoOtpCode}',
                        style: textTheme.bodySmall?.copyWith(
                          color: MilkarColors.primary,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 0.6,
                        ),
                      ),
                    ),
                    TextButton(
                      style: TextButton.styleFrom(
                        foregroundColor: MilkarColors.primary,
                        padding: const EdgeInsets.symmetric(horizontal: 8),
                        minimumSize: Size.zero,
                        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      ),
                      onPressed: () {
                        _otpController.text = _otpResponse!.demoOtpCode;
                      },
                      child: const Text('Fill'),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: _otpController,
                keyboardType: TextInputType.number,
                maxLength: 6,
                decoration: InputDecoration(
                  counterText: '',
                  labelText: '6-digit OTP',
                  hintText: 'Enter code',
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
            const SizedBox(height: 18),
            ElevatedButton(
              onPressed: _isBusy
                  ? null
                  : (_otpResponse == null ? _sendOtp : _verifyOtp),
              child: Text(
                _isBusy
                    ? 'Please wait...'
                    : (_otpResponse == null ? 'Send Demo OTP' : 'Verify OTP'),
              ),
            ),
            if (_otpResponse != null) ...[
              const SizedBox(height: 8),
              Center(
                child: TextButton(
                  onPressed: _isBusy ? null : _sendOtp,
                  child: const Text('Resend code'),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _SegmentedTabs extends StatelessWidget {
  const _SegmentedTabs({
    required this.leftLabel,
    required this.rightLabel,
    required this.isLeftSelected,
    required this.onChanged,
  });

  final String leftLabel;
  final String rightLabel;
  final bool isLeftSelected;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: MilkarColors.background,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: MilkarColors.border),
      ),
      child: Row(
        children: [
          Expanded(
            child: _SegmentButton(
              label: leftLabel,
              isSelected: isLeftSelected,
              onTap: () => onChanged(true),
            ),
          ),
          Expanded(
            child: _SegmentButton(
              label: rightLabel,
              isSelected: !isLeftSelected,
              onTap: () => onChanged(false),
            ),
          ),
        ],
      ),
    );
  }
}

class _SegmentButton extends StatelessWidget {
  const _SegmentButton({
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
      color: isSelected ? MilkarColors.surface : Colors.transparent,
      borderRadius: BorderRadius.circular(9),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(9),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 10),
          child: Center(
            child: Text(
              label,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: isSelected
                    ? MilkarColors.textPrimary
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
