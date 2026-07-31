import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:bill_splitter/main.dart';

void main() {
  testWidgets('Bill Splitter smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const BillSplitterApp());

    // Verify that the title is present.
    expect(find.text('Bill Splitter'), findsWidgets);

    // Verify initial values.
    expect(find.text('Per Person Share'), findsOneWidget);
    expect(find.text('0.00 EGP'), findsWidgets);
  });
}
