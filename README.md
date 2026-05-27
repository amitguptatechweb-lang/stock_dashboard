# Real-Time Crypto / Stock Dashboard

A single-screen Flutter financial dashboard built for a practical assessment. It loads crypto market data, refreshes prices every 5 seconds, supports instant search/filter, and highlights the top 24h performer with a line chart.

## State management

**GetX** (`get` package) is used for:

- Dependency injection (`DashboardBinding`)
- Controller-based business logic (`DashboardController`)
- Targeted UI updates via `GetBuilder` with IDs (`hero`, `row_<assetId>`) so list rows and the hero card rebuild independently instead of redrawing the whole screen

## Architecture

```
lib/
├── core/           # Theme, colors, API constants
├── data/           # Models, remote datasource, repository, mock fallback
├── presentation/   # Controllers, bindings, pages, widgets
└── main.dart
```

Business logic and API access live in `data/` and `presentation/controllers/`. UI is limited to `presentation/pages` and `presentation/widgets`.

## Features

- Initial load from [CoinGecko](https://www.coingecko.com/en/api) markets API (25 assets, sparkline included)
- Live price tick every **5 seconds** (simulated micro-movements on API data; full mock feed if API fails)
- Search bar filters by **name** or **ticker** instantly
- Dark trading UI with green/red 24h change badges
- **Hero card** for the highest 24h % gainer with `fl_chart` line chart

## Prerequisites

- Flutter SDK **3.9+** (see `pubspec.yaml`)
- Android emulator / iOS simulator / Chrome / physical device

## Run

```bash
cd stock_dashboard
flutter pub get
flutter run
```

For a specific device:

```bash
flutter devices
flutter run -d <device_id>
```

## Notes

- **Internet** permission is required on Android (`INTERNET` in `AndroidManifest.xml`).
- CoinGecko free tier may rate-limit; the app automatically falls back to mock data and shows a `MOCK` chip.
- Pull-to-refresh or the app bar refresh icon reloads data from the API.

## Packages

| Package   | Purpose              |
|-----------|----------------------|
| get       | State management     |
| http      | REST API calls       |
| fl_chart  | Hero line chart      |
| intl      | Price / % formatting |
