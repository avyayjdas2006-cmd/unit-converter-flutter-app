import 'dart:ui';

import 'package:flutter_test/flutter_test.dart';
import 'package:unit_converter_app/main.dart';

void main() {
  testWidgets('renders the home screen at a mobile size', (tester) async {
    tester.view.physicalSize = const Size(412, 915);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(const UnitConverterApp());
    await expectLater(
      find.byType(UnitConverterApp),
      matchesGoldenFile('goldens/home_screen.png'),
    );
  });
}
