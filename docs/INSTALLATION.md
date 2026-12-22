# Installation

[Project overview](../README.md) · [Database setup](DATABASE.md) · [Testing](TESTING.md)

## Prerequisites

Install Git, Chrome and the Flutter SDK with web support. Flutter includes Dart. The [lockfile](../pubspec.lock) requires Flutter 3.44 or later and Dart 3.13 up to, but excluding, Dart 4. Run `flutter --version` to check both versions and `flutter devices` to confirm that Chrome appears.

## Get the source

```sh
git clone https://github.com/Dchumon/Ringgit-Savvy_FYP.git
cd Ringgit-Savvy_FYP
flutter pub get
```

If you already have the source, open the folder containing [pubspec.yaml](../pubspec.yaml) and run `flutter pub get` there. The Dart package name is `rumah_ku_game`.

## Choose a launch mode

### Guest only

```sh
flutter run -d chrome --web-port=53332 --dart-define=SUPABASE_URL=
```

Leave the value after the final equals sign empty. [The entry point](../lib/main.dart) initialises Supabase only when both the URL and the public key have values. Select **Play as guest** to use the built-in household ranges and bundled price data. Reloading the page clears the guest household.

### Project defaults

```sh
flutter run -d chrome --web-port=53332
```

This uses the public settings in `lib/main.dart`. Email sign-in, Google sign-in and cloud saves depend on the configured project's availability and authentication settings. Guest play is also available.

### Your own Supabase project

Complete the [database setup](DATABASE.md) first. Replace both example values with your project URL and publishable or anon key. Keep server secrets out of the Flutter client.

```sh
flutter run -d chrome --web-port=53332 --dart-define=SUPABASE_URL=https://YOUR_PROJECT.supabase.co --dart-define=SUPABASE_ANON_KEY=YOUR_PUBLISHABLE_KEY
```

If you change the port, update the allowed sign-in and password recovery redirects to match. Stop and restart Flutter after changing build-time settings.

## Build for the web

```sh
flutter build web --release --dart-define=SUPABASE_URL=
```

The guest build goes into `build/web/`. To build with cloud access, use the same pair of defines as your cloud launch command, or omit the defines for the project defaults. Serve the resulting directory through a web server.
