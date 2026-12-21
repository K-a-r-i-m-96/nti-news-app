# Khabar News App

A Flutter news and weather app that shows news headlines by category, article details, and a summary of the current weather.

[GitHub repository](https://github.com/K-a-r-i-m-96/nti-news-app)

## Features

- A welcome splash screen followed by the main app.
- A home screen that shows general news and a trending news section.
- News exploration by category, with articles refreshed when a category is selected.
- Article details with an image and article content, plus a local fallback image when the remote image cannot be loaded.
- A weather screen that shows data such as temperature, humidity, pressure, and the UV index.
- A navigation bar for switching between Home, Explore, Bookmark, and Weather.
- Loading, error, and empty states on screens that fetch network data.

> **Note:** The Bookmark screen is currently an interface only and does not save articles yet.

## Technologies

- **Flutter** and **Dart** for building the app.
- **Dio** for HTTP requests.
- **NewsAPI** for fetching news headlines.
- **WeatherAPI** for fetching weather data.
- **flutter_svg** for rendering SVG files.
- **google_nav_bar** for navigation components.
- **Cupertino Icons** for icons.

## Screens

- **Welcome** - The initial welcome screen.
- **Home** - General news and the trending news section.
- **Explore** - Browse articles and categories.
- **Article Details** - Read an article's details.
- **Bookmark** - A bookmarks interface that is not enabled yet.
- **Weather** - Current weather information.

## Screenshots

| Welcome | Home | Explore |
| --- | --- | --- |
| <img src="screenshots/welcome.jpg" width="220" alt="Welcome screen"> | <img src="screenshots/home.png" width="220" alt="Home screen"> | <img src="screenshots/explore.png" width="220" alt="Explore screen"> |

| Article Details | Bookmark | Weather |
| --- | --- | --- |
| <img src="screenshots/article.png" width="220" alt="Article details screen"> | <img src="screenshots/bookmark.png" width="220" alt="Bookmark screen"> | <img src="screenshots/weather.png" width="220" alt="Weather screen"> |

[Figma design file](https://www.figma.com/design/ZMBQQ2vXdLO3hovFAl1Rxe/NTI_Course--Copy-?node-id=4008-48)

## Requirements

- Install the [Flutter SDK](https://docs.flutter.dev/get-started/install) compatible with the Dart version specified in `pubspec.yaml`.
- Set up Android Studio or Xcode, or use a supported device or emulator.
- Valid API keys for NewsAPI and WeatherAPI.

## Installation

```bash
git clone https://github.com/K-a-r-i-m-96/nti-news-app.git
cd nti-news-app
flutter pub get
```

## Setup

Copy `.env.example` to `.env` in the project root, then replace the placeholder
values with your personal NewsAPI and WeatherAPI keys. For example:

```sh
cp .env.example .env
```

In PowerShell, use `Copy-Item .env.example .env`. Keep `.env` private; it is
excluded from Git. Then run `flutter pub get`.

## Getting Started

1. Add your API keys to the network services under `lib/services/`, and never commit secret keys to a public repository.
2. Run the app on a connected device or emulator:

```bash
flutter run
```

To verify the project:

```bash
flutter analyze
flutter test
```

## Project Structure

```text
lib/
├── main.dart
├── models/       # Article and weather models
├── services/     # NewsAPI and WeatherAPI services
├── views/        # Welcome, home, explore, article, bookmark, and weather screens
└── widgets/      # Reusable UI components

assets/
├── image/        # Local images and fallback images
└── svg/          # Icons and SVG graphics

test/             # Flutter tests
```

## Packages and Assets

`pubspec.yaml` declares `cupertino_icons`, `flutter_svg`, `google_nav_bar`, and `dio`. It also includes the `assets/svg/` and `assets/image/` directories as Flutter assets.

## License

No license has been specified for the project yet.
