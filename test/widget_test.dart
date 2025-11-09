import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_application_1/main.dart';

void main() {
  testWidgets('App loads correctly', (WidgetTester tester) async {
    // Build the app and trigger a frame
    await tester.pumpWidget(const MyApp());

    // Verify that the title 'Bank Account Manager' is present
    expect(find.text('Bank Account Manager'), findsOneWidget);

    // Check if text fields are displayed
    expect(find.byType(TextFormField), findsNWidgets(2));

    // Verify that the Save Details button exists
    expect(find.text('Save Details'), findsOneWidget);
  });
}
