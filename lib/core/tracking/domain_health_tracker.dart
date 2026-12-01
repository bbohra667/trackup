enum CheckFailureKind {
  network,
  timeout,
  challenge,
  selectorMissing,
  httpError,
}

/// Tracks consecutive check failures per host and classifies failure causes
/// into user-friendly diagnostics.
class DomainHealthTracker {
  final Map<String, int> _failureStreaks = <String, int>{};

  static String hostForUrl(String url) {
    final uri = Uri.tryParse(url);
    return (uri?.host ?? '').trim().toLowerCase();
  }

  int failureStreak(String host) => _failureStreaks[host.toLowerCase()] ?? 0;

  void recordSuccess(String host) {
    final key = host.trim().toLowerCase();
    if (key.isEmpty) return;
    _failureStreaks.remove(key);
  }

  int recordFailure(String host) {
    final key = host.trim().toLowerCase();
    if (key.isEmpty) return 0;
    final next = (_failureStreaks[key] ?? 0) + 1;
    _failureStreaks[key] = next;
    return next;
  }

  String classifyFailure(CheckFailureKind kind, {int? httpStatus}) {
    return switch (kind) {
      CheckFailureKind.network =>
        'Connection issue — will retry when back online.',
      CheckFailureKind.timeout =>
        'Store took too long to respond — will try again soon.',
      CheckFailureKind.challenge =>
        'Store requested a quick browser check — tap Check Now when open.',
      CheckFailureKind.httpError =>
        httpStatus != null && httpStatus == 404
            ? 'Product page could not be found — tap Open Store to verify.'
            : 'Store is temporarily unavailable — will try again later.',
      CheckFailureKind.selectorMissing =>
        'Unable to read price on page — tap Recapture to re-select.',
    };
  }
}
