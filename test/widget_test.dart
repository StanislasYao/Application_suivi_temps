// test/widget_test.dart

import 'package:application_suivi_temps/main.dart';
import 'package:application_suivi_temps/providers/time_entry_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('Time Tracking Home Screen Test', (WidgetTester tester) async {
    final testProvider = TimeEntryProvider();
    await tester.pumpWidget(
        MyApp(initialProvider: testProvider)
    );
    expect(find.text('Time Tracking'), findsOneWidget);
    expect(find.text('Aucune entrée pour le moment'), findsOneWidget);
    expect(find.byType(FloatingActionButton), findsOneWidget);
  });
}