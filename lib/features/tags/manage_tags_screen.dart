import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/providers.dart';
import '../../app/theme/trackup_colors.dart';
import '../../data/database/app_database.dart';

/// Tag management screen supporting creation, renaming, color swatch editing,
/// and deletion with product usage counts.
class ManageTagsScreen extends ConsumerWidget {
  const ManageTagsScreen({super.key});

  Future<void> _showTagDialog(
    BuildContext context,
    WidgetRef ref, {
    Tag? existing,
  }) async {
    final result = await showDialog<({String name, int colorArgb})>(
      context: context,
      builder: (context) => _TagEditorDialog(existing: existing),
    );

    if (result != null) {
      final db = ref.read(appDatabaseProvider);
      if (existing == null) {
        await db.insertTag(
          TagsCompanion.insert(
            name: result.name,
            colorArgb: result.colorArgb,
            createdAt: DateTime.now().millisecondsSinceEpoch,
          ),
        );
      } else {
        await db.updateTag(
          id: existing.id,
          name: result.name,
          colorArgb: result.colorArgb,
        );
      }
    }
  }

  Future<void> _confirmDelete(
    BuildContext context,
    WidgetRef ref,
    Tag tag,
  ) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Tag'),
        content: Text('Delete "${tag.name}" from all products?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
    if (confirmed ?? false) {
      await ref.read(appDatabaseProvider).deleteTag(tag.id);
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tagsAsync = ref.watch(allTagsProvider);
    final tagMap = ref.watch(productTagIdsMapProvider).value ?? const {};

    return Scaffold(
      appBar: AppBar(title: const Text('Manage Tags')),
      body: tagsAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, _) => Center(child: Text('Error: $err')),
        data: (tags) {
          if (tags.isEmpty) {
            return const Center(
              child: Text(
                'No tags yet. Tap New Tag to organize your watchlist.',
              ),
            );
          }
          return ListView.separated(
            padding: const EdgeInsets.all(16),
            itemCount: tags.length,
            separatorBuilder: (_, _) => const SizedBox(height: 10),
            itemBuilder: (context, index) {
              final tag = tags[index];
              final usageCount = tagMap.values
                  .where((set) => set.contains(tag.id))
                  .length;
              return Card(
                child: ListTile(
                  leading: CircleAvatar(
                    backgroundColor: Color(tag.colorArgb),
                    radius: 14,
                  ),
                  title: Text(tag.name),
                  subtitle: Text('$usageCount tracked item(s)'),
                  trailing: IconButton(
                    tooltip: 'Delete Tag',
                    icon: const Icon(Icons.delete_outline_rounded),
                    onPressed: () => _confirmDelete(context, ref, tag),
                  ),
                  onTap: () => _showTagDialog(context, ref, existing: tag),
                ),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showTagDialog(context, ref),
        icon: const Icon(Icons.add_rounded),
        label: const Text('New Tag'),
      ),
    );
  }
}

class _TagEditorDialog extends StatefulWidget {
  const _TagEditorDialog({this.existing});

  final Tag? existing;

  @override
  State<_TagEditorDialog> createState() => _TagEditorDialogState();
}

class _TagEditorDialogState extends State<_TagEditorDialog> {
  late final TextEditingController _nameController;
  late int _selectedArgb;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.existing?.name ?? '');
    _selectedArgb =
        widget.existing?.colorArgb ?? AccentToneRegistry.red.fill.toARGB32();
  }

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(widget.existing == null ? 'Create Tag' : 'Edit Tag'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextField(
            controller: _nameController,
            decoration: const InputDecoration(
              labelText: 'Tag Name',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 14),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final preset in AccentToneRegistry.presets)
                InkWell(
                  onTap: () =>
                      setState(() => _selectedArgb = preset.fill.toARGB32()),
                  customBorder: const CircleBorder(),
                  child: Container(
                    width: 34,
                    height: 34,
                    decoration: BoxDecoration(
                      color: preset.fill,
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: _selectedArgb == preset.fill.toARGB32()
                            ? Theme.of(context).colorScheme.onSurface
                            : Colors.transparent,
                        width: 2.5,
                      ),
                    ),
                    child: _selectedArgb == preset.fill.toARGB32()
                        ? Icon(
                            Icons.check_rounded,
                            size: 16,
                            color: preset.onFill,
                          )
                        : null,
                  ),
                ),
            ],
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Cancel'),
        ),
        FilledButton(
          onPressed: () {
            final name = _nameController.text.trim();
            if (name.isEmpty) return;
            Navigator.of(context).pop((name: name, colorArgb: _selectedArgb));
          },
          child: const Text('Save'),
        ),
      ],
    );
  }
}
