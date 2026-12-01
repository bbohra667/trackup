import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:package_info_plus/package_info_plus.dart';

import '../../app/providers.dart';
import '../../app/router.dart';
import '../../app/theme/trackup_motion.dart';
import '../../app/theme/trackup_theme.dart';

/// Displays TrackUp's open-source mission, app version, and a 5-tap version
/// shortcut to unlock Developer Options ([DebugScreen]).
class AboutScreen extends ConsumerStatefulWidget {
  const AboutScreen({super.key});

  @override
  ConsumerState<AboutScreen> createState() => _AboutScreenState();
}

class _AboutScreenState extends ConsumerState<AboutScreen> {
  String _versionLabel = 'v1.0.0 (1)';
  int _tapCount = 0;

  @override
  void initState() {
    super.initState();
    _loadPackageInfo();
  }

  Future<void> _loadPackageInfo() async {
    try {
      final info = await PackageInfo.fromPlatform();
      if (mounted) {
        setState(() {
          _versionLabel = 'v${info.version} (${info.buildNumber})';
        });
      }
    } catch (_) {
      // Keep safe default fallback in unit tests.
    }
  }

  Future<void> _onVersionTap(bool devEnabled) async {
    if (devEnabled) return;
    _tapCount++;
    if (_tapCount >= 5) {
      _tapCount = 0;
      await ref
          .read(backgroundStatusStoreProvider)
          .setDeveloperModeEnabled(true);
      ref.invalidate(developerModeEnabledProvider);
      if (mounted) {
        context.push(AppRoutes.debug);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final brightness = Theme.of(context).brightness;
    final accent = context.accentTones;
    final devEnabled = ref.watch(developerModeEnabledProvider).value ?? false;

    return Scaffold(
      appBar: AppBar(title: const Text('About TrackUp')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      color: accent.softContainerFor(brightness),
                      borderRadius: BorderRadius.circular(
                        TrackUpMotion.pillRadius,
                      ),
                    ),
                    child: Text(
                      'Open Source · Local First',
                      style: context.expressiveText.labelMedium.copyWith(
                        color: accent.foregroundFor(brightness),
                      ),
                    ),
                  ),
                  const SizedBox(height: 14),
                  Text(
                    'TrackUp',
                    style: Theme.of(context).textTheme.headlineMedium,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'A completely open-source, private price tracker running 100% on your device. No accounts, no ads, no paywalls, and no data collection.',
                    style: Theme.of(context).textTheme.bodyLarge,
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          Card(
            child: Column(
              children: [
                ListTile(
                  leading: const Icon(Icons.tag_rounded),
                  title: const Text('Version'),
                  trailing: Text(
                    _versionLabel,
                    style: context.expressiveText.priceSmall,
                  ),
                  onTap: () => _onVersionTap(devEnabled),
                ),
                if (devEnabled) ...[
                  const Divider(height: 1),
                  ListTile(
                    leading: const Icon(Icons.bug_report_outlined),
                    title: const Text('Diagnostics & Debug Tools'),
                    trailing: const Icon(Icons.chevron_right_rounded),
                    onTap: () => context.push(AppRoutes.debug),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}
