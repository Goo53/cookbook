# Cookbook

A Flutter recipe app with categories, favorites, meal creation/editing/deletion.
Supports English and Polish.

## Requirements

- Flutter SDK
- Android Studio with an Android emulator, or Xcode with an iOS simulator
- Backend & PostgreSQL only when using backend mode

## Run with sample data

From the `cookbook` directory:

```sh
flutter pub get
flutter run --dart-define=useFakeRepository=true
```
No backend is required. Meal and favorite changes are stored in memory
and reset when the app restarts.

## Run with backend

Follow the setup instructions in the [backend README](https://github.com/Goo53/cookbook_backend/blob/main/README.md) to start PostgreSQL and the API.
Then, from the cookbook directory, run on an Android emulator:

```sh
flutter run \
  --dart-define=useFakeRepository=false \
  --dart-define=API_BASE_URL=http://10.0.2.2:8080/api \
  --dart-define=API_TOKEN=YOUR_TOKEN
```
Replace YOUR_TOKEN with the backend’s API_TOKEN.

## Run tests

```sh
flutter test
```
