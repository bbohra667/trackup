import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../app/providers.dart';
import '../../app/router.dart';
import '../../app/theme/trackup_theme.dart';

/// Displays TrackUp's open-source mission, GitHub & license links, app version,
/// and a 5-tap version shortcut to unlock Developer Options ([DebugScreen]).
class AboutScreen extends ConsumerStatefulWidget {
  const AboutScreen({super.key});

  static const String repoUrl = 'https://github.com/bbohra667/trackup';
  static const String releasesUrl = '$repoUrl/releases';
  static const String issuesUrl = '$repoUrl/issues';
  static const String licenseUrl = '$repoUrl/blob/main/LICENSE';

  @override
  ConsumerState<AboutScreen> createState() => _AboutScreenState();
}

class _AboutScreenState extends ConsumerState<AboutScreen> {
  String _versionLabel = 'v1.0.0';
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
          _versionLabel = 'v${info.version}';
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

  Future<void> _openExternalUrl(String url) async {
    final uri = Uri.parse(url);
    try {
      final launched = await launchUrl(
        uri,
        mode: LaunchMode.externalApplication,
      );
      if (!launched && mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Could not open link in browser.')),
        );
      }
    } catch (_) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Could not open link in browser.')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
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
                  Text(
                    'TrackUp',
                    style: Theme.of(context).textTheme.headlineMedium,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'A completely open-source, private price tracker running 100% on your device. No accounts, no ads, no paywalls, and no data collection.',
                    style: Theme.of(context).textTheme.bodyLarge,
                  ),
                  const SizedBox(height: 10),
                  Text(
                    'Built by Burhanuddin Bohra',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                    ),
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
          const SizedBox(height: 12),
          Card(
            child: Column(
              children: [
                ListTile(
                  leading: const Icon(Icons.code_rounded),
                  title: const Text('Source Code'),
                  subtitle: const Text('github.com/bbohra667/trackup'),
                  trailing: const Icon(Icons.open_in_new_rounded, size: 18),
                  onTap: () => _openExternalUrl(AboutScreen.repoUrl),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.system_update_alt_rounded),
                  title: const Text('Releases & Updates'),
                  subtitle: const Text('Check GitHub Releases for new APKs'),
                  trailing: const Icon(Icons.open_in_new_rounded, size: 18),
                  onTap: () => _openExternalUrl(AboutScreen.releasesUrl),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.feedback_outlined),
                  title: const Text('Report a Bug or Request Feature'),
                  subtitle: const Text('Open an issue on GitHub'),
                  trailing: const Icon(Icons.open_in_new_rounded, size: 18),
                  onTap: () => _openExternalUrl(AboutScreen.issuesUrl),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.gavel_rounded),
                  title: const Text('License'),
                  subtitle: const Text('Apache License 2.0'),
                  trailing: const Icon(Icons.open_in_new_rounded, size: 18),
                  onTap: () => _openExternalUrl(AboutScreen.licenseUrl),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.description_outlined),
                  title: const Text('Open-Source Licenses'),
                  subtitle: const Text('View third-party package notices'),
                  trailing: const Icon(Icons.chevron_right_rounded),
                  onTap: () => showLicensePage(
                    context: context,
                    applicationName: 'TrackUp',
                    applicationVersion: _versionLabel,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
