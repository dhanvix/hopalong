// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../theme/milkar_theme.dart';

/// White rounded card with thin border and generous whitespace.
class MilkarCard extends StatelessWidget {
  const MilkarCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(24),
  });

  final Widget child;
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: padding,
      decoration: BoxDecoration(
        color: MilkarColors.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: MilkarColors.border),
      ),
      child: child,
    );
  }
}

/// Soft mint icon badge used inside calm placeholder cards.
class MilkarIconBadge extends StatelessWidget {
  const MilkarIconBadge({
    super.key,
    required this.icon,
    this.size = 48,
    this.iconSize = 24,
  });

  final IconData icon;
  final double size;
  final double iconSize;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: MilkarColors.mint,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Icon(
        icon,
        color: MilkarColors.primary,
        size: iconSize,
      ),
    );
  }
}

/// Minimal pill badge using soft mint highlight.
class MilkarPill extends StatelessWidget {
  const MilkarPill({
    super.key,
    required this.label,
    this.icon,
    this.backgroundColor = MilkarColors.mint,
    this.foregroundColor = MilkarColors.primary,
  });

  final String label;
  final IconData? icon;
  final Color backgroundColor;
  final Color foregroundColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: 14, color: foregroundColor),
            const SizedBox(width: 5),
          ],
          Flexible(
            child: Text(
              label,
              overflow: TextOverflow.ellipsis,
              maxLines: 1,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: foregroundColor,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
