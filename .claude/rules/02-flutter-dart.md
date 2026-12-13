# Flutter and Dart conventions

- Respect `analysis_options.yaml`, which includes `package:flutter_lints/flutter.yaml`.
- Import with `package:daftare/...` and follow the existing `lib/` layout: `core/` for shared code and `features/` for feature slices.
- Follow the project's logging and service patterns wherever they already exist.
- Null safety: avoid `!` unless the value is logically guaranteed. Prefer early returns, `required` parameters, guards, and sensible defaults.
- Helpers: a small utility that supports existing code but is not a widget, repository, or use case goes in a `helpers/` folder. Use `lib/core/helpers/` for app-wide reuse and a `helpers/` folder inside the feature when the logic is feature-specific only.
- Dependency injection: resolve dependencies only through constructor parameters or explicit factory parameters. Never call a service locator such as `getIt<T>()` inside a Bloc, use case, or widget body.
- A Dart file that grows well past about 300 lines or mixes unrelated concerns should be split into widgets, bloc, and mappers.
- When several fields in one class share a type, combine them in one declaration if that reads better:

```dart
final VoidCallback? onProfileTap, onNotificationsTap, onPerformanceTap;
```

  Do not combine fields whose types or modifiers differ, or when combining hurts readability.

- Naming:
  - Bloc files and classes: `FeatureBloc`, `FeatureEvent`, `FeatureState`.
  - Use cases: `DoSomethingUseCase` (verb plus entity).
  - Repository methods use concrete names such as `getProducts` or `addProduct`, never `fetchData`.
- No magic values. Use an `enum`, a typed status object, or a named constant instead of `if (status == 1)`.
- In a page's `State` class, put `dispose` at the bottom, after `build`. Keep fields and `initState` above `build`. Call `super.dispose()` last.

```dart
class _LoginPageState extends State<LoginPage> {
  final _phoneController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return const SizedBox.shrink();
  }

  @override
  void dispose() {
    _phoneController.dispose();
    super.dispose();
  }
}
```
