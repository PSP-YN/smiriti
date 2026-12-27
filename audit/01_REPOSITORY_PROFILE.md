# Repository Profile — Smriti

**Snapshot:** 27 December 2026 (Asia/Kolkata)  
**Repository:** PSP-YN/smiriti · default branch: main · visibility: public  
**Assessment:** PARTIAL source review; no builds, tests, device execution, or release validation performed.  
**Revised portfolio opportunity score:** 46/100 (relative prioritisation, not revenue forecast).

## Product identity
Smriti is described as an offline-first personal document notebook for Android. Its intended workflow is import PDFs, text, images and audio; extract text; index content locally; ask natural-language questions; and return answers with document/page citations.

## Repository footprint
The current inspected default-branch tree contains 325 entries: 149 non-audit application/documentation/configuration blobs and 94 audit Markdown files (243 blobs total). The application is primarily Flutter/Dart with Android Kotlin/C++ bridge scaffolding, an iOS Flutter scaffold, ObjectBox persistence, Syncfusion PDF extraction, Google ML Kit text recognition, optional remote LLM adapters, and nine Dart test files.

## Stack observed
- Flutter / Dart; pubspec declares Dart SDK ^3.3.0 and app version 1.0.0+1.
- ObjectBox for local documents, chunks, notes, notebooks and chat messages.
- TFLite interpreter for a purported MiniLM embedding model.
- Syncfusion Flutter PDF for selectable PDF text extraction.
- ML Kit Text Recognition for images.
- Flutter Secure Storage and local_auth for keys and app authentication.
- Android native Kotlin/C++ files labelled as a llama.cpp bridge, but the inspected C++ implementation is a stub.

## Evidence boundary
This review covers remote files visible on main. It does not inspect local uncommitted files, ignored assets, unpushed branches, device state, production telemetry or customer feedback. No product-source file was changed by this audit pack.