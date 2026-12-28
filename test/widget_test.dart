import 'package:flutter_test/flutter_test.dart';
import 'package:flow3_5/main.dart';

void main() {
  testWidgets('App loads home screen', (WidgetTester tester) async {
    await tester.pumpWidget(const SchoolHealthApp());
    expect(find.text('Home'), findsOneWidget);
  });
}
