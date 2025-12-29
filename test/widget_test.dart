import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:facebook_clone/main.dart';

void main() {
  testWidgets('StudentApp builds', (WidgetTester tester) async {
    await tester.pumpWidget(const StudentApp());
    expect(find.byType(MaterialApp), findsOneWidget);
  });
}
