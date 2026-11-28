import 'dart:io';
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:material_ui/material_ui.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

import '../../app/theme/trackup_colors.dart';
import '../../core/currency/supported_currencies.dart';

/// Generates an editorial 1080x1350 Material 3 Expressive PNG deal card and
/// shares it via `share_plus` with plain-text fallback.
class DealCardRenderer {
  const DealCardRenderer();

  Future<Uint8List> renderCardPng({
    required String productName,
    required String host,
    required double currentPrice,
    required String currencyCode,
    double? previousPrice,
    TrackUpAccentTones accent = AccentToneRegistry.red,
  }) async {
    const width = 1080.0;
    const height = 1350.0;

    final recorder = ui.PictureRecorder();
    final canvas = Canvas(recorder, const Rect.fromLTWH(0, 0, width, height));

    // Warm parchment backdrop.
    canvas.drawRect(
      const Rect.fromLTWH(0, 0, width, height),
      Paint()..color = TrackUpSurfacePalette.lightBackground,
    );

    // Expressive rounded card container.
    final cardRect = RRect.fromRectAndRadius(
      const Rect.fromLTWH(72, 96, width - 144, height - 192),
      const Radius.circular(48),
    );
    canvas.drawRRect(
      cardRect,
      Paint()..color = TrackUpSurfacePalette.lightSurfaceContainer,
    );
    canvas.drawRRect(
      cardRect,
      Paint()
        ..color = TrackUpSurfacePalette.lightOutline
        ..style = PaintingStyle.stroke
        ..strokeWidth = 3,
    );

    // Accent pill badge.
    final hasDrop = previousPrice != null && previousPrice > currentPrice;
    final badgeText = hasDrop
        ? '${(((previousPrice - currentPrice) / previousPrice) * 100).round()}% PRICE DROP'
        : 'PRICE SNAPSHOT';

    final badgeRect = RRect.fromRectAndRadius(
      const Rect.fromLTWH(132, 168, 340, 68),
      const Radius.circular(999),
    );
    canvas.drawRRect(badgeRect, Paint()..color = accent.softLight);
    _drawParagraph(
      canvas,
      text: badgeText,
      x: 156,
      y: 186,
      maxWidth: 300,
      fontSize: 28,
      fontWeight: FontWeight.w800,
      color: accent.fgLight,
    );

    // Store host & product title.
    _drawParagraph(
      canvas,
      text: host,
      x: 132,
      y: 284,
      maxWidth: width - 264,
      fontSize: 32,
      fontWeight: FontWeight.w600,
      color: TrackUpSurfacePalette.lightOnSurfaceVariant,
      maxLines: 1,
    );
    _drawParagraph(
      canvas,
      text: productName,
      x: 132,
      y: 344,
      maxWidth: width - 264,
      fontSize: 58,
      fontWeight: FontWeight.w900,
      color: TrackUpSurfacePalette.lightOnSurface,
      maxLines: 3,
    );

    // Price display.
    final currentFormatted = SupportedCurrencies.formatPrice(
      currentPrice,
      currencyCode,
    );
    _drawParagraph(
      canvas,
      text: currentFormatted,
      x: 132,
      y: 740,
      maxWidth: width - 264,
      fontSize: 108,
      fontWeight: FontWeight.w800,
      color: accent.fgLight,
      maxLines: 1,
    );

    if (hasDrop) {
      final wasFormatted = SupportedCurrencies.formatPrice(
        previousPrice,
        currencyCode,
      );
      _drawParagraph(
        canvas,
        text: 'Was $wasFormatted',
        x: 132,
        y: 890,
        maxWidth: width - 264,
        fontSize: 40,
        fontWeight: FontWeight.w600,
        color: TrackUpSurfacePalette.lightOnSurfaceVariant,
        lineThrough: true,
        maxLines: 1,
      );
    }

    // TrackUp clean-room footer.
    _drawParagraph(
      canvas,
      text: 'TrackUp — Private On-Device Price Tracker',
      x: 132,
      y: 1120,
      maxWidth: width - 264,
      fontSize: 30,
      fontWeight: FontWeight.w700,
      color: TrackUpSurfacePalette.lightOnSurfaceVariant,
      maxLines: 1,
    );

    final picture = recorder.endRecording();
    final image = await picture.toImage(width.toInt(), height.toInt());
    final byteData = await image.toByteData(format: ui.ImageByteFormat.png);
    return byteData!.buffer.asUint8List();
  }

  Future<bool> shareDealCard({
    required String productName,
    required String url,
    required double currentPrice,
    required String currencyCode,
    double? previousPrice,
    TrackUpAccentTones accent = AccentToneRegistry.red,
  }) async {
    final host = Uri.tryParse(url)?.host ?? url;
    final currentFormatted = SupportedCurrencies.formatPrice(
      currentPrice,
      currencyCode,
    );
    final shareText = previousPrice != null && previousPrice > currentPrice
        ? '$productName is now $currentFormatted (was ${SupportedCurrencies.formatPrice(previousPrice, currencyCode)})\n$url'
        : '$productName is $currentFormatted\n$url';

    try {
      final pngBytes = await renderCardPng(
        productName: productName,
        host: host,
        currentPrice: currentPrice,
        currencyCode: currencyCode,
        previousPrice: previousPrice,
        accent: accent,
      );
      final dir = await getTemporaryDirectory();
      final file = File(
        p.join(
          dir.path,
          'trackup_deal_${DateTime.now().millisecondsSinceEpoch}.png',
        ),
      );
      await file.writeAsBytes(pngBytes, flush: true);

      await SharePlus.instance.share(
        ShareParams(
          files: [XFile(file.path, mimeType: 'image/png')],
          text: shareText,
        ),
      );
      return true;
    } catch (_) {
      await SharePlus.instance.share(ShareParams(text: shareText));
      return false;
    }
  }

  void _drawParagraph(
    Canvas canvas, {
    required String text,
    required double x,
    required double y,
    required double maxWidth,
    required double fontSize,
    required FontWeight fontWeight,
    required Color color,
    bool lineThrough = false,
    int maxLines = 2,
  }) {
    final builder =
        ui.ParagraphBuilder(
            ui.ParagraphStyle(
              maxLines: maxLines,
              ellipsis: '...',
              fontSize: fontSize,
              fontWeight: fontWeight,
            ),
          )
          ..pushStyle(
            ui.TextStyle(
              color: color,
              fontSize: fontSize,
              fontWeight: fontWeight,
              decoration: lineThrough ? TextDecoration.lineThrough : null,
            ),
          )
          ..addText(text);

    final paragraph = builder.build()
      ..layout(ui.ParagraphConstraints(width: maxWidth));
    canvas.drawParagraph(paragraph, Offset(x, y));
  }
}
