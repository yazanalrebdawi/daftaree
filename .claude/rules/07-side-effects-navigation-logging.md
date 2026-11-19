# Side effects, navigation, and logging

## Side effects

Navigation, snackbars, dialogs, bottom sheets, and one-off toasts belong in a `BlocListener` or a `BlocConsumer` listener, with `listenWhen` when needed. They do not belong in `build`, repositories, or use cases.

## Navigation

- Do not navigate from repositories or from arbitrary widget `build` trees.
- React to outcome states, such as `ProductAddedSuccess`, in a listener. Then call `context.pop()`, `context.go(...)`, or the equivalent.

## Logging

Log:
- API boundary failures and important traces.
- Errors, with the stack trace when it helps.
- Meaningful state transitions at feature or debug level when diagnosing a flow.

Do not log:
- Every rebuild or routine tap.
- Hot-path spam, unless you are temporarily debugging a specific issue.
