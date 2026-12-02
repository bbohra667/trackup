import 'package:material_ui/material_ui.dart';

import '../../data/preferences/product_image_style_store.dart';
import 'product_thumbnail.dart';

/// Opens a modal bottom sheet to customize how a product image is fitted or
/// cropped for card previews.
Future<ProductImageStyle?> showProductImageEditorSheet(
  BuildContext context, {
  required String imageUrl,
  required ProductImageStyle initialStyle,
}) {
  return showModalBottomSheet<ProductImageStyle>(
    context: context,
    isScrollControlled: true,
    builder: (context) => _ProductImageEditorSheet(
      imageUrl: imageUrl,
      initialStyle: initialStyle,
    ),
  );
}

class _ProductImageEditorSheet extends StatefulWidget {
  const _ProductImageEditorSheet({
    required this.imageUrl,
    required this.initialStyle,
  });

  final String imageUrl;
  final ProductImageStyle initialStyle;

  @override
  State<_ProductImageEditorSheet> createState() =>
      _ProductImageEditorSheetState();
}

class _ProductImageEditorSheetState extends State<_ProductImageEditorSheet> {
  static const double _previewSize = 200;

  late ProductImageStyle _style;
  double _gestureStartZoom = 1.0;
  double _gestureStartOffsetX = 0.0;
  double _gestureStartOffsetY = 0.0;
  Offset _gestureStartFocal = Offset.zero;

  @override
  void initState() {
    super.initState();
    _style = widget.initialStyle;
  }

  void _selectFit(ProductImageFit fit) {
    setState(() {
      if (fit == ProductImageFit.crop) {
        _style = _style.copyWith(
          fit: ProductImageFit.crop,
          zoom: _style.zoom < 1.2 ? 1.2 : _style.zoom,
        );
      } else {
        _style = ProductImageStyle(fit: fit);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final bottomPadding = MediaQuery.viewInsetsOf(context).bottom;

    return Padding(
      padding: EdgeInsets.fromLTRB(20, 4, 20, 20 + bottomPadding),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            'Customize Image',
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 16),
          Center(
            child: GestureDetector(
              onScaleStart: (details) {
                _gestureStartZoom = _style.zoom;
                _gestureStartOffsetX = _style.offsetX;
                _gestureStartOffsetY = _style.offsetY;
                _gestureStartFocal = details.focalPoint;
              },
              onScaleUpdate: (details) {
                final delta = details.focalPoint - _gestureStartFocal;
                final nextZoom = (_gestureStartZoom * details.scale).clamp(
                  1.0,
                  3.0,
                );
                final nextOffsetX =
                    (_gestureStartOffsetX + (delta.dx / _previewSize)).clamp(
                      -0.8,
                      0.8,
                    );
                final nextOffsetY =
                    (_gestureStartOffsetY + (delta.dy / _previewSize)).clamp(
                      -0.8,
                      0.8,
                    );
                setState(() {
                  _style = ProductImageStyle(
                    fit: ProductImageFit.crop,
                    zoom: nextZoom,
                    offsetX: nextOffsetX,
                    offsetY: nextOffsetY,
                  );
                });
              },
              child: ProductThumbnail(
                imageUrl: widget.imageUrl,
                style: _style,
                size: _previewSize,
                borderRadius: 20,
              ),
            ),
          ),
          const SizedBox(height: 10),
          Text(
            _style.fit == ProductImageFit.crop
                ? 'Drag to reposition · Pinch or slide to zoom'
                : 'Choose how the product image fills card previews',
            style: Theme.of(context).textTheme.bodySmall
                ?.copyWith(color: colorScheme.onSurfaceVariant),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 14),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            alignment: WrapAlignment.center,
            children: [
              for (final fit in ProductImageFit.values)
                ChoiceChip(
                  label: Text(fit.label),
                  selected: _style.fit == fit,
                  onSelected: (_) => _selectFit(fit),
                ),
            ],
          ),
          if (_style.fit == ProductImageFit.crop) ...[
            const SizedBox(height: 10),
            Row(
              children: [
                Text('Zoom', style: Theme.of(context).textTheme.labelMedium),
                Expanded(
                  child: Slider(
                    value: _style.zoom,
                    min: 1.0,
                    max: 3.0,
                    onChanged: (val) {
                      setState(() => _style = _style.copyWith(zoom: val));
                    },
                  ),
                ),
                TextButton(
                  onPressed: () {
                    setState(
                      () => _style = const ProductImageStyle(
                        fit: ProductImageFit.crop,
                        zoom: 1.2,
                      ),
                    );
                  },
                  child: const Text('Reset'),
                ),
              ],
            ),
          ],
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: () => Navigator.of(context).pop(),
                  child: const Text('Cancel'),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: FilledButton(
                  onPressed: () => Navigator.of(context).pop(_style),
                  child: const Text('Apply'),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
