import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_application_1/main.dart';

void main() {
  testWidgets('Home screen displays DIATOMÉ and status message',
      (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const DiatomeApp());

    // Verify that DIATOMÉ is displayed
    expect(find.text('DIATOMÉ'), findsOneWidget);

    // Verify that the status message is displayed
    expect(find.text('La piscina è sotto controllo.'), findsOneWidget);

    // Verify that the water metrics are displayed
    expect(find.text('7,4'), findsOneWidget);
    expect(find.text('1,8'), findsOneWidget);
    expect(find.text('3.400'), findsOneWidget);
  });
}
