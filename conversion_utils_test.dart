import 'package:flutter_test/flutter_test.dart';
import 'package:unit_converter_app/utils/conversion_utils.dart';

void main() {
  group('Length conversions', () {
    test('converts kilometres, miles, and centimetres to metres', () {
      expect(convertLength(1, 'km', 'm'), closeTo(1000, 0.0000001));
      expect(convertLength(1, 'mile', 'm'), closeTo(1609.344, 0.0000001));
      expect(convertLength(100, 'cm', 'm'), closeTo(1, 0.0000001));
    });

    test('converts negative values without changing their sign', () {
      expect(convertLength(-2, 'km', 'm'), closeTo(-2000, 0.0000001));
    });

    test('returns null for an unsupported unit', () {
      expect(convertLength(1, 'yard', 'm'), isNull);
      expect(convertLength(1, 'm', 'yard'), isNull);
    });
  });

  group('Weight conversions', () {
    test('converts kilograms and pounds', () {
      expect(convertWeight(1, 'kg', 'g'), closeTo(1000, 0.0000001));
      expect(convertWeight(1, 'lb', 'kg'), closeTo(0.45359237, 0.0000001));
    });

    test('converts negative values', () {
      expect(convertWeight(-500, 'g', 'kg'), closeTo(-0.5, 0.0000001));
    });

    test('returns null for an unsupported unit', () {
      expect(convertWeight(1, 'stone', 'kg'), isNull);
    });
  });

  group('Temperature conversions', () {
    test('converts Celsius and Fahrenheit', () {
      expect(convertTemperature(100, '°C', '°F'), closeTo(212, 0.0000001));
      expect(convertTemperature(32, '°F', '°C'), closeTo(0, 0.0000001));
    });

    test('returns the original value when the units match', () {
      expect(convertTemperature(25, '°C', '°C'), closeTo(25, 0.0000001));
      expect(convertTemperature(-40, '°F', '°F'), closeTo(-40, 0.0000001));
    });

    test('handles negative values and unsupported units', () {
      expect(convertTemperature(-40, '°C', '°F'), closeTo(-40, 0.0000001));
      expect(convertTemperature(10, 'Kelvin', '°C'), isNull);
      expect(convertTemperature(10, '°C', 'Kelvin'), isNull);
    });
  });
}
