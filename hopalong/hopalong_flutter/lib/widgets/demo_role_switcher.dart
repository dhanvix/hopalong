// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../models/demo_role.dart';
import '../theme/milkar_theme.dart';
import 'milkar_card.dart';

/// Compact top-right chip that opens a clean Demo Role switcher sheet.
class DemoRoleSwitcherChip extends StatelessWidget {
  const DemoRoleSwitcherChip({
    super.key,
    required this.selectedRole,
    required this.onRoleChanged,
  });

  final DemoRole selectedRole;
  final ValueChanged<DemoRole> onRoleChanged;

  void _openSheet(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      builder: (sheetContext) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 4, 20, 24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Demo Role',
                  style: Theme.of(sheetContext).textTheme.titleLarge,
                ),
                const SizedBox(height: 4),
                Text(
                  'Preview MRCET corridor views.',
                  style: Theme.of(sheetContext).textTheme.bodyMedium,
                ),
                const SizedBox(height: 16),
                ...DemoRole.values.map((role) {
                  final isSelected = role == selectedRole;
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: _RoleOptionTile(
                      role: role,
                      isSelected: isSelected,
                      onTap: () {
                        Navigator.of(sheetContext).pop();
                        onRoleChanged(role);
                      },
                    ),
                  );
                }),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Material(
      color: MilkarColors.surface,
      borderRadius: BorderRadius.circular(999),
      child: InkWell(
        onTap: () => _openSheet(context),
        borderRadius: BorderRadius.circular(999),
        child: Container(
          padding: const EdgeInsets.fromLTRB(10, 6, 8, 6),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(999),
            border: Border.all(color: MilkarColors.border),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 20,
                height: 20,
                alignment: Alignment.center,
                decoration: const BoxDecoration(
                  color: MilkarColors.mint,
                  shape: BoxShape.circle,
                ),
                child: Text(
                  selectedRole.initials,
                  style: const TextStyle(
                    fontSize: 9,
                    fontWeight: FontWeight.w700,
                    color: MilkarColors.primary,
                  ),
                ),
              ),
              const SizedBox(width: 6),
              Text(
                'Demo: ${selectedRole.shortName}',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: MilkarColors.textPrimary,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(width: 2),
              const Icon(
                Icons.keyboard_arrow_down_rounded,
                size: 16,
                color: MilkarColors.textSecondary,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _RoleOptionTile extends StatelessWidget {
  const _RoleOptionTile({
    required this.role,
    required this.isSelected,
    required this.onTap,
  });

  final DemoRole role;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: isSelected ? MilkarColors.mint : MilkarColors.background,
      borderRadius: BorderRadius.circular(14),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(14),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
              color: isSelected ? MilkarColors.primary : MilkarColors.border,
            ),
          ),
          child: Row(
            children: [
              Container(
                width: 38,
                height: 38,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: isSelected ? MilkarColors.primary : MilkarColors.mint,
                  shape: BoxShape.circle,
                ),
                child: Text(
                  role.initials,
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: isSelected ? Colors.white : MilkarColors.primary,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      role.menuLabel,
                      style: Theme.of(context).textTheme.titleSmall,
                    ),
                    const SizedBox(height: 2),
                    Text(
                      role.route,
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ],
                ),
              ),
              if (role.womenOnly && !isSelected)
                const Padding(
                  padding: EdgeInsets.only(right: 6),
                  child: MilkarPill(label: 'Women'),
                ),
              if (isSelected)
                const Icon(
                  Icons.check_circle_rounded,
                  size: 20,
                  color: MilkarColors.primary,
                ),
            ],
          ),
        ),
      ),
    );
  }
}
