import 'package:flutter_test/flutter_test.dart';
import 'package:smash_classic_mode/main.dart';

void main() {
  testWidgets('App loads smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const SmashClassicApp());
    expect(find.text('Classic Mode'), findsOneWidget);
  });
}
