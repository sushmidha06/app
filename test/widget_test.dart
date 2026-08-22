// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:star_quality_mobile/main.dart';

void main() {
  testWidgets('starts on login and opens signup', (WidgetTester tester) async {
    await tester.pumpWidget(const PatientApp());

    expect(find.text('Star Quality'), findsOneWidget);
    expect(find.byIcon(Icons.notifications_none_rounded), findsOneWidget);
    expect(find.text('Login'), findsOneWidget);

    await tester.ensureVisible(find.text('Sign Up'));
    await tester.tap(find.text('Sign Up'));
    await tester.pumpAndSettle();

    expect(find.text('Patient Registration'), findsOneWidget);
    expect(find.text('Create Account'), findsOneWidget);
  });
}
