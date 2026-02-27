import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:flutter_adaptive_mobile/main.dart';

void main() {
  testWidgets('Adaptive Workshop smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const AdaptiveWorkshopApp());

    // Verify that our app starts.
    expect(find.text('Adaptive Components'), findsOneWidget);
  });
}
