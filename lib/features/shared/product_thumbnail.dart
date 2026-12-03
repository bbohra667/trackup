import 'dart:async';
import 'dart:io';

import 'package:material_ui/material_ui.dart';

import '../../data/preferences/product_image_cache.dart';
import '../../data/preferences/product_image_style_store.dart';

/// Renders a product thumbnail supporting both local image files and cached
/// remote URLs (via [ProductImageCache]) with persisted Fit / Fill / Stretch /
/// Crop styling, or a clean first-letter placeholder when unavailable.
class ProductThumbnail extends StatefulWidget {
  const ProductThumbnail({
    super.key,
    required this.imageUrl,
    this.style = ProductImageStyle.defaultStyle,
    this.size = 56,
    this.borderRadius = 12,
    this.fallbackIcon = Icons.shopping_bag_outlined,
    this.placeholderText,
    this.imageCache,
  });

  final String? imageUrl;
  final ProductImageStyle style;
  final double size;
  final double borderRadius;
  final IconData fallbackIcon;
  final String? placeholderText;
  final ProductImageCache? imageCache;

  @override
  State<ProductThumbnail> createState() => _ProductThumbnailState();
}

class _ProductThumbnailState extends State<ProductThumbnail> {
  File? _cachedFile;

  ProductImageCache get _cache =>
      widget.imageCache ?? ProductImageCache.instance;

  @override
  void initState() {
    super.initState();
    _syncOrFetchImage();
  }

  @override
  void didUpdateWidget(covariant ProductThumbnail oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.imageUrl != widget.imageUrl ||
        oldWidget.imageCache != widget.imageCache) {
      _syncOrFetchImage();
    }
  }

  void _syncOrFetchImage() {
    final trimmed = (widget.imageUrl ?? '').trim();
    if (trimmed.isEmpty || ProductImageFileHelper.isLocalPath(trimmed)) {
      _cachedFile = null;
      return;
    }

    final syncHit = _cache.getCachedFileSync(trimmed);
    if (syncHit != null) {
      _cachedFile = syncHit;
      return;
    }

    _cachedFile = null;
    unawaited(_loadRemoteToCache(trimmed));
  }

  Future<void> _loadRemoteToCache(String url) async {
    final file = await _cache.resolveOrFetch(url);
    if (!mounted) return;
    if ((widget.imageUrl ?? '').trim() != url) return;
    if (file != null) {
      setState(() => _cachedFile = file);
    }
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final trimmed = (widget.imageUrl ?? '').trim();
    final trimmedPlaceholder = (widget.placeholderText ?? '').trim();
    final initialChar = trimmedPlaceholder.isNotEmpty
        ? trimmedPlaceholder.substring(0, 1).toUpperCase()
        : null;
    final size = widget.size;

    Widget fallbackBox() => Container(
      width: size,
      height: size,
      color: colorScheme.surfaceContainerHigh,
      alignment: Alignment.center,
      child: initialChar != null
          ? Text(
              initialChar,
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontSize: (size * 0.42).clamp(18.0, 34.0),
                fontWeight: FontWeight.w700,
                color: colorScheme.onSurfaceVariant,
              ),
            )
          : Icon(
              widget.fallbackIcon,
              size: (size * 0.4).clamp(18.0, 42.0),
              color: colorScheme.onSurfaceVariant,
            ),
    );

    final isLocal = ProductImageFileHelper.isLocalPath(trimmed);
    final File? fileToRender = isLocal
        ? File(ProductImageFileHelper.resolveLocalPath(trimmed))
        : _cachedFile;

    if (trimmed.isEmpty || fileToRender == null) {
      return Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          color: colorScheme.surfaceContainerHigh,
          borderRadius: BorderRadius.circular(widget.borderRadius),
          border: Border.all(color: colorScheme.outline.withValues(alpha: 0.6)),
        ),
        clipBehavior: Clip.antiAlias,
        child: fallbackBox(),
      );
    }

    final boxFit = switch (widget.style.fit) {
      ProductImageFit.contain => BoxFit.contain,
      ProductImageFit.cover => BoxFit.cover,
      ProductImageFit.fill => BoxFit.fill,
      ProductImageFit.crop => BoxFit.cover,
    };

    Widget frameWrapper(BuildContext _, Widget child, int? _, bool _) {
      Widget transformed = child;
      if (widget.style.fit == ProductImageFit.crop) {
        transformed = Transform.translate(
          offset: Offset(
            widget.style.offsetX * size,
            widget.style.offsetY * size,
          ),
          child: Transform.scale(scale: widget.style.zoom, child: child),
        );
      } else if (widget.style.fit == ProductImageFit.contain) {
        transformed = Padding(padding: const EdgeInsets.all(3), child: child);
      }
      return transformed;
    }

    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: widget.style.fit == ProductImageFit.contain
            ? Colors.white
            : colorScheme.surfaceContainerHigh,
        borderRadius: BorderRadius.circular(widget.borderRadius),
        border: Border.all(color: colorScheme.outline.withValues(alpha: 0.6)),
      ),
      clipBehavior: Clip.antiAlias,
      child: Image.file(
        fileToRender,
        width: size,
        height: size,
        fit: boxFit,
        alignment: Alignment.center,
        frameBuilder: frameWrapper,
        errorBuilder: (_, _, _) => fallbackBox(),
      ),
    );
  }
}
