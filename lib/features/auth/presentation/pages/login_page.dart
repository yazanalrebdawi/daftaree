import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:daftare/core/constants/app_sizes.dart';
import 'package:daftare/core/constants/app_strings.dart';
import 'package:daftare/core/router/path_routes.dart';
import 'package:daftare/core/theme/app_colors.dart';
import 'package:daftare/core/widgets/app_password_field.dart';
import 'package:daftare/core/widgets/app_text_field.dart';
import 'package:daftare/core/widgets/ui_button.dart';
import 'package:daftare/features/auth/presentation/widgets/auth_header.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _phoneController = TextEditingController();
  final _passwordController = TextEditingController();

  final _phoneFocus = FocusNode();
  final _passwordFocus = FocusNode();

  @override
  void dispose() {
    _phoneController.dispose();
    _passwordController.dispose();
    _phoneFocus.dispose();
    _passwordFocus.dispose();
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
              const SizedBox(height: 40),
              Text(AppStrings.loginTitle, style: textTheme.headlineSmall),
              const SizedBox(height: 4),
              Text(
                AppStrings.loginSubtitle,
                style: textTheme.bodySmall?.copyWith(color: AppColors.muted),
              ),
              const SizedBox(height: 24),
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
                textInputAction: TextInputAction.done,
              ),
              const SizedBox(height: 12),
              GestureDetector(
                // Password reset is wired when the auth Bloc is added.
                onTap: () {},
                child: Text(
                  AppStrings.forgotPassword,
                  style: textTheme.labelLarge?.copyWith(
                    color: AppColors.primary,
                  ),
                ),
              ),
              const SizedBox(height: 24),
              // Goes straight to home until the auth Bloc is added.
              UIButton.primary(
                label: AppStrings.loginButton,
                expanded: true,
                onPressed: () => context.go(AppRoutes.home),
              ),
              const SizedBox(height: 12),
              UIButton.outlined(
                label: AppStrings.createAccount,
                expanded: true,
                onPressed: () => context.go(AppRoutes.register),
              ),
              const SizedBox(height: 24),
              Center(
                child: Text(
                  AppStrings.loginFooter,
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
