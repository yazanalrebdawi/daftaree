import 'package:flutter/material.dart';
import 'package:daftare/core/constants/app_strings.dart';
import 'package:daftare/core/helpers/validation_manager.dart';
import 'package:daftare/core/widgets/app_input.dart';
import 'package:daftare/core/widgets/app_password_field.dart';
import 'package:daftare/core/widgets/app_text_field.dart';
import 'package:daftare/core/widgets/phone_number_text_filed.dart';
import 'package:daftare/core/widgets/ui_button.dart';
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

  var _dualCurrency = false;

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
          BaseCurrencySelector(onChanged: () {}),
          const SizedBox(height: 16),
          DualCurrencySwitchTile(
            value: _dualCurrency,
            onChanged: (enabled) => setState(() => _dualCurrency = enabled),
          ),
          const SizedBox(height: 24),
          UIButton.primary(
            label: AppStrings.registerButton,
            expanded: true,
            validate: () => _formKey.currentState?.validate() ?? false,
            onPressed: () {},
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
