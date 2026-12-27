# Test Inventory — Smriti

## Existing test files

1. test/core/services/embedding_service_test.dart
2. test/core/services/error_handler_test.dart
3. test/data/models/objectbox_chat_message_test.dart
4. test/data/models/objectbox_chunk_test.dart
5. test/data/models/objectbox_document_test.dart
6. test/data/models/objectbox_note_test.dart
7. test/data/models/objectbox_notebook_test.dart
8. test/presentation/bloc/chat/chat_bloc_test.dart
9. test/widget_test.dart

Static review found approximately 22 declared test cases. The file named widget_test.dart checks AppConstants and does not build a widget. Embedding test only validates vocabulary JSON if the asset exists; it does not initialize TFLite. ChatBloc tests check constructors/initial state, not event handling.

## Missing major suites

No end-to-end import, RAG, real inference, citation grounding, OCR corpus, audio transcription, network privacy, deletion, backup/restore, app lock, release signing or accessibility test suite was found.

## Status

Test files exist, but coverage of the core product thesis is low. Test execution was not performed.