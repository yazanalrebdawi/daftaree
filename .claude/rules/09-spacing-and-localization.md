# Spacing and localization

## SizedBox spacing

For a `SizedBox` used only for spacing, always use a fixed number directly. Do not use spacing tokens, theme spacing, or any spacing abstraction. This applies to both `height` and `width`.

Do not write:

```dart
SizedBox(height: UI.spacing.xxl)
SizedBox(height: context.spacing.xxl)
```

Write:

```dart
SizedBox(height: 24)
SizedBox(width: 8)
```

Leave a `SizedBox` alone when it wraps a dynamic child or uses calculated dimensions.

## Localization keys

- Never put a localization key directly inside `.tr()`.
- Define every user-facing key once in `AppStrings`, as a camelCase constant that matches its meaning, and reference it through `AppStrings`.

Do not write:

```dart
Text('driver.current_amount'.tr())
```

Write:

```dart
// AppStrings
static const driverCurrentAmount = 'driver.current_amount';

// In the widget
Text(AppStrings.driverCurrentAmount.tr())
```

Note: the app needs Arabic (RTL) support, so the localization package and the `AppStrings` file are set up in the first feature that needs them.
