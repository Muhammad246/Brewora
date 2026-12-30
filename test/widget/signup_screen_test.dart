import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mad_assignment_01_coffee/core/theme/app_theme.dart';
import 'package:mad_assignment_01_coffee/screens/auth/signup_screen.dart';

void main() {
  testWidgets('SignupScreen smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(
      MaterialApp(theme: AppTheme.lightTheme, home: const SignupScreen()),
    );
    expect(find.byType(Scaffold), findsOneWidget);
  });
}
