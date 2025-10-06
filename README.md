# clean_architecture_boilerplate

A new Flutter project.

## Clean Architecture + MVVM (BLoC) Boilerplate

This template provides a baseline structure featuring:

- Core layers: DI (`get_it`), networking (`dio`), local storage (`shared_preferences`)
- Feature modules (example: `auth`) with Domain/Data/Presentation separation
- MVVM with BLoC (`flutter_bloc`) for state management
- Firebase (`firebase_core`, `firebase_auth`, optional `cloud_firestore`)

### Structure

```
lib/
  core/
    di/injector.dart
    network/api_client.dart
    storage/local_storage.dart
  features/
    auth/
      domain/
        entities/user_entity.dart
        repositories/auth_repository.dart
      data/
        datasources/firebase_auth_datasource.dart
        repositories/auth_repository_impl.dart
      presentation/
        bloc/
          auth_bloc.dart
          auth_event.dart
          auth_state.dart
        pages/login_page.dart
    home/
      presentation/pages/home_page.dart
  main.dart
```

### Getting Started

1) Install dependencies

```bash
flutter pub get
```

2) Configure Firebase

- Add Firebase to your Flutter app using the official CLI:

```bash
dart pub global activate flutterfire_cli
flutterfire configure --project=<your-project-id>
```

- Ensure `google-services.json` (Android) and `GoogleService-Info.plist` (iOS) are placed correctly and Gradle/Xcode settings are updated (CLI handles this).

3) Run

```bash
flutter run
```

### Notes

- Replace the `Auth` feature with your own features following the same layering.
- `ApiClient` (`dio`) is ready; register your repositories to use it for REST.


## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Lab: Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Cookbook: Useful Flutter samples](https://docs.flutter.dev/cookbook)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.
