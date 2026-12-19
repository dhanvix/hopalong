// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:hopalong_client/hopalong_client.dart';

import '../theme/milkar_theme.dart';

/// Displays an exact verified or submitted document badge consistently across
/// Profile, Digital ID Card, and Driver Compare views.
class DocumentBadgeChip extends StatelessWidget {
  const DocumentBadgeChip({
    super.key,
    required this.item,
  });

  final DocumentBadgeItem item;

  bool get _isVerified => item.status == 'verified';

  @override
  Widget build(BuildContext context) {
    final backgroundColor = _isVerified
        ? MilkarColors.mint
        : MilkarColors.warning.withValues(alpha: 0.11);
    final foregroundColor = _isVerified
        ? MilkarColors.primary
        : MilkarColors.warning;
    final borderColor = _isVerified
        ? MilkarColors.primary.withValues(alpha: 0.14)
        : MilkarColors.warning.withValues(alpha: 0.24);
    final icon = _isVerified
        ? Icons.check_circle_rounded
        : Icons.schedule_rounded;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: borderColor),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 15, color: foregroundColor),
          const SizedBox(width: 6),
          Flexible(
            child: Text(
              '${item.documentName} · ${item.sourceLabel}',
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: foregroundColor,
                fontWeight: FontWeight.w600,
                fontSize: 12,
              ),
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }
}
