# Frontend Architecture — Smriti

## Current

Flutter MaterialApp, onboarding/splash/home navigation, pages for chat/import/audio/notes/notebooks/settings/models/summarization, BLoC state for chat/documents, GetIt registration, and direct ObjectBoxStore calls from several pages.

## Target

- Presentation pages depend on feature-specific BLoCs/ViewModels.
- BLoCs depend on domain use-case interfaces, not ObjectBox.
- One ownership scope per BLoC; no duplicate ChatBloc.
- Shared components for loading, empty, error, offline and partial-success states.
- Capability state for OCR, embedding, LLM, speech and cloud provider.
- Accessible Material 3 design tokens and semantics.

## Main risks

Import page bypasses repository; ChatPage creates a separate ChatBloc; notebook/note operations directly access the store; unsupported formats can be presented as importable.

## Status

Current design PARTIALLY IMPLEMENTED; target architecture NOT IMPLEMENTED.