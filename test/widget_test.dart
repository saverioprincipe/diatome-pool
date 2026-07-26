import 'package:flutter_application_1/main.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('shows the DIATOMÉ home', (tester) async {
    await tester.pumpWidget(const DiatomeApp());

    expect(find.text('Stato piscina'), findsOneWidget);
    expect(find.text('Nuovo intervento'), findsOneWidget);
    expect(find.text('Prossimi interventi'), findsOneWidget);
    expect(find.text('3.400'), findsOneWidget);
  });
}
