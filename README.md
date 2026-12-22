# TrackUp

[![CI](https://github.com/bbohra667/trackup/actions/workflows/ci.yml/badge.svg)](https://github.com/bbohra667/trackup/actions/workflows/ci.yml)
[![Release](https://img.shields.io/github/v/release/bbohra667/trackup?label=Latest%20Release)](https://github.com/bbohra667/trackup/releases/latest)
[![License](https://img.shields.io/badge/License-Apache--2.0-blue.svg)](LICENSE)

A **100% local-first, open-source price tracker** built with Flutter and Material 3 Expressive.
Track product prices and visual webpage changes across stores with on-device scraping, tap-to-select extraction, built-in ad blocking, and instant background or full-screen alarm alerts — with **no accounts, no tracking, and no backend servers**.

---

## Screenshots

| Watchlist | Price History | Track Product | Settings & Theming |
| :---: | :---: | :---: | :---: |
| <img src="docs/screenshots/home.png" width="210" alt="Watchlist home screen" /> | <img src="docs/screenshots/product_details.png" width="210" alt="Product price history chart" /> | <img src="docs/screenshots/track_product.png" width="210" alt="Track product URL sheet" /> | <img src="docs/screenshots/settings.png" width="210" alt="Settings and accent color customizer" /> |

---

## Features

- **100% On-Device & Private**: Scraping, DOM evaluation, SQLite history, product image disk caching, and WorkManager background checks run locally on your phone.
- **Tap-to-Pick WebView + Share Integration**: Share a product link directly from Amazon or any shopping app — or paste messy store text containing a title and URL — to load the page directly in the in-app WebView and tap any price.
- **Screenshot-Based Visual Tracking**: Monitor an entire webpage or a custom crop region for visual changes, configure your sensitivity threshold (`1%–50%`), and inspect **Original**, **Latest**, **Before**, and **Diff** snapshots.
- **High-Priority Full-Screen Alarms**: Flag important items for alarm-style alerts with looping sound and vibration that wake the screen and break through Quiet Hours or open apps whenever a price or visual change is detected.
- **Built-In Ad Blocker**: AdGuard & OISD filter lists with cosmetic CSS rules and in-app filter updates.
- **Material 3 Expressive UI**: Light/Dark espresso & warm cream themes, Dynamic Color support, 10 built-in accent presets plus a custom HSL/Hex accent picker, and in-app Display Size (DPI) scaling.
- **Multi-Language Support (36 Languages)**: Choose your preferred language during first-run setup or anytime in Settings, with full right-to-left (RTL) layout support.
- **Guided First-Run Onboarding**: Illustrated walkthrough for language selection, notification alerts, and Android unrestricted battery optimization.
- **Automatic Updates**: Detects new GitHub Releases on launch with formatted release notes, letting you update directly in-app or download the verified APK to your Downloads folder.
- **Smart Price Alerts & Quarantine**: Price drop/rise/target-hit notifications, anomaly quarantine protection, interactive price history charts (`1D`, `1W`, `1M`, `1Y`), and 54 supported currencies.
- **Home Screen Widget & Encrypted-Checksum Backups**: Glanceable watchlist widget and portable JSON export/import with SHA-256 verification.

---

## Supported Languages

TrackUp is available in **36 languages** (English by default):

Arabic, Bengali, Chinese (Simplified), Czech, Dutch, English, Filipino, French, German, Greek, Gujarati, Hindi, Indonesian, Italian, Japanese, Kannada, Korean, Malay, Malayalam, Marathi, Persian, Polish, Portuguese, Punjabi, Romanian, Russian, Spanish, Swahili, Swedish, Tamil, Telugu, Thai, Turkish, Ukrainian, Urdu, Vietnamese.

---

## Download & Install

Pre-built signed APKs are published automatically on [GitHub Releases](https://github.com/bbohra667/trackup/releases/latest):

| File | Architecture | Recommended For |
| --- | --- | --- |
| `TrackUp-vX.Y.Z-arm64-v8a.apk` | `arm64-v8a` | Most modern Android phones (smallest download) |
| `TrackUp-vX.Y.Z-armeabi-v7a.apk` | `armeabi-v7a` | Older 32-bit ARM Android devices |
| `TrackUp-vX.Y.Z-x86_64.apk` | `x86_64` | Android emulators & ChromeOS x86_64 |
| `TrackUp-vX.Y.Z-universal.apk` | All ABIs | Single APK compatible with any Android device |
| `SHA256SUMS.txt` | — | SHA-256 checksums for APK verification |

> You can also track updates automatically using [Obtainium](https://obtainium.imranr.dev/) by pointing it to `https://github.com/bbohra667/trackup`.

---

## Building from Source

```bash
git clone https://github.com/bbohra667/trackup.git
cd trackup
flutter pub get
dart run slang
dart run build_runner build --delete-conflicting-outputs
flutter analyze
flutter test
```

Build APKs locally:

```bash
# Split per ABI
flutter build apk --release --split-per-abi

# Universal APK
flutter build apk --release
```

---

## Contributing

Issues and pull requests are welcome at [github.com/bbohra667/trackup/issues](https://github.com/bbohra667/trackup/issues).
Please follow [Conventional Commits](https://www.conventionalcommits.org/) (`feat:`, `fix:`, `docs:`, etc.) and run `dart format`, `flutter analyze`, and `flutter test` before opening a PR.

---

## License

Licensed under the [Apache License, Version 2.0](LICENSE).
