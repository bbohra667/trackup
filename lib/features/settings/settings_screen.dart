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
import '../../i18n/strings.g.dart';
import '../../i18n/supported_languages.dart';
import '../shared/cadence_slider.dart';
import '../shared/currency_picker_sheet.dart';
import '../shared/language_picker_sheet.dart';
import 'ad_blocker_sheet.dart';
import 'backup_restore_sheet.dart';
import 'custom_accent_color_sheet.dart';
import 'quiet_hours_sheet.dart';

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
    final activeLocale =
        ref.watch(appLocaleProvider).value ?? LocaleSettings.currentLocale;
    final activeLanguage = SupportedLanguages.byLocale(activeLocale);
    final strings = tr(context);
    void openAdBlockerSheet() {
      showModalBottomSheet<void>(
        context: context,
        isScrollControlled: true,
        builder: (_) => const AdBlockerSheet(),
      );
    }

    void openQuietHoursSheet() {
      showModalBottomSheet<void>(
        context: context,
        isScrollControlled: true,
        builder: (_) => const QuietHoursSheet(),
      );
    }

    final lastSweep = ref.watch(lastBackgroundSweepProvider).value;
    final lastSweepLabel = lastSweep?.timestampMs == null
        ? strings.settings.noSweepYet
        : '${DateFormat('MMM d, HH:mm').format(DateTime.fromMillisecondsSinceEpoch(lastSweep!.timestampMs!))} — ${lastSweep.outcome ?? 'Completed'}';
    final defaultCurrency = SupportedCurrencies.byCode(prefs.currencyCode);

    return Scaffold(
      appBar: AppBar(title: Text(strings.settings.title)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(
            strings.settings.appearance,
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 10),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    strings.settings.theme,
                    style: Theme.of(context).textTheme.titleSmall,
                  ),
                  const SizedBox(height: 10),
                  SizedBox(
                    width: double.infinity,
                    child: SegmentedButton<String>(
                      segments: [
                        ButtonSegment(
                          value: 'SYSTEM',
                          label: Text(strings.settings.themeSystem),
                        ),
                        ButtonSegment(
                          value: 'LIGHT',
                          label: Text(strings.settings.themeLight),
                        ),
                        ButtonSegment(
                          value: 'DARK',
                          label: Text(strings.settings.themeDark),
                        ),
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
                    title: Text(strings.settings.dynamicColors),
                    subtitle: Text(strings.settings.dynamicColorsSubtitle),
                    value: prefs.useDynamicColors,
                    onChanged: notifier.setUseDynamicColors,
                  ),
                  const Divider(height: 12),
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: const Icon(Icons.translate_rounded),
                    title: Text(strings.settings.language),
                    subtitle: Text(
                      activeLanguage.nativeName == activeLanguage.englishName
                          ? activeLanguage.englishName
                          : '${activeLanguage.englishName} (${activeLanguage.nativeName})',
                    ),
                    trailing: const Icon(Icons.chevron_right_rounded),
                    onTap: () async {
                      final localeNotifier = ref.read(
                        appLocaleProvider.notifier,
                      );
                      final picked = await showLanguagePickerSheet(
                        context,
                        selectedLocale: activeLocale,
                      );
                      if (picked != null) {
                        await localeNotifier.setLocale(picked);
                      }
                    },
                  ),
                  const SizedBox(height: 12),
                  Text(
                    strings.settings.accentTone,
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
                        strings.settings.displaySize,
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
                          child: Text(strings.common.reset),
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
                    strings.settings.displaySizeSubtitle,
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
            strings.settings.trackingNotifications,
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 10),
          Card(
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 16, 16, 12),
                  child: CadenceSlider(
                    title: strings.settings.checkInterval,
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
                  title: Text(strings.settings.defaultCurrency),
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
                  title: Text(strings.settings.lastBackgroundSweep),
                  subtitle: Text(
                    lastSweepLabel,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.labelSmall,
                  ),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.bedtime_outlined),
                  title: Text(strings.settings.quietHours),
                  subtitle: Text(
                    strings.settings.quietHoursSubtitle(
                      start:
                          '${prefs.quietHoursStart.toString().padLeft(2, '0')}:00',
                      end:
                          '${prefs.quietHoursEnd.toString().padLeft(2, '0')}:00',
                    ),
                  ),
                  trailing: Switch(
                    value: prefs.quietHoursEnabled,
                    onChanged: (enabled) => notifier.setQuietHours(
                      enabled: enabled,
                      startHour: prefs.quietHoursStart,
                      endHour: prefs.quietHoursEnd,
                    ),
                  ),
                  onTap: openQuietHoursSheet,
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.shield_outlined),
                  title: Text(strings.settings.adBlocker),
                  subtitle: Text(
                    adBlockEnabled
                        ? (adFilterMeta.domainCount > 0
                              ? 'On · ${adFilterMeta.domainCount} filter domains'
                              : 'On · Built-in list')
                        : 'Off',
                  ),
                  trailing: Switch(
                    value: adBlockEnabled,
                    onChanged: (enabled) async {
                      await ref
                          .read(backgroundStatusStoreProvider)
                          .setAdBlockerEnabled(enabled);
                      ref.invalidate(adBlockerEnabledProvider);
                      if (enabled && context.mounted) {
                        openAdBlockerSheet();
                      }
                    },
                  ),
                  onTap: openAdBlockerSheet,
                ),
                const Divider(height: 1),
                SwitchListTile(
                  title: Text(strings.settings.headsUpPriceRises),
                  subtitle: Text(strings.settings.headsUpSubtitle),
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
                  title: Text(strings.settings.desktopWebView),
                  subtitle: Text(strings.settings.desktopWebViewSubtitle),
                  value: prefs.useDesktopMode,
                  onChanged: notifier.setUseDesktopMode,
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          Text(
            strings.settings.organizationApp,
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 10),
          Card(
            child: Column(
              children: [
                ListTile(
                  leading: const Icon(Icons.sell_outlined),
                  title: Text(strings.settings.manageTags),
                  trailing: const Icon(Icons.chevron_right_rounded),
                  onTap: () => context.push(AppRoutes.manageTags),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.backup_outlined),
                  title: Text(strings.settings.backupRestore),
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
                  title: Text(strings.settings.recentlyDeleted),
                  trailing: const Icon(Icons.chevron_right_rounded),
                  onTap: () => context.push(AppRoutes.recentlyDeleted),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.verified_user_outlined),
                  title: Text(strings.settings.permissions),
                  trailing: const Icon(Icons.chevron_right_rounded),
                  onTap: () => context.push(AppRoutes.permissions),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.info_outline_rounded),
                  title: Text(strings.settings.aboutTrackUp),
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
