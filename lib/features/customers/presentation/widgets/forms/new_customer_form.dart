import 'package:flutter/material.dart';
import 'package:daftare/core/constants/app_sizes.dart';
import 'package:daftare/core/constants/app_strings.dart';
import 'package:daftare/core/theme/ui.dart';
import 'package:daftare/core/widgets/app_text_field.dart';
import 'package:daftare/core/widgets/ui_button.dart';

/// Body of the add or edit customer sheet. [onSubmit] receives a trimmed name and phone.
class NewCustomerForm extends StatefulWidget {
  const NewCustomerForm({
    required this.onSubmit,
    this.initialName = '',
    this.initialPhone = '',
    this.submitLabel = AppStrings.addCustomerSubmit,
    this.isSubmitting = false,
    this.showNote = true,
    super.key,
  });

  final void Function(String name, String phone) onSubmit;
  final String initialName;
  final String initialPhone;
  final String submitLabel;
  final bool isSubmitting;
  final bool showNote;

  @override
  State<NewCustomerForm> createState() => _NewCustomerFormState();
}

class _NewCustomerFormState extends State<NewCustomerForm> {
  late final TextEditingController _nameController;
  late final TextEditingController _phoneController;
  final _phoneFocus = FocusNode();
  String? _nameError;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.initialName);
    _phoneController = TextEditingController(text: widget.initialPhone);
    _nameController.addListener(_clearNameError);
  }

  void _clearNameError() {
    if (_nameError == null) return;
    setState(() => _nameError = null);
  }

  void _submit() {
    if (widget.isSubmitting) return;
    final name = _nameController.text.trim();
    if (name.isEmpty) {
      setState(() => _nameError = AppStrings.customerNameRequired);
      return;
    }
    widget.onSubmit(name, _phoneController.text.trim());
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        AppTextField(
          label: AppStrings.customerNameLabel,
          hint: AppStrings.customerNameHint,
          controller: _nameController,
          textInputAction: TextInputAction.next,
          onSubmitted: (_) => _phoneFocus.requestFocus(),
          errorText: _nameError,
        ),
        const SizedBox(height: 16),
        AppTextField(
          label: AppStrings.customerPhoneLabel,
          hint: AppStrings.customerPhoneHint,
          controller: _phoneController,
          focusNode: _phoneFocus,
          keyboardType: TextInputType.phone,
          textInputAction: TextInputAction.done,
          onSubmitted: (_) => _submit(),
        ),
        if (widget.showNote) ...[
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(AppSizes.pageGutter),
            decoration: BoxDecoration(
              color: AppColors.primaryTint,
              borderRadius: BorderRadius.circular(AppSizes.radius),
            ),
            child: Text(
              AppStrings.newCustomerNote,
              style: UI.typography.bodySmall.copyWith(color: AppColors.muted),
            ),
          ),
        ],
        const SizedBox(height: 16),
        UIButton.primary(
          label: widget.isSubmitting
              ? AppStrings.commonLoading
              : widget.submitLabel,
          expanded: true,
          onPressed: widget.isSubmitting ? null : _submit,
        ),
      ],
    );
  }

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _phoneFocus.dispose();
    super.dispose();
  }
}
