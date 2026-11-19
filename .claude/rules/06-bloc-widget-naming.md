# Bloc and Cubit widget naming

Name a widget by its architectural responsibility, not because it contains a `BlocBuilder`, `BlocProvider`, or `context.read`.

## Suffixes

- `...BlocProvider`: the widget's main job is to provide a Bloc or Cubit and its dependency scope to descendants. It creates the Cubit.
- `...BlocBuilder`: the widget's main job is connecting Bloc or Cubit state to the UI. It holds the `BlocBuilder` or `BlocSelector` and passes data to a UI widget.
- Descriptive name (for example `...Content`, `...FilterChips`, `...Card`): the widget renders UI. It receives its data through parameters and does not depend on Bloc directly where that can be avoided.

## Recommended structure when all three layers help

```dart
StorehouseTransfersBlocProvider(
  child: StorehouseTransfersBlocBuilder(),
)
```

```dart
class StorehouseTransfersBlocBuilder extends StatelessWidget {
  const StorehouseTransfersBlocBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<StorehouseTransfersCubit, StorehouseTransfersState>(
      builder: (context, state) {
        return StorehouseTransfersContent(state: state);
      },
    );
  }
}
```

## Do not over-apply

- Do not rename a widget to `...BlocBuilder` just because it uses `BlocBuilder` internally. A public composition widget such as `StorehouseTransfersBody` can keep its name.
- Do not add Provider or Builder layers that give no architectural benefit.
- Avoid names such as `XBlocBuilderBlocProvider`, `XBuilder`, `XProvider`, or `XWrapper` when the responsibility can be named more clearly.

## When modifying existing code

Keep the current architecture where it is already clean. Rename or extract only when responsibilities become clearer. Do not perform project-wide renames just to enforce this rule. Do not change business logic or UI behavior, and do not create extra Cubits or Blocs.
