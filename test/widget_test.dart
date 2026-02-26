import 'package:flutter_test/flutter_test.dart';
import 'package:mystudypal/main.dart';

void main() {
  testWidgets('MyStudyPal loads test', (WidgetTester tester) async {
    // Load app
    await tester.pumpWidget(MyStudyPal());

    // Check if app loads
    expect(find.text('Notes'), findsWidgets);
  });
}
