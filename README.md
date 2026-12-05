# Unit Converter App

A responsive Flutter application for converting common Length, Weight, and Temperature units. It was built as Project 04 for a virtual internship and demonstrates reusable widgets, navigation, state management, input validation, and automated testing.

## Objectives

- Provide simple conversions for length, weight, and temperature.
- Reuse one configurable converter screen instead of creating a screen for every category.
- Give clear validation feedback and a polished, responsive Material interface.
- Verify conversion calculations and user interactions with automated tests.

## Features

- Home screen with Length, Weight, and Temperature converter cards.
- One reusable `ConverterPage` supplied with a title, converter type, and units.
- Decimal numeric input, clear-input control, and live results.
- From/To dropdown menus and a swap control that preserves the entered value.
- Input validation for empty, invalid, non-finite, and inappropriate negative values.
- Negative temperatures are supported; Length and Weight reject negative values.
- Results display four decimal places.
- Responsive scrolling layout for narrow screens, browser layouts, and an open keyboard.

## Technologies

- Flutter (SDK installed locally at `D:\flutter`)
- Dart 3.13.5
- Material 3
- `flutter_test` for unit, widget, navigation, responsive-layout, and golden tests

## Main Widgets

`MaterialApp`, `Scaffold`, `AppBar`, `ListView`, `SingleChildScrollView`, `Card`, `InkWell`, `TextField`, `DropdownButtonFormField`, `IconButton`, `Container`, `LayoutBuilder`, `ConstrainedBox`, and `Navigator`.

## Conversion Formulas

Length and Weight conversions first convert to a base unit, then convert to the destination unit:

- Length base: metre (`m`)
- Weight base: kilogram (`kg`)
- Celsius to Fahrenheit: `F = C × 9 / 5 + 32`
- Fahrenheit to Celsius: `C = (F - 32) × 5 / 9`

The math is kept in `lib/utils/conversion_utils.dart`. Four-decimal rounding is only applied when the result is displayed.

## Project Structure

```text
unit_converter_app/
├── lib/
│   ├── main.dart
│   ├── models/converter_data.dart
│   ├── screens/home_page.dart
│   ├── screens/converter_page.dart
│   └── utils/conversion_utils.dart
├── test/
│   ├── conversion_utils_test.dart
│   ├── converter_page_test.dart
│   ├── converter_screens_golden_test.dart
│   ├── home_screen_golden_test.dart
│   └── goldens/
├── screenshots/
├── CONVERSION_ASSERTIONS.md
├── TEST_REPORT.md
├── dartpad_source.dart
├── pubspec.yaml
└── README.md
```

## Run Locally

1. Open a terminal in this folder.
2. Fetch packages: `D:\flutter\bin\flutter.bat pub get`
3. Run on a connected device or browser: `D:\flutter\bin\flutter.bat run`

## Testing and Web Build

```powershell
D:\flutter\bin\flutter.bat analyze
D:\flutter\bin\flutter.bat test
D:\flutter\bin\flutter.bat build web
```

The final verification completed successfully: analysis reported no issues, all 25 automated tests passed, and the web build produced `build/web`.

## Screenshots

Real application screenshots are stored in `screenshots/`:

![Home screen](screenshots/home_screen.png)

![Length converter](screenshots/length_converter.png)

![Weight converter](screenshots/weight_converter.png)

![Temperature converter](screenshots/temperature_converter.png)

These are real browser captures supplied for this project. The three converter captures show the initial empty-input state. If the internship reviewer specifically requires visible result values, open each converter, enter a value, and replace the corresponding image with a fresh capture showing the result.

To recapture them manually, run the app, open each converter from the home screen, enter a value, and use the operating system’s screenshot tool. Save each file with the exact name above in this folder.

## DartPad

`dartpad_source.dart` is a standalone Flutter source file with no third-party dependencies. To use it:

1. Open [DartPad](https://dartpad.dev/).
2. Choose **Flutter** mode.
3. Replace the editor contents with `dartpad_source.dart`.
4. Select **Run** to verify the app.
5. Use DartPad’s **Save** or **Share** control to create your own link. A local source file does not create a public DartPad link automatically.

## Submission Details

- Suggested GitHub repository name: `unit-converter-app`
- Do not upload `build/`, `.dart_tool/`, or local SDK configuration files.
- Include this README, `CONVERSION_ASSERTIONS.md`, `TEST_REPORT.md`, `dartpad_source.dart`, and the four real screenshots in the final submission.
- No repository has been pushed and no internship-platform submission has been made by this project.
