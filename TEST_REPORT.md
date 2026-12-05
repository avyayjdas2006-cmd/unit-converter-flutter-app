# Final Test Report

**Executed command:** `D:\flutter\bin\flutter.bat test`  
**Result:** 25 automated tests passed.

| # | Test description | Input values | Expected output | Actual output | Status |
| --- | --- | --- | --- | --- | --- |
| 1 | Home categories | Home screen | Length, Weight, Temperature cards visible | All three cards visible | Pass |
| 2 | Navigation and back navigation | Tap each category, then back | Converter opens; home returns | All three routes opened and returned | Pass |
| 3 | Length dropdown units | Open From dropdown | m, km, mile, cm options | All four options visible | Pass |
| 4 | Weight dropdown units | Open From dropdown | kg, g, lb options | All three options visible | Pass |
| 5 | Temperature dropdown units | Open From dropdown | °C and °F options | Both options visible | Pass |
| 6 | Length conversion and dropdown update | `1 m`, then To `cm` | `0.0010 km`, then `100.0000 cm` | Expected values displayed | Pass |
| 7 | Swap selection and result | `1000 m`, swap | From/To exchange; `1000000.0000 m` | Units exchanged and result recalculated | Pass |
| 8 | Weight and temperature swap | Default unit pairs, swap | Source becomes g and °F respectively | Both categories swapped correctly | Pass |
| 9 | Empty input validation | Empty field | Enter-a-value message | Message displayed | Pass |
| 10 | Invalid input validation | `not a number` | Valid-number message | Message displayed | Pass |
| 11 | Inappropriate negative input | `-2 m` | Length-negative message | Message displayed | Pass |
| 12 | Negative temperature conversion | `-40 °C` | `-40.0000 °F` | `-40.0000 °F` | Pass |
| 13 | Zero conversion | `0 kg` | `0.0000 g` | `0.0000 g` | Pass |
| 14 | Decimal conversion and formatting | `1.5 m` | `0.0015 km` | `0.0015 km` | Pass |
| 15 | Clear input | `12.5 kg`, clear | Empty field, units unchanged | Result reset and units retained | Pass |
| 16 | Responsive narrow mobile layout | 320 × 640 logical pixels | No overflow | No exception | Pass |
| 17 | Responsive normal mobile layout | 412 × 915 logical pixels | No overflow | No exception | Pass |
| 18 | Responsive browser layout | 1280 × 720 logical pixels | No overflow | No exception | Pass |
| 19 | Keyboard-open layout | Focus numeric field | Scrollable with no overflow | No exception | Pass |
| 20 | Length utility assertions | km, mile, cm inputs | Base-metre values within tolerance | All passed | Pass |
| 21 | Weight utility assertions | kg and lb inputs | Expected base values within tolerance | All passed | Pass |
| 22 | Temperature utility assertions | Celsius/Fahrenheit inputs | Expected values within tolerance | All passed | Pass |
| 23 | Unsupported-unit handling | Unsupported symbols | `null` | `null` returned | Pass |
| 24 | Converter visual regressions | Length, Weight, Temperature | Matches approved golden images | All golden tests passed | Pass |
| 25 | Home-screen visual regression | Mobile home screen | Matches approved golden image | Golden test passed | Pass |

`flutter analyze` also completed with **No issues found**, and `flutter build web` completed successfully.
