import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

/// 13 curated non-linear tracking cadence stops from 15 minutes to 24 hours.
abstract final class CadenceStops {
  static const List<int> minutes = <int>[
    15,
    30,
    45,
    60,
    90,
    120,
    180,
    240,
    360,
    480,
    720,
    1080,
    1440,
  ];

  static int indexForMinutes(int value) {
    var bestIdx = 0;
    var bestDist = (minutes.first - value).abs();
    for (var i = 1; i < minutes.length; i++) {
      final dist = (minutes[i] - value).abs();
      if (dist < bestDist) {
        bestDist = dist;
        bestIdx = i;
      }
    }
    return bestIdx;
  }

  static int minutesAt(int index) {
    final safeIdx = index.clamp(0, minutes.length - 1);
    return minutes[safeIdx];
  }

  static String formatMinutes(int value) {
    if (value < 60) return '${value}m';
    if (value % 60 == 0) return '${value ~/ 60}h';
    final hours = value / 60.0;
    return '${hours.toStringAsFixed(1)}h';
  }
}

/// Material 3 Expressive discrete slider across [CadenceStops.minutes] (`15m`–`24h`).
class CadenceSlider extends StatelessWidget {
  const CadenceSlider({
    super.key,
    required this.minutes,
    required this.onChanged,
    this.title = 'Check Interval',
    this.subtitle,
  });

  final int minutes;
  final ValueChanged<int> onChanged;
  final String title;
  final String? subtitle;

  @override
  Widget build(BuildContext context) {
    final index = CadenceStops.indexForMinutes(minutes);
    final snappedMinutes = CadenceStops.minutesAt(index);
    final formatted = CadenceStops.formatMinutes(snappedMinutes);
    final colorScheme = Theme.of(context).colorScheme;
    final caption =
        subtitle ??
        (!kIsWeb && defaultTargetPlatform == TargetPlatform.iOS
            ? 'Minimum interval; iOS schedules background checks opportunistically.'
            : 'Minimum interval ($formatted); WorkManager runs when connected.');

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(title, style: Theme.of(context).textTheme.titleSmall),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: colorScheme.secondaryContainer,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                formatted,
                style: Theme.of(context).textTheme.labelLarge
                    ?.copyWith(color: colorScheme.onSecondaryContainer),
              ),
            ),
          ],
        ),
        const SizedBox(height: 4),
        Text(
          caption,
          style: Theme.of(context).textTheme.bodySmall
              ?.copyWith(color: colorScheme.onSurfaceVariant),
        ),
        Slider(
          min: 0,
          max: (CadenceStops.minutes.length - 1).toDouble(),
          divisions: CadenceStops.minutes.length - 1,
          value: index.toDouble(),
          label: formatted,
          onChanged: (raw) {
            final nextMinutes = CadenceStops.minutesAt(raw.round());
            if (nextMinutes != snappedMinutes) {
              HapticFeedback.selectionClick();
              onChanged(nextMinutes);
            }
          },
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('15m', style: Theme.of(context).textTheme.labelSmall),
              Text('3h', style: Theme.of(context).textTheme.labelSmall),
              Text('24h', style: Theme.of(context).textTheme.labelSmall),
            ],
          ),
        ),
      ],
    );
  }
}
