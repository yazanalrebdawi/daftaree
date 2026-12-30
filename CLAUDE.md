# Daftare (دفتري): project brain

## What the product is

Daftare is a mobile bookkeeping and invoicing app for small shops and independent workers in Syria, such as clothing, fabric, grocery, and repair shops, and home service providers. The owner records sales, expenses, and customer debts in plain language, for example "بعت قماش لأحمد بـ 25 دولار كاش". A rule-based parser extracts the amount, currency, movement type (income or expense), payment method, and customer. The owner reviews and corrects the result before it is saved. Simple reports show net profit and amounts owed, with no accounting knowledge needed.

This is a graduation project (BPR602) at the Syrian Virtual University, Software Development track, Fall 2025 term. The deliverable is due in the second week of April 2027. Work runs from mid-November 2026 with eight phases; phase 1 covers requirements, the use case diagram, and the initial ERD and interfaces.

## Scope

In scope:
- Android only in this phase. The app needs internet access to reach the server.
- One shop, one user per account. Login with an encrypted password.
- Two currencies, Syrian pound (SYP) and US dollar (USD). Each movement is stored in its original currency with its USD equivalent at the exchange rate in effect when it was recorded. The rate is entered manually, never fetched automatically, and changing it must not alter past records.
- Amounts use fixed-decimal precision. The original text of each movement is kept.
- Customers and receivables: record credit sales, link them to customers, record payments, and show what each customer owes.
- Simple PDF invoices that can be shared.
- Daily, weekly, and monthly reports of income, expenses, and net profit, with a simple chart.
- Arabic right-to-left UI, with amounts shown in Latin digits.

Out of scope: double-entry bookkeeping, taxes, official electronic invoicing, multiple branches, and multiple users per shop.

## Architecture

- Backend: PHP with Laravel, Laravel Sanctum for token auth, a PDF library for invoices, and MySQL. A REST API exchanges JSON. The backend is not in this folder yet.
- Frontend: Flutter (Dart) in this folder. Package name `daftare`, SDK `^3.6.0`. The current `pubspec.yaml` has only the Flutter SDK and `cupertino_icons`. Bloc, networking, charts, Arabic localization, and `json_serializable` are added when the first feature needs them.
- Natural language: a rule-based engine written in PHP, with dictionaries for verbs and currencies and regular expressions for numbers. For sentences it cannot parse, it falls back to an LLM API (Gemini or Claude). The user always reviews extracted data before saving, because no parser understands every phrasing.
- Tooling: Figma for design, Android Studio and VS Code, Git and GitHub, Postman for API testing, UML diagrams (use case, class, sequence) and an ERD for modeling.

## Current state of this folder

`lib/` contains only the default Flutter scaffold. No feature code exists yet. The rules in `.claude/rules/` describe how new feature code should be written. Create `lib/core/` and `lib/features/` as the first features arrive.

## Working agreement

- Read the rules in `.claude/rules/` before writing code. Each file covers one topic.
- Do not use the `searcher` or `qa-reviewer` subagents unless the user asks for them, or you ask the user first and they agree. Search the code yourself.
- Run `flutter analyze` before reporting a change as done.
- Do not run tests, including `flutter test`, unless the user asks for them, or you ask the user first and they agree. Do not write or edit tests until the user asks you to.
- Do not run the app, including `flutter run`, unless the user asks for it, or you ask the user first and they agree.
- Do not commit or push unless asked.

## Rules

@.claude/rules/00-agent-behavior.md
@.claude/rules/01-communication.md
@.claude/rules/02-flutter-dart.md
@.claude/rules/03-architecture-layers.md
@.claude/rules/04-bloc-state.md
@.claude/rules/05-ui-widgets.md
@.claude/rules/06-bloc-widget-naming.md
@.claude/rules/07-side-effects-navigation-logging.md
@.claude/rules/08-data-stack-and-models.md
@.claude/rules/09-spacing-and-localization.md
@.claude/rules/10-color-system.md
@.claude/rules/11-testability-maintainability.md
@.claude/rules/12-senior-principles.md
@.claude/rules/13-assets.md
@.claude/rules/14-startup-bootstrap.md
@.claude/rules/15-ui-verification.md
