import 'package:flutter/material.dart';
import 'package:daftare/core/constants/app_strings.dart';
import 'package:daftare/core/theme/ui.dart';
import 'package:daftare/features/settings/presentation/widgets/settings_action_row.dart';

class SettingsAccountSection extends StatelessWidget {
  const SettingsAccountSection({
    required this.onLogout,
    required this.onDeleteAccount,
    super.key,
  });

  final VoidCallback onLogout;
  final VoidCallback onDeleteAccount;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(AppStrings.accountSection, style: UI.typography.titleSmall),
        const SizedBox(height: 12),
        SettingsActionRow(
          label: AppStrings.logout,
          icon: Icons.logout,
          onTap: onLogout,
        ),
        const SizedBox(height: 12),
        SettingsActionRow(
          label: AppStrings.deleteAccount,
          icon: Icons.delete_outline,
          foreground: AppColors.accent,
          onTap: onDeleteAccount,
        ),
        const SizedBox(height: 8),
        Text(
          AppStrings.deleteAccountNote,
          style: UI.typography.labelSmall.copyWith(color: AppColors.muted),
        ),
      ],
    );
  }
}
