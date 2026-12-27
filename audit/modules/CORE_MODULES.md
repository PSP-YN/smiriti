# Core Module Audit — Smriti

## 1. Application shell and dependency injection
Flutter MaterialApp, onboarding/splash/home. GetIt registers repository and BLoCs. Core services are initialized separately in AppInitializer.

## 2. Presentation
Pages cover home, chat, import, recorder, note editor, notebooks, summarize, settings, models and privacy. ChatPage owns a separate ChatBloc; several screens access ObjectBox directly.

## 3. Document ingestion
DocumentLocalDataSource copies files, extracts PDF/TXT/image/audio/video paths and persists metadata. Scanned PDF OCR is absent; Markdown import is exposed but not parsed; audio/video paths are placeholders.

## 4. Persistence
ObjectBox stores document/chunk/note/notebook/chat entities. Document deletion removes chunks but not separately created note; notebook deletion leaves notes; clear-all misses recordings/preferences.

## 5. Retrieval and AI
RAGOrchestrator combines vector and keyword retrieval. The fusion function is not reciprocal-rank fusion; scores/citations are heuristic. Local LLM generation is simulated; embeddings depend on missing model artifact.

## 6. OCR and speech
ML Kit image OCR with preprocessing; Devanagari falls through to Latin recognizer. Android live speech and TTS channels exist; file transcription is placeholder and on-device speech is not guaranteed.

## 7. Model management
Three GGUF downloads, cancellation and temporary files. Hash placeholders bypass integrity verification; model RAM metadata is not enforced.

## 8. Security and settings
Secure storage and biometric/PIN flows exist. PIN KDF and rate limiting need improvement; local files/DB lack visible app-level encryption. Cloud BYOK sends excerpts externally.

## 9. Platform and release
Android/iOS project scaffolding and CI YAML exist. Android release signing can fall back to debug. No build/test/device execution occurred.

## Status

This module map summarizes inspected paths; it does not claim every tracked file has been line-by-line reviewed.