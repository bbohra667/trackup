import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:file_picker/file_picker.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/providers.dart';
import '../../services/backup/backup_restore_service.dart';

/// Material 3 Expressive bottom sheet for exporting and restoring portable
/// SHA-256 verified TrackUp JSON backups via SAF / iOS Files.
class BackupRestoreSheet extends ConsumerStatefulWidget {
  const BackupRestoreSheet({super.key});

  @override
  ConsumerState<BackupRestoreSheet> createState() => _BackupRestoreSheetState();
}

class _BackupRestoreSheetState extends ConsumerState<BackupRestoreSheet> {
  bool _includeWatchLogs = false;
  bool _busy = false;
  BackupPreview? _preview;
  RestoreStrategy _strategy = RestoreStrategy.merge;
  String? _statusError;

  Future<void> _exportBackup() async {
    if (_busy) return;
    setState(() {
      _busy = true;
      _statusError = null;
    });
    try {
      final db = ref.read(appDatabaseProvider);
      final prefs =
          ref.read(userPreferencesProvider).value ??
          await ref.read(userPreferencesRepositoryProvider).load();
      final service = ref.read(backupRestoreServiceProvider);
      final json = await service.exportBackupJson(
        db: db,
        prefs: prefs,
        includeWatchLogs: _includeWatchLogs,
      );

      final stamp = DateFormat('yyyyMMdd_HHmm').format(DateTime.now());
      final fileName = 'trackup_backup_$stamp.json';
      final savedUri = await FilePicker.saveFile(
        dialogTitle: 'Export TrackUp Backup',
        fileName: fileName,
        mimeType: 'application/json',
        bytes: Uint8List.fromList(utf8.encode(json)),
      );

      if (!mounted) return;
      if (savedUri != null) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text('Backup saved ($fileName)')));
      }
    } catch (e) {
      if (mounted) {
        setState(() => _statusError = 'Export failed: $e');
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _pickAndPreviewBackup() async {
    if (_busy) return;
    setState(() {
      _busy = true;
      _statusError = null;
    });
    try {
      final file = await FilePicker.pickFile(
        dialogTitle: 'Choose TrackUp Backup',
        type: FileType.custom,
        allowedExtensions: const ['json'],
      );
      if (file == null) {
        if (mounted) setState(() => _busy = false);
        return;
      }

      Uint8List? bytes;
      if (file.path != null && File(file.path!).existsSync()) {
        bytes = await File(file.path!).readAsBytes();
      } else {
        final chunks = <int>[];
        await for (final chunk in file.readAsByteStream()) {
          chunks.addAll(chunk);
        }
        if (chunks.isNotEmpty) {
          bytes = Uint8List.fromList(chunks);
        }
      }
      if (bytes == null) {
        throw const FormatException('Could not read selected backup file.');
      }

      final rawJson = utf8.decode(bytes);
      final preview = ref
          .read(backupRestoreServiceProvider)
          .parseAndValidateBackup(rawJson);
      if (mounted) {
        setState(() {
          _preview = preview;
          _statusError = null;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _preview = null;
          _statusError = 'Invalid backup: $e';
        });
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _executeRestore() async {
    final preview = _preview;
    if (_busy || preview == null) return;
    setState(() {
      _busy = true;
      _statusError = null;
    });
    try {
      final db = ref.read(appDatabaseProvider);
      final prefsRepo = ref.read(userPreferencesRepositoryProvider);
      final result = await ref
          .read(backupRestoreServiceProvider)
          .restoreBackup(
            preview: preview,
            db: db,
            prefsRepo: prefsRepo,
            strategy: _strategy,
          );
      ref.invalidate(userPreferencesProvider);
      await ref.read(reconcileBackgroundScheduleProvider)();
      final active = await db.getActiveTrackedProducts();
      await ref.read(watchlistWidgetSyncProvider).sync(active);

      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Restored ${result.productsImported} products and ${result.historyImported} price points',
          ),
        ),
      );
      Navigator.of(context).pop();
    } catch (e) {
      if (mounted) {
        setState(() => _statusError = 'Restore failed: $e');
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final preview = _preview;
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 20, 20, 24),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                'Backup & Restore',
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              const SizedBox(height: 6),
              Text(
                'Portable JSON archive with SHA-256 checksum verification.',
                style: Theme.of(context).textTheme.bodySmall,
              ),
              const SizedBox(height: 16),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Text(
                        'Export Backup',
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      CheckboxListTile(
                        contentPadding: EdgeInsets.zero,
                        title: const Text('Include Watch Logs'),
                        subtitle: const Text(
                          'Adds raw check history (larger file size)',
                        ),
                        value: _includeWatchLogs,
                        onChanged: _busy
                            ? null
                            : (v) => setState(
                                () => _includeWatchLogs = v ?? false,
                              ),
                      ),
                      FilledButton.icon(
                        onPressed: _busy ? null : _exportBackup,
                        icon: const Icon(Icons.upload_file_rounded),
                        label: const Text('Export Backup (.json)'),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Text(
                        'Restore Backup',
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      const SizedBox(height: 10),
                      FilledButton.tonalIcon(
                        onPressed: _busy ? null : _pickAndPreviewBackup,
                        icon: const Icon(Icons.folder_open_rounded),
                        label: const Text('Choose Backup File'),
                      ),
                      if (preview != null) ...[
                        const SizedBox(height: 12),
                        Text(
                          'Found ${preview.productCount} products, ${preview.historyCount} price points, and ${preview.tagCount} tags (backed up ${DateFormat('MMM d, HH:mm').format(DateTime.fromMillisecondsSinceEpoch(preview.exportedAt))}).',
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                        const SizedBox(height: 12),
                        SegmentedButton<RestoreStrategy>(
                          segments: const [
                            ButtonSegment(
                              value: RestoreStrategy.merge,
                              label: Text('Merge'),
                            ),
                            ButtonSegment(
                              value: RestoreStrategy.replaceAll,
                              label: Text('Replace All'),
                            ),
                          ],
                          selected: {_strategy},
                          onSelectionChanged: _busy
                              ? null
                              : (sel) => setState(() => _strategy = sel.first),
                        ),
                        const SizedBox(height: 12),
                        FilledButton.icon(
                          onPressed: _busy ? null : _executeRestore,
                          icon: const Icon(Icons.restore_rounded),
                          label: const Text('Restore Now'),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
              if (_statusError != null) ...[
                const SizedBox(height: 12),
                Text(
                  _statusError!,
                  style: Theme.of(context).textTheme.bodyMedium
                      ?.copyWith(color: Theme.of(context).colorScheme.error),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
