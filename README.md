# medical_appointment_app

Flutter patient client for a multi-doctor medical appointment booking system. It talks to a Laravel API (Sanctum) and supports Persian (RTL) UI and the Jalali (Shamsi) calendar.

**Features**

- Mobile number + SMS OTP login
- Profile completion
- Doctors list and doctor details
- Slot selection, 10-minute hold, and booking confirmation
- My appointments

The API contract is maintained alongside the backend, outside this repository.

## Requirements

Flutter 3.50.x (Dart 3.14). Minimum: Flutter 3.47 / Dart 3.13.

## Running (Windows, PowerShell)

From the project folder:

```powershell
flutter --version
flutter pub get
dart run build_runner build
flutter analyze
flutter test
flutter run -d chrome
flutter run                      # Android phone or emulator
flutter run --dart-define=API_BASE_URL=http://10.0.2.2:8000/api
```

The `android/`, `ios/` and `web/` platform folders are already in the repo. To regenerate missing platform files, run:

```powershell
flutter create . --platforms=android,ios,web --org net.talaei --project-name medical_appointment_app
```

Finalize the `org` before the first release. The app ID cannot be changed on Cafe Bazaar / Myket afterwards.

## Android setup

`android/app/src/main/AndroidManifest.xml` must contain:

```xml
<uses-permission android:name="android.permission.INTERNET"/>
<application android:allowBackup="false" ...>
```

- Without the `INTERNET` permission, release builds cannot reach the network.
- `allowBackup="false"` prevents `flutter_secure_storage` key errors after a backup restore.
- `minSdk` must be at least 24.
- Using `http://10.0.2.2` during development requires `android:usesCleartextTraffic="true"` in the `debug` manifest.

## Project structure

```
lib/core        config, network (dio, interceptor, ApiFailure), storage, utils
lib/features    auth / profile / home / doctors / booking / appointments
                (data -> application -> presentation)
lib/router      go_router and redirect logic
test            unit and widget tests using a fake dio adapter
```

## Key concepts

- **Riverpod**: `Provider` is used for dependencies, like a DI container that can be overridden in tests. A `Notifier` holds state. Use `ref.watch` inside `build` to rebuild and `ref.read` inside event handlers. `autoDispose` clears state when the screen closes, so check `ref.mounted` after every `await`.
- **go_router**: screens never call `Navigator.push`. Only `SessionState` changes, and `sessionRedirect` decides the destination (similar to middleware).
- **freezed**: generates concise classes with `==`, `copyWith` and `fromJson`. A `sealed` type means a `switch` must cover every case. After changing models, run `dart run build_runner build` (or `watch`).

## Web (PWA)

- The API must allow CORS. `flutter_secure_storage` only works over HTTPS or on localhost, and on the web it does not have Keystore-level security.
- To read the `Retry-After` header in the browser, `exposed_headers` must be set in Laravel's CORS config. For now the app falls back to the `retry_after` field in the response body, or 60 seconds.

## Font

Vazirmatn 33.0.3, licensed under the SIL Open Font License (`assets/fonts/OFL.txt`).