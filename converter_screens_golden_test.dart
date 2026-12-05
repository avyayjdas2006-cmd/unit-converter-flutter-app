import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:unit_converter_app/models/converter_data.dart';
import 'package:unit_converter_app/screens/converter_page.dart';

void main() {
  Future<void> captureConverter(
    WidgetTester tester, {
    required String title,
    required ConverterType type,
    required List<ConverterUnit> units,
    required String input,
    required String goldenFile,
  }) async {
    tester.view.physicalSize = const Size(412, 915);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(
      MaterialApp(
        home: ConverterPage(title: title, type: type, units: units),
      ),
    );
    await tester.enterText(find.byKey(const Key('valueInput')), input);
    await tester.pump();

    await expectLater(
      find.byType(ConverterPage),
      matchesGoldenFile('goldens/$goldenFile'),
    );
  }

  testWidgets('renders the length converter', (tester) async {
    await captureConverter(
      tester,
      title: 'Length Converter',
      type: ConverterType.length,
      units: ConverterUnits.length,
      input: '1000',
      goldenFile: 'length_converter_screen.png',
    );
  });

  testWidgets('renders the weight converter', (tester) async {
    await captureConverter(
      tester,
      title: 'Weight Converter',
      type: ConverterType.weight,
      units: ConverterUnits.weight,
      input: '1',
      goldenFile: 'weight_converter_screen.png',
    );
  });

  testWidgets('renders the temperature converter', (tester) async {
    await captureConverter(
      tester,
      title: 'Temperature Converter',
      type: ConverterType.temperature,
      units: ConverterUnits.temperature,
      input: '100',
      goldenFile: 'temperature_converter_screen.png',
    );
  });
}
