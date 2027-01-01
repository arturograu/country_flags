# Country Flags

[![Pub](https://img.shields.io/pub/v/country_flags.svg)](https://pub.dev/packages/country_flags)
![GitHub Workflow Status (with branch)](https://img.shields.io/github/actions/workflow/status/arturograu/country_flags/main.yaml?branch=main)
[![Pull Requests are welcome](https://img.shields.io/badge/license-MIT-blue)](https://github.com/arturograu/country_flags/blob/master/LICENSE)
[![codecov](https://codecov.io/gh/arturograu/country_flags/branch/main/graph/badge.svg?token=NVFK3CAP1S)](https://codecov.io/gh/arturograu/country_flags)
![Null safety](https://img.shields.io/badge/null%20safety-true-brightgreen)

A Flutter package for displaying the SVG image or the emoji of a country's flag.

The flags load about 6 times faster than parsing the SVGs at runtime, with no extra setup. See [Fast by default](#fast-by-default).

The flag can be generated using:

- Country codes
- Language codes
- Currency codes (following the [ISO 4217 standard](https://www.iban.com/currency-codes))

View the complete list of supported countries [here](https://www.iban.com/country-codes).

For a list of supported languages, visit www.lingoes.net/en/translator/langcode.htm (please note that not all language codes on the list are supported).

![Showcase](https://i.imgur.com/quh79th.gif)

### Image flags

![Image flags](country_flag_shapes.png)

### Emoji flags

![Emoji flags](emoji_flags.png)

## Fast by default

Every flag ships precompiled to a binary format, so your app never parses an SVG at runtime. There is nothing to configure: add the package and the flags are already optimized.

Loading a flag this way is about 6 times faster than parsing the same SVG with `flutter_svg`.

![Time to load one flag](flag_loading_benchmark.png)

## Installation

Simply add `country_flags` to your [pubspec.yaml](https://flutter.io/using-packages/) file.

```yml
dependencies:
  country_flags: ^4.0.0
```

## Usage

### Create a flag using a country code.

`fromCountryCode` supports 2 and 3 letter country code

```dart
CountryFlag.fromCountryCode('ES');
```

or

```dart
CountryFlag.fromCountryCode('ESP');
```
### Use a custom fallback

You can provide a custom widget to display when the flag code cannot be resolved.

```dart
CountryFlag.fromCountryCode(
  'XX',
  fallback: const Icon(Icons.public),
);
```

It also accepts the exceptionally reserved ISO 3166-1 codes that have their own flag (`AC`, `CP`, `DG`, `EU`, `IC`, `TA`, `UN`) and the ISO 3166-2 subdivisions that [flag-icons](https://github.com/lipis/flag-icons) provides (for example `GB-SCT`, `ES-CT` or `BQ-BO`):

```dart
CountryFlag.fromCountryCode('IC');
```

### Create a flag from a language code

```dart
CountryFlag.fromLanguageCode('en');
```

### Create a flag from a Currency code

```dart
CountryFlag.fromCurrencyCode('USD');
```

### Create a flag from a phone prefix

```dart
CountryFlag.fromPhonePrefix('+34');
```

### Tweak the size of the flag

```dart
CountryFlag.fromLanguageCode(
  'en',
  theme: const ImageTheme(
    width: 120,
    height: 80,
  ),
);
```

### Create a circular flag

```dart
CountryFlag.fromCountryCode(
  'ES',
  theme: const ImageTheme(
    shape: Circle(),
  ),
);
```

### Create a rectangular flag with rounded corners

```dart
CountryFlag.fromCountryCode(
  'ES',
  theme: const ImageTheme(
    shape: RoundedRectangle(6),
  ),
);
```

### Use the emoji theme

```dart
CountryFlag.fromCountryCode(
  'ES',
  theme: EmojiTheme(size: 60),
)
```

## Credits

Special thanks to [jovial_svg](https://github.com/zathras/jovial_svg) which is utilized to render the SVG images from binary files.
Many thanks to [bgoncharuck](https://github.com/bgoncharuck) for the implementation.

Acknowledgments to the [flag-icons](https://github.com/lipis/flag-icons) project for providing the necessary SVG flags.

## Alternatives

- [Flag](https://github.com/LunaGao/flag_flutter)
