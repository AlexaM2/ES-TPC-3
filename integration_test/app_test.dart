import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:simple_greeting_app/main.dart';
import 'package:integration_test/integration_test.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('User can enter name and see greeting update',
      (WidgetTester tester) async {
    
    // Start the app
    await tester.pumpWidget(const MyApp());

    // Find widgets
    final inputField = find.byKey(const Key('name_input'));
    final button = find.byKey(const Key('submit_button'));
    final text = find.byKey(const Key('display_text'));

    // Enter text
    await tester.enterText(inputField, 'Alexandra');

    // Tap button
    await tester.tap(button);

    // Rebuild UI
    await tester.pumpAndSettle();

    // Verify result
    expect(find.text('Hi! My name is Alexandra.'), findsOneWidget);
  });
}