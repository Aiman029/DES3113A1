import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:profile_app/main.dart';

void main() {
  testWidgets('Profile app smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const ProfileApp());

    expect(find.byType(MaterialApp), findsOneWidget);
  });
}
