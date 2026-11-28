# TrackUp

A 100% local-first, on-device price tracking app built with Flutter and Material 3 Expressive.

## Highlights
- **Local-First Architecture**: Price scraping, DOM evaluation, anomaly quarantine, and price history live entirely on your device.
- **Material 3 Expressive UI**: Warm cream & espresso surface palettes, 10 curated accent tones, optional Dynamic Color, and a 30-style typography scale pairing `Archivo Black`, `Inter`, and tabular `JetBrains Mono`.
- **54 Supported Currencies**: Multi-currency detection, locale-aware parsing, and symbol formatting.
- **Drift SQLite Storage**: Normalized local schema with cascading foreign keys across products, price history, notification history, and tags.

## Getting Started
```bash
flutter pub get
dart run build_runner build --delete-conflicting-outputs
flutter analyze
flutter test
```
