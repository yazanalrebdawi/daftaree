---
name: app-init
description: Use when initializing, changing, or debugging the app's startup sequence (main(), AppBootstrap, DevicePreview, DatafeeApp, router setup), or before adding any startup step.
---

# App init

This skill describes everything the app does at startup, in order. Follow it when you touch startup code, and follow [14-startup-bootstrap.md](../../rules/14-startup-bootstrap.md) for the rules behind it.

## Startup sequence

1. `main()` in [lib/main.dart](../../../lib/main.dart) awaits `AppBootstrap.init()`. Nothing else runs before it.
2. `AppBootstrap.init()` in [lib/core/bootstrap/app_bootstrap.dart](../../../lib/core/bootstrap/app_bootstrap.dart):
   - `WidgetsFlutterBinding.ensureInitialized()`. This must come first, because every later plugin call needs the binding.
   - `SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp])`. The app is portrait only.
3. `runApp(DevicePreview(...))` wraps the app. The wrapper is in `main.dart` and is governed by the rule below.
4. `DatafeeApp.instance` in [lib/core/common/datafee_app.dart](../../../lib/core/common/datafee_app.dart) is the root widget. It is a singleton. Its `GoRouter` is created once, in the instance, by `AppRouter.create()`.
5. `MaterialApp.router` gets the title from `AppStrings.appName`, the light and dark themes from `AppTheme`, the router, the locale from `DevicePreview.locale(context)`, and a builder that forces `TextDirection.rtl` and passes the child through `DevicePreview.appBuilder`.

Not yet in the app: Hive, HydratedBloc, GetIt, EasyLocalization, Firebase, Bloc observer. Add each one as a bootstrap step when the first feature needs it, in the order the rules describe.

## Device Preview is off unless the user asks

`DevicePreview` simulates device sizes and changes the screen the user sees. Do not turn it on for your own checks.

- Run the app without it with: `flutter run --dart-define=DEVICE_PREVIEW=false`
- Turn it on only when the user asks for Device Preview by name, or asks to see the app in a device frame. Then run plain `flutter run`.
- The default in `main.dart` is `true`, so a run without the flag shows Device Preview in debug builds. Always pass the flag when the user did not ask for it.

## Adding a startup step

1. Put the work in `AppBootstrap.init()` or in a `*_bootstrap_step.dart` file under `lib/core/bootstrap/`.
2. Place it after everything it reads and before everything that reads it.
3. Create each service once and pass it down through constructors. Do not create services inside `build()`.
4. Add the package to `pubspec.yaml` in the same change.
5. Run `flutter analyze`, then the tests.
