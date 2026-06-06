import 'package:flutter_test/flutter_test.dart';
import 'package:immospace_app/main.dart';

void main() {
  testWidgets('Property detail screen loads test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const MyApp());

    // Verify that the screen loads and displays the property title.
    expect(find.text('Villa Lumina - Contemporaine & Connectée'), findsOneWidget);
  });
}
