# Product Catalog

A simple product listing app built with Flutter + BLoC.

## Run

```bash
flutter pub get
flutter run
```

## What it does

- Shows a list of products loaded from local JSON
- Tap a product to see its details
- Images are cached so they load fast after first view
- Has some nice animations but nothing crazy

## Project Structure

```
lib/
├── main.dart
├── core/
│   └── image_cache_manager.dart       # cache config
├── data/
│   ├── datasources/
│   │   └── product_local_datasource.dart   # reads products.json
│   ├── models/
│   │   └── product_model.dart              # json parsing
│   └── repositories/
│       └── product_repository_impl.dart
├── domain/
│   ├── entities/
│   │   └── product_entity.dart
│   ├── repositories/
│   │   └── product_repository.dart
│   └── usecases/
│       └── get_products_usecase.dart
└── presentation/
    ├── bloc/                          # ProductBloc, events, states
    ├── screens/
    │   ├── product_list_screen.dart
    │   └── product_detail_screen.dart
    ├── theme/
    │   └── app_theme.dart
    └── widgets/                       # cards, cached image, etc.
```

## Setup

1. Clone the repo
```bash
git clone <repo-url>
cd list_assessment
```

2. Get dependencies
```bash
flutter pub get
```

3. Run the app
```bash
flutter run
```

## Tech

- **flutter_bloc** - state management
- **equatable** - for comparing BLoC states/events
- **cached_network_image** - image caching

## Build

```bash
# Android
flutter build apk

# iOS
flutter build ios

# Web
flutter build web
```
