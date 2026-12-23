// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter_test/flutter_test.dart';

import 'package:classwork3/app.dart';

void main() {
  testWidgets('Dashboard navigation smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('Dashboard'), findsOneWidget);
    expect(find.text('Enter Radius'), findsOneWidget);

    await tester.tap(find.text('SIP'));
    await tester.pump();

    expect(find.text('Enter principal'), findsOneWidget);
    expect(find.text('Enter rate'), findsOneWidget);
    expect(find.text('Enter time'), findsOneWidget);
  });
}
