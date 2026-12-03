import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/providers.dart';
import '../../app/router.dart';
import '../../app/theme/trackup_colors.dart';
import '../../app/theme/trackup_motion.dart';
import '../../app/theme/trackup_theme.dart';
import '../../core/currency/supported_currencies.dart';
import '../../data/preferences/background_status_store.dart';
import '../../data/preferences/user_preferences.dart';
import '../shared/cadence_slider.dart';
import '../shared/currency_picker_sheet.dart';
import 'ad_blocker_sheet.dart';
import 'backup_restore_sheet.dart';
import 'custom_accent_color_sheet.dart';

/// Material 3 Expressive settings screen wiring Theme Mode, Dynamic Color,
/// the 10-swatch AccentTones selector, and core organization sub-routes.
class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final prefs =
        ref.watch(userPreferencesProvider).value ?? const UserPreferences();
    final notifier = ref.read(userPreferencesProvider.notifier);
    final uiScale =
        (ref.watch(uiScaleProvider).value ??
                BackgroundStatusStore.defaultUiScale)
            .clamp(
              BackgroundStatusStore.minUiScale,
              BackgroundStatusStore.maxUiScale,
            );
    final brightness = Theme.of(context).brightness;
    final accent = context.accentTones;
    final headsUpPriceRises =
        ref.watch(headsUpPriceRisesProvider).value ?? false;
    final adBlockEnabled = ref.watch(adBlockerEnabledProvider).value ?? true;
    final adFilterMeta =
        ref.watch(adFilterMetaProvider).value ??
        (updatedAtMs: null, domainCount: 0);
    final lastSweep = ref.watch(lastBackgroundSweepProvider).value;
    final lastSweepLabel = lastSweep?.timestampMs == null
        ? 'No background sweep recorded yet'
        : '${DateFormat('MMM d, HH:mm').format(DateTime.fromMillisecondsSinceEpoch(lastSweep!.timestampMs!))} — ${lastSweep.outcome ?? 'Completed'}';
    final defaultCurrency = SupportedCurrencies.byCode(prefs.currencyCode);

    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text('Appearance', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 10),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Theme', style: Theme.of(context).textTheme.titleSmall),
                  const SizedBox(height: 10),
                  SizedBox(
                    width: double.infinity,
                    child: SegmentedButton<String>(
                      segments: const [
                        ButtonSegment(value: 'SYSTEM', label: Text('System')),
                        ButtonSegment(value: 'LIGHT', label: Text('Light')),
                        ButtonSegment(value: 'DARK', label: Text('Dark')),
                      ],
                      selected: {prefs.themeMode.toUpperCase()},
                      onSelectionChanged: (selection) {
                        notifier.setThemeMode(selection.first);
                      },
                    ),
                  ),
                  const SizedBox(height: 16),
                  SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    title: const Text('Dynamic Colors'),
                    subtitle: const Text(
                      'Match wallpaper palette when supported',
                    ),
                    value: prefs.useDynamicColors,
                    onChanged: notifier.setUseDynamicColors,
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'Accent Tone',
                    style: Theme.of(context).textTheme.titleSmall,
                  ),
                  const SizedBox(height: 10),
                  Wrap(
                    spacing: 10,
                    runSpacing: 10,
                    children: [
                      for (final preset in AccentToneRegistry.presets)
                        _AccentSwatch(
                          preset: preset,
                          isSelected:
                              prefs.accentColor.toLowerCase() == preset.key,
                          onTap: () => notifier.setAccentColor(preset.key),
                        ),
                      _CustomAccentSwatch(
                        customColor: AccentToneRegistry.tryParseCustomColor(
                          prefs.accentColor,
                        ),
                        onTap: () async {
                          final initial =
                              AccentToneRegistry.tryParseCustomColor(
                                prefs.accentColor,
                              ) ??
                              AccentToneRegistry.byKey(prefs.accentColor).fill;
                          final picked = await showCustomAccentColorSheet(
                            context,
                            initialColor: initial,
                          );
                          if (picked != null) {
                            await notifier.setAccentColor(
                              AccentToneRegistry.customKeyForColor(picked),
                            );
                          }
                        },
                      ),
                    ],
                  ),
                  const Divider(height: 28),
                  Row(
                    children: [
                      Text(
                        'Display Size (DPI)',
                        style: Theme.of(context).textTheme.titleSmall,
                      ),
                      const Spacer(),
                      if ((uiScale - 1.0).abs() >= 0.001)
                        TextButton(
                          style: TextButton.styleFrom(
                            visualDensity: VisualDensity.compact,
                            padding: const EdgeInsets.symmetric(horizontal: 8),
                          ),
                          onPressed: () => ref
                              .read(uiScaleProvider.notifier)
                              .setScale(BackgroundStatusStore.defaultUiScale),
                          child: const Text('Reset'),
                        ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: accent.softContainerFor(brightness),
                          borderRadius: BorderRadius.circular(
                            TrackUpMotion.pillRadius,
                          ),
                        ),
                        child: Text(
                          '${(uiScale * 100).round()}%',
                          style: context.expressiveText.labelMedium.copyWith(
                            color: accent.foregroundFor(brightness),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Resize the entire app interface',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                  Slider(
                    value: uiScale,
                    min: BackgroundStatusStore.minUiScale,
                    max: BackgroundStatusStore.maxUiScale,
                    divisions: 6,
                    onChanged: (val) =>
                        ref.read(uiScaleProvider.notifier).setScale(val),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        '85%',
                        style: Theme.of(context).textTheme.labelSmall,
                      ),
                      Text(
                        '100%',
                        style: Theme.of(context).textTheme.labelSmall,
                      ),
                      Text(
                        '115%',
                        style: Theme.of(context).textTheme.labelSmall,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),
          Text(
            'Tracking & Notifications',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 10),
          Card(
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 16, 16, 12),
                  child: CadenceSlider(
                    title: 'Check Interval',
                    minutes: prefs.checkIntervalMinutes,
                    onChanged: (val) async {
                      await notifier.setCheckIntervalMinutes(val);
                      await ref.read(reconcileBackgroundScheduleProvider)();
                    },
                  ),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.currency_exchange_rounded),
                  title: const Text('Default Currency'),
                  subtitle: Text(
                    '${defaultCurrency.symbol} ${defaultCurrency.code} — ${defaultCurrency.name}',
                  ),
                  trailing: const Icon(Icons.chevron_right_rounded),
                  onTap: () async {
                    final selected = await showCurrencyPickerSheet(
                      context,
                      selectedCode: prefs.currencyCode,
                    );
                    if (selected != null) {
                      await notifier.setCurrencyCode(selected);
                    }
                  },
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.sync_rounded),
                  title: const Text('Last Background Sweep'),
                  subtitle: Text(
                    lastSweepLabel,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.labelSmall,
                  ),
                ),
                const Divider(height: 1),
                SwitchListTile(
                  title: const Text('Heads-Up for Price Rises'),
                  subtitle: const Text('Show priority pop-up banners'),
                  value: headsUpPriceRises,
                  onChanged: (enabled) async {
                    await ref
                        .read(backgroundStatusStoreProvider)
                        .setHeadsUpForPriceRises(enabled);
                    ref.invalidate(headsUpPriceRisesProvider);
                  },
                ),
                const Divider(height: 1),
                SwitchListTile(
                  title: const Text('Desktop WebView Default'),
                  subtitle: const Text('Use desktop Chrome user-agent'),
                  value: prefs.useDesktopMode,
                  onChanged: notifier.setUseDesktopMode,
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.shield_outlined),
                  title: const Text('Ad Blocker'),
                  subtitle: Text(
                    adBlockEnabled
                        ? (adFilterMeta.domainCount > 0
                              ? 'On · ${adFilterMeta.domainCount} filter domains'
                              : 'On · Built-in list')
                        : 'Off',
                  ),
                  trailing: const Icon(Icons.chevron_right_rounded),
                  onTap: () => showModalBottomSheet<void>(
                    context: context,
                    isScrollControlled: true,
                    builder: (_) => const AdBlockerSheet(),
                  ),
                ),
                const Divider(height: 1),
                SwitchListTile(
                  title: const Text('Quiet Hours'),
                  subtitle: Text(
                    'Silence alerts from ${prefs.quietHoursStart.toString().padLeft(2, '0')}:00 to ${prefs.quietHoursEnd.toString().padLeft(2, '0')}:00',
                  ),
                  value: prefs.quietHoursEnabled,
                  onChanged: (enabled) => notifier.setQuietHours(
                    enabled: enabled,
                    startHour: prefs.quietHoursStart,
                    endHour: prefs.quietHoursEnd,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          Text(
            'Organization & App',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 10),
          Card(
            child: Column(
              children: [
                ListTile(
                  leading: const Icon(Icons.sell_outlined),
                  title: const Text('Manage Tags'),
                  trailing: const Icon(Icons.chevron_right_rounded),
                  onTap: () => context.push(AppRoutes.manageTags),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.backup_outlined),
                  title: const Text('Backup & Restore'),
                  trailing: const Icon(Icons.chevron_right_rounded),
                  onTap: () => showModalBottomSheet<void>(
                    context: context,
                    isScrollControlled: true,
                    builder: (_) => const BackupRestoreSheet(),
                  ),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.delete_outline_rounded),
                  title: const Text('Recently Deleted'),
                  trailing: const Icon(Icons.chevron_right_rounded),
                  onTap: () => context.push(AppRoutes.recentlyDeleted),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.verified_user_outlined),
                  title: const Text('Permissions'),
                  trailing: const Icon(Icons.chevron_right_rounded),
                  onTap: () => context.push(AppRoutes.permissions),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.info_outline_rounded),
                  title: const Text('About TrackUp'),
                  trailing: const Icon(Icons.chevron_right_rounded),
                  onTap: () => context.push(AppRoutes.about),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _AccentSwatch extends StatelessWidget {
  const _AccentSwatch({
    required this.preset,
    required this.isSelected,
    required this.onTap,
  });

  final TrackUpAccentTones preset;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final borderColor = isSelected
        ? Theme.of(context).colorScheme.onSurface
        : Colors.transparent;

    return Tooltip(
      message: preset.label,
      child: InkWell(
        onTap: onTap,
        customBorder: const CircleBorder(),
        child: Container(
          width: 40,
          height: 40,
          padding: const EdgeInsets.all(3),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: borderColor, width: 2.5),
          ),
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: preset.fill,
              shape: BoxShape.circle,
            ),
            child: isSelected
                ? Icon(Icons.check_rounded, size: 18, color: preset.onFill)
                : null,
          ),
        ),
      ),
    );
  }
}

class _CustomAccentSwatch extends StatelessWidget {
  const _CustomAccentSwatch({required this.customColor, required this.onTap});

  final Color? customColor;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final isSelected = customColor != null;
    final iconColor = isSelected
        ? (customColor!.computeLuminance() > 0.42
              ? AccentToneRegistry.sharedOnFill
              : Colors.white)
        : colorScheme.onSurfaceVariant;

    return Tooltip(
      message: 'Custom Color',
      child: InkWell(
        onTap: onTap,
        customBorder: const CircleBorder(),
        child: Container(
          width: 40,
          height: 40,
          padding: const EdgeInsets.all(3),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(
              color: isSelected ? colorScheme.onSurface : colorScheme.outline,
              width: isSelected ? 2.5 : 1.5,
            ),
          ),
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: customColor ?? colorScheme.surfaceContainerHigh,
              shape: BoxShape.circle,
            ),
            child: Icon(
              isSelected ? Icons.check_rounded : Icons.colorize_rounded,
              size: 18,
              color: iconColor,
            ),
          ),
        ),
      ),
    );
  }
}
