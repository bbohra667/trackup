import 'package:material_ui/material_ui.dart';

import '../../app/theme/trackup_colors.dart';
import '../../app/theme/trackup_motion.dart';

/// Opens a modal bottom sheet allowing the user to pick any custom Accent Tone
/// color via HSL sliders or hex code entry with live light/dark token preview.
Future<Color?> showCustomAccentColorSheet(
  BuildContext context, {
  required Color initialColor,
}) {
  return showModalBottomSheet<Color>(
    context: context,
    isScrollControlled: true,
    builder: (_) => _CustomAccentColorSheet(initialColor: initialColor),
  );
}

class _CustomAccentColorSheet extends StatefulWidget {
  const _CustomAccentColorSheet({required this.initialColor});

  final Color initialColor;

  @override
  State<_CustomAccentColorSheet> createState() =>
      _CustomAccentColorSheetState();
}

class _CustomAccentColorSheetState extends State<_CustomAccentColorSheet> {
  static final RegExp _hexInputRegex = RegExp(r'^#?([0-9a-fA-F]{6})$');

  late HSLColor _hsl;
  late TextEditingController _hexController;
  String? _hexError;

  @override
  void initState() {
    super.initState();
    final initialHsl = HSLColor.fromColor(widget.initialColor);
    _hsl = HSLColor.fromAHSL(
      1.0,
      initialHsl.hue,
      initialHsl.saturation.clamp(0.15, 1.0),
      initialHsl.lightness.clamp(0.2, 0.8),
    );
    _hexController = TextEditingController(text: _formatHex(_hsl.toColor()));
  }

  @override
  void dispose() {
    _hexController.dispose();
    super.dispose();
  }

  Color get _currentColor => _hsl.toColor();

  String _formatHex(Color color) {
    final rgb = (color.toARGB32() & 0xFFFFFF)
        .toRadixString(16)
        .padLeft(6, '0')
        .toUpperCase();
    return '#$rgb';
  }

  void _updateFromHsl(HSLColor next) {
    final formatted = _formatHex(next.toColor());
    setState(() {
      _hsl = next;
      _hexError = null;
      _hexController.value = TextEditingValue(
        text: formatted,
        selection: TextSelection.collapsed(offset: formatted.length),
      );
    });
  }

  void _onHexChanged(String raw) {
    final match = _hexInputRegex.firstMatch(raw.trim());
    if (match == null) {
      setState(() => _hexError = 'Enter 6 hex digits (#RRGGBB)');
      return;
    }
    final parsedValue = int.tryParse(match.group(1)!, radix: 16);
    if (parsedValue == null) return;
    final parsedColor = Color(0xFF000000 | parsedValue);
    final nextHsl = HSLColor.fromColor(parsedColor);
    setState(() {
      _hsl = HSLColor.fromAHSL(
        1.0,
        nextHsl.hue,
        nextHsl.saturation.clamp(0.15, 1.0),
        nextHsl.lightness.clamp(0.2, 0.8),
      );
      _hexError = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    final brightness = Theme.of(context).brightness;
    final previewTone = AccentToneRegistry.fromCustomColor(_currentColor);
    final bottomInset = MediaQuery.viewInsetsOf(context).bottom;

    return SafeArea(
      child: Padding(
        padding: EdgeInsets.fromLTRB(20, 4, 20, 20 + bottomInset),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                'Custom Accent Color',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.surfaceContainerHigh,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: previewTone.fill,
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        Icons.palette_rounded,
                        size: 20,
                        color: previewTone.onFill,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: previewTone.softContainerFor(brightness),
                        borderRadius: BorderRadius.circular(
                          TrackUpMotion.pillRadius,
                        ),
                      ),
                      child: Text(
                        '\$199.00',
                        style: TextStyle(
                          fontWeight: FontWeight.w700,
                          color: previewTone.foregroundFor(brightness),
                        ),
                      ),
                    ),
                    const Spacer(),
                    FilledButton(
                      onPressed: null,
                      style: FilledButton.styleFrom(
                        disabledBackgroundColor: previewTone.fill,
                        disabledForegroundColor: previewTone.onFill,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 8,
                        ),
                      ),
                      child: const Text('Sample'),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              Text('Hue', style: Theme.of(context).textTheme.labelMedium),
              const SizedBox(height: 6),
              Stack(
                alignment: Alignment.center,
                children: [
                  Container(
                    height: 12,
                    margin: const EdgeInsets.symmetric(horizontal: 16),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(6),
                      gradient: const LinearGradient(
                        colors: [
                          Color(0xFFFF0000),
                          Color(0xFFFFFF00),
                          Color(0xFF00FF00),
                          Color(0xFF00FFFF),
                          Color(0xFF0000FF),
                          Color(0xFFFF00FF),
                          Color(0xFFFF0000),
                        ],
                      ),
                    ),
                  ),
                  SliderTheme(
                    data: SliderTheme.of(context).copyWith(
                      activeTrackColor: Colors.transparent,
                      inactiveTrackColor: Colors.transparent,
                      thumbColor: _currentColor,
                    ),
                    child: Slider(
                      value: _hsl.hue.clamp(0.0, 360.0),
                      min: 0.0,
                      max: 360.0,
                      onChanged: (val) =>
                          _updateFromHsl(_hsl.withHue(val.clamp(0.0, 360.0))),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 6),
              Text(
                'Saturation',
                style: Theme.of(context).textTheme.labelMedium,
              ),
              Slider(
                value: _hsl.saturation.clamp(0.15, 1.0),
                min: 0.15,
                max: 1.0,
                activeColor: _currentColor,
                onChanged: (val) =>
                    _updateFromHsl(_hsl.withSaturation(val.clamp(0.15, 1.0))),
              ),
              Text('Lightness', style: Theme.of(context).textTheme.labelMedium),
              Slider(
                value: _hsl.lightness.clamp(0.2, 0.8),
                min: 0.2,
                max: 0.8,
                activeColor: _currentColor,
                onChanged: (val) =>
                    _updateFromHsl(_hsl.withLightness(val.clamp(0.2, 0.8))),
              ),
              const SizedBox(height: 6),
              TextField(
                controller: _hexController,
                textCapitalization: TextCapitalization.characters,
                decoration: InputDecoration(
                  labelText: 'Hex Code',
                  hintText: '#DE5C53',
                  errorText: _hexError,
                  border: const OutlineInputBorder(),
                ),
                onChanged: _onHexChanged,
              ),
              const SizedBox(height: 18),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => Navigator.of(context).pop(),
                      child: const Text('Cancel'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: FilledButton(
                      onPressed: _hexError == null
                          ? () => Navigator.of(context).pop(_currentColor)
                          : null,
                      child: const Text('Apply'),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
