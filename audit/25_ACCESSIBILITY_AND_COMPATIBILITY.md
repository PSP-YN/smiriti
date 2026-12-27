# Accessibility and Compatibility Audit — Smriti

**Status:** UNVERIFIED / NOT TESTED.

## Platforms and compatibility evidence

- Flutter app with Android native Kotlin/C++ scaffolding and an iOS Runner project.
- Android manifest minimum SDK is max(Flutter minSdk, 23).
- README and deployment guide list Android and iOS targets, but no build or device matrix was executed.
- Android native speech/TTS channels are implemented in MainActivity; equivalent iOS custom channel behavior was not identified in the inspected AppDelegate.
- Model runtime availability and memory requirements are not established on any target device.

## Accessibility evidence

The application uses standard Flutter Material widgets in the inspected pages. This is not evidence of WCAG or platform accessibility conformance. No semantic-tree, screen-reader, keyboard, switch-access, contrast, text-scaling, motion-reduction or touch-target test was run.

## Required checks

1. TalkBack on Android and VoiceOver on iOS for onboarding, import, chat, settings, dialogs and model download.
2. Large text/display scaling without clipped content or inaccessible actions.
3. Contrast and non-color-only state communication.
4. Logical focus order, keyboard navigation and visible focus.
5. Accessible labels/hints for icon-only controls and progress indicators.
6. Touch targets and error messages for PIN, API-key and import forms.
7. Portrait/landscape and small/large screen layouts.
8. Android API levels, OEM-specific speech services, ABI/model memory requirements and supported iOS versions.
9. Reduced-motion behavior for animations.

## Acceptance criteria

Publish a supported device/OS matrix. No critical user journey may require sight, touch precision or color perception alone. All interactive controls must expose meaningful semantics and focus order. Accessibility and compatibility status remains UNVERIFIED until tests are recorded.