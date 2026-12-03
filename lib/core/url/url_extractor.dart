import 'package:flutter/services.dart';

/// Robustly extracts and normalizes HTTP/HTTPS product URLs from messy share
/// payloads, copied store text, and manual text input.
abstract final class UrlExtractor {
  static final RegExp _zeroWidthRx = RegExp(r'[\u200B-\u200D\u2060\uFEFF]');
  static final RegExp _httpUrlRx = RegExp(
    r'''https?://[^\s<>"`“”‘’「」『』【】《》〈〉]+''',
    caseSensitive: false,
  );
  static final RegExp _wwwUrlRx = RegExp(
    r'''(?:^|(?<=[\s(\[{"'<:,;—–\-“‘「『【《〈]))www\.[a-zA-Z0-9-]+(?:\.[a-zA-Z0-9-]+)+(?::\d+)?(?:[/?#][^\s<>"`“”‘’「」『』【】《》〈〉]+)?''',
    caseSensitive: false,
  );
  static final RegExp _ipv4HostRx = RegExp(r'^(?:\d{1,3}\.){3}\d{1,3}$');
  static final RegExp _validTldRx = RegExp(
    r'^(?:[a-zA-Z]{2,}|xn--[a-zA-Z0-9-]{2,})$',
  );

  static const Set<String> _trailingSentencePunctuation = {
    '.',
    ',',
    ';',
    ':',
    '!',
    '?',
    "'",
    '"',
    '”',
    '’',
    '»',
    '›',
    '」',
    '』',
    '】',
    '〉',
    '》',
    '…',
    '।',
    '。',
    '、',
    '！',
    '？',
    '；',
    '：',
  };

  /// Extracts the first valid HTTP/HTTPS URL embedded inside [rawText],
  /// stripping surrounding prose, quotes, trailing sentence punctuation, and
  /// unmatched closing brackets while preserving balanced parentheses in paths.
  static String? extractFirstUrl(String? rawText) {
    if (rawText == null) return null;
    final cleaned = rawText.replaceAll(_zeroWidthRx, '');
    if (cleaned.trim().isEmpty) return null;

    for (final match in _httpUrlRx.allMatches(cleaned)) {
      final candidate = _trimTrailingDelimiters(match[0]!);
      final uri = _parseValidHttpUri(candidate);
      if (uri != null) {
        return uri.toString();
      }
    }

    for (final match in _wwwUrlRx.allMatches(cleaned)) {
      final candidate = _trimTrailingDelimiters(match[0]!);
      final uri = _parseValidHttpUri('https://$candidate');
      if (uri != null) {
        return uri.toString();
      }
    }

    return null;
  }

  /// Extracts an embedded URL from [rawInput] or normalizes a standalone
  /// schemeless domain (e.g. `store.example.com/item`) to `https://`.
  static Uri? normalizeUri(String rawInput) {
    final extracted = extractFirstUrl(rawInput);
    if (extracted != null) {
      return _parseValidHttpUri(extracted);
    }

    final trimmed = rawInput.replaceAll(_zeroWidthRx, '').trim();
    if (trimmed.isEmpty) return null;
    if (RegExp(r'\s').hasMatch(trimmed)) return null;
    if (trimmed.contains('://')) return null;

    return _parseValidHttpUri('https://$trimmed');
  }

  /// String convenience wrapper around [normalizeUri].
  static String? normalizeUrlString(String rawInput) =>
      normalizeUri(rawInput)?.toString();

  static String _trimTrailingDelimiters(String candidate) {
    var result = candidate;
    while (result.isNotEmpty) {
      final lastChar = result.substring(result.length - 1);
      if (_trailingSentencePunctuation.contains(lastChar)) {
        result = result.substring(0, result.length - 1);
        continue;
      }
      if (lastChar == ')' &&
          _countChar(result, ')') > _countChar(result, '(')) {
        result = result.substring(0, result.length - 1);
        continue;
      }
      if (lastChar == ']' &&
          _countChar(result, ']') > _countChar(result, '[')) {
        result = result.substring(0, result.length - 1);
        continue;
      }
      if (lastChar == '}' &&
          _countChar(result, '}') > _countChar(result, '{')) {
        result = result.substring(0, result.length - 1);
        continue;
      }
      break;
    }
    return result;
  }

  static int _countChar(String input, String char) {
    var count = 0;
    for (var i = 0; i < input.length; i++) {
      if (input[i] == char) count++;
    }
    return count;
  }

  static Uri? _parseValidHttpUri(String candidate) {
    if (candidate.isEmpty) return null;
    var uri = Uri.tryParse(candidate);
    if (uri == null && (candidate.contains('[') || candidate.contains(']'))) {
      uri = Uri.tryParse(
        candidate.replaceAll('[', '%5B').replaceAll(']', '%5D'),
      );
    }
    if (uri == null) return null;

    final scheme = uri.scheme.toLowerCase();
    if (scheme != 'http' && scheme != 'https') return null;

    final host = uri.host.trim();
    if (host.isEmpty ||
        !host.contains('.') ||
        host.startsWith('.') ||
        host.endsWith('.') ||
        host.contains('..')) {
      return null;
    }

    if (!_ipv4HostRx.hasMatch(host)) {
      final lastDot = host.lastIndexOf('.');
      final tld = host.substring(lastDot + 1);
      if (!_validTldRx.hasMatch(tld)) return null;
    }

    return uri;
  }
}

/// Automatically extracts the embedded URL when multi-character text containing
/// a link (e.g. a product title + URL from clipboard or share sheet) is pasted
/// into a URL input field, without interfering with character-by-character typing
/// or deletion.
class UrlExtractionInputFormatter extends TextInputFormatter {
  const UrlExtractionInputFormatter();

  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    if (newValue.text == oldValue.text || newValue.text.isEmpty) {
      return newValue;
    }
    if (newValue.composing.isValid && !newValue.composing.isCollapsed) {
      return newValue;
    }
    if (_isPureDeletion(oldValue.text, newValue.text) ||
        _isSingleCharInsertion(oldValue.text, newValue.text)) {
      return newValue;
    }

    final extracted = UrlExtractor.extractFirstUrl(newValue.text);
    if (extracted != null && extracted != newValue.text) {
      return TextEditingValue(
        text: extracted,
        selection: TextSelection.collapsed(offset: extracted.length),
      );
    }
    return newValue;
  }

  static int _commonPrefixLength(String a, String b) {
    final minLen = a.length < b.length ? a.length : b.length;
    var i = 0;
    while (i < minLen && a.codeUnitAt(i) == b.codeUnitAt(i)) {
      i++;
    }
    return i;
  }

  static int _commonSuffixLength(String a, String b, int prefixLen) {
    final maxSuffix = (a.length < b.length ? a.length : b.length) - prefixLen;
    var i = 0;
    while (i < maxSuffix &&
        a.codeUnitAt(a.length - 1 - i) == b.codeUnitAt(b.length - 1 - i)) {
      i++;
    }
    return i;
  }

  static bool _isPureDeletion(String oldText, String newText) {
    if (newText.length >= oldText.length) return false;
    final prefix = _commonPrefixLength(oldText, newText);
    final suffix = _commonSuffixLength(oldText, newText, prefix);
    return prefix + suffix == newText.length;
  }

  static bool _isSingleCharInsertion(String oldText, String newText) {
    if (newText.length != oldText.length + 1) return false;
    final prefix = _commonPrefixLength(oldText, newText);
    final suffix = _commonSuffixLength(oldText, newText, prefix);
    return prefix + suffix == oldText.length;
  }
}
