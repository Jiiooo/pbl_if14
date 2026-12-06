# Guide ME

A tour guide app for tourist destinations on Batam Island, built with Flutter as a team *Project-Based Learning* (PBL) project. The app's interface is in English.

## Screenshots

| Home | Explore | Detail | About |
|---|---|---|---|
| ![Home](docs/screenshots/home.png) | ![Explore](docs/screenshots/explore.png) | ![Detail](docs/screenshots/detail.png) | ![About](docs/screenshots/about.png) |

Screenshots were taken on an emulator (360 dp wide) with sample data and no `MAPS_API_KEY`, so the map appears blank.

## Features

- A home screen with Batam's iconic destinations.
- Browse destinations by category.
- Detail page: photos, address, opening hours (when available), description, and the location on Google Maps, including a full-screen map.
- Pull to refresh, plus built-in sample data when the server cannot be reached.
- Material 3, light and dark themes, accessibility labels, and support for the system text size.

## Tech stack

- Flutter 3 / Dart 3, Material 3
- [`google_maps_flutter`](https://pub.dev/packages/google_maps_flutter) and [`http`](https://pub.dev/packages/http)
- Montserrat font (OFL license, see `assets/fonts/OFL.txt`)
- Original project backend: PHP endpoints (the code is not in this repo)

> **Note:** the original backend domain (`exploreperjalanan.com`) is no longer active. The app automatically falls back to the sample data in `lib/data/sample_data.dart`. Its content and coordinates are approximate and for demo purposes only.

## Running the app

```bash
flutter pub get
flutter run
```

### Setting up `MAPS_API_KEY`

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

## Testing

```bash
flutter analyze
flutter test
```

## Structure

```
lib/
  main.dart          app and bottom navigation
  theme.dart         ColorScheme, typography, spacing
  Pages/             pages
  widgets/           shared components
  data/              models, repository, sample data
  conn/              endpoint addresses
```

## Team

A PBL team project. Repository contributors: [Rvouzz](https://github.com/Rvouzz), [RajaFarhann](https://github.com/RajaFarhann), and [Jiiooo](https://github.com/Jiiooo).

## License

[MIT](LICENSE)
