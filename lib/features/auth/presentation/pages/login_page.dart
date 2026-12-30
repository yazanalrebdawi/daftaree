import 'package:flutter/material.dart';
import 'package:daftare/core/constants/app_strings.dart';
import 'package:daftare/core/theme/ui.dart';
import 'package:daftare/features/auth/presentation/widgets/login/login_form.dart';
import 'package:daftare/features/auth/presentation/widgets/shared/auth_header.dart';
import 'package:daftare/features/auth/presentation/widgets/shared/auth_session_listener.dart';
import 'package:daftare/features/auth/presentation/widgets/shared/login_account_prompt.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return AuthSessionListener(
      child: Scaffold(
        body: SafeArea(
          child: SingleChildScrollView(
            padding: UI.padding.page,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const AuthHeader(),
                const SizedBox(height: 40),
                Text(AppStrings.loginTitle, style: UI.typography.headlineSmall),
                const SizedBox(height: 4),
                Text(
                  AppStrings.loginSubtitle,
                  style:
                      UI.typography.bodySmall.copyWith(color: AppColors.muted),
                ),
                const SizedBox(height: 24),
                const LoginForm(),
                const SizedBox(height: 16),
                const LoginAccountPrompt(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
