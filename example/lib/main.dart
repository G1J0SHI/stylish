import 'package:material_ui/material_ui.dart';
import 'package:stylish/stylish.dart';

void main() => runApp(const StylishGalleryApp());

const List<ThemePreset> _presets = <ThemePreset>[
  ThemePreset(
    id: 'warm_amber',
    label: 'Warm Amber',
    description: 'Amber accent on clean obsidian / warm light surfaces',
    palette: ThemePalette(
      primary: Color(0xFFFEA910),
      secondary: Color(0xFFFFEFDE),
      darkBackground: Color(0xFF141416),
      darkSurface: Color(0xFF1C1C1F),
    ),
  ),
  ThemePreset(
    id: 'royal_plum',
    label: 'Royal Plum',
    description: 'Deep plum brand ramp with soft rose secondary',
    palette: ThemePalette(
      primary: Color(0xFF4B1E3D),
      secondary: Color(0xFFD3B1C2),
    ),
  ),
  ThemePreset(
    id: 'solar_cyan',
    label: 'Solar / Cyan',
    description: 'High-contrast cyan accent for technical HUD interfaces',
    palette: ThemePalette(
      primary: Color(0xFF00D1FF),
      secondary: Color(0xFFFFB020),
      darkBackground: Color(0xFF05060A),
      darkSurface: Color(0xFF0F131E),
    ),
  ),
];

/// Interactive gallery showcasing `stylish` design tokens and presets.
class StylishGalleryApp extends StatefulWidget {
  /// Creates a [StylishGalleryApp].
  const new({super.key});

  @override
  State<StylishGalleryApp> createState() => _StylishGalleryAppState();
}

class _StylishGalleryAppState extends State<StylishGalleryApp> {
  int _presetIndex = 0;
  bool _isDark = true;

  @override
  Widget build(BuildContext context) {
    final preset = _presets[_presetIndex];
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: StyleTheme.build(
        palette: preset.palette,
        brightness: _isDark ? Brightness.dark : Brightness.light,
      ),
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Stylish Tokens'),
          actions: <Widget>[
            IconButton(
              icon: Icon(_isDark ? Icons.light_mode : Icons.dark_mode),
              onPressed: () => setState(() => _isDark = !_isDark),
            ),
          ],
        ),
        body: Builder(
          builder: (context) {
            final semantic = context.semanticColors;
            final scale = TonalScale(context.colorScheme.primary);

            return ListView(
              padding: EdgeInsets.all(context.spacing.lg),
              children: <Widget>[
                Wrap(
                  spacing: context.spacing.sm,
                  runSpacing: context.spacing.sm,
                  children: List<Widget>.generate(_presets.length, (index) {
                    return ChoiceChip(
                      label: Text(_presets[index].label),
                      selected: index == _presetIndex,
                      onSelected: (_) => setState(() => _presetIndex = index),
                    );
                  }),
                ),
                StyleSpacing.vLg,
                Container(
                  padding: context.spacing.cardInsets,
                  decoration: StyleDecorations.card(
                    color: context.colorScheme.surfaceContainerLow,
                    isDark: context.isDarkMode,
                    borderColor: context.colorScheme.outlineVariant,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text(
                        '1,248.50',
                        style: context.textTheme.displayMedium
                            ?.numericReadout(),
                      ),
                      StyleSpacing.vXs,
                      Text(
                        preset.description ?? '',
                        style: context.textTheme.bodySmall,
                      ),
                    ],
                  ),
                ),
                StyleSpacing.vLg,
                Text('Tonal Scale', style: context.textTheme.titleMedium),
                StyleSpacing.vSm,
                Row(
                  children: <Widget>[
                    for (final step in <int>[1, 3, 5, 7, 9])
                      Expanded(
                        child: Container(
                          height: 36,
                          color: scale.tintStep(step),
                        ),
                      ),
                  ],
                ),
                Row(
                  children: <Widget>[
                    for (final step in <int>[1, 3, 5, 7, 9])
                      Expanded(
                        child: Container(
                          height: 36,
                          color: scale.shadeStep(step),
                        ),
                      ),
                  ],
                ),
                StyleSpacing.vLg,
                Text('Semantic Colors', style: context.textTheme.titleMedium),
                StyleSpacing.vSm,
                Wrap(
                  spacing: context.spacing.sm,
                  runSpacing: context.spacing.sm,
                  children: <Widget>[
                    _StatusChip(
                      'Success',
                      semantic.successContainer,
                      semantic.onSuccessContainer,
                    ),
                    _StatusChip(
                      'Warning',
                      semantic.warningContainer,
                      semantic.onWarningContainer,
                    ),
                    _StatusChip(
                      'Error',
                      semantic.errorContainer,
                      semantic.onErrorContainer,
                    ),
                    _StatusChip(
                      'Info',
                      semantic.infoContainer,
                      semantic.onInfoContainer,
                    ),
                  ],
                ),
                StyleSpacing.vLg,
                Container(
                  padding: context.spacing.cardInsets,
                  decoration: StyleDecorations.chamfer(
                    color: context.colorScheme.surfaceContainerLow,
                    borderColor: context.colorScheme.primary,
                  ),
                  child: Text(
                    'Chamfered HUD Surface (StyleDecorations.chamfer)',
                    style: context.textTheme.labelLarge,
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _StatusChip extends StatelessWidget {
  const new(this.label, this.background, this.foreground);

  final String label;
  final Color background;
  final Color foreground;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: context.spacing.md,
        vertical: context.spacing.xs,
      ),
      decoration: StyleDecorations.pill(color: background),
      child: Text(
        label,
        style: context.textTheme.labelMedium?.withColor(foreground),
      ),
    );
  }
}
