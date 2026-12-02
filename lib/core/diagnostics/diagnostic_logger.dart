import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../data/preferences/background_status_store.dart';

/// Structured internal diagnostic event persisted for developer inspection
/// without exposing technical error details to end users.
@immutable
class DiagnosticEntry {
  const DiagnosticEntry({
    required this.timestampMs,
    required this.level,
    required this.category,
    required this.message,
    this.productId,
    this.detail,
  });

  factory DiagnosticEntry.fromJson(Map<String, dynamic> json) {
    return DiagnosticEntry(
      timestampMs: (json['timestampMs'] as num?)?.toInt() ?? 0,
      level: (json['level'] ?? 'info').toString(),
      category: (json['category'] ?? 'general').toString(),
      message: (json['message'] ?? '').toString(),
      productId: (json['productId'] as num?)?.toInt(),
      detail: json['detail']?.toString(),
    );
  }

  final int timestampMs;
  final String level; // info | warn | error
  final String
  category; // parser | network | webview | background | notifications
  final String message;
  final int? productId;
  final String? detail;

  Map<String, dynamic> toJson() => <String, dynamic>{
    'timestampMs': timestampMs,
    'level': level,
    'category': category,
    'message': message,
    if (productId != null) 'productId': productId,
    if (detail != null && detail!.isNotEmpty) 'detail': detail,
  };
}

/// Cross-isolate ring-buffer logger backed by [SharedPreferencesAsync]
/// storing the latest 120 internal diagnostics safely across foreground & WorkManager isolates.
class DiagnosticLogger {
  DiagnosticLogger({SharedPreferencesAsync? prefs})
    : _prefs = prefs ?? SharedPreferencesAsync();

  static const String storageKey = 'trackup_diagnostic_logs_v1';
  static const int maxEntries = 120;

  final SharedPreferencesAsync _prefs;

  static Future<void> record({
    required String category,
    required String message,
    String level = 'info',
    int? productId,
    String? detail,
    SharedPreferencesAsync? prefs,
  }) {
    return DiagnosticLogger(prefs: prefs).log(
      category: category,
      message: message,
      level: level,
      productId: productId,
      detail: detail,
    );
  }

  Future<void> log({
    required String category,
    required String message,
    String level = 'info',
    int? productId,
    String? detail,
  }) async {
    try {
      final devEnabled =
          (await _prefs.getBool(
            BackgroundStatusStore.developerModeEnabledKey,
          )) ??
          false;
      if (!devEnabled) return;

      final entry = DiagnosticEntry(
        timestampMs: DateTime.now().millisecondsSinceEpoch,
        level: level,
        category: category,
        productId: productId,
        message: message,
        detail: detail,
      );
      debugPrint(
        '[TrackUp/$category/${level.toUpperCase()}]'
        '${productId != null ? ' [#$productId]' : ''} $message'
        '${detail != null && detail.isNotEmpty ? ' :: $detail' : ''}',
      );
      final existing = await loadEntries();
      final next = <DiagnosticEntry>[entry, ...existing];
      if (next.length > maxEntries) {
        next.removeRange(maxEntries, next.length);
      }
      final encoded = jsonEncode(next.map((e) => e.toJson()).toList());
      await _prefs.setString(storageKey, encoded);
    } catch (_) {
      // Never allow diagnostic persistence to break app or background flows.
    }
  }

  Future<List<DiagnosticEntry>> loadEntries() async {
    try {
      final raw = await _prefs.getString(storageKey);
      if (raw == null || raw.isEmpty) return const [];
      final decoded = jsonDecode(raw);
      if (decoded is! List) return const [];
      return decoded
          .whereType<Map>()
          .map(
            (m) => DiagnosticEntry.fromJson(
              m.map((k, v) => MapEntry(k.toString(), v)),
            ),
          )
          .toList(growable: false);
    } catch (_) {
      return const [];
    }
  }

  Future<void> clear() async {
    try {
      await _prefs.remove(storageKey);
    } catch (_) {}
  }

  String formatEntries(List<DiagnosticEntry> entries) {
    final buf = StringBuffer();
    for (final e in entries) {
      final dt = DateTime.fromMillisecondsSinceEpoch(e.timestampMs);
      buf.writeln(
        '${dt.toIso8601String()} [${e.level.toUpperCase()}/${e.category}]'
        '${e.productId != null ? ' (#${e.productId})' : ''} ${e.message}'
        '${e.detail != null && e.detail!.isNotEmpty ? ' | ${e.detail}' : ''}',
      );
    }
    return buf.toString();
  }
}
