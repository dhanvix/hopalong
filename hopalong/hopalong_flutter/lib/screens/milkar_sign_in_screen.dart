// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:hopalong_client/hopalong_client.dart';

import '../client.dart';
import '../theme/milkar_theme.dart';
import '../widgets/milkar_card.dart';

/// Calm Phone OTP / Gmail welcome screen preview with "Back to App".
class MilkarSignInScreen extends StatefulWidget {
  const MilkarSignInScreen({
    super.key,
    required this.onSignedIn,
  });

  final ValueChanged<UserTrustProfile> onSignedIn;

  @override
  State<MilkarSignInScreen> createState() => _MilkarSignInScreenState();
}

class _MilkarSignInScreenState extends State<MilkarSignInScreen> {
  String _channel = 'phone';
  final _identifierController = TextEditingController();
  final _nameController = TextEditingController();
  final _otpController = TextEditingController();
  String _rolePreference = 'rider';

  OtpRequestResponse? _otpResponse;
  bool _isBusy = false;
  String? _errorText;

  @override
  void dispose() {
    _identifierController.dispose();
    _nameController.dispose();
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
    });
  }

  Future<void> _sendDemoOtp() async {
    final identifier = _identifierController.text.trim();
    if (identifier.isEmpty) {
      setState(() {
        _errorText = _channel == 'phone'
            ? 'Enter a phone number.'
            : 'Enter a Gmail or org email.';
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
        _errorText = 'Could not request demo OTP.';
      });
    }
  }

  Future<void> _continue() async {
    final code = _otpController.text.trim();
    if (code.length != 6) {
      setState(() => _errorText = 'Enter the 6-digit demo OTP.');
      return;
    }

    setState(() {
      _isBusy = true;
      _errorText = null;
    });
    try {
      final profile = await client.appUser.signInOrCreateByIdentifier(
        _identifierController.text.trim(),
        _nameController.text.trim(),
        _rolePreference,
      );
      final verified = await client.appUser.verifyOtp(
        profile.user.id!,
        _identifierController.text.trim(),
        _channel,
        code,
      );
      if (!mounted) return;
      widget.onSignedIn(verified);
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
        _errorText = 'Sign-in preview failed.';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          tooltip: 'Back to App',
          onPressed: () => Navigator.of(context).pop(),
          icon: const Icon(Icons.arrow_back_rounded),
        ),
        title: Text('Back to App', style: textTheme.titleMedium),
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 32),
          children: [
            Row(
              children: [
                Container(
                  width: 10,
                  height: 10,
                  decoration: const BoxDecoration(
                    color: MilkarColors.primary,
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: 8),
                Text('HopAlong', style: textTheme.titleLarge),
              ],
            ),
            const SizedBox(height: 20),
            Text(
              'Daily rides with verified peers.',
              style: textTheme.headlineSmall?.copyWith(fontSize: 26),
            ),
            const SizedBox(height: 6),
            Text(
              'Sign in with Phone OTP or your Gmail / campus email.',
              style: textTheme.bodyMedium,
            ),
            const SizedBox(height: 24),
            MilkarCard(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: _ChoicePill(
                          label: 'Phone OTP',
                          isSelected: _channel == 'phone',
                          onTap: () => _switchChannel('phone'),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: _ChoicePill(
                          label: 'Gmail / Org',
                          isSelected: _channel == 'email',
                          onTap: () => _switchChannel('email'),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  TextField(
                    controller: _identifierController,
                    keyboardType: _channel == 'phone'
                        ? TextInputType.phone
                        : TextInputType.emailAddress,
                    decoration: _inputDecoration(
                      label: _channel == 'phone'
                          ? 'Mobile number'
                          : 'Gmail or campus email',
                      hint: _channel == 'phone'
                          ? '+91 98480 00000'
                          : 'you@mrcet.ac.in',
                    ),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: _nameController,
                    decoration: _inputDecoration(
                      label: 'Name (for new accounts)',
                      hint: 'e.g. Ananya',
                    ),
                  ),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      _RoleChip(
                        label: 'Rider',
                        isSelected: _rolePreference == 'rider',
                        onTap: () => setState(() => _rolePreference = 'rider'),
                      ),
                      _RoleChip(
                        label: 'Car',
                        isSelected: _rolePreference == 'driver_car',
                        onTap: () =>
                            setState(() => _rolePreference = 'driver_car'),
                      ),
                      _RoleChip(
                        label: 'Bike',
                        isSelected: _rolePreference == 'driver_bike',
                        onTap: () =>
                            setState(() => _rolePreference = 'driver_bike'),
                      ),
                    ],
                  ),
                  if (_otpResponse != null) ...[
                    const SizedBox(height: 14),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 10,
                      ),
                      decoration: BoxDecoration(
                        color: MilkarColors.mint,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: Text(
                              'Demo OTP: ${_otpResponse!.demoOtpCode}',
                              style: textTheme.bodySmall?.copyWith(
                                color: MilkarColors.primary,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                          TextButton(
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
                      decoration: _inputDecoration(
                        label: '6-digit OTP',
                        hint: 'Enter code',
                      ).copyWith(counterText: ''),
                    ),
                  ],
                  if (_errorText != null) ...[
                    const SizedBox(height: 10),
                    MilkarPill(
                      label: _errorText!,
                      icon: Icons.info_outline_rounded,
                      backgroundColor: MilkarColors.warning.withValues(
                        alpha: 0.1,
                      ),
                      foregroundColor: MilkarColors.warning,
                    ),
                  ],
                  const SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: _isBusy
                        ? null
                        : (_otpResponse == null ? _sendDemoOtp : _continue),
                    child: Text(
                      _isBusy
                          ? 'Please wait...'
                          : (_otpResponse == null
                                ? 'Send Demo OTP'
                                : 'Continue'),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Center(
              child: TextButton(
                onPressed: () => Navigator.of(context).pop(),
                child: const Text('Back to App'),
              ),
            ),
          ],
        ),
      ),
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

class _ChoicePill extends StatelessWidget {
  const _ChoicePill({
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

class _RoleChip extends StatelessWidget {
  const _RoleChip({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return ChoiceChip(
      label: Text(label),
      selected: isSelected,
      selectedColor: MilkarColors.mint,
      backgroundColor: MilkarColors.background,
      side: BorderSide(
        color: isSelected ? MilkarColors.primary : MilkarColors.border,
      ),
      labelStyle: Theme.of(context).textTheme.bodySmall?.copyWith(
        color: isSelected ? MilkarColors.primary : MilkarColors.textSecondary,
        fontWeight: FontWeight.w600,
      ),
      onSelected: (_) => onTap(),
    );
  }
}
