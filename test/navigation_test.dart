import 'package:flutter_test/flutter_test.dart';

import 'package:daftare/core/common/datafee_app.dart';
import 'package:daftare/core/constants/app_strings.dart';

void main() {
  testWidgets('switches between login and register through the router',
      (WidgetTester tester) async {
    await tester.pumpWidget(DatafeeApp.instance);

    expect(find.text(AppStrings.loginButton), findsOneWidget);

    await tester.tap(find.text(AppStrings.createAccount));
    await tester.pumpAndSettle();
    expect(find.text(AppStrings.registerButton), findsOneWidget);

    await tester.ensureVisible(find.text(AppStrings.hasAccount));
    await tester.tap(find.text(AppStrings.hasAccount));
    await tester.pumpAndSettle();
    expect(find.text(AppStrings.loginButton), findsOneWidget);
  });
}
