import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:daftare/core/constants/app_sizes.dart';
import 'package:daftare/core/constants/app_strings.dart';
import 'package:daftare/core/helpers/validation_manager.dart';
import 'package:daftare/core/theme/ui.dart';
import 'package:daftare/core/widgets/app_password_field.dart';
import 'package:daftare/core/widgets/loading_button_bloc_builder.dart';
import 'package:daftare/core/widgets/toast_notification.dart';
import 'package:daftare/features/settings/presentation/bloc/settings_bloc.dart';
import 'package:daftare/features/settings/presentation/bloc/settings_event.dart';
import 'package:daftare/features/settings/presentation/bloc/settings_state.dart';
import 'package:daftare/features/settings/settings_enums.dart';

Future<String?> showChangePasswordDialog(BuildContext context) {
  final settingsBloc = context.read<SettingsBloc>();
  return showDialog<String>(
    context: context,
    builder: (context) {
      return Theme(
        data: Theme.of(context).copyWith(
          colorScheme: Theme.of(context).colorScheme.copyWith(
                error: AppColors.accent,
              ),
        ),
        child: BlocProvider.value(
          value: settingsBloc,
          child: const ChangePasswordDialog(),
        ),
      );
    },
  );
}

class ChangePasswordDialog extends StatefulWidget {
  const ChangePasswordDialog({super.key});

  @override
  State<ChangePasswordDialog> createState() => _ChangePasswordDialogState();
}

class _ChangePasswordDialogState extends State<ChangePasswordDialog> {
  final _currentController = TextEditingController();
  final _newController = TextEditingController();
  final _confirmController = TextEditingController();

  final _currentFocus = FocusNode();
  final _newFocus = FocusNode();
  final _confirmFocus = FocusNode();

  final _formKey = GlobalKey<FormState>();

  bool get _canSubmit {
    return ValidationManager.validatePassword(_currentController.text) ==
            null &&
        ValidationManager.validatePassword(_newController.text) == null &&
        _confirmController.text.isNotEmpty &&
        _confirmController.text == _newController.text;
  }

  void _onDraftChanged() => setState(() {});

  void _submit() {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    context.read<SettingsBloc>().add(
          SettingsPasswordChangeRequested(
            currentPassword: _currentController.text,
            password: _newController.text,
            passwordConfirmation: _confirmController.text,
          ),
        );
  }

  @override
  void initState() {
    super.initState();
    _currentController.addListener(_onDraftChanged);
    _newController.addListener(_onDraftChanged);
    _confirmController.addListener(_onDraftChanged);
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<SettingsBloc, SettingsState>(
      listenWhen: (previous, current) {
        final changed =
            current.success == SettingsSuccess.passwordChanged &&
                previous.success != current.success;
        final failed = current.errorMessage != null &&
            current.errorMessage != previous.errorMessage &&
            previous.isChangingPassword;
        return changed || failed;
      },
      listener: (context, state) {
        if (state.success == SettingsSuccess.passwordChanged) {
          Navigator.of(context).pop(
            state.successMessage ?? AppStrings.passwordChanged,
          );
          return;
        }
        final message = state.errorMessage;
        if (message == null || message.isEmpty) return;
        ToastificationUtil.error(message);
      },
      builder: (context, state) {
        return Dialog(
          backgroundColor: AppColors.paper,
          surfaceTintColor: AppColors.transparent,
          insetPadding:
              const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(UI.radius.lg),
          ),
          child: Padding(
            padding: const EdgeInsets.all(AppSizes.pageGutter),
            child: Form(
              key: _formKey,
              autovalidateMode: AutovalidateMode.onUserInteraction,
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            AppStrings.changePassword,
                            style: UI.typography.headlineSmall,
                          ),
                        ),
                        GestureDetector(
                          onTap: state.isChangingPassword
                              ? null
                              : () => Navigator.of(context).pop(),
                          child: Container(
                            width: 36,
                            height: 36,
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              color: AppColors.surface,
                              shape: BoxShape.circle,
                              border: Border.all(color: AppColors.line),
                            ),
                            child: const Icon(
                              Icons.close,
                              color: AppColors.ink,
                              size: 18,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    AppPasswordField(
                      label: AppStrings.currentPasswordLabel,
                      hint: AppStrings.passwordHint,
                      controller: _currentController,
                      focusNode: _currentFocus,
                      textInputAction: TextInputAction.next,
                      onSubmitted: (_) => _newFocus.requestFocus(),
                      validator: ValidationManager.validatePassword,
                    ),
                    const SizedBox(height: 16),
                    AppPasswordField(
                      label: AppStrings.newPasswordLabel,
                      hint: AppStrings.passwordHint,
                      controller: _newController,
                      focusNode: _newFocus,
                      textInputAction: TextInputAction.next,
                      onSubmitted: (_) => _confirmFocus.requestFocus(),
                      helperText: AppStrings.passwordMinLengthHint,
                      validator: ValidationManager.validatePassword,
                    ),
                    const SizedBox(height: 16),
                    AppPasswordField(
                      label: AppStrings.confirmNewPasswordLabel,
                      hint: AppStrings.passwordHint,
                      controller: _confirmController,
                      focusNode: _confirmFocus,
                      textInputAction: TextInputAction.done,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return AppStrings.passwordConfirmRequired;
                        }
                        if (value != _newController.text) {
                          return AppStrings.passwordConfirmMismatch;
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 24),
                    LoadingButtonBlocBuilder<SettingsBloc, SettingsState>(
                      isLoadingFromState: (state) => state.isChangingPassword,
                      label: AppStrings.changePassword,
                      onPressed: _canSubmit ? _submit : null,
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  @override
  void dispose() {
    _currentController.removeListener(_onDraftChanged);
    _newController.removeListener(_onDraftChanged);
    _confirmController.removeListener(_onDraftChanged);
    _currentController.dispose();
    _newController.dispose();
    _confirmController.dispose();
    _currentFocus.dispose();
    _newFocus.dispose();
    _confirmFocus.dispose();
    super.dispose();
  }
}
