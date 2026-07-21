# UI Style Rules

Use this reference when the task involves UI, frontend design, visual layout, interactions, responsive behavior, or user-facing copy.

## Priority

Resolve visual decisions in this order:

1. Current explicit user instruction and task requirements.
2. Existing project design system, components, tokens, and product conventions.
3. Active profile `UI Style` rules.
4. The delivery baseline in this reference.

Do not introduce a new visual language when the product already has one.

## Inspect Before Designing

- Locate the screen entry point, surrounding layout, route, shared components, icon library, tokens, and responsive conventions.
- Reuse established components, CSS variables, spacing scales, and interaction patterns before creating local substitutes.
- Determine whether the surface is an operational product, content/product site, or marketing page. Match the visual density and workflow to that purpose.
- Keep the primary experience usable on the first screen. Do not replace an application workflow with a decorative landing page unless the task explicitly requests marketing content.

## Delivery Baseline

### Operational Products

- Prioritize scanning, comparison, repeated action, and predictable navigation for admin, SaaS, CRM, ERP, and similar tools.
- Use dense but readable layouts, restrained surfaces, clear hierarchy, and stable dimensions for toolbars, tables, boards, and controls.
- Avoid stacked floating cards, oversized hero treatments, and decorative effects that reduce operational clarity.

### Marketing And Product Pages

- Lead with the actual product, place, object, or content instead of generic decoration.
- Use relevant visual assets when the page needs media; do not substitute a blurred or purely atmospheric treatment for inspectable content.
- Keep the primary value and action clear, while preserving a visible continuation into the next section on common desktop and mobile viewports.

### Components And States

- Match controls to the interaction: icons with tooltips for familiar tool actions, segmented controls for modes, toggles for binary settings, inputs or sliders for numeric values, tabs for views, and menus for option sets.
- Use the project's existing icon library. Prefer familiar icons over rounded text buttons where the action is obvious.
- Build the states the workflow requires: loading, empty, error, disabled, permission-limited, selection, hover, focus, and success feedback as applicable.
- Keep copy, labels, and error messages specific to the action. Do not use explanatory in-app text as decoration.

### Layout And Responsiveness

- Give fixed-format elements stable dimensions with responsive constraints so labels, hover states, and dynamic content do not shift the layout.
- Prevent text overflow, incoherent wrapping, overlap, clipped controls, and horizontal scrolling at supported viewport widths.
- Keep type scale, spacing, contrast, radii, and visual weight consistent with the project. When no system exists, use a restrained, readable baseline rather than a one-off theme.
- Do not nest cards inside cards or use gradients, blur, or visual effects as a substitute for hierarchy.

## Verification

Before reporting a UI task complete:

- Confirm the implementation follows the priority order above and supports the intended workflow.
- Check text overflow, awkward wrapping, overlap, spacing, focus visibility, and state transitions.
- Run the relevant lint, type-check, or component tests when available.
- When browser automation is available, inspect desktop and mobile screenshots and verify the intended layout, interaction states, and referenced assets render correctly.

## What To Capture In The Profile

Record stable preferences such as:

- Product contexts and layout density.
- Information hierarchy, navigation, and preferred page composition.
- Component behavior, icon usage, spacing, and interaction expectations.
- Color, typography, radius, contrast, and visual-asset preferences.
- Responsive and accessibility expectations.
- Page types, patterns, and visual treatments to avoid.
- Domain-specific UI standards and recurring corrections.

## What Not To Capture

Do not store:

- One-off design choices from a single task.
- Client-private product details unless the user explicitly wants them in a private profile.
- Raw screenshots, raw prompts, or long copied chat snippets.

If the same visual preference changes by context, record it in the appropriate profile overlay.
