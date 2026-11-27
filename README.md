# Picsum Image

A clean, modern Flutter mini-app for browsing curated high-resolution photography from the [Lorem Picsum](https://picsum.photos/) API. Built with Material 3 and GetX for reactive state management and navigation.

---

## Features

- **Animated Splash Screen** — Gradient splash screen with custom app branding, tagline, and a 3-second animated circular progress indicator before transitioning to the feed.
- **Explore Feed (List & Grid Views)** — Toggle smoothly between a detailed card list view (`PicListTile`) and a 2-column visual grid view (`PicGridTile`).
- **Real-Time Search** — Filter photographs instantly by photographer name or photo `#id`, with a one-tap clear button and empty-state feedback.
- **Photo Detail Screen** — Tap any photo to inspect a 4:5 detail preview, asset identifier (`#id`), photographer name, pixel dimensions (`width × height px`), format label, and styled category/EXIF stat cards.
- **Resolution Tier Badges** — Automatically classifies images into `4K`, `FHD`, `HD`, or exact dimensions based on width.
- **Graceful Loading & Error Handling** — Per-image loading spinners, cached decode widths (`cacheWidth`) for smooth scrolling, fallback placeholders, and a retryable error state if the network request fails.
- **Custom Android Launcher Icon** — Configured with `flutter_launcher_icons` using `assets/picsum logo.png`.

---

## Tech Stack

| Category | Package / Technology |
| --- | --- |
| Framework | Flutter (Material 3) |
| Language | Dart (`^3.13.5`) |
| State Management & Routing | [`get`](https://pub.dev/packages/get) (`^4.7.3`) |
| Networking | [`http`](https://pub.dev/packages/http) (`^1.6.0`) |
| App Icons | [`flutter_launcher_icons`](https://pub.dev/packages/flutter_launcher_icons) (`^0.14.4`), `cupertino_icons` (`^1.0.8`) |
| Data Source | [Lorem Picsum API v2](https://picsum.photos/v2/list) |

---

## Project Structure

```text
picsum_image/
├── assets/
│   ├── picsum logo.png               # App icon & splash/appbar logo
│   └── picsum_app_logo.png           # High-res logo asset
├── lib/
│   ├── main.dart                     # Entry point, status bar & GetMaterialApp setup
│   ├── controller/
│   │   └── pic_controller.dart       # GetX controller (API fetch, search filter, view mode)
│   ├── core/
│   │   └── app_theme.dart            # Theme palette, avatar color/initials & resolution helpers
│   ├── models/
│   │   └── pic_model.dart            # PicModel data class with JSON serialization
│   ├── splash/
│   │   └── splash_screen.dart        # 3-second animated splash screen
│   ├── home/
│   │   ├── home_screen.dart          # Main feed, search bar, loading/empty/error states
│   │   └── widgets/
│   │       ├── appbar.dart           # Branded app bar title
│   │       ├── head_section.dart     # Feed header, photo count & list/grid toggle
│   │       ├── info_banner.dart      # Contextual tap-to-inspect banner
│   │       ├── pics_list_tile.dart   # Card layout for list view
│   │       └── pics_gird_tile.dart   # Overlay card layout for 2-column grid view
│   └── profile/
│       └── image_profile.dart        # Photo detail screen with dimensions & camera stat cards
└── pubspec.yaml
```

---

## API Reference

The app fetches its photo catalog from the public Lorem Picsum v2 endpoint:

```http
GET https://picsum.photos/v2/list
```

Each item is parsed into `PicModel` with `id`, `author`, `width`, `height`, `url`, and `download_url`.

> **Note:** Because the Lorem Picsum API does not return camera EXIF metadata or categories, the category chip and shutter/aperture/ISO cards on the Photo Detail screen are deterministically derived placeholder values based on the photo ID.

---

## Getting Started

### Prerequisites

- [Flutter SDK](https://docs.flutter.dev/get-started/install) installed
- Dart SDK `^3.13.5`
- An Android device/emulator (or Windows desktop target)

### Run Locally

```bash
# 1. Install dependencies
flutter pub get

# 2. Run the app
flutter run
```

### Regenerate Launcher Icons

```bash
dart run flutter_launcher_icons
```

---

## Building the Release AAB

To generate an Android App Bundle (`.aab`) for distribution:

```bash
flutter build appbundle --release
```

The generated bundle is located at:

```text
build/app/outputs/bundle/release/app-release.aab
```

### Release Checklist (Before Play Store Upload)

- Update `applicationId` in `android/app/build.gradle.kts` from the default `com.example.picsum_image` to your unique package ID.
- Replace the debug `signingConfig` in `android/app/build.gradle.kts` with your release keystore configuration.
- Ensure `<uses-permission android:name="android.permission.INTERNET" />` is declared in `android/app/src/main/AndroidManifest.xml` so network requests work in release builds.

---

## Version

- **Current Version:** `1.0.0+1`
