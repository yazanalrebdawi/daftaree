# Architecture and layers

## Feature folders

Each feature lives in `lib/features/{feature}/` with these folders kept distinct: `data/`, `domain/`, `presentation/`, `widgets/`, and `helpers/`. Do not mix layers. No DTOs or API clients under `presentation/`.

## Layer responsibilities

- Domain repository (abstract): the contract the feature depends on. It hides where the data comes from and keeps callers testable.
- Repository implementation (`data/repositories/`): wires remote and local data sources, decides the source and any fallback, and maps DTOs to domain models. Keep "which source" logic here, not heavy business rules.
- Data sources (`data/datasources/`): remote and local I/O and serialization. They talk only to the API client.
- Bloc: talks only to use cases or the abstract domain repository, never to data sources or API clients.
- Use cases: hold non-trivial logic such as validation, rules, composing repository calls, and permissions. This keeps Bloc thin. Use cases never trigger UI side effects.

## Mapping

Every DTO-to-domain and domain-to-view-model step is explicit and isolated, using `toDomain()`, `toViewModel()`, or a mapper class or extension. Do not paste large `.map((e) => ...)` chains inside `emit()`.

## DTO, domain, and UI models

- DTOs exist only in the data layer.
- Domain models cross the repository and use case boundary.
- View models and UI-only fields exist only in presentation state.
- Never pass DTOs into widgets.
- Do not store full API models in Bloc state when the screen needs a subset. Derive the UI fields explicitly, for example `isLoadingItemIds` or `errorMessage`.

## No hidden work

Functions and repository methods must not silently mutate external state or trigger surprise side effects. If a call updates a cache or runs extra I/O, make that obvious from its name or its repository contract.

## Avoid speculative structure

- Add only what the feature needs. Do not add abstractions "just in case."
- Do not introduce generic base Blocs, god Blocs that own unrelated features, or vague core managers that hide control flow.

## Rule freeze

Do not invent new layering, folder, or naming rules unless a concrete gap appears. These rules are already at the useful complexity limit.
