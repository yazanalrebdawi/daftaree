import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:daftare/core/constants/app_strings.dart';
import 'package:daftare/core/helpers/validation_manager.dart';
import 'package:daftare/core/widgets/app_input.dart';
import 'package:daftare/core/widgets/app_password_field.dart';
import 'package:daftare/core/widgets/app_text_field.dart';
import 'package:daftare/core/widgets/loading_button_bloc_builder.dart';
import 'package:daftare/core/widgets/phone_number_text_filed.dart';
import 'package:daftare/features/auth/helpers/base_currency.dart';
import 'package:daftare/features/auth/params/register_params.dart';
import 'package:daftare/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:daftare/features/auth/presentation/bloc/auth_event.dart';
import 'package:daftare/features/auth/presentation/bloc/auth_state.dart';
import 'package:daftare/features/auth/presentation/widgets/register/base_currency_selector.dart';
import 'package:daftare/features/auth/presentation/widgets/register/dual_currency_switch_tile.dart';

/// Shop details, currency choices, and the register button.
class RegisterForm extends StatefulWidget {
  const RegisterForm({super.key});

  @override
  State<RegisterForm> createState() => _RegisterFormState();
}

class _RegisterFormState extends State<RegisterForm> {
  final _shopNameController = TextEditingController();
  final _phoneController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  final _shopNameFocus = FocusNode();
  final _phoneFocus = FocusNode();
  final _passwordFocus = FocusNode();
  final _confirmPasswordFocus = FocusNode();

  final _formKey = GlobalKey<FormState>();

  var _currency = BaseCurrency.syp;
  var _dualCurrency = false;

  void _submit() {
    FocusScope.of(context).unfocus();
    if (!(_formKey.currentState?.validate() ?? false)) return;
    context.read<AuthBloc>().add(
          RegisterRequested(
            RegisterParams(
              shopName: _shopNameController.text.trim(),
              phone:
                  '0${ValidationManager.nationalDigits(_phoneController.text)}',
              password: _passwordController.text,
              passwordConfirmation: _confirmPasswordController.text,
              defaultCurrency: baseCurrencyCode(_currency),
              dualCurrencyEnabled: _dualCurrency,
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
          AppTextField(
            label: AppStrings.shopNameLabel,
            hint: AppStrings.shopNameHint,
            controller: _shopNameController,
            focusNode: _shopNameFocus,
            textInputAction: TextInputAction.next,
            onSubmitted: (_) => _phoneFocus.requestFocus(),
            validator: ValidationManager.validateShopName,
          ),
          const SizedBox(height: 16),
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
            textInputAction: TextInputAction.next,
            onSubmitted: (_) => _confirmPasswordFocus.requestFocus(),
            validator: ValidationManager.validatePassword,
          ),
          const SizedBox(height: 16),
          AppPasswordField(
            label: AppStrings.passwordConfirmLabel,
            hint: AppStrings.passwordHint,
            controller: _confirmPasswordController,
            focusNode: _confirmPasswordFocus,
            textInputAction: TextInputAction.done,
            validator: (value) =>
                ValidationManager.validatePasswordConfirmation(
              value,
              _passwordController.text,
            ),
          ),
          const SizedBox(height: 16),
          BaseCurrencySelector(
            currency: _currency,
            onChanged: (currency) => setState(() => _currency = currency),
          ),
          const SizedBox(height: 16),
          DualCurrencySwitchTile(
            value: _dualCurrency,
            onChanged: (enabled) => setState(() => _dualCurrency = enabled),
          ),
          const SizedBox(height: 24),
          LoadingButtonBlocBuilder<AuthBloc, AuthState>(
            isLoadingFromState: (state) => state.isRegistering,
            label: AppStrings.registerButton,
            onPressed: _submit,
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _shopNameController.dispose();
    _phoneController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    _shopNameFocus.dispose();
    _phoneFocus.dispose();
    _passwordFocus.dispose();
    _confirmPasswordFocus.dispose();
    super.dispose();
  }
}
