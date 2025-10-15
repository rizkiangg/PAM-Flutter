// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:pam/src/app.dart';

void main() {
  testWidgets('FAB adds a Chip to the HomePage', (WidgetTester tester) async {
    // Build the app inside a ProviderScope (as the app expects).
    await tester.pumpWidget(const ProviderScope(child: App()));

    // The HomePage shows a description text.
    expect(find.textContaining('Simulasi Jawaban'), findsOneWidget);

    // Initially there should be no Chip widgets (no answers yet).
    expect(find.byType(Chip), findsNothing);

    // Tap the FAB (add) and rebuild.
    await tester.tap(find.byIcon(Icons.add));
    await tester.pump();

    // After tapping, a Chip representing the new answer should appear.
    expect(find.byType(Chip), findsOneWidget);
  });
}
