import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:permission_handler/permission_handler.dart';

import '../../app/theme/trackup_motion.dart';
import '../../app/theme/trackup_theme.dart';

/// Diagnostic checklist screen guiding users through notification access and
/// background reliability settings.
class PermissionsScreen extends StatefulWidget {
  const PermissionsScreen({super.key});

  @override
  State<PermissionsScreen> createState() => _PermissionsScreenState();
}

class _PermissionsScreenState extends State<PermissionsScreen> {
  PermissionStatus _notificationStatus = PermissionStatus.denied;
  PermissionStatus _batteryStatus = PermissionStatus.denied;
  bool _loading = true;

  bool get _isMobilePlatform {
    if (kIsWeb) return false;
    return defaultTargetPlatform == TargetPlatform.android ||
        defaultTargetPlatform == TargetPlatform.iOS;
  }

  @override
  void initState() {
    super.initState();
    _refreshStatuses();
  }

  Future<void> _refreshStatuses() async {
    if (!_isMobilePlatform) {
      if (mounted) setState(() => _loading = false);
      return;
    }
    try {
      final notif = await Permission.notification.status;
      final battery = defaultTargetPlatform == TargetPlatform.android
          ? await Permission.ignoreBatteryOptimizations.status
          : PermissionStatus.granted;
      if (mounted) {
        setState(() {
          _notificationStatus = notif;
          _batteryStatus = battery;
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
      final next = await Permission.notification.request();
      if (mounted) setState(() => _notificationStatus = next);
    } catch (_) {}
  }

  Future<void> _requestBatteryExemption() async {
    if (!_isMobilePlatform || defaultTargetPlatform != TargetPlatform.android) {
      return;
    }
    try {
      final next = await Permission.ignoreBatteryOptimizations.request();
      if (mounted) setState(() => _batteryStatus = next);
    } catch (_) {}
  }

  @override
  Widget build(BuildContext context) {
    final brightness = Theme.of(context).brightness;
    final accent = context.accentTones;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Permissions'),
        actions: [
          IconButton(
            tooltip: 'Refresh Status',
            onPressed: _refreshStatuses,
            icon: const Icon(Icons.refresh_rounded),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _PermissionCard(
            icon: Icons.notifications_active_outlined,
            title: 'Price Drop Notifications',
            description: 'Allows TrackUp to notify you when prices drop or reach your target.',
            isGranted: _notificationStatus.isGranted,
            isLoading: _loading,
            actionLabel: _notificationStatus.isGranted
                ? 'Granted'
                : 'Enable Notifications',
            onAction: _notificationStatus.isGranted
                ? null
                : _requestNotification,
          ),
          const SizedBox(height: 12),
          _PermissionCard(
            icon: Icons.battery_saver_rounded,
            title: 'Unrestricted Background Checks',
            description: 'Prevents strict OS battery optimization from delaying scheduled price checks.',
            isGranted: _batteryStatus.isGranted,
            isLoading: _loading,
            actionLabel: _batteryStatus.isGranted
                ? 'Granted'
                : 'Allow Background Sync',
            onAction: _batteryStatus.isGranted
                ? null
                : _requestBatteryExemption,
          ),
          const SizedBox(height: 16),
          Card(
            color: accent.softContainerFor(brightness),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Text(
                'iOS runs background refreshes on OS-managed schedules and catches up automatically whenever you open TrackUp. Android runs checks via WorkManager.',
                style: Theme.of(context).textTheme.bodyMedium
                    ?.copyWith(color: accent.foregroundFor(brightness)),
              ),
            ),
          ),
          const SizedBox(height: 16),
          OutlinedButton.icon(
            onPressed: _isMobilePlatform ? openAppSettings : null,
            icon: const Icon(Icons.settings_applications_outlined),
            label: const Text('Open System Settings'),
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
    final brightness = Theme.of(context).brightness;
    final accent = context.accentTones;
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
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    title,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: isGranted
                        ? accent.softContainerFor(brightness)
                        : colorScheme.surfaceContainerHigh,
                    borderRadius: BorderRadius.circular(
                      TrackUpMotion.pillRadius,
                    ),
                  ),
                  child: Text(
                    isLoading ? '...' : (isGranted ? 'Active' : 'Needed'),
                    style: Theme.of(context).textTheme.labelSmall?.copyWith(
                      color: isGranted
                          ? accent.foregroundFor(brightness)
                          : colorScheme.onSurfaceVariant,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(description, style: Theme.of(context).textTheme.bodyMedium),
            const SizedBox(height: 12),
            FilledButton.tonal(onPressed: onAction, child: Text(actionLabel)),
          ],
        ),
      ),
    );
  }
}
