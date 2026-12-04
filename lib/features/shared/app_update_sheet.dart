import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../app/providers.dart';
import '../../i18n/supported_languages.dart';
import '../../services/update/app_update_service.dart';

/// Opens a Material 3 modal bottom sheet prompting the user to update directly
/// or download the verified APK into their Downloads folder.
Future<void> showAppUpdateSheet(BuildContext context, AppUpdateInfo info) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    builder: (_) => _AppUpdateSheet(info: info),
  );
}

class _AppUpdateSheet extends ConsumerStatefulWidget {
  const _AppUpdateSheet({required this.info});

  final AppUpdateInfo info;

  @override
  ConsumerState<_AppUpdateSheet> createState() => _AppUpdateSheetState();
}

class _AppUpdateSheetState extends ConsumerState<_AppUpdateSheet>
    with WidgetsBindingObserver {
  CancelToken? _cancelToken;
  bool _downloading = false;
  bool _verifying = false;
  bool _savingOrInstalling = false;
  bool _awaitingInstallerReturn = false;
  double? _progress;
  String? _downloadedPath;
  String? _savedDownloadsPath;
  bool _permissionRequired = false;
  String? _statusMessage;
  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed &&
        _awaitingInstallerReturn &&
        mounted) {
      setState(() {
        _awaitingInstallerReturn = false;
        _statusMessage = null;
      });
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _cancelToken?.cancel();
    super.dispose();
  }

  bool get _isBusy => _downloading || _verifying || _savingOrInstalling;

  String _formatBytes(int bytes) {
    if (bytes <= 0) return '';
    final mb = bytes / (1024 * 1024);
    return '${mb.toStringAsFixed(1)} MB';
  }

  Future<String?> _ensureDownloaded() async {
    if (_downloadedPath != null) {
      return _downloadedPath;
    }

    final service = ref.read(appUpdateServiceProvider);
    final cancelToken = CancelToken();
    setState(() {
      _cancelToken = cancelToken;
      _downloading = true;
      _verifying = false;
      _progress = 0;
      _errorMessage = null;
      _statusMessage = null;
    });

    try {
      final result = await service.downloadAndVerifyApk(
        widget.info,
        cancelToken: cancelToken,
        onProgress: (received, total) {
          if (!mounted) return;
          setState(() {
            if (total > 0) {
              final ratio = (received / total).clamp(0.0, 1.0);
              _progress = ratio;
              if (ratio >= 1.0) {
                _verifying = true;
              }
            } else {
              _progress = null;
            }
          });
        },
      );
      if (!mounted) return null;
      setState(() {
        _downloadedPath = result.filePath;
        _downloading = false;
        _verifying = false;
        _progress = 1.0;
      });
      return result.filePath;
    } on DioException catch (e) {
      if (!mounted) return null;
      final cancelled = e.type == DioExceptionType.cancel;
      setState(() {
        _downloading = false;
        _verifying = false;
        _progress = null;
        if (!cancelled) {
          _errorMessage = e.message ?? e.toString();
        }
      });
      return null;
    } catch (e) {
      if (!mounted) return null;
      setState(() {
        _downloading = false;
        _verifying = false;
        _progress = null;
        _errorMessage = e.toString();
      });
      return null;
    } finally {
      _cancelToken = null;
    }
  }

  Future<void> _handleUpdateNow() async {
    if (_isBusy) return;
    final strings = tr(context);
    final filePath = await _ensureDownloaded();
    if (filePath == null || !mounted) return;

    setState(() {
      _savingOrInstalling = true;
      _permissionRequired = false;
      _awaitingInstallerReturn = false;
      _statusMessage = null;
      _errorMessage = null;
    });

    try {
      final service = ref.read(appUpdateServiceProvider);
      final outcome = await service.installDownloadedApk(filePath);
      if (!mounted) return;
      switch (outcome) {
        case ApkInstallOutcome.started:
          setState(() {
            _awaitingInstallerReturn = true;
            _statusMessage = strings.update.startingInstaller;
          });
        case ApkInstallOutcome.permissionRequired:
          setState(() {
            _permissionRequired = true;
            _awaitingInstallerReturn = false;
            _statusMessage = null;
          });
        case ApkInstallOutcome.unsupported:
          await _openGitHubRelease();
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _errorMessage = e.toString();
        });
      }
    } finally {
      if (mounted) {
        setState(() => _savingOrInstalling = false);
      }
    }
  }

  Future<void> _handleDownloadApk() async {
    if (_isBusy) return;
    final strings = tr(context);
    final filePath = await _ensureDownloaded();
    if (filePath == null || !mounted) return;

    setState(() {
      _savingOrInstalling = true;
      _awaitingInstallerReturn = false;
      _statusMessage = null;
      _errorMessage = null;
    });

    try {
      final service = ref.read(appUpdateServiceProvider);
      final savedLocation = await service.saveDownloadedApkToDownloads(
        filePath,
        widget.info.assetName,
      );
      if (!mounted) return;
      setState(() {
        _downloadedPath = null;
        _savedDownloadsPath = savedLocation;
        _statusMessage = strings.update.savedToDownloads(path: savedLocation);
      });
    } catch (e) {
      if (mounted) {
        setState(() {
          _errorMessage = e.toString();
        });
      }
    } finally {
      if (mounted) {
        setState(() => _savingOrInstalling = false);
      }
    }
  }

  Future<void> _openGitHubRelease() async {
    final uri = Uri.parse(widget.info.releaseUrl);
    await launchUrl(uri, mode: LaunchMode.externalApplication);
  }

  @override
  Widget build(BuildContext context) {
    final strings = tr(context);
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final sizeLabel = _formatBytes(widget.info.assetSizeBytes);
    final metaLabel = sizeLabel.isEmpty
        ? widget.info.abiLabel
        : '${widget.info.abiLabel} · $sizeLabel';
    final notes = widget.info.releaseNotes.isEmpty
        ? strings.update.noReleaseNotes
        : widget.info.releaseNotes;
    final percent = ((_progress ?? 0) * 100).round().clamp(0, 100);

    return SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  CircleAvatar(
                    backgroundColor: colorScheme.primaryContainer,
                    child: Icon(
                      Icons.system_update_rounded,
                      color: colorScheme.onPrimaryContainer,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(strings.update.title, style: textTheme.titleLarge),
                        const SizedBox(height: 2),
                        Text(
                          strings.update.versionTransition(
                            current: widget.info.currentVersion,
                            latest: widget.info.latestVersion,
                          ),
                          style: textTheme.bodyMedium?.copyWith(
                            color: colorScheme.primary,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Chip(label: Text(metaLabel)),
                ],
              ),
              const SizedBox(height: 16),
              Text(strings.update.whatsNew, style: textTheme.titleSmall),
              const SizedBox(height: 8),
              Container(
                width: double.infinity,
                constraints: const BoxConstraints(maxHeight: 220),
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: colorScheme.surfaceContainerHighest.withValues(
                    alpha: 0.6,
                  ),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: SingleChildScrollView(
                  child: _ReleaseNotesView(
                    markdown: notes,
                    fallbackText: strings.update.noReleaseNotes,
                  ),
                ),
              ),
              if (_downloading || _verifying) ...[
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        _verifying
                            ? strings.update.verifyingSha256
                            : strings.update.downloading(
                                percent: percent.toString(),
                              ),
                        style: textTheme.labelLarge,
                      ),
                    ),
                    if (_downloading && !_verifying)
                      TextButton(
                        onPressed: () => _cancelToken?.cancel(),
                        child: Text(strings.update.cancelDownload),
                      ),
                  ],
                ),
                const SizedBox(height: 6),
                LinearProgressIndicator(value: _verifying ? null : _progress),
              ],
              if (_permissionRequired) ...[
                const SizedBox(height: 14),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: colorScheme.secondaryContainer,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        strings.update.installPermissionNeeded,
                        style: textTheme.bodyMedium?.copyWith(
                          color: colorScheme.onSecondaryContainer,
                        ),
                      ),
                      const SizedBox(height: 8),
                      FilledButton.tonalIcon(
                        onPressed: () => ref
                            .read(appUpdateServiceProvider)
                            .openInstallPermissionSettings(),
                        icon: const Icon(Icons.settings_outlined),
                        label: Text(strings.update.openSettings),
                      ),
                    ],
                  ),
                ),
              ],
              if (_statusMessage != null && _errorMessage == null) ...[
                const SizedBox(height: 14),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: colorScheme.primaryContainer.withValues(alpha: 0.6),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        _savedDownloadsPath != null
                            ? Icons.download_done_rounded
                            : Icons.check_circle_outline_rounded,
                        color: colorScheme.onPrimaryContainer,
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          _statusMessage!,
                          style: textTheme.bodyMedium?.copyWith(
                            color: colorScheme.onPrimaryContainer,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
              if (_errorMessage != null) ...[
                const SizedBox(height: 14),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: colorScheme.errorContainer,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Text(
                    strings.update.downloadFailed(error: _errorMessage!),
                    style: textTheme.bodyMedium?.copyWith(
                      color: colorScheme.onErrorContainer,
                    ),
                  ),
                ),
              ],
              const SizedBox(height: 18),
              Row(
                children: [
                  Expanded(
                    child: FilledButton.tonalIcon(
                      onPressed: _isBusy ? null : _handleDownloadApk,
                      icon: const Icon(Icons.download_rounded),
                      label: Text(
                        strings.update.downloadApk,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: FilledButton.icon(
                      onPressed: _isBusy ? null : _handleUpdateNow,
                      icon: const Icon(Icons.system_update_alt_rounded),
                      label: Text(
                        strings.update.updateNow,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  TextButton(
                    onPressed: _isBusy
                        ? null
                        : () async {
                            final navigator = Navigator.of(context);
                            await ref
                                .read(appUpdateServiceProvider)
                                .skipVersion(widget.info.latestVersion);
                            if (mounted) navigator.pop();
                          },
                    child: Text(strings.update.skipVersion),
                  ),
                  TextButton(
                    onPressed: _openGitHubRelease,
                    child: Text(strings.update.viewOnGithub),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Lightweight renderer for GitHub Releases Markdown notes that converts
/// headings, bullet lists, bold text, and inline code into clean Material UI
/// while omitting redundant APK download tables.
class _ReleaseNotesView extends StatelessWidget {
  const _ReleaseNotesView({required this.markdown, required this.fallbackText});

  final String markdown;
  final String fallbackText;

  static final RegExp _headingRegex = RegExp(r'^(#{1,6})\s+(.+)$');
  static final RegExp _bulletRegex = RegExp(r'^(?:[-*+]|\d+\.)\s+(.+)$');
  static final RegExp _hrRegex = RegExp(r'^[-*_]{3,}$');
  static final RegExp _skippedSectionRegex = RegExp(
    r'^(downloads?|artifacts?|sha-?256\s*checksums?)\b',
    caseSensitive: false,
  );
  static final RegExp _inlineRegex = RegExp(
    r'\*\*(.+?)\*\*|`([^`]+?)`|\[([^\]]+?)\]\([^)]+?\)',
  );

  TextSpan _buildInlineSpan(
    String text,
    TextStyle? baseStyle,
    ColorScheme colorScheme,
  ) {
    final spans = <InlineSpan>[];
    var cursor = 0;

    for (final match in _inlineRegex.allMatches(text)) {
      if (match.start > cursor) {
        spans.add(TextSpan(text: text.substring(cursor, match.start)));
      }
      final boldText = match.group(1);
      final codeText = match.group(2);
      final linkText = match.group(3);
      if (boldText != null) {
        spans.add(
          TextSpan(
            text: boldText,
            style: baseStyle?.copyWith(fontWeight: FontWeight.w700),
          ),
        );
      } else if (codeText != null) {
        spans.add(
          TextSpan(
            text: codeText,
            style: baseStyle?.copyWith(
              fontFamily: 'monospace',
              fontWeight: FontWeight.w600,
              color: colorScheme.primary,
            ),
          ),
        );
      } else if (linkText != null) {
        spans.add(TextSpan(text: linkText));
      }
      cursor = match.end;
    }

    if (cursor < text.length) {
      spans.add(TextSpan(text: text.substring(cursor)));
    }
    return TextSpan(style: baseStyle, children: spans);
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;
    final bodyStyle = textTheme.bodyMedium;

    final widgets = <Widget>[];
    final lines = markdown.replaceAll('\r\n', '\n').split('\n');
    int? skippedHeadingLevel;

    for (final rawLine in lines) {
      final line = rawLine.trim();
      if (line.isEmpty || _hrRegex.hasMatch(line)) {
        continue;
      }

      final headingMatch = _headingRegex.firstMatch(line);
      if (headingMatch != null) {
        final level = headingMatch.group(1)!.length;
        final title = headingMatch.group(2)!.trim();
        if (skippedHeadingLevel != null && level <= skippedHeadingLevel) {
          skippedHeadingLevel = null;
        }
        if (skippedHeadingLevel != null) {
          continue;
        }
        if (_skippedSectionRegex.hasMatch(title)) {
          skippedHeadingLevel = level;
          continue;
        }

        if (widgets.isNotEmpty) {
          widgets.add(const SizedBox(height: 10));
        }
        final headingStyle = level <= 2
            ? textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700)
            : textTheme.labelLarge?.copyWith(
                color: colorScheme.primary,
                fontWeight: FontWeight.w700,
              );
        widgets.add(
          Text.rich(_buildInlineSpan(title, headingStyle, colorScheme)),
        );
        widgets.add(const SizedBox(height: 4));
        continue;
      }

      if (skippedHeadingLevel != null || line.startsWith('|')) {
        continue;
      }

      final bulletMatch = _bulletRegex.firstMatch(line);
      if (bulletMatch != null) {
        final bulletBody = bulletMatch.group(1)!.trim();
        widgets.add(
          Padding(
            padding: const EdgeInsets.only(bottom: 4),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '• ',
                  style: bodyStyle?.copyWith(
                    color: colorScheme.primary,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                Expanded(
                  child: Text.rich(
                    _buildInlineSpan(bulletBody, bodyStyle, colorScheme),
                  ),
                ),
              ],
            ),
          ),
        );
        continue;
      }

      widgets.add(
        Padding(
          padding: const EdgeInsets.only(bottom: 4),
          child: Text.rich(_buildInlineSpan(line, bodyStyle, colorScheme)),
        ),
      );
    }

    if (widgets.isEmpty) {
      return Text(fallbackText, style: bodyStyle);
    }

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: widgets,
    );
  }
}
