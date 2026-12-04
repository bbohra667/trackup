import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/router.dart';
import '../../core/url/url_extractor.dart';
import '../../i18n/supported_languages.dart';
import '../add_product/add_product_draft.dart';

/// Opens the simplified "Track Product" bottom sheet containing a product URL
/// field and one-tap clipboard paste, routing directly to [WebViewPickerScreen].
Future<void> showTrackUrlBottomSheet(BuildContext context) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    builder: (context) => const TrackUrlBottomSheet(),
  );
}

/// Minimal URL-only entry sheet for starting a new product price watch.
class TrackUrlBottomSheet extends StatefulWidget {
  const TrackUrlBottomSheet({super.key});

  @override
  State<TrackUrlBottomSheet> createState() => _TrackUrlBottomSheetState();
}

class _TrackUrlBottomSheetState extends State<TrackUrlBottomSheet> {
  final _formKey = GlobalKey<FormState>();
  final _urlController = TextEditingController();

  @override
  void dispose() {
    _urlController.dispose();
    super.dispose();
  }

  Future<void> _pasteFromClipboard() async {
    final strings = tr(context);
    final data = await Clipboard.getData(Clipboard.kTextPlain);
    final raw = data?.text?.trim() ?? '';
    if (raw.isEmpty) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(strings.trackSheet.emptyClipboard)),
        );
      }
      return;
    }
    final extracted = UrlExtractor.extractFirstUrl(raw) ?? raw;
    setState(() {
      _urlController.value = TextEditingValue(
        text: extracted,
        selection: TextSelection.collapsed(offset: extracted.length),
      );
    });
  }

  void _continueToPage() {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    final normalized = AddProductUrlHelper.normalizeUrlString(
      _urlController.text,
    );
    if (normalized == null) return;
    final router = GoRouter.of(context);
    Navigator.of(context).pop();
    router.push(
      '${AppRoutes.webview}?url=${Uri.encodeQueryComponent(normalized)}',
    );
  }

  @override
  Widget build(BuildContext context) {
    final strings = tr(context);
    return Padding(
      padding: EdgeInsets.fromLTRB(
        20,
        20,
        20,
        20 + MediaQuery.viewInsetsOf(context).bottom,
      ),
      child: Form(
        key: _formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Icon(
                  Icons.link_rounded,
                  color: Theme.of(context).colorScheme.primary,
                ),
                const SizedBox(width: 10),
                Text(
                  strings.trackSheet.title,
                  style: Theme.of(context).textTheme.titleLarge,
                ),
              ],
            ),
            const SizedBox(height: 6),
            Text(
              strings.trackSheet.subtitle,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _urlController,
              keyboardType: TextInputType.url,
              textInputAction: TextInputAction.go,
              inputFormatters: const [UrlExtractionInputFormatter()],
              onChanged: (_) => setState(() {}),
              onFieldSubmitted: (_) => _continueToPage(),
              decoration: InputDecoration(
                labelText: strings.trackSheet.urlLabel,
                hintText: 'https://www.amazon.com/dp/...',
                prefixIcon: const Icon(Icons.public_rounded),
                border: const OutlineInputBorder(),
                suffixIcon: _urlController.text.isEmpty
                    ? null
                    : IconButton(
                        tooltip: strings.trackSheet.clearUrl,
                        onPressed: () => setState(() => _urlController.clear()),
                        icon: const Icon(Icons.close_rounded),
                      ),
              ),
              validator: (val) {
                if (AddProductUrlHelper.normalizeUrlString(val ?? '') == null) {
                  return strings.trackSheet.invalidUrl;
                }
                return null;
              },
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                OutlinedButton.icon(
                  onPressed: _pasteFromClipboard,
                  icon: const Icon(Icons.content_paste_rounded, size: 18),
                  label: Text(strings.trackSheet.pasteFromClipboard),
                ),
                const Spacer(),
                FilledButton.icon(
                  onPressed: _continueToPage,
                  icon: const Icon(Icons.arrow_forward_rounded, size: 18),
                  label: Text(strings.trackSheet.continueLabel),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
