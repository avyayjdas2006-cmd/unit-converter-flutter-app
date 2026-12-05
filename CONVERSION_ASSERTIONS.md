# Conversion Assertions

These assertions use a small floating-point tolerance because decimal values are represented approximately by `double`.

```dart
const tolerance = 0.0000001;

assert((convertLength(1, 'km', 'm')! - 1000).abs() < tolerance);
assert((convertLength(1, 'mile', 'm')! - 1609.344).abs() < tolerance);
assert((convertLength(100, 'cm', 'm')! - 1).abs() < tolerance);

assert((convertWeight(1, 'kg', 'g')! - 1000).abs() < tolerance);
assert((convertWeight(1, 'lb', 'kg')! - 0.45359237).abs() < tolerance);

assert((convertTemperature(100, '°C', '°F')! - 212).abs() < tolerance);
assert((convertTemperature(32, '°F', '°C')! - 0).abs() < tolerance);
```

| Category | Assertion | Expected output |
| --- | --- | --- |
| Length | `convertLength(1, 'km', 'm')` | `1000.0` |
| Length | `convertLength(1, 'mile', 'm')` | `1609.344` |
| Length | `convertLength(100, 'cm', 'm')` | `1.0` |
| Weight | `convertWeight(1, 'kg', 'g')` | `1000.0` |
| Weight | `convertWeight(1, 'lb', 'kg')` | `0.45359237` |
| Temperature | `convertTemperature(100, '°C', '°F')` | `212.0` |
| Temperature | `convertTemperature(32, '°F', '°C')` | `0.0` |

The same values are covered by the executed unit tests in `test/conversion_utils_test.dart` using Flutter’s `closeTo` matcher.
