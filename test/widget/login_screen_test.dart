import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mad_assignment_01_coffee/core/theme/app_theme.dart';
import 'package:mad_assignment_01_coffee/screens/auth/login_screen.dart';

void main() {
  testWidgets('LoginScreen smoke test', (WidgetTester tester) async {
    // Test basic widget presence or structure
    await tester.pumpWidget(
      MaterialApp(theme: AppTheme.lightTheme, home: const LoginScreen()),
    );
    expect(find.byType(Scaffold), findsOneWidget);
  });
}
