import 'package:flutter_test/flutter_test.dart';

import 'package:calculadora/main.dart';

void main() {
  testWidgets('La calculadora se muestra', (WidgetTester tester) async {
    await tester.pumpWidget(const Calculadora());

    expect(find.text('0'), findsWidgets);
    expect(find.text('AC'), findsOneWidget);
    expect(find.text('='), findsOneWidget);
  });
}