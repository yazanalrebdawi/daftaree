import 'package:flutter/material.dart';
import 'package:daftare/core/constants/app_strings.dart';
import 'package:daftare/core/helpers/validation_manager.dart';
import 'package:daftare/core/theme/ui.dart';
import 'package:daftare/core/widgets/app_input.dart';
import 'package:daftare/core/widgets/app_text_field.dart';

class SettingsShopSection extends StatelessWidget {
  const SettingsShopSection({
    required this.shopNameController,
    required this.ownerNameController,
    required this.phone,
    required this.shopNameFocus,
    required this.ownerNameFocus,
    required this.onChanged,
    super.key,
  });

  final TextEditingController shopNameController;
  final TextEditingController ownerNameController;
  final String phone;
  final FocusNode shopNameFocus;
  final FocusNode ownerNameFocus;
  final VoidCallback onChanged;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(AppStrings.shopSection, style: UI.typography.titleSmall),
        const SizedBox(height: 12),
        AppTextField(
          label: AppStrings.shopNameLabel,
          hint: AppStrings.shopNameHint,
          controller: shopNameController,
          focusNode: shopNameFocus,
          textInputAction: TextInputAction.next,
          onSubmitted: (_) => ownerNameFocus.requestFocus(),
          onChanged: (_) => onChanged(),
          validator: ValidationManager.validateShopName,
        ),
        const SizedBox(height: 16),
        AppTextField(
          label: AppStrings.ownerNameLabel,
          hint: AppStrings.ownerNameHint,
          controller: ownerNameController,
          focusNode: ownerNameFocus,
          textInputAction: TextInputAction.done,
          onChanged: (_) => onChanged(),
        ),
        const SizedBox(height: 16),
        SettingsLockedPhoneField(phone: phone),
      ],
    );
  }
}

class SettingsLockedPhoneField extends StatelessWidget {
  const SettingsLockedPhoneField({required this.phone, super.key});

  final String phone;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const AppFieldLabel(AppStrings.settingsPhoneLabel),
        const SizedBox(height: 8),
        IgnorePointer(
          child: TextFormField(
            key: ValueKey(phone),
            initialValue: phone,
            readOnly: true,
            textDirection: TextDirection.ltr,
            style: UI.typography.body(const TextStyle(fontSize: 16)),
            decoration: appInputDecoration(
              suffixIcon: const Icon(
                Icons.lock_outline,
                color: AppColors.muted,
              ),
            ),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          AppStrings.phoneLockedHint,
          style: UI.typography.labelSmall.copyWith(color: AppColors.muted),
        ),
      ],
    );
  }
}
