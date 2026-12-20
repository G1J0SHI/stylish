import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:stylish/stylish.dart';

void main() {
  group('TonalScale & StylishColors', () {
    test('exposes static const CSS colors', () {
      expect(StylishColors.dodgerBlue, const Color(0xFF1E90FF));
      expect(StylishColors.black, const Color(0xFF000000));
      expect(StylishColors.white, const Color(0xFFFFFFFF));
    });

    test('generates 10 shades and 10 tints monotonically', () {
      const scale = TonalScale(Color(0xFFFEA910));

      expect(scale.shades, hasLength(10));
      expect(scale.tints, hasLength(10));
      expect(
        scale.shade(0.5).computeLuminance(),
        lessThan(scale.base.computeLuminance()),
      );
      expect(
        scale.tint(0.5).computeLuminance(),
        greaterThan(scale.base.computeLuminance()),
      );
      expect(scale.gradient.colors, hasLength(3));
    });

    test('computes WCAG contrast ratios and selects accessible onColor', () {
      final bw = TonalScale.contrastRatio(
        const Color(0xFF000000),
        const Color(0xFFFFFFFF),
      );
      expect(bw, closeTo(21.0, 0.05));

      expect(const Color(0xFF141416).onColor, const Color(0xFFFFFFFF));
      expect(const Color(0xFFFFEFDE).onColor, const Color(0xFF111827));
    });
  });

  group('SemanticColors & StyleTokens', () {
    test('supports copyWith and lerp across light and dark palettes', () {
      const light = SemanticColors.light();
      const dark = SemanticColors.dark();

      final overridden = light.copyWith(success: StylishColors.teal);
      expect(overridden.success, StylishColors.teal);
      expect(overridden.error, light.error);

      final mid = light.lerp(dark, 0.5);
      expect(mid.success, isNot(equals(light.success)));
      expect(mid.success, isNot(equals(dark.success)));
      expect(light.lerp(null, 0.5), light);
    });

    test('lerps StyleTokens spacing and radius cleanly', () {
      final mid = StyleTokens.standard.lerp(StyleTokens.compact, 0.5);
      expect(mid.spacing.unit, closeTo(3.75, 0.001));
      expect(mid.radius.lg, closeTo(14.0, 0.001));
      expect(StyleTokens.standard.lerp(null, 0.5), StyleTokens.standard);
    });
  });

  group('Decorations & Typography', () {
    test('builds card, pill, chamfer, and input decorations', () {
      final card = StyleDecorations.card(
        color: StylishColors.white,
        isDark: false,
        borderColor: StylishColors.gainsboro,
      );
      expect(card.boxShadow, isNotEmpty);

      final pill = StyleDecorations.pill(color: StylishColors.dodgerBlue);
      expect(pill.borderRadius, StyleRadius.standard.borderPill);

      final chamfer = StyleDecorations.chamfer(
        color: const Color(0xFF1B1B1D),
        borderColor: const Color(0xFF2A2A2D),
      );
      expect(chamfer.shape, isA<BeveledRectangleBorder>());

      final input = StyleDecorations.input(
        color: StylishColors.white,
        borderColor: StylishColors.grey,
      );
      expect(input.border, isNotNull);

      expect(StyleSpacing.space16, StyleSpacing.standard.lg);
      expect(StyleRadius.r12, StyleRadius.standard.md);
      expect(StyleRadius.rPill, StyleRadius.standard.pill);
      expect(StyleDecorations.chamferMd, 8.0);
    });

    test('adds tabular figures and slashed zero font features', () {
      const base = TextStyle(fontSize: 24);
      final numeric = base.numericReadout().bold.withColor(StylishColors.gold);

      expect(numeric.fontWeight, FontWeight.w700);
      expect(numeric.color, StylishColors.gold);
      expect(
        numeric.fontFeatures,
        containsAll(const <FontFeature>[
          FontFeature.tabularFigures(),
          FontFeature.slashedZero(),
        ]),
      );
    });
  });

  group('StyleTheme & BuildContext extensions', () {
    testWidgets('wires SemanticColors and StyleTokens into ThemeData', (
      tester,
    ) async {
      late SemanticColors seenSemantic;
      late StyleSpacing seenSpacing;
      late bool seenDark;

      const palette = ThemePalette(
        primary: Color(0xFFFEA910),
        darkBackground: Color(0xFF141416),
        darkSurface: Color(0xFF1B1B1D),
      );

      await tester.pumpWidget(
        MaterialApp(
          theme: StyleTheme.build(
            palette: palette,
            brightness: Brightness.dark,
            tokens: StyleTokens.compact,
          ),
          home: Builder(
            builder: (context) {
              seenSemantic = context.semanticColors;
              seenSpacing = context.spacing;
              seenDark = context.isDarkMode;
              return const SizedBox.shrink();
            },
          ),
        ),
      );

      expect(seenDark, isTrue);
      expect(seenSemantic.success, const SemanticColors.dark().success);
      expect(seenSpacing.unit, StyleTokens.compact.spacing.unit);
    });

    testWidgets('falls back safely when extensions are not registered', (
      tester,
    ) async {
      late SemanticColors fallbackSemantic;
      late StyleTokens fallbackTokens;

      await tester.pumpWidget(
        MaterialApp(
          theme: ThemeData.light(),
          home: Builder(
            builder: (context) {
              fallbackSemantic = context.semanticColors;
              fallbackTokens = context.styleTokens;
              return const SizedBox.shrink();
            },
          ),
        ),
      );

      expect(fallbackSemantic.info, const SemanticColors.light().info);
      expect(fallbackTokens.spacing.unit, StyleTokens.standard.spacing.unit);
    });
  });
}
