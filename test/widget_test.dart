import 'package:flutter_test/flutter_test.dart';

import 'package:flutter_test_app/app.dart';

void main() {
  testWidgets('App loads successfully', (WidgetTester tester) async {
    await tester.pumpWidget(const App());

    expect(find.text('Team Task Dashboard'), findsOneWidget);
  });
}