// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter_test/flutter_test.dart';
import 'package:firebase_core/firebase_core.dart';

import 'package:jewelry_ecommerce/main.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  
  setUpAll(() async {
    // Initialize Firebase for testing
    // Note: You may need to provide a Firebase options file for testing
    // For now, this is a placeholder that allows tests to run
    try {
      await Firebase.initializeApp();
    } catch (e) {
      // Firebase might not be configured for tests, which is okay
    }
  });

  testWidgets('App starts and shows splash screen', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();

    // Verify that the app shows the jewelry store text
    expect(find.text('Jewelry Store'), findsOneWidget);
  });
}
