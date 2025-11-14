# Flutter Auth Frontend

## Prerequisites
- Install Flutter SDK and set it up in PATH.
- In the app directory, add dependencies:
  - http
  - flutter_secure_storage

## Quick start
1. Create project: `flutter create auth_app` (or reuse this `frontend` folder inside an existing Flutter app).
2. Add dependencies:
```
flutter pub add http flutter_secure_storage
```
3. Copy the `lib/` contents from this folder into your Flutter app's `lib/`.
4. Start your backend on port 5000.
5. Run app:
```
flutter run
```

## Base URL
- Android emulator: http://10.0.2.2:5000
- iOS simulator: http://127.0.0.1:5000

## Notes
- In a real app, add form validation, error handling, and token refresh.