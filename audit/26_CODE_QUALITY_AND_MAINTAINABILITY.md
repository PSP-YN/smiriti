# Code Quality and Maintainability Review — Smriti

## Positive structure

- Flutter/Dart application is separated into core, data, domain and presentation directories.
- Document repository interface and implementation exist.
- GetIt and BLoC provide dependency/state management foundations.
- ObjectBox generated model code is committed.
- Analysis options and Flutter lint dependencies are present.

## Maintainability findings

| ID | Priority | Finding |
|---|---|---|
| SM-CQ-01 | P1 | Import page bypasses repository abstraction and directly creates datasource/ObjectBox/RAG records. |
| SM-CQ-02 | P1 | ChatPage creates its own ChatBloc while root DI also registers/provides one. |
| SM-CQ-03 | P1 | AppInitializer suppresses failures inside optional service steps, obscuring readiness. |
| SM-CQ-04 | P1 | LLM FFI contains TODO/commented bindings and simulation code on the primary local path. |
| SM-CQ-05 | P1 | Multiple direct ObjectBoxStore accesses from UI pages make persistence policy and cascade behavior difficult to centralize. |
| SM-CQ-06 | P2 | Synchronous image file read/decode occurs in OCR result conversion and may block UI on large images. |
| SM-CQ-07 | P2 | Error handling frequently converts failures to generic strings; typed error boundaries and recovery actions are limited. |
| SM-CQ-08 | P2 | AppConstants and file-picker allowed extensions are inconsistent (Markdown selectable but not parsed). |

## Code hygiene and quality gates

- analysis_options.yaml and flutter_lints are configured, but flutter analyze was not run.
- Formatting is not verified.
- Dependency analysis and static security scans were not run.
- No runtime test or coverage report is available.
- Generated ObjectBox code should not be hand-edited; regenerate with pinned tooling and review generated diffs.

## Recommended refactor order

1. Stabilize domain contracts and one import/deletion use-case pipeline.
2. Establish one owner for each BLoC.
3. Replace simulation/TODO code with real implementations or remove claims.
4. Centralize storage operations and transactional deletion.
5. Replace broad catches with typed errors and capability states.
6. Move CPU/file-heavy work off the UI isolate and bound memory.
7. Add deterministic unit/integration/widget tests and enforce formatter/analyzer locally.

## Status

Static source review only. No analyzer, formatter, linter, coverage, benchmark or automated refactoring was run.