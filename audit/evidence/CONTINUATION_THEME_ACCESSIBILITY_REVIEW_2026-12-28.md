# Theme Contrast and UI Component Review — Smriti

**Review date:** 2026-12-28 (Asia/Kolkata)  
**Method:** Static inspection of Flutter theme and shared widgets; contrast ratios computed from source-defined sRGB colors. No rendered screenshot, accessibility scanner, TalkBack or VoiceOver test was performed.

## Findings

### SM-UX-01 — Multiple theme text combinations fall below WCAG AA normal-text contrast
**Severity:** Medium | **Status:** STATIC COLOR CALCULATION

The following source-defined foreground/background combinations were calculated using the WCAG relative-luminance contrast formula:

| Foreground | Background | Ratio | Assessment |
|---|---|---:|---|
| Light theme primary gold #C9A84C | Light surface #FCF9F0 | 2.17:1 | Fails 4.5:1 for normal text |
| Light theme secondary #8B7355 | Light surface #FCF9F0 | 4.26:1 | Below 4.5:1 |
| Light theme bodySmall #78746E | Light surface #FCF9F0 | 4.41:1 | Below 4.5:1 |
| Dark theme bodySmall #78746E | Dark surface #1A1814 | 3.82:1 | Fails 4.5:1 |
| Dark theme input hint #78746E | Dark input fill #252220 | 3.40:1 | Fails 4.5:1 |

The light-theme outlined-button style sets its foreground to primary gold; this is a direct source-defined text/background combination. Other theme roles may be used in different widget contexts, so the table should be treated as a token-level warning rather than a complete rendered-screen conformance result. WCAG 2.2 SC 1.4.3 requires at least 4.5:1 for normal text and 3:1 for qualifying large text.

**Required:** select accessible foreground tokens for text and controls, preserve gold as a decorative/accent or use a darker accessible gold for text, then recheck actual screens including disabled/hover/focus/error states.

## Shared widget observations

- AnimatedButton is implemented with a GestureDetector; it does not expose a disabled state or an explicit button semantic contract. Verify screen-reader role, label, focusability and activation behavior in the semantic tree.
- FadeAnimation and SlideAnimation construct Future.delayed inside build; rebuilds can recreate the delay future and restart/delay the transition. Move delay lifecycle outside build or use a controller/stateful timer with cancellation and reduced-motion handling.
- AnimatedLogo starts/stops its controller only in initState; changing its animate property after creation is not handled in didUpdateWidget.
- SuccessAnimation and repeating shimmer/logo effects have no observed reduced-motion preference handling in this widget file. Confirm the app-level motion policy before release.

These are static behavior observations; no frame timing or accessibility defect was reproduced.

## Evidence reviewed

- lib/core/theme/app_theme.dart
- lib/core/animations/app_animations.dart
- lib/presentation/widgets/chat_bubble.dart
- lib/presentation/widgets/document_card.dart
- lib/presentation/widgets/empty_state.dart
- lib/presentation/widgets/loading_indicator.dart

## External reference

W3C, [Understanding WCAG 2.2 Success Criterion 1.4.3 — Contrast (Minimum)](https://www.w3.org/WAI/WCAG22/Understanding/contrast-minimum): 4.5:1 for normal text; 3:1 for qualifying large text.

## Limitations

No screen capture, rendered-state audit, semantic-tree inspection, screen-reader testing, device-size/text-scaling test or automated accessibility scanner was used. Do not claim WCAG AA conformance or a complete accessibility failure from token-level calculations alone. Audit remains **PARTIAL / NOT COMPLETE**.
