# UI: widgets and rebuilds

## Splitting widgets

- Prefer small, named widgets, co-located or in a `widgets/` folder in the feature, over one large `build` method.
- Do not write methods that return a `Widget`, such as `Widget _buildSomething()`. Use a `StatelessWidget` or `StatefulWidget` so rebuild boundaries, keys, and ownership stay clear.
- Do not leave large inline trees inside `BlocBuilder`, `BlocConsumer`, `BlocListener`, or `Consumer` callbacks. Extract the body into widget classes that receive `state`, or the needed values, as constructor parameters.
- A widget that handles several unrelated concerns should be split.

## Rebuilds

- Use `buildWhen` when a subtree should not rebuild on every state change.
- Prefer `BlocSelector` or finer-grained child widgets so only the changed part rebuilds. This works only when state equality is correct (see [04-bloc-state.md](04-bloc-state.md)).

## Build is pure

Never run async work, `context.read<MyBloc>().add(...)`, `loadData()`, or any other dispatch or side effect inside `build()`. Use `initState` with a post-frame callback, a user action, or a declarative trigger. Dispatching inside build causes loops and timing bugs.

## Tap handling

Use `GestureDetector` for clickable interactions by default. Use `InkWell` only when both conditions hold: the widget sits inside a Material context, and you need the ripple feedback.

```dart
GestureDetector(
  onTap: () => _handleTap(),
  child: Container(
    padding: const EdgeInsets.all(12),
    child: Text('Click me'),
  ),
)
```

Note: the `12` above is an example. For spacing and sizing in real code, follow [09-spacing-and-localization.md](09-spacing-and-localization.md) and [10-color-system.md](10-color-system.md).
