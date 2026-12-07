<div align="center">

<img src="docs/icon.png" alt="Guide ME icon" width="96" height="96">

# Guide ME

**A tour guide app for tourist destinations on Batam Island.**

![Flutter](https://img.shields.io/badge/Flutter-3-02569B?logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-3.8-0175C2?logo=dart&logoColor=white)
![Material 3](https://img.shields.io/badge/Material-3-757575?logo=materialdesign&logoColor=white)
![Google Maps](https://img.shields.io/badge/Google_Maps-SDK-4285F4?logo=googlemaps&logoColor=white)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)
![Last commit](https://img.shields.io/github/last-commit/Jiiooo/pbl_if14?logo=github)

[🎬 Demo](#-demo) · [📸 Screenshots](#-screenshots) · [🚀 Getting started](#-getting-started) · [🐞 Report a bug](https://github.com/Jiiooo/pbl_if14/issues/new)

<img src="docs/demo.gif" alt="Guide ME demo: home, destination detail, explore" width="280">

</div>

## 📑 Table of contents

- [Demo](#-demo) · [Screenshots](#-screenshots) · [Features](#-features)
- [How it works](#-how-it-works) · [Tech stack](#-tech-stack)
- [Getting started](#-getting-started) · [Project structure](#-project-structure)
- [Roadmap & known limitations](#-roadmap--known-limitations) · [FAQ](#-faq--troubleshooting) · [Credits](#-credits--license)

A tour guide app for tourist destinations on Batam Island, built with Flutter as a team *Project-Based Learning* (PBL) project. The app's interface is in English.

## 🎬 Demo

Recorded on an Android emulator without a Maps key, so the map is blank, and with the backend offline, so sample data is shown.

<div align="center"><img src="docs/demo.gif" alt="Demo GIF" width="280"></div>

<p align="right"><a href="#guide-me">↑ back to top</a></p>

## 📸 Screenshots

| Home | Explore | Detail | About |
|---|---|---|---|
| ![Home](docs/screenshots/home.png) | ![Explore](docs/screenshots/explore.png) | ![Detail](docs/screenshots/detail.png) | ![About](docs/screenshots/about.png) |

Screenshots were taken on an emulator (360 dp wide) with sample data and no `MAPS_API_KEY`, so the map appears blank.

<p align="right"><a href="#guide-me">↑ back to top</a></p>

## ✨ Features

<details open>
<summary><b>🗺️ Discover</b></summary>

- 🏝️ A home screen with Batam's iconic destinations.
- 🗂️ Browse destinations by category.
- 📍 Detail page: photos, address, opening hours (when available), description, and the location on Google Maps, including a full-screen map.
</details>

<details>
<summary><b>📶 Resilience</b></summary>

- 🔄 Pull to refresh, plus built-in sample data when the server cannot be reached.
</details>

<details>
<summary><b>♿ Design</b></summary>

- 🎨 Material 3, light and dark themes, accessibility labels, and support for the system text size.
</details>

<p align="right"><a href="#guide-me">↑ back to top</a></p>

## 🧭 How it works

The `Repository` requests the backend with a 6 s timeout and falls back to bundled sample data on failure (`lib/data/repository.dart`). The bottom navigation has Home, Explore and About (`lib/main.dart`).

```mermaid
flowchart LR
    UI[Pages: Home / Explore / Detail] --> R[Repository]
    R -->|HTTP GET, 6 s timeout| API[(PHP backend<br/>no longer active)]
    API -. error / timeout .-> S[sample_data.dart]
    R -->|Loaded + isSample flag| UI
```

```mermaid
flowchart TD
    N[Bottom NavigationBar] --> H[Home - iconic places]
    N --> E[Explore - categories]
    N --> A[About - team]
    H --> D[Detail]
    E --> L[Destinations in category] --> D
    D --> M[Full-screen map]
```

<p align="right"><a href="#guide-me">↑ back to top</a></p>

## 🛠️ Tech stack

| Area | Technology |
|---|---|
| Framework | ![Flutter](https://img.shields.io/badge/Flutter-02569B?logo=flutter&logoColor=white) ![Dart](https://img.shields.io/badge/Dart-0175C2?logo=dart&logoColor=white) 3, Material 3 |
| Maps | ![Google Maps](https://img.shields.io/badge/google__maps__flutter-4285F4?logo=googlemaps&logoColor=white) |
| Networking | [`http`](https://pub.dev/packages/http) |
| Font | Montserrat (OFL license, see `assets/fonts/OFL.txt`) |
| Backend (original) | ![PHP](https://img.shields.io/badge/PHP-777BB4?logo=php&logoColor=white) endpoints (the code is not in this repo) |

> [!NOTE]
> The original backend domain (`exploreperjalanan.com`) is no longer active. The app automatically falls back to the sample data in `lib/data/sample_data.dart`. Its content and coordinates are approximate and for demo purposes only.

<p align="right"><a href="#guide-me">↑ back to top</a></p>

## 🚀 Getting started

**Prerequisites:** the [Flutter SDK](https://docs.flutter.dev/get-started/install) 3.x and an Android emulator or device.

```bash
git clone https://github.com/Jiiooo/pbl_if14.git
cd pbl_if14
flutter pub get
flutter run
```

Build an APK and run the checks:

```bash
flutter build apk --release
flutter analyze
flutter test
```

<details>
<summary><b>🔑 Setting up <code>MAPS_API_KEY</code></b></summary>

Create an API key in the Google Cloud Console, enable the *Maps SDK for Android* (and the *Maps JavaScript API* for web), then restrict the key (package name + SHA-1 for Android, HTTP referrer for web). Without a key the app still runs, but the map is blank.

**Android:** add one line to `android/local.properties` (this file is not tracked by git):

```properties
MAPS_API_KEY=your_key_here
```

The `MAPS_API_KEY` environment variable is also read as a fallback (for example in CI).

**Web:** `web/index.html` only contains the `__MAPS_API_KEY__` placeholder. Build with the following script, which injects the key into the build output only:

```bash
MAPS_API_KEY=your_key_here tool/build_web.sh
```

`flutter run -d chrome` does not inject the key, so the map does not appear in that mode.
</details>

> [!WARNING]
> Maps need your own key; without one the map is blank.

> [!TIP]
> The first load can take about 6 seconds while the offline backend times out, before sample data appears.

<p align="right"><a href="#guide-me">↑ back to top</a></p>

## 🗂️ Project structure

<details>
<summary>Show tree</summary>

```
lib/
  main.dart          app and bottom navigation
  theme.dart         ColorScheme, typography, spacing
  Pages/             pages
  widgets/           shared components
  data/              models, repository, sample data
  conn/              endpoint addresses
tool/build_web.sh    web build with key injection
docs/                README assets (demo GIF, screenshots)
```
</details>

## 🗺️ Roadmap & known limitations

- [x] Home, Explore, Detail with Google Maps
- [x] Sample-data fallback when the server is unreachable
- [x] Material 3 light/dark themes and accessibility labels
- [ ] A working backend (the original PHP backend is offline and not in this repo)
- [ ] More tests (only `test/widget_test.dart` exists)
- [ ] Real destination data instead of approximate sample content

## ❓ FAQ / troubleshooting

<details>
<summary><b>The map is blank</b></summary>

Add your own `MAPS_API_KEY` (see above). `flutter run -d chrome` never shows the map.
</details>

<details>
<summary><b>"Server unavailable. Showing sample data."</b></summary>

Expected: the original backend is offline, so bundled sample data is used. Tap Retry to try again.
</details>

<p align="right"><a href="#guide-me">↑ back to top</a></p>

## 👥 Credits & license

PBL team project. Contributors: [Rvouzz](https://github.com/Rvouzz), [RajaFarhann](https://github.com/RajaFarhann) and [Jiiooo](https://github.com/Jiiooo). Released under the [MIT](LICENSE) license.
