# UI verification

- Do not write widget tests, golden tests, or screenshot tests that check UI (for example `find.text`, `pumpWidget` on a page, or `matchesGoldenFile`) unless the user asks for them.
- Do not turn on Device Preview unless the user asks for it by name or asks to see the app in a device frame. When you run the app for your own checks, pass `--dart-define=DEVICE_PREVIEW=false`, for example `flutter run --dart-define=DEVICE_PREVIEW=false`. See [app-init](../skills/app-init/SKILL.md) for how the flag works.
- When the user asks for Device Preview, run plain `flutter run` so `DevicePreview` in [main.dart](../../lib/main.dart) is on.
- Verify UI by running the app and checking the screen. Logic tests for use cases, repositories, and Blocs are still fine. They must not render widgets.
- If the app cannot be run here, say so and name the reason. Do not replace it with UI test code.
