# Color system

The project's existing colors are the source of truth. Reuse them before adding anything new, and never introduce random colors.

## Priority

When you choose a color, work down this list and stop at the first option that fits:

1. Existing `AppColors` values.
2. Existing theme colors.
3. Existing semantic variants.
4. A new color derived from or harmonized with the existing palette.
5. A completely new hue, only when it is absolutely necessary.

## Rules

- Check `AppColors`, the theme, and the semantic colors (primary, secondary, background, surface, text, border, divider, success, warning, error, disabled, info) before adding a color.
- Never hardcode a color in a widget when an `AppColors` equivalent exists. Prefer `color: AppColors.primary` over `color: Color(0xFF123456)`.
- Do not create slightly different shades of an existing color without a real design reason.
- Do not copy colors from external UI examples that conflict with the app's identity.
- A new reusable color is added to the central `AppColors` class with a semantic name, such as `AppColors.success`, `AppColors.cardBackground`, or `AppColors.disabledText`. Never define it locally inside a widget. Names based on appearance, such as `lightBlue2`, are not allowed.
- A new color must belong to the existing palette. Prefer controlled variations of the primary over unrelated hues.
- Do not change existing colors just to make a new feature work.
- Keep semantic meaning consistent across light and dark themes. The same token must mean the same thing in both, with sufficient contrast.

## Brand color

The primary color in the shared style guide is `Color(0xFF0F74F7)`. Define it once in `AppColors` and use the token everywhere. Confirm this value for Daftare before the first screen is built.
