import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:daftare/core/constants/app_strings.dart';
import 'package:daftare/core/helpers/validation_manager.dart';
import 'package:daftare/core/theme/ui.dart';
import 'package:daftare/core/widgets/app_password_field.dart';
import 'package:daftare/core/widgets/loading_button_bloc_builder.dart';
import 'package:daftare/core/widgets/toast_notification.dart';
import 'package:daftare/features/settings/presentation/bloc/settings_bloc.dart';
import 'package:daftare/features/settings/presentation/bloc/settings_event.dart';
import 'package:daftare/features/settings/presentation/bloc/settings_state.dart';

class DeleteAccountSheet extends StatefulWidget {
  const DeleteAccountSheet({super.key});

  @override
  State<DeleteAccountSheet> createState() => _DeleteAccountSheetState();
}

class _DeleteAccountSheetState extends State<DeleteAccountSheet> {
  final _passwordController = TextEditingController();
  final _passwordFocus = FocusNode();
  final _formKey = GlobalKey<FormState>();

  bool get _canSubmit =>
      ValidationManager.validatePassword(_passwordController.text) == null;

  void _onDraftChanged() => setState(() {});

  void _submit() {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    context.read<SettingsBloc>().add(
          SettingsDeleteAccountRequested(password: _passwordController.text),
        );
  }

  @override
  void initState() {
    super.initState();
    _passwordController.addListener(_onDraftChanged);
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<SettingsBloc, SettingsState>(
      listenWhen: (previous, current) =>
          current.errorMessage != null &&
          current.errorMessage != previous.errorMessage &&
          previous.isDeleting,
      listener: (context, state) {
        final message = state.errorMessage;
        if (message == null || message.isEmpty) return;
        ToastificationUtil.error(message);
      },
      child: Form(
        key: _formKey,
        autovalidateMode: AutovalidateMode.onUserInteraction,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            AppPasswordField(
              label: AppStrings.passwordLabel,
              hint: AppStrings.passwordHint,
              controller: _passwordController,
              focusNode: _passwordFocus,
              textInputAction: TextInputAction.done,
              validator: ValidationManager.validatePassword,
            ),
            const SizedBox(height: 16),
            LoadingButtonBlocBuilder<SettingsBloc, SettingsState>(
              isLoadingFromState: (state) => state.isDeleting,
              label: AppStrings.deleteAccountAction,
              color: AppColors.accent,
              onPressed: _canSubmit ? _submit : null,
            ),
            const SizedBox(height: 8),
            GestureDetector(
              onTap: () => Navigator.of(context).pop(),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 12),
                child: Text(
                  AppStrings.deleteAccountBack,
                  textAlign: TextAlign.center,
                  style: UI.typography.titleMedium.copyWith(
                    color: AppColors.primary,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _passwordController.removeListener(_onDraftChanged);
    _passwordController.dispose();
    _passwordFocus.dispose();
    super.dispose();
  }
}
