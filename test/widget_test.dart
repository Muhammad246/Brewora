import 'package:flutter_test/flutter_test.dart';
import 'package:mad_assignment_01_coffee/app.dart';

void main() {
  testWidgets('Brewora app initialization smoke test', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const BreworaApp(isFirebaseInitialized: false));
    expect(find.text('Firebase Configuration Required'), findsOneWidget);
  });
}
