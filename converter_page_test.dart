import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:unit_converter_app/models/converter_data.dart';
import 'package:unit_converter_app/screens/converter_page.dart';

void main() {
  Future<void> pumpConverter(
    WidgetTester tester, {
    required String title,
    required ConverterType type,
    required List<ConverterUnit> units,
  }) {
    return tester.pumpWidget(
      MaterialApp(
        home: ConverterPage(
          key: ValueKey(type),
          title: title,
          type: type,
          units: units,
        ),
      ),
    );
  }

  testWidgets('shows the available length units', (tester) async {
    await pumpConverter(
      tester,
      title: 'Length Converter',
      type: ConverterType.length,
      units: ConverterUnits.length,
    );

    await tester.tap(find.byKey(const Key('fromDropdown')));
    await tester.pumpAndSettle();

    expect(find.text('Metre (m)'), findsWidgets);
    expect(find.text('Kilometre (km)'), findsWidgets);
    expect(find.text('Mile (mile)'), findsWidgets);
    expect(find.text('Centimetre (cm)'), findsWidgets);
  });

  testWidgets('shows the available weight units', (tester) async {
    await pumpConverter(
      tester,
      title: 'Weight Converter',
      type: ConverterType.weight,
      units: ConverterUnits.weight,
    );

    await tester.tap(find.byKey(const Key('fromDropdown')));
    await tester.pumpAndSettle();

    expect(find.text('Kilogram (kg)'), findsWidgets);
    expect(find.text('Gram (g)'), findsWidgets);
    expect(find.text('Pound (lb)'), findsWidgets);
  });

  testWidgets('shows the available temperature units', (tester) async {
    await pumpConverter(
      tester,
      title: 'Temperature Converter',
      type: ConverterType.temperature,
      units: ConverterUnits.temperature,
    );

    await tester.tap(find.byKey(const Key('fromDropdown')));
    await tester.pumpAndSettle();

    expect(find.text('Celsius (°C)'), findsWidgets);
    expect(find.text('Fahrenheit (°F)'), findsWidgets);
  });

  testWidgets('updates length result when input and units change', (
    tester,
  ) async {
    await pumpConverter(
      tester,
      title: 'Length Converter',
      type: ConverterType.length,
      units: ConverterUnits.length,
    );

    await tester.enterText(find.byKey(const Key('valueInput')), '1');
    await tester.pump();
    expect(find.text('0.0010 km'), findsOneWidget);

    await tester.tap(find.byKey(const Key('toDropdown')));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Centimetre (cm)'));
    await tester.pumpAndSettle();

    expect(find.text('100.0000 cm'), findsOneWidget);
  });

  testWidgets('swaps units and recalculates the result', (tester) async {
    await pumpConverter(
      tester,
      title: 'Length Converter',
      type: ConverterType.length,
      units: ConverterUnits.length,
    );

    await tester.enterText(find.byKey(const Key('valueInput')), '1000');
    await tester.pump();
    expect(find.text('1.0000 km'), findsOneWidget);

    await tester.tap(find.byKey(const Key('swapUnitsButton')));
    await tester.pump();

    final fromDropdown = tester.widget<DropdownButtonFormField<ConverterUnit>>(
      find.byKey(const Key('fromDropdown')),
    );
    final toDropdown = tester.widget<DropdownButtonFormField<ConverterUnit>>(
      find.byKey(const Key('toDropdown')),
    );
    expect(fromDropdown.initialValue, ConverterUnits.length[1]);
    expect(toDropdown.initialValue, ConverterUnits.length.first);
    expect(find.text('1000000.0000 m'), findsOneWidget);
    expect(find.text('1000 km to m'), findsOneWidget);
  });

  testWidgets('swaps the available units for weight and temperature', (
    tester,
  ) async {
    await pumpConverter(
      tester,
      title: 'Weight Converter',
      type: ConverterType.weight,
      units: ConverterUnits.weight,
    );
    await tester.tap(find.byKey(const Key('swapUnitsButton')));
    await tester.pump();
    expect(
      tester
          .widget<DropdownButtonFormField<ConverterUnit>>(
            find.byKey(const Key('fromDropdown')),
          )
          .initialValue,
      ConverterUnits.weight[1],
    );

    await pumpConverter(
      tester,
      title: 'Temperature Converter',
      type: ConverterType.temperature,
      units: ConverterUnits.temperature,
    );
    await tester.tap(find.byKey(const Key('swapUnitsButton')));
    await tester.pump();
    expect(
      tester
          .widget<DropdownButtonFormField<ConverterUnit>>(
            find.byKey(const Key('fromDropdown')),
          )
          .initialValue,
      ConverterUnits.temperature[1],
    );
  });

  testWidgets(
    'shows validation messages for empty, invalid, and negative input',
    (tester) async {
      await pumpConverter(
        tester,
        title: 'Length Converter',
        type: ConverterType.length,
        units: ConverterUnits.length,
      );

      expect(find.text('Enter a value to see the result.'), findsOneWidget);

      await tester.enterText(
        find.byKey(const Key('valueInput')),
        'not a number',
      );
      await tester.pump();
      expect(find.text('Please enter a valid number.'), findsOneWidget);

      await tester.enterText(find.byKey(const Key('valueInput')), '-2');
      await tester.pump();
      expect(find.text('Length values cannot be negative.'), findsOneWidget);
    },
  );

  testWidgets('supports negative temperatures, zero, and decimal values', (
    tester,
  ) async {
    await pumpConverter(
      tester,
      title: 'Temperature Converter',
      type: ConverterType.temperature,
      units: ConverterUnits.temperature,
    );

    await tester.enterText(find.byKey(const Key('valueInput')), '-40');
    await tester.pump();
    expect(find.text('-40.0000 °F'), findsOneWidget);

    await pumpConverter(
      tester,
      title: 'Weight Converter',
      type: ConverterType.weight,
      units: ConverterUnits.weight,
    );

    await tester.enterText(find.byKey(const Key('valueInput')), '0');
    await tester.pump();
    expect(find.text('0.0000 g'), findsOneWidget);

    await pumpConverter(
      tester,
      title: 'Length Converter',
      type: ConverterType.length,
      units: ConverterUnits.length,
    );
    await tester.enterText(find.byKey(const Key('valueInput')), '1.5');
    await tester.pump();
    expect(find.text('0.0015 km'), findsOneWidget);
  });

  testWidgets('clears input and preserves selected units', (tester) async {
    await pumpConverter(
      tester,
      title: 'Weight Converter',
      type: ConverterType.weight,
      units: ConverterUnits.weight,
    );

    await tester.enterText(find.byKey(const Key('valueInput')), '12.5');
    await tester.pump();
    expect(find.text('12500.0000 g'), findsOneWidget);

    await tester.tap(find.byKey(const Key('clearInputButton')));
    await tester.pump();

    expect(
      tester.widget<EditableText>(find.byType(EditableText)).controller.text,
      isEmpty,
    );
    expect(find.text('Enter a value to see the result.'), findsOneWidget);
    expect(
      tester
          .widget<DropdownButtonFormField<ConverterUnit>>(
            find.byKey(const Key('fromDropdown')),
          )
          .initialValue,
      ConverterUnits.weight.first,
    );
    expect(
      tester
          .widget<DropdownButtonFormField<ConverterUnit>>(
            find.byKey(const Key('toDropdown')),
          )
          .initialValue,
      ConverterUnits.weight[1],
    );
  });

  testWidgets(
    'fits narrow, browser, and keyboard-open layouts without overflow',
    (tester) async {
      tester.view.physicalSize = const Size(320, 640);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);

      await pumpConverter(
        tester,
        title: 'Length Converter',
        type: ConverterType.length,
        units: ConverterUnits.length,
      );
      expect(find.byType(SingleChildScrollView), findsOneWidget);
      expect(tester.takeException(), isNull);

      tester.view.physicalSize = const Size(412, 915);
      await tester.pump();
      expect(tester.takeException(), isNull);

      tester.view.physicalSize = const Size(1280, 720);
      await tester.pump();
      expect(tester.takeException(), isNull);

      await tester.tap(find.byKey(const Key('valueInput')));
      await tester.pump();
      expect(tester.takeException(), isNull);
    },
  );
}
