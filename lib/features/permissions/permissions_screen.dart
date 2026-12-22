import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:permission_handler/permission_handler.dart';

import '../../app/providers.dart';
import '../../app/theme/trackup_theme.dart';
import '../../core/permissions/alarm_permission_helper.dart';
import '../../i18n/supported_languages.dart';

/// Diagnostic checklist guiding users through notification access, Play-safe
/// battery optimization deep-links, and background sweep health.
class PermissionsScreen extends ConsumerStatefulWidget {
  const PermissionsScreen({super.key});

  @override
  ConsumerState<PermissionsScreen> createState() => _PermissionsScreenState();
}

class _PermissionsScreenState extends ConsumerState<PermissionsScreen> {
  static const MethodChannel _platformChannel = MethodChannel(
    'com.trackup.app/platform_settings',
  );

  PermissionStatus _notificationStatus = PermissionStatus.denied;
  bool _batteryUnrestricted = false;
  bool _exactAlarmAllowed = true;
  bool _fullScreenAlarmAllowed = true;
  bool _loading = true;
  AppLifecycleListener? _lifecycleListener;

  bool get _isMobilePlatform {
    if (kIsWeb) return false;
    return defaultTargetPlatform == TargetPlatform.android ||
        defaultTargetPlatform == TargetPlatform.iOS;
  }

  @override
  void initState() {
    super.initState();
    _lifecycleListener = AppLifecycleListener(onResume: _refreshStatuses);
    _refreshStatuses();
  }

  @override
  void dispose() {
    _lifecycleListener?.dispose();
    super.dispose();
  }

  Future<void> _refreshStatuses() async {
    if (!_isMobilePlatform) {
      if (mounted) setState(() => _loading = false);
      return;
    }
    try {
      final notif = await Permission.notification.status;
      var battery = true;
      var exactAlarm = true;
      var fullScreenAlarm = true;
      if (defaultTargetPlatform == TargetPlatform.android) {
        try {
          battery =
              await _platformChannel.invokeMethod<bool>(
                'isIgnoringBatteryOptimizations',
              ) ??
              false;
        } catch (_) {
          battery = false;
        }
        exactAlarm = await AlarmPermissionHelper.canScheduleExactAlarms();
        fullScreenAlarm =
            await AlarmPermissionHelper.hasFullScreenAlarmAccess();
      }
      if (mounted) {
        setState(() {
          _notificationStatus = notif;
          _batteryUnrestricted = battery;
          _exactAlarmAllowed = exactAlarm;
          _fullScreenAlarmAllowed = fullScreenAlarm;
          _loading = false;
        });
      }
    } catch (_) {
      if (mounted) setState(() => _loading = false);
    }
  }

  Future<void> _requestNotification() async {
    if (!_isMobilePlatform) return;
    try {
      await ref.read(notificationServiceProvider).requestPermissions();
      final next = await Permission.notification.request();
      if (mounted) setState(() => _notificationStatus = next);
    } catch (_) {}
  }

  Future<void> _openBatterySettings() async {
    if (!_isMobilePlatform) return;
    try {
      if (defaultTargetPlatform == TargetPlatform.android) {
        await _platformChannel.invokeMethod<bool>(
          'openBatteryOptimizationSettings',
        );
        return;
      }
      await openAppSettings();
    } catch (_) {
      try {
        await openAppSettings();
      } catch (_) {}
    }
  }

  @override
  Widget build(BuildContext context) {
    final strings = tr(context);
    final brightness = Theme.of(context).brightness;
    final accent = context.accentTones;
    final isIOS = !kIsWeb && defaultTargetPlatform == TargetPlatform.iOS;
    final lastSweep = ref.watch(lastBackgroundSweepProvider).value;
    final sweepSummary = lastSweep?.timestampMs == null
        ? 'Waiting for first background sweep'
        : '${DateFormat('MMM d, HH:mm').format(DateTime.fromMillisecondsSinceEpoch(lastSweep!.timestampMs!))} — ${lastSweep.outcome ?? 'Done'}';

    return Scaffold(
      appBar: AppBar(
        title: Text(strings.permissions.title),
        actions: [
          IconButton(
            tooltip: strings.permissions.refreshStatus,
            onPressed: () {
              ref.invalidate(lastBackgroundSweepProvider);
              _refreshStatuses();
            },
            icon: const Icon(Icons.refresh_rounded),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _PermissionCard(
            icon: Icons.notifications_active_outlined,
            title: strings.permissions.priceDropNotifications,
            description: strings.permissions.priceDropNotificationsDesc,
            isGranted: _notificationStatus.isGranted,
            isLoading: _loading,
            actionLabel: _notificationStatus.isGranted
                ? strings.permissions.granted
                : strings.permissions.enableNotifications,
            onAction: _notificationStatus.isGranted
                ? null
                : _requestNotification,
          ),
          if (!isIOS) ...[
            const SizedBox(height: 12),
            _PermissionCard(
              icon: Icons.battery_saver_rounded,
              title: strings.permissions.unrestrictedBackgroundChecks,
              description: strings.permissions.unrestrictedBackgroundChecksDesc,
              isGranted: _batteryUnrestricted,
              isLoading: _loading,
              actionLabel: _batteryUnrestricted
                  ? strings.permissions.unrestricted
                  : strings.permissions.openBatterySettings,
              onAction: _batteryUnrestricted ? null : _openBatterySettings,
            ),
            const SizedBox(height: 12),
            _PermissionCard(
              icon: Icons.alarm_rounded,
              title: strings.permissions.alarmsReminders,
              description: strings.permissions.alarmsRemindersDesc,
              isGranted: _exactAlarmAllowed,
              isLoading: _loading,
              actionLabel: _exactAlarmAllowed
                  ? strings.permissions.allowed
                  : strings.permissions.openAlarmSettings,
              onAction: _exactAlarmAllowed
                  ? null
                  : AlarmPermissionHelper.openExactAlarmSettings,
            ),
            const SizedBox(height: 12),
            _PermissionCard(
              icon: Icons.fullscreen_rounded,
              title: strings.permissions.fullScreenAlarms,
              description: strings.permissions.fullScreenAlarmsDesc,
              isGranted: _fullScreenAlarmAllowed,
              isLoading: _loading,
              actionLabel: _fullScreenAlarmAllowed
                  ? strings.permissions.allowed
                  : strings.permissions.openFullScreenAlarmSettings,
              onAction: _fullScreenAlarmAllowed
                  ? null
                  : AlarmPermissionHelper.openMissingFullScreenAlarmSettings,
            ),
          ],
          const SizedBox(height: 12),
          Card(
            child: ListTile(
              leading: const Icon(Icons.sync_rounded),
              title: Text(strings.permissions.lastBackgroundSweep),
              subtitle: Text(sweepSummary),
            ),
          ),
          const SizedBox(height: 16),
          Card(
            color: accent.softContainerFor(brightness),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Text(
                isIOS
                    ? 'iOS runs background refreshes opportunistically and catches up whenever you open TrackUp. Avoid swiping TrackUp out of the App Switcher to keep background checks active.'
                    : 'Scheduled checks continue in the background even after swiping TrackUp from Recents, unless the app is manually Force Stopped in Android Settings.',
                style: Theme.of(context).textTheme.bodyMedium
                    ?.copyWith(color: accent.foregroundFor(brightness)),
              ),
            ),
          ),
          const SizedBox(height: 16),
          OutlinedButton.icon(
            onPressed: _isMobilePlatform ? openAppSettings : null,
            icon: const Icon(Icons.settings_applications_outlined),
            label: Text(strings.permissions.openSystemSettings),
          ),
        ],
      ),
    );
  }
}

class _PermissionCard extends StatelessWidget {
  const _PermissionCard({
    required this.icon,
    required this.title,
    required this.description,
    required this.isGranted,
    required this.isLoading,
    required this.actionLabel,
    this.onAction,
  });

  final IconData icon;
  final String title;
  final String description;
  final bool isGranted;
  final bool isLoading;
  final String actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, color: colorScheme.primary),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    title,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                ),
                Icon(
                  isGranted
                      ? Icons.check_circle_rounded
                      : Icons.pending_outlined,
                  color: isGranted
                      ? colorScheme.primary
                      : colorScheme.onSurfaceVariant,
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(description, style: Theme.of(context).textTheme.bodyMedium),
            const SizedBox(height: 12),
            FilledButton.tonal(
              onPressed: isLoading ? null : onAction,
              child: Text(actionLabel),
            ),
          ],
        ),
      ),
    );
  }
}
