import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/providers.dart';
import '../../app/theme/trackup_motion.dart';
import '../../app/theme/trackup_theme.dart';
import '../../data/preferences/user_preferences.dart';
import '../../i18n/supported_languages.dart';

/// Modal bottom sheet letting users configure a custom Quiet Hours window
/// (start/end hour) that mutes all alerts including High-Priority Alarms.
class QuietHoursSheet extends ConsumerStatefulWidget {
  const QuietHoursSheet({super.key});

  @override
  ConsumerState<QuietHoursSheet> createState() => _QuietHoursSheetState();
}

class _QuietHoursSheetState extends ConsumerState<QuietHoursSheet> {
  static const List<({int start, int end})> _presets = [
    (start: 22, end: 7),
    (start: 22, end: 8),
    (start: 23, end: 7),
  ];

  late int _startHour;
  late int _endHour;
  bool _allowHighPriorityAlarms = false;
  bool _userToggledAlarms = false;
  bool _initialized = false;

  @override
  void initState() {
    super.initState();
    ref
        .read(backgroundStatusStoreProvider)
        .getAllowHighPriorityAlarmsInQuietHours()
        .then((value) {
          if (mounted &&
              !_userToggledAlarms &&
              _allowHighPriorityAlarms != value) {
            setState(() => _allowHighPriorityAlarms = value);
          }
        });
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_initialized) {
      final prefs =
          ref.read(userPreferencesProvider).value ?? const UserPreferences();
      _startHour = prefs.quietHoursStart.clamp(0, 23);
      _endHour = prefs.quietHoursEnd.clamp(0, 23);
      _allowHighPriorityAlarms =
          ref.read(allowHighPriorityAlarmsInQuietHoursProvider).value ?? false;
      _initialized = true;
    }
  }

  String _formatHour(int hour) => '${hour.toString().padLeft(2, '0')}:00';

  Future<void> _pickHour({required bool isStart}) async {
    final initial = isStart ? _startHour : _endHour;
    final picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay(hour: initial, minute: 0),
      initialEntryMode: TimePickerEntryMode.dialOnly,
      builder: (context, child) {
        return MediaQuery(
          data: MediaQuery.of(context).copyWith(alwaysUse24HourFormat: true),
          child: child ?? const SizedBox.shrink(),
        );
      },
    );
    if (picked == null || !mounted) return;
    setState(() {
      if (isStart) {
        _startHour = picked.hour;
      } else {
        _endHour = picked.hour;
      }
    });
  }

  Future<void> _save() async {
    final prefs =
        ref.read(userPreferencesProvider).value ?? const UserPreferences();
    await ref
        .read(userPreferencesProvider.notifier)
        .setQuietHours(
          enabled: prefs.quietHoursEnabled,
          startHour: _startHour,
          endHour: _endHour,
        );
    await ref
        .read(backgroundStatusStoreProvider)
        .setAllowHighPriorityAlarmsInQuietHours(_allowHighPriorityAlarms);
    ref.invalidate(allowHighPriorityAlarmsInQuietHoursProvider);
    if (mounted) Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final strings = tr(context);
    final colorScheme = Theme.of(context).colorScheme;

    return SafeArea(
      child: Padding(
        padding: EdgeInsets.fromLTRB(
          20,
          4,
          20,
          20 + MediaQuery.viewInsetsOf(context).bottom,
        ),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  Icon(
                    Icons.bedtime_outlined,
                    color: Theme.of(context).colorScheme.primary,
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      strings.settings.quietHours,
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Text(
                strings.settings.quietHoursSheetDesc,
                style: Theme.of(context).textTheme.bodyMedium
                    ?.copyWith(color: colorScheme.onSurfaceVariant),
              ),
              const SizedBox(height: 16),
              Material(
                color: colorScheme.surfaceContainerLow,
                clipBehavior: Clip.antiAlias,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(TrackUpMotion.cardRadius),
                  side: BorderSide(color: colorScheme.outlineVariant),
                ),
                child: SwitchListTile(
                  secondary: const Icon(Icons.alarm_on_outlined),
                  title: Text(strings.settings.quietHoursAllowAlarms),
                  subtitle: Text(
                    strings.settings.quietHoursAllowAlarmsSubtitle,
                  ),
                  value: _allowHighPriorityAlarms,
                  onChanged: (val) => setState(() {
                    _userToggledAlarms = true;
                    _allowHighPriorityAlarms = val;
                  }),
                ),
              ),
              const SizedBox(height: 14),
              Row(
                children: [
                  Expanded(
                    child: _HourSelectorCard(
                      label: strings.settings.quietHoursStart,
                      hourText: _formatHour(_startHour),
                      onDecrement: () =>
                          setState(() => _startHour = (_startHour + 23) % 24),
                      onIncrement: () =>
                          setState(() => _startHour = (_startHour + 1) % 24),
                      onTapTime: () => _pickHour(isStart: true),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _HourSelectorCard(
                      label: strings.settings.quietHoursEnd,
                      hourText: _formatHour(_endHour),
                      onDecrement: () =>
                          setState(() => _endHour = (_endHour + 23) % 24),
                      onIncrement: () =>
                          setState(() => _endHour = (_endHour + 1) % 24),
                      onTapTime: () => _pickHour(isStart: false),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  for (final preset in _presets)
                    ChoiceChip(
                      label: Text(
                        '${_formatHour(preset.start)} – ${_formatHour(preset.end)}',
                        style: context.expressiveText.labelMedium,
                      ),
                      selected:
                          _startHour == preset.start && _endHour == preset.end,
                      onSelected: (_) => setState(() {
                        _startHour = preset.start;
                        _endHour = preset.end;
                      }),
                    ),
                ],
              ),
              const SizedBox(height: 20),
              FilledButton(
                onPressed: _save,
                child: Text(strings.settings.saveQuietHours),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _HourSelectorCard extends StatelessWidget {
  const _HourSelectorCard({
    required this.label,
    required this.hourText,
    required this.onDecrement,
    required this.onIncrement,
    required this.onTapTime,
  });

  final String label;
  final String hourText;
  final VoidCallback onDecrement;
  final VoidCallback onIncrement;
  final VoidCallback onTapTime;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final brightness = Theme.of(context).brightness;
    final accent = context.accentTones;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainerLow,
        borderRadius: BorderRadius.circular(TrackUpMotion.cardRadius),
        border: Border.all(color: colorScheme.outlineVariant),
      ),
      child: Column(
        children: [
          Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: Theme.of(context).textTheme.labelMedium
                ?.copyWith(color: colorScheme.onSurfaceVariant),
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              IconButton(
                visualDensity: VisualDensity.compact,
                icon: const Icon(Icons.remove_rounded, size: 20),
                onPressed: onDecrement,
              ),
              InkWell(
                borderRadius: BorderRadius.circular(
                  TrackUpMotion.innerCardRadius,
                ),
                onTap: onTapTime,
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 6,
                    vertical: 4,
                  ),
                  child: Text(
                    hourText,
                    style: context.expressiveText.priceMedium.copyWith(
                      color: accent.foregroundFor(brightness),
                    ),
                  ),
                ),
              ),
              IconButton(
                visualDensity: VisualDensity.compact,
                icon: const Icon(Icons.add_rounded, size: 20),
                onPressed: onIncrement,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
