# Startup and bootstrap

## Shape of `main()`

`main()` in [main.dart](lib/main.dart) does two things only: await `AppBootstrap.init()`, then `runApp()`. Preparation lives in `lib/core/bootstrap/app_bootstrap.dart`, so `main.dart` stays short.

```dart
Future<void> main() async {
  await AppBootstrap.init();   // 1. preparation, no widgets yet
  final router = AppRouter.create();
  runApp(...);                 // 2. mount the widget tree
}
```

Anything the widget tree reads (storage, services, locale, Firebase) must be ready before `runApp()`. If `runApp()` runs first, those reads fail or show empty state.

## Steps

`AppBootstrap.init()` runs its steps in a fixed order, and each step depends on the ones above it.

| Step | Current | Added when |
| ---- | ------- | ---------- |
| `WidgetsFlutterBinding.ensureInitialized()` and `SystemChrome.setPreferredOrientations` | Yes | Always first. Every later plugin call needs the binding. |
| Local storage (Hive, HydratedBloc) | No | The first feature that persists data. Put it in `hive_bootstrap_step.dart`. |
| `Bloc.observer` and translation loading | No | The first Bloc or Arabic string set up in `AppStrings`. Translations must load before any `.tr()` call. |
| Dependency injection (`initDependencyInjection`) | No | The first feature that needs a service. Pass storage instances in as parameters. |
| Firebase (core, Crashlytics, FCM) | No | The first feature that needs it. Put it in `firebase_bootstrap_step.dart`, last in the order. |

When a step is added, insert it after everything it reads and before everything that reads it.

## Rules

1. Add new async setup to `AppBootstrap.init()`, not `main()`. Keep `main()` as "await init, then runApp".
2. Order matters. Put a new step after its dependencies and before its dependents.
3. Put storage or SDK setup in its own `*_bootstrap_step.dart` file under `lib/core/bootstrap/`.
4. Create services once, in bootstrap or in `main()`, and pass them into the widget tree through constructors. Do not create services inside `build()` or to fix ordering.
5. Do not call `.tr()` before translations load.
6. Wrap optional setup in try/catch with a logged error when a failure should not block launch. Let the error propagate when the app cannot work without it.
7. Add a package to `pubspec.yaml` in the same change as the bootstrap step that uses it. See [08-data-stack-and-models.md](08-data-stack-and-models.md).
