# UI verification

- Do not write widget tests, golden tests, or screenshot tests that check UI (for example `find.text`, `pumpWidget` on a page, or `matchesGoldenFile`) unless the user asks for them.
- Do not run the app unless the user asks for it, or you ask the user first and they agree. This includes `flutter run` on any device or browser.
- Do not turn on Device Preview unless the user asks for it by name or asks to see the app in a device frame. When you run the app after they agree, pass `--dart-define=DEVICE_PREVIEW=false`, for example `flutter run --dart-define=DEVICE_PREVIEW=false`. See [app-init](../skills/app-init/SKILL.md) for how the flag works.
- When the user asks for Device Preview, run plain `flutter run` so `DevicePreview` in [main.dart](../../lib/main.dart) is on.
- After they agree, verify UI by running the app and checking the screen. Logic tests for use cases, repositories, and Blocs are still fine. They must not render widgets.
- If the app cannot be run here, say so and name the reason. Do not replace it with UI test code.
