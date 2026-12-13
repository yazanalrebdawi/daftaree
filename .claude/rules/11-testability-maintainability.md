<!-- # Testability and maintainability

## Testability

- Use cases must be testable without Flutter. No `Widget`, `BuildContext`, or bindings inside them.
- Blocs must be testable with mocked use cases or repositories. Rely on explicit state and error types, not framework types from the data layer.

## Maintainability

- Code must be easy to delete. A feature removed in six months should touch as few files as possible.
- Prefer local, obvious logic over shared helpers that couple unrelated features. A duplicated line in two features is often safer than a shared utility that five features depend on.
- Keep Dart files focused. Split a file that grows past about 300 lines or mixes concerns. -->
