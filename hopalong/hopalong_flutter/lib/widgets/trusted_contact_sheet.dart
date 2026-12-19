// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:hopalong_client/hopalong_client.dart';

import '../client.dart';
import '../theme/milkar_theme.dart';
import 'milkar_card.dart';

/// Modal bottom sheet for editing the SOS Trusted Contact.
class TrustedContactSheet extends StatefulWidget {
  const TrustedContactSheet({
    super.key,
    required this.user,
    required this.onSaved,
  });

  final AppUser user;
  final ValueChanged<UserTrustProfile> onSaved;

  @override
  State<TrustedContactSheet> createState() => _TrustedContactSheetState();
}

class _TrustedContactSheetState extends State<TrustedContactSheet> {
  late final TextEditingController _nameController;
  late final TextEditingController _phoneController;
  bool _isBusy = false;
  String? _errorText;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(
      text: widget.user.emergencyContactName,
    );
    _phoneController = TextEditingController(
      text: widget.user.emergencyContactPhone,
    );
  }

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    final userId = widget.user.id;
    if (userId == null) return;
    setState(() {
      _isBusy = true;
      _errorText = null;
    });

    try {
      final updated = await client.appUser.updateSafetySettings(
        userId,
        widget.user.womenOnlyPreference,
        _nameController.text.trim(),
        _phoneController.text.trim(),
      );
      if (!mounted) return;
      widget.onSaved(updated);
      Navigator.of(context).pop();
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _isBusy = false;
        _errorText = 'Could not save trusted contact.';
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
            Row(
              children: [
                Container(
                  width: 34,
                  height: 34,
                  decoration: BoxDecoration(
                    color: MilkarColors.sos.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Icon(
                    Icons.sos_rounded,
                    size: 18,
                    color: MilkarColors.sos,
                  ),
                ),
                const SizedBox(width: 10),
                Text('Trusted Contact (SOS)', style: textTheme.titleLarge),
              ],
            ),
            const SizedBox(height: 6),
            Text(
              'Alerted only when you trigger SOS during a trip.',
              style: textTheme.bodyMedium,
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _nameController,
              decoration: InputDecoration(
                labelText: 'Contact name',
                hintText: 'e.g. Suresh Reddy',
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
            const SizedBox(height: 12),
            TextField(
              controller: _phoneController,
              keyboardType: TextInputType.phone,
              decoration: InputDecoration(
                labelText: 'Contact phone',
                hintText: '+91 98480 11200',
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
              onPressed: _isBusy ? null : _save,
              child: Text(_isBusy ? 'Saving...' : 'Save Contact'),
            ),
          ],
        ),
      ),
    );
  }
}
