# Senior engineering principles

These rules are heuristics. When two rules conflict, use these principles to decide.

1. Prefer simplicity over abstraction. Add an abstraction only when it reduces complexity. One concrete class that works beats two abstract classes with one implementation. Defer an abstraction until a second real use exists. Ask: does this make the code easier to understand and change?
2. Optimize for deletion. Ask how many files must change if this feature is removed in six months, and minimize that number.
3. Make invalid states unrepresentable, but do not over-engineer. A nullable `String? errorMessage` is often better than a sealed hierarchy for a two-state screen.
4. Code is read ten times more than it is written. Prefer readability over cleverness. Names should tell the story, and comments should explain why, not what. If you cannot explain the code to a junior engineer in one sentence, it is too complex.
5. Design for the current team. Add patterns, layers, or folders when the team feels pain, not because a larger team might need them someday. YAGNI applies to architecture too.
6. Performance matters, but not alone. Prefer clear O(n) code unless the data volume justifies more. Do not optimize prematurely, and do not add N+1 queries. When performance matters, measure before and after.
7. The user decides. If a rule produces a worse user experience, the rule is wrong. Use judgment, not dogma.
8. Ship before polish, but do not call it done before polish. A feature is complete when it fails gracefully: edge cases, error states, loading states, and accessibility are handled.
9. The codebase is shared. Consistency beats personal taste. If you rename something, rename all of it.
10. When in doubt, ask the person who maintains the code. If a rule is ambiguous, update this file rather than guessing twice.

## Decision order

When making a coding decision, ask these questions in order. An earlier answer overrides a later one.

1. User impact: does this make the app work better for the user?
2. Maintainability: will the next person understand and change it easily?
3. Consistency: does it follow existing patterns unless there is a good reason not to?
4. Simplicity: is this the simplest way that works?
5. Performance: is it fast enough for the expected scale?

## When to break a rule

You may break a rule when it produces a worse user outcome, blocks a critical fix, conflicts with a product, design, or legal requirement, or the team has agreed to the deviation. Document the deviation in a comment or PR note so future readers know it was intentional.
