# Bloc: state shape, flow, and async

## Ownership

- Each piece of data has one owner, usually the Bloc state for that screen or feature.
- Do not mirror the same list or object in widget state and Bloc, or across two Blocs, without a documented boundary. Duplication causes "UI does not update" bugs.

## State shape

- Do not store fields that can be computed from existing state. Use `state.products.isNotEmpty` instead of a `hasProducts` flag.
- Prefer explicit state variants (`ProductLoading`, `ProductLoaded`, `ProductFailure`) over one flat class with `isLoading`, a nullable list, and a nullable error. Use `copyWith` or sub-states where sealed unions are not the project norm.
- State is immutable, minimal, and UI-focused. Success states carry what the UI needs, for example `List<ProductViewModel>` plus `Set<String> updatingIds`, not oversized server objects.
- Never mutate lists or maps on the current state. Emit new state with new collections, using `copyWith`, spreads, or `List.of`.
- Prefer scoped loading, such as `Set<String> loadingIds` or section flags, over one global `isLoading` that freezes the whole screen for a local operation.

## Equality

States implement value equality with `Equatable` or an equivalent. Compared fields must be deterministic. Do not include `DateTime.now`, random IDs, or other values that change on every build, because `buildWhen` and `BlocSelector` depend on that equality.

## Flow

`Event` leads to one coherent use case or repository call, which returns a result, which is emitted as state. Do not orchestrate several unrelated repository calls ad hoc in one handler. Keep heavy transformation in a use case and keep navigation or snackbars in listeners.

## Async and errors

- Use one consistent pattern per handler: emit loading, await, then emit success or a mapped failure.
- In `catch (e, s)`, log through the project logger and emit an error state. No empty catches and no silent failures.
- Map exceptions to one app-wide error shape the UI understands, such as a message plus an optional code. Bloc must not emit raw `Exception` or `DioException` as the UI contract.
- For recoverable failures, expose an explicit intent event such as `RetryLoadProducts`, so the UI can retry without reloading the whole route.

## Fetching and input

- Do not fire a load event when fresh data is already in state, unless the user or an explicit `Refresh*` event asks for it.
- For search, typing, double taps, and submit, debounce or dedupe. Use guards such as `if (state.isSubmitting) return;`, or `restartable` and `droppable` transformers where they fit.
- After create, update, or delete, change the list in state (append, replace one item, or remove). Do not refetch the whole list unless freshness rules require it.

## Events and context

- Name events after user or system intent, such as `AddProductRequested` or `ProductsRefreshed`, never after widget trivia such as `ButtonClicked` or `OnTapAdd`.
- No `BuildContext` inside Bloc or Cubit. They must stay testable and UI-agnostic.
