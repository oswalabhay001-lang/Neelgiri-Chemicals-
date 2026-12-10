import 'package:flutter_test/flutter_test.dart';
import 'package:neelgiri_erp_crm/app.dart';

void main() {
  testWidgets('Login screen renders', (WidgetTester tester) async {
    await tester.pumpWidget(const NeelgiriApp());
    expect(find.text('Welcome back'), findsOneWidget);
    expect(find.text('Sign In'), findsOneWidget);
  });
}
