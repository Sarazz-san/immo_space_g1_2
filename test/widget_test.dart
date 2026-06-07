import 'package:flutter_test/flutter_test.dart';

import 'package:immospace_app/main.dart';

void main() {
  testWidgets('ImmoSpace dashboard loads', (WidgetTester tester) async {
    await tester.pumpWidget(const ImmoSpaceApp());
    await tester.pumpAndSettle();

    expect(find.text('ImmoSpace'), findsOneWidget);
    expect(find.text('Biens en vedette'), findsOneWidget);
  });
}
