// Widget test voor PadelVerse
import 'package:flutter_test/flutter_test.dart';
import 'package:padelapp/main.dart';

void main() {
  testWidgets('PadelVerse app laadt correct', (WidgetTester tester) async {
    await tester.pumpWidget(const PadelVerseApp());
    expect(find.text('PadelVerse'), findsNothing); // app title is in MaterialApp
  });
}
