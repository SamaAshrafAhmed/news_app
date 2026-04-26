# News App

A Flutter news reader application that fetches top headlines from NewsAPI, shows category-based browsing, and opens full articles inside an in-app web view.

## Features

- Browse top headlines by category
- Horizontal category selector on the home screen
- Article cards with image, title, and short description
- Built-in loading indicator while fetching news
- Open complete article pages in an in-app web view

## Tech Stack

- Flutter (Material UI)
- Dart
- Dio for HTTP requests
- flutter_inappwebview for article viewing
- NewsAPI as the data source

## Project Structure

```text
lib/
	main.dart
	models/
		category_model.dart
		news_model.dart
	services/
		news_service.dart
	views/
		home_view.dart
		category_view.dart
		article_view.dart
	widgets/
		categories_list_view.dart
		category_item.dart
		news_list_builder.dart
		news_sliver_list.dart
		news_item.dart
		loading_widget.dart
```

## Prerequisites

- Flutter SDK installed
- Dart SDK (included with Flutter)
- Android Studio, VS Code, or another Flutter-capable IDE
- A NewsAPI key from https://newsapi.org

## Setup

1. Clone the repository.
2. Move to the project directory.
3. Install dependencies:

	 ```bash
	 flutter pub get
	 ```

4. Run the app:

	 ```bash
	 flutter run
	 ```

## API Key Configuration

The app currently uses NewsAPI with the API key inside the service layer.

- Current location: `lib/services/news_service.dart`

For production use, do not keep API keys in source code. Move the key to a secure configuration approach such as environment variables or platform secrets.

## Supported Platforms

This Flutter project contains platform folders for:

- Android
- iOS
- Web
- Windows
- macOS
- Linux

## Useful Commands

```bash
flutter analyze
flutter test
flutter clean
flutter pub get
```

## Notes

- News availability depends on NewsAPI response and selected category.
- If an article has no image, a placeholder is shown.
