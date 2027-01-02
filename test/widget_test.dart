import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:flash_send/main.dart';

void main() {
  testWidgets('App builds without crashing', (WidgetTester tester) async {
    await tester.pumpWidget(const flash_send());
    await tester.pump();

    expect(find.byType(MaterialApp), findsOneWidget);
  });
}