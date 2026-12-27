# Implementation Status — Smriti

## 1. Retrieval-augmented generation
RAGOrchestrator retrieves stored chunks, optionally embeds the query, performs a linear pass over chunk embeddings, and otherwise uses token-substring matching. It formats source names, page numbers and excerpts into a prompt, then builds citation objects from those retrieved chunks.

Important limitations:
- The method named reciprocal-rank fusion combines scaled raw similarity/keyword scores; it does not calculate reciprocal ranks.
- Similarity threshold and score calibration have not been validated on a representative document/query set.
- Citation relevance is set to fixed values based on embedding presence; answer confidence is derived from this heuristic and retrieved chunk count.
- The answer has no claim-level citation validator or abstention check beyond an empty retrieval set.

## 2. Local model execution
LLMService's model initialization has a TODO stub and waits 500 ms. Its local generate path calls a simulated response builder. The native Android C++ bridge stores a model path but does not load GGUF weights or run llama.cpp; nativePredict returns a fixed sample response. The actual FFI calls are commented out. The Kotlin bridge is not connected to the Flutter LLM service in the inspected activity.

## 3. Embeddings
EmbeddingService expects a TFLite file at models/all-minilm-l6-v2-q.tflite. ModelManager's available model list contains only Gemma, Llama and Phi GGUF downloads. No embedding model download or model checksum is provided. The custom fallback tokenizer maps characters to synthetic IDs if the vocabulary is unavailable; those IDs do not establish a valid MiniLM tokenizer contract.

## 4. Audio and video
AudioTranscriptionService explicitly documents simulation pending whisper.cpp integration. It returns a fixed explanatory string and synthetic segments. MainActivity's transcribeFile method returns placeholder text. Video imports use the same audio path without extracting audio or video frames. AudioRecorderPage does not actually play saved recordings.

## 5. Import and persistence
DocumentLocalDataSource copies imported files to app documents storage, extracts supported content and persists metadata. PDF extraction uses selectable text only; an image-only PDF produces an instruction placeholder rather than rasterizing pages and applying OCR. ImageCapturePage also creates an ObjectBox note containing extracted text. The document deletion path does not visibly remove that linked note.

## 6. Initialization and reported state
AppInitializer catches embedding and LLM initialization exceptions inside individual task closures. The outer initialization loop can therefore mark those steps successful even when the optional model failed to initialise. Splash status may overstate the state of local AI features.

## 7. Delivery and release scaffolding
Android and iOS project scaffolding, CI workflow YAML and deployment notes exist. The Android release signing configuration falls back to the debug signing configuration when no release signing configuration is present. No APK/AAB build, iOS archive, signing inspection or installation test was performed.