import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../app/providers.dart';
import '../../app/router.dart';
import '../../app/theme/trackup_colors.dart';
import '../../data/preferences/user_preferences.dart';

/// Material 3 Expressive settings screen wiring Theme Mode, Dynamic Color,
/// the 10-swatch AccentTones selector, and core organization sub-routes.
class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final prefs =
        ref.watch(userPreferencesProvider).value ?? const UserPreferences();
    final notifier = ref.read(userPreferencesProvider.notifier);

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
                ListTile(
                  leading: const Icon(Icons.schedule_rounded),
                  title: const Text('Check Interval'),
                  subtitle: Text('Every ${prefs.checkIntervalMinutes} minutes'),
                  trailing: DropdownButton<int>(
                    value:
                        {
                          15,
                          30,
                          60,
                          180,
                          360,
                          720,
                          1440,
                        }.contains(prefs.checkIntervalMinutes)
                        ? prefs.checkIntervalMinutes
                        : 60,
                    underline: const SizedBox.shrink(),
                    items: const [
                      DropdownMenuItem(value: 15, child: Text('15m')),
                      DropdownMenuItem(value: 30, child: Text('30m')),
                      DropdownMenuItem(value: 60, child: Text('1h')),
                      DropdownMenuItem(value: 180, child: Text('3h')),
                      DropdownMenuItem(value: 360, child: Text('6h')),
                      DropdownMenuItem(value: 720, child: Text('12h')),
                      DropdownMenuItem(value: 1440, child: Text('24h')),
                    ],
                    onChanged: (val) async {
                      if (val != null) {
                        await notifier.setCheckIntervalMinutes(val);
                        await ref.read(reconcileBackgroundScheduleProvider)();
                      }
                    },
                  ),
                ),
                const Divider(height: 1),
                SwitchListTile(
                  title: const Text('Desktop WebView Default'),
                  subtitle: const Text('Use desktop Chrome user-agent'),
                  value: prefs.useDesktopMode,
                  onChanged: notifier.setUseDesktopMode,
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
