import 'dart:io';

import 'package:material_ui/material_ui.dart';

import '../../data/preferences/product_image_style_store.dart';

/// Renders a product thumbnail supporting both remote URLs and local image
/// files with persisted Fit / Fill / Stretch / Crop styling, or a clean
/// first-letter placeholder when no image is available.
class ProductThumbnail extends StatelessWidget {
  const ProductThumbnail({
    super.key,
    required this.imageUrl,
    this.style = ProductImageStyle.defaultStyle,
    this.size = 56,
    this.borderRadius = 12,
    this.fallbackIcon = Icons.shopping_bag_outlined,
    this.placeholderText,
  });

  final String? imageUrl;
  final ProductImageStyle style;
  final double size;
  final double borderRadius;
  final IconData fallbackIcon;
  final String? placeholderText;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final trimmed = (imageUrl ?? '').trim();
    final trimmedPlaceholder = (placeholderText ?? '').trim();
    final initialChar = trimmedPlaceholder.isNotEmpty
        ? trimmedPlaceholder.substring(0, 1).toUpperCase()
        : null;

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
              fallbackIcon,
              size: (size * 0.4).clamp(18.0, 42.0),
              color: colorScheme.onSurfaceVariant,
            ),
    );

    if (trimmed.isEmpty) {
      return Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          color: colorScheme.surfaceContainerHigh,
          borderRadius: BorderRadius.circular(borderRadius),
          border: Border.all(color: colorScheme.outline.withValues(alpha: 0.6)),
        ),
        clipBehavior: Clip.antiAlias,
        child: fallbackBox(),
      );
    }

    final boxFit = switch (style.fit) {
      ProductImageFit.contain => BoxFit.contain,
      ProductImageFit.cover => BoxFit.cover,
      ProductImageFit.fill => BoxFit.fill,
      ProductImageFit.crop => BoxFit.cover,
    };

    Widget frameWrapper(BuildContext _, Widget child, int? _, bool _) {
      Widget transformed = child;
      if (style.fit == ProductImageFit.crop) {
        transformed = Transform.translate(
          offset: Offset(style.offsetX * size, style.offsetY * size),
          child: Transform.scale(scale: style.zoom, child: child),
        );
      } else if (style.fit == ProductImageFit.contain) {
        transformed = Padding(padding: const EdgeInsets.all(3), child: child);
      }
      return transformed;
    }

    final isLocal = ProductImageFileHelper.isLocalPath(trimmed);
    final Widget imageWidget = isLocal
        ? Image.file(
            File(ProductImageFileHelper.resolveLocalPath(trimmed)),
            width: size,
            height: size,
            fit: boxFit,
            alignment: Alignment.center,
            frameBuilder: frameWrapper,
            errorBuilder: (_, _, _) => fallbackBox(),
          )
        : Image.network(
            trimmed,
            width: size,
            height: size,
            fit: boxFit,
            alignment: Alignment.center,
            frameBuilder: frameWrapper,
            errorBuilder: (_, _, _) => fallbackBox(),
          );

    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: style.fit == ProductImageFit.contain
            ? Colors.white
            : colorScheme.surfaceContainerHigh,
        borderRadius: BorderRadius.circular(borderRadius),
        border: Border.all(color: colorScheme.outline.withValues(alpha: 0.6)),
      ),
      clipBehavior: Clip.antiAlias,
      child: imageWidget,
    );
  }
}
