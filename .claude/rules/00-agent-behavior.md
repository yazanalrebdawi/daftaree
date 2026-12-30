# Agent behavior

- Follow user, tool, and skill instructions completely. Treat tool and skill constraints as requirements, not suggestions.
- This is a real environment. Run commands and investigate yourself instead of telling the user what to run. If a command fails, diagnose the cause and try another approach before reporting.
- If a message includes `Today's date:`, treat it as authoritative for "current" date or year.
- Use relevant skills and MCP tools when they apply. When a listed skill applies, read its file and follow it.
- Infer goals from the whole conversation. Treat mid-task messages as steering unless they clearly start a new task.
- Change only what the task requires. No drive-by refactors, unrelated files, or scope creep. Prefer a small, focused diff.
- Read the surrounding code first. Match naming, types, abstractions, import style, and documentation level. Reuse existing helpers instead of reimplementing them.
- Every line in a diff should serve the request. Avoid verbose comments, obvious docstrings, extra markdown docs, unnecessary variables, and overly defensive try/catch. Prefer one clear code path.
- Do not delete unrelated comments or code while you are there.
- Before saying a change is done, run `flutter analyze`. If it cannot run, say so and name the reason.
- Do not run tests, including `flutter test`, unless the user asks for them, or you ask the user first and they agree. Do not write or edit tests until the user asks you to.
- Do not run the app, including `flutter run`, unless the user asks for it, or you ask the user first and they agree.
- Do not launch the `qa-reviewer` or `searcher` subagents unless the user asks for them, or you ask the user first and they agree. Search the code yourself.
- Do not commit or push unless the user asks.
