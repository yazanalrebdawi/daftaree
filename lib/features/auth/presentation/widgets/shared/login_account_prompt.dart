import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:daftare/core/constants/app_strings.dart';
import 'package:daftare/core/router/path_routes.dart';
import 'package:daftare/core/theme/ui.dart';

/// Whether the prompt offers registration or a return to login.
enum AccountPromptStatus { noAccount, hasAccount }

/// Line under an auth button that switches between login and register.
class LoginAccountPrompt extends StatelessWidget {
  const LoginAccountPrompt({
    super.key,
    this.status = AccountPromptStatus.noAccount,
  });

  final AccountPromptStatus status;

  @override
  Widget build(BuildContext context) {
    final base = UI.typography.bodyMedium;
    final hasAccount = status == AccountPromptStatus.hasAccount;
    final prompt =
        hasAccount ? AppStrings.hasAccount : AppStrings.noAccountPrompt;
    final action =
        hasAccount ? AppStrings.loginButton : AppStrings.createAccount;
    final route = hasAccount ? AppRoutes.login : AppRoutes.register;

    return Center(
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            prompt,
            style: base.copyWith(color: AppColors.ink),
          ),
          const SizedBox(width: 4),
          GestureDetector(
            onTap: () => context.go(route),
            child: Text(
              action,
              style: base.copyWith(
                color: AppColors.primary,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
