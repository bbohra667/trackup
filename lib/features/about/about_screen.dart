import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../app/providers.dart';
import '../../app/router.dart';
import '../../app/theme/trackup_theme.dart';
import '../../i18n/supported_languages.dart';
import '../shared/app_update_sheet.dart';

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
  bool _checkingForUpdates = false;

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
    final strings = tr(context);
    final uri = Uri.parse(url);
    try {
      final launched = await launchUrl(
        uri,
        mode: LaunchMode.externalApplication,
      );
      if (!launched && mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(strings.about.openLinkError)));
      }
    } catch (_) {
      if (mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(strings.about.openLinkError)));
      }
    }
  }

  Future<void> _checkForUpdates() async {
    if (_checkingForUpdates) return;
    final strings = tr(context);
    setState(() => _checkingForUpdates = true);
    try {
      final update = await ref
          .read(appUpdateServiceProvider)
          .checkForUpdate(ignoreSkipped: true);
      if (!mounted) return;
      if (update != null) {
        await showAppUpdateSheet(context, update);
      } else {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(strings.about.upToDate)));
      }
    } catch (_) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(strings.about.updateCheckFailed)),
        );
      }
    } finally {
      if (mounted) {
        setState(() => _checkingForUpdates = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final strings = tr(context);
    final devEnabled = ref.watch(developerModeEnabledProvider).value ?? false;
    final autoCheckUpdates = ref.watch(autoCheckUpdatesProvider).value ?? true;

    return Scaffold(
      appBar: AppBar(title: Text(strings.about.title)),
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
                    strings.about.appName,
                    style: Theme.of(context).textTheme.headlineMedium,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    strings.about.description,
                    style: Theme.of(context).textTheme.bodyLarge,
                  ),
                  const SizedBox(height: 10),
                  Text(
                    strings.about.builtBy,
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
                  title: Text(strings.about.version),
                  trailing: Text(
                    _versionLabel,
                    style: context.expressiveText.priceSmall,
                  ),
                  onTap: () => _onVersionTap(devEnabled),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.system_update_rounded),
                  title: Text(strings.about.checkForUpdates),
                  subtitle: _checkingForUpdates
                      ? Text(strings.about.checkingForUpdates)
                      : null,
                  trailing: _checkingForUpdates
                      ? const SizedBox(
                          width: 20,
                          height: 20,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : const Icon(Icons.chevron_right_rounded),
                  onTap: _checkingForUpdates ? null : _checkForUpdates,
                ),
                const Divider(height: 1),
                SwitchListTile(
                  secondary: const Icon(Icons.update_rounded),
                  title: Text(strings.settings.autoCheckUpdates),
                  subtitle: Text(strings.settings.autoCheckUpdatesSubtitle),
                  value: autoCheckUpdates,
                  onChanged: (enabled) => ref
                      .read(autoCheckUpdatesProvider.notifier)
                      .setEnabled(enabled),
                ),
                if (devEnabled) ...[
                  const Divider(height: 1),
                  ListTile(
                    leading: const Icon(Icons.bug_report_outlined),
                    title: Text(strings.about.diagnosticsDebug),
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
                  title: Text(strings.about.sourceCode),
                  subtitle: const Text('github.com/bbohra667/trackup'),
                  trailing: const Icon(Icons.open_in_new_rounded, size: 18),
                  onTap: () => _openExternalUrl(AboutScreen.repoUrl),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.system_update_alt_rounded),
                  title: Text(strings.about.releasesUpdates),
                  subtitle: Text(strings.about.releasesSubtitle),
                  trailing: const Icon(Icons.open_in_new_rounded, size: 18),
                  onTap: () => _openExternalUrl(AboutScreen.releasesUrl),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.feedback_outlined),
                  title: Text(strings.about.reportBug),
                  subtitle: Text(strings.about.reportBugSubtitle),
                  trailing: const Icon(Icons.open_in_new_rounded, size: 18),
                  onTap: () => _openExternalUrl(AboutScreen.issuesUrl),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.gavel_rounded),
                  title: Text(strings.about.license),
                  subtitle: Text(strings.about.licenseSubtitle),
                  trailing: const Icon(Icons.open_in_new_rounded, size: 18),
                  onTap: () => _openExternalUrl(AboutScreen.licenseUrl),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.description_outlined),
                  title: Text(strings.about.openSourceLicenses),
                  subtitle: Text(strings.about.openSourceLicensesSubtitle),
                  trailing: const Icon(Icons.chevron_right_rounded),
                  onTap: () => showLicensePage(
                    context: context,
                    applicationName: strings.about.appName,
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
