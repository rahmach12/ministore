import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ministore/main.dart';
import 'package:ministore/pages/home_page.dart';

void main() {
  testWidgets('App smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const MyApp());

    // Verify that the MainScreen is shown, which defaults to HomePage
    expect(find.byType(HomePage), findsOneWidget);

    // Verify we have a search field (TextField)
    expect(find.byType(TextField), findsOneWidget);

    // Verify AppBar title (TextField hint might not be found directly as text, but TextField is there)
    // The AppBar has a TextField, not a Text title.
  });
}
