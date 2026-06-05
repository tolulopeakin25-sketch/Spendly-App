import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:spendly/main.dart';

void main() {
  testWidgets('Spendly app renders splash screen', (WidgetTester tester) async {
    await tester.pumpWidget(const SpendlyApp());
    await tester.pump();

    // Verify the app renders with app title
    expect(find.byType(MaterialApp), findsOneWidget);
  });
}
