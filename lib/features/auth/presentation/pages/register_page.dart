import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:daftare/core/constants/app_sizes.dart';
import 'package:daftare/core/constants/app_strings.dart';
import 'package:daftare/core/router/path_routes.dart';
import 'package:daftare/core/theme/app_colors.dart';
import 'package:daftare/core/widgets/app_dropdown.dart';
import 'package:daftare/core/widgets/app_password_field.dart';
import 'package:daftare/core/widgets/app_text_field.dart';
import 'package:daftare/core/widgets/ui_button.dart';
import 'package:daftare/features/auth/domain/entities/base_currency.dart';
import 'package:daftare/features/auth/presentation/widgets/auth_header.dart';
import 'package:daftare/features/auth/presentation/widgets/dual_currency_switch_tile.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final _shopNameController = TextEditingController();
  final _phoneController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  final _shopNameFocus = FocusNode();
  final _phoneFocus = FocusNode();
  final _passwordFocus = FocusNode();
  final _confirmPasswordFocus = FocusNode();

  BaseCurrency? _currency = BaseCurrency.syp;
  bool _dualCurrency = false;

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

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppSizes.pageGutter),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const AuthHeader(),
              const SizedBox(height: 32),
              Text(AppStrings.registerTitle, style: textTheme.headlineSmall),
              const SizedBox(height: 4),
              Text(
                AppStrings.registerSubtitle,
                style: textTheme.bodySmall?.copyWith(color: AppColors.muted),
              ),
              const SizedBox(height: 24),
              AppTextField(
                label: AppStrings.shopNameLabel,
                hint: AppStrings.shopNameHint,
                controller: _shopNameController,
                focusNode: _shopNameFocus,
                textInputAction: TextInputAction.next,
                onSubmitted: (_) => _phoneFocus.requestFocus(),
              ),
              const SizedBox(height: 16),
              AppTextField(
                label: AppStrings.phoneLabel,
                hint: AppStrings.phoneHint,
                controller: _phoneController,
                focusNode: _phoneFocus,
                keyboardType: TextInputType.phone,
                textInputAction: TextInputAction.next,
                onSubmitted: (_) => _passwordFocus.requestFocus(),
              ),
              const SizedBox(height: 16),
              AppPasswordField(
                label: AppStrings.passwordLabel,
                hint: AppStrings.passwordHint,
                controller: _passwordController,
                focusNode: _passwordFocus,
                textInputAction: TextInputAction.next,
                onSubmitted: (_) => _confirmPasswordFocus.requestFocus(),
              ),
              const SizedBox(height: 16),
              AppPasswordField(
                label: AppStrings.passwordConfirmLabel,
                hint: AppStrings.passwordHint,
                controller: _confirmPasswordController,
                focusNode: _confirmPasswordFocus,
                textInputAction: TextInputAction.done,
              ),
              const SizedBox(height: 16),
              AppDropdown<BaseCurrency>(
                label: AppStrings.currencyLabel,
                items: BaseCurrency.values,
                itemLabel: _currencyLabel,
                value: _currency,
                onChanged: (value) => setState(() => _currency = value),
              ),
              const SizedBox(height: 16),
              DualCurrencySwitchTile(
                value: _dualCurrency,
                onChanged: (value) => setState(() => _dualCurrency = value),
              ),
              const SizedBox(height: 24),
              // Submit is wired when the auth Bloc is added.
              UIButton.primary(
                label: AppStrings.registerButton,
                expanded: true,
                onPressed: () {},
              ),
              const SizedBox(height: 12),
              UIButton.outlined(
                label: AppStrings.hasAccount,
                expanded: true,
                onPressed: () => context.go(AppRoutes.login),
              ),
              const SizedBox(height: 24),
              Center(
                child: Text(
                  AppStrings.registerFooter,
                  style: textTheme.bodySmall?.copyWith(color: AppColors.muted),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

String _currencyLabel(BaseCurrency currency) => switch (currency) {
      BaseCurrency.syp => AppStrings.currencySyp,
      BaseCurrency.usd => AppStrings.currencyUsd,
    };
