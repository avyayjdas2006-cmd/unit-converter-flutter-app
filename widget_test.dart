import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:unit_converter_app/main.dart';

void main() {
  Future<void> openAndReturn(WidgetTester tester, String title) async {
    await tester.tap(find.byKey(Key(title)));
    await tester.pumpAndSettle();

    expect(find.text(title), findsOneWidget);
    expect(find.byKey(const Key('valueInput')), findsOneWidget);

    await tester.pageBack();
    await tester.pumpAndSettle();

    expect(find.text('Convert Anything Easily'), findsOneWidget);
  }

  testWidgets('shows all converter categories on the home screen', (
    tester,
  ) async {
    await tester.pumpWidget(const UnitConverterApp());

    expect(find.text('Convert Anything Easily'), findsOneWidget);
    expect(find.text('Length Converter'), findsOneWidget);
    expect(find.text('Weight Converter'), findsOneWidget);
    expect(find.text('Temperature Converter'), findsOneWidget);
  });

  testWidgets('opens each converter page and returns to home', (tester) async {
    await tester.pumpWidget(const UnitConverterApp());

    await openAndReturn(tester, 'Length Converter');
    await openAndReturn(tester, 'Weight Converter');
    await openAndReturn(tester, 'Temperature Converter');
  });
}
