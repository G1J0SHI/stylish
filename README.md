# Stylish

![publisher][publisher]
![version][version]
![likes][likes]
![points][points]
![downloads][downloads]

Design tokens, tonal palettes, semantic `ThemeExtension`s, motion, and typography helpers for Flutter.

## Install

```sh
flutter pub add stylish
```

## Usage

```dart
import 'package:material_ui/material_ui.dart';
import 'package:stylish/stylish.dart';

const palette = ThemePalette(primary: Color(0xFFFEA910));

MaterialApp(
  theme: StyleTheme.build(palette: palette),
  darkTheme: StyleTheme.build(palette: palette, brightness: Brightness.dark),
  home: const MyHomePage(),
);

// Inside a widget
final semantic = context.semanticColors;
final style = context.textTheme.displayMedium?.numericReadout();
final onDark = TonalScale.onColorFor(StylishColors.dodgerBlue);
```

[publisher]: https://img.shields.io/pub/publisher/stylish
[version]: https://img.shields.io/pub/v/stylish
[likes]: https://img.shields.io/pub/likes/stylish
[points]: https://img.shields.io/pub/points/stylish
[downloads]: https://img.shields.io/pub/dm/stylish
