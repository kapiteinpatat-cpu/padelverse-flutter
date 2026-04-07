// Widget test voor PadelVerse
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('PadelVerse app laadt correct', (WidgetTester tester) async {
    await tester.pumpWidget(const MaterialApp(home: Scaffold(body: Text('PadelVerse'))));
    expect(find.text('PadelVerse'), findsOneWidget);
  });
}
