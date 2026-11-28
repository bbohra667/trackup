import 'dart:convert';

import 'package:flutter/foundation.dart';

import '../currency/price_cleaner.dart';

/// 7-field extraction payload returned from headless or interactive WebView JS
/// scripts via `onPriceResult` / `PriceBridge`.
@immutable
class ScrapedPriceResult {
  const ScrapedPriceResult({
    this.price = '',
    this.source = 'none',
    this.currency = '',
    this.symbol = '',
    this.availability = '',
    this.score = -1,
    this.oraclePrice = '',
  });

  factory ScrapedPriceResult.fromJson(Map<String, dynamic> json) {
    return ScrapedPriceResult(
      price: json['price']?.toString() ?? '',
      source: json['source']?.toString() ?? 'none',
      currency: json['currency']?.toString() ?? '',
      symbol: json['symbol']?.toString() ?? '',
      availability: json['availability']?.toString() ?? '',
      score: (json['score'] as num?)?.toInt() ?? -1,
      oraclePrice: json['oraclePrice']?.toString() ?? '',
    );
  }

  static ScrapedPriceResult? tryParseJsonString(String? rawJson) {
    if (rawJson == null || rawJson.trim().isEmpty) return null;
    try {
      final decoded = jsonDecode(rawJson);
      if (decoded is Map<String, dynamic>) {
        return ScrapedPriceResult.fromJson(decoded);
      }
      if (decoded is Map) {
        return ScrapedPriceResult.fromJson(
          decoded.map((k, v) => MapEntry(k.toString(), v)),
        );
      }
    } catch (_) {
      return null;
    }
    return null;
  }

  final String price;
  final String source;
  final String currency;
  final String symbol;
  final String availability;
  final int score;
  final String oraclePrice;

  double? get parsedPrice => PriceCleaner.parsePrice(price);
  double? get parsedOraclePrice => PriceCleaner.parsePrice(oraclePrice);
  bool get isChallenge => source == 'challenge';
  bool get isOutOfStock => availability.toUpperCase() == 'OUT_OF_STOCK';

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'price': price,
      'source': source,
      'currency': currency,
      'symbol': symbol,
      'availability': availability,
      'score': score,
      'oraclePrice': oraclePrice,
    };
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is ScrapedPriceResult &&
            price == other.price &&
            source == other.source &&
            currency == other.currency &&
            symbol == other.symbol &&
            availability == other.availability &&
            score == other.score &&
            oraclePrice == other.oraclePrice;
  }

  @override
  int get hashCode => Object.hash(
    price,
    source,
    currency,
    symbol,
    availability,
    score,
    oraclePrice,
  );
}
