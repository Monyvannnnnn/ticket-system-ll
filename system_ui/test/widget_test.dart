import 'package:flutter_test/flutter_test.dart';

import 'package:system_ui/main.dart';

void main() {
  testWidgets('App renders home screen', (WidgetTester tester) async {
    await tester.pumpWidget(const TicketSystemApp());

    expect(find.text('Upcoming Events'), findsOneWidget);
  });
}
