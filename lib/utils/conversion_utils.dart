// Conversion helpers that do not depend on Flutter widgets.

const Map<String, double> _lengthUnitsInMetres = {
  'm': 1.0,
  'km': 1000.0,
  'mile': 1609.344,
  'cm': 0.01,
};

const Map<String, double> _weightUnitsInKilograms = {
  'kg': 1.0,
  'g': 0.001,
  'lb': 0.45359237,
};

/// Converts a length value between metres, kilometres, miles, and centimetres.
///
/// Returns `null` when either unit is unsupported.
double? convertLength(double inputValue, String fromUnit, String toUnit) {
  return _convertUsingBaseUnit(
    inputValue,
    fromUnit,
    toUnit,
    _lengthUnitsInMetres,
  );
}

/// Converts a weight value between kilograms, grams, and pounds.
///
/// Returns `null` when either unit is unsupported.
double? convertWeight(double inputValue, String fromUnit, String toUnit) {
  return _convertUsingBaseUnit(
    inputValue,
    fromUnit,
    toUnit,
    _weightUnitsInKilograms,
  );
}

/// Converts a temperature between Celsius and Fahrenheit.
///
/// Returns `null` when either unit is unsupported.
double? convertTemperature(double inputValue, String fromUnit, String toUnit) {
  if (fromUnit == toUnit && _isTemperatureUnit(fromUnit)) {
    return inputValue;
  }

  if (fromUnit == '°C' && toUnit == '°F') {
    return inputValue * 9 / 5 + 32;
  }

  if (fromUnit == '°F' && toUnit == '°C') {
    return (inputValue - 32) * 5 / 9;
  }

  return null;
}

double? _convertUsingBaseUnit(
  double inputValue,
  String fromUnit,
  String toUnit,
  Map<String, double> units,
) {
  final fromFactor = units[fromUnit];
  final toFactor = units[toUnit];

  if (fromFactor == null || toFactor == null) {
    return null;
  }

  final baseValue = inputValue * fromFactor;
  return baseValue / toFactor;
}

bool _isTemperatureUnit(String unit) {
  return unit == '°C' || unit == '°F';
}
