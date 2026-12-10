import 'package:flutter_test/flutter_test.dart';
import 'package:urdu_letters/app.dart';

void main() {
  testWidgets('Little Learners app opens the splash screen',
      (WidgetTester tester) async {
    await tester.pumpWidget(const LittleLearnersApp());

    expect(find.text('حروف تہجی'), findsOneWidget);
    expect(find.text('Loading...'), findsOneWidget);
  });
}