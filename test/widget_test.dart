import 'package:flutter_test/flutter_test.dart';
import 'package:wordshot/app.dart';

void main() {
  testWidgets('App renders', (WidgetTester tester) async {
    await tester.pumpWidget(const WordShotApp());
    expect(find.text('WordShot'), findsOneWidget);
  });
}
