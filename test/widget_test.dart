import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:daftare/core/constants/app_strings.dart';
import 'package:daftare/features/auth/presentation/pages/login_page.dart';

void main() {
  testWidgets('login page shows the sign-in and create-account buttons',
      (WidgetTester tester) async {
    await tester.pumpWidget(const MaterialApp(home: LoginPage()));

    expect(find.text(AppStrings.loginButton), findsOneWidget);
    expect(find.text(AppStrings.createAccount), findsOneWidget);
  });
}
