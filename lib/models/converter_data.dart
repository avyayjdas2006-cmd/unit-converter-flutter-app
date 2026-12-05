/// The conversion categories supported by the application.
enum ConverterType { length, weight, temperature }

/// A selectable unit with a friendly label and conversion identifier.
class ConverterUnit {
  const ConverterUnit({required this.label, required this.symbol});

  final String label;
  final String symbol;
}

/// The unit choices passed into each reusable [ConverterPage].
///
/// Keeping this data outside of the home screen makes it easy to reuse in
/// navigation, tests, and future category cards without duplicating unit
/// definitions.
abstract final class ConverterUnits {
  static const List<ConverterUnit> length = [
    ConverterUnit(label: 'Metre', symbol: 'm'),
    ConverterUnit(label: 'Kilometre', symbol: 'km'),
    ConverterUnit(label: 'Mile', symbol: 'mile'),
    ConverterUnit(label: 'Centimetre', symbol: 'cm'),
  ];

  static const List<ConverterUnit> weight = [
    ConverterUnit(label: 'Kilogram', symbol: 'kg'),
    ConverterUnit(label: 'Gram', symbol: 'g'),
    ConverterUnit(label: 'Pound', symbol: 'lb'),
  ];

  static const List<ConverterUnit> temperature = [
    ConverterUnit(label: 'Celsius', symbol: '°C'),
    ConverterUnit(label: 'Fahrenheit', symbol: '°F'),
  ];
}
