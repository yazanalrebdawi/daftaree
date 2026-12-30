import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:daftare/core/constants/app_strings.dart';
import 'package:daftare/core/helpers/validation_manager.dart';
import 'package:daftare/core/widgets/app_input.dart';
import 'package:daftare/core/widgets/app_password_field.dart';
import 'package:daftare/core/widgets/loading_button_bloc_builder.dart';
import 'package:daftare/core/widgets/phone_number_text_filed.dart';
import 'package:daftare/features/auth/params/login_params.dart';
import 'package:daftare/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:daftare/features/auth/presentation/bloc/auth_event.dart';
import 'package:daftare/features/auth/presentation/bloc/auth_state.dart';

/// Phone, password, and the login button, validated as one form.
class LoginForm extends StatefulWidget {
  const LoginForm({super.key});

  @override
  State<LoginForm> createState() => _LoginFormState();
}

class _LoginFormState extends State<LoginForm> {
  final _phoneController = TextEditingController();
  final _passwordController = TextEditingController();

  final _phoneFocus = FocusNode();
  final _passwordFocus = FocusNode();

  final _formKey = GlobalKey<FormState>();

  void _submit() {
    FocusScope.of(context).unfocus();
    if (!(_formKey.currentState?.validate() ?? false)) return;
    context.read<AuthBloc>().add(
          LoginRequested(
            LoginParams(
              phone:
                  '0${ValidationManager.nationalDigits(_phoneController.text)}',
              password: _passwordController.text,
            ),
          ),
        );
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      autovalidateMode: AutovalidateMode.onUserInteraction,
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const AppFieldLabel(AppStrings.phoneLabel),
          const SizedBox(height: 8),
          PhoneNumberTextField(
            controller: _phoneController,
            focusNode: _phoneFocus,
            isNumberPrefix: true,
            hintText: AppStrings.phoneHint,
            textInputAction: TextInputAction.next,
            onSubmitted: (_) => _passwordFocus.requestFocus(),
            validator: ValidationManager.validatePhone,
          ),
          const SizedBox(height: 16),
          AppPasswordField(
            label: AppStrings.passwordLabel,
            hint: AppStrings.passwordHint,
            controller: _passwordController,
            focusNode: _passwordFocus,
            textInputAction: TextInputAction.done,
            validator: ValidationManager.validatePassword,
          ),
          const SizedBox(height: 24),
          LoadingButtonBlocBuilder<AuthBloc, AuthState>(
            isLoadingFromState: (state) => state.isLoggingIn,
            label: AppStrings.loginButton,
            onPressed: _submit,
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _phoneController.dispose();
    _passwordController.dispose();
    _phoneFocus.dispose();
    _passwordFocus.dispose();
    super.dispose();
  }
}
