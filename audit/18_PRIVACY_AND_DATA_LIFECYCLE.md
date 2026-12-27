# Privacy and Data Lifecycle — Smriti

## Data paths identified in source
1. Imported file is copied to the app documents directory.
2. PDF/TXT/image/audio handlers attempt extraction.
3. Extracted content is split into chunks and stored in ObjectBox; ImageCapturePage also inserts extracted text as a note.
4. Chat records and source excerpts are stored in ObjectBox.
5. When a non-local LLM provider is active and configured, RAG prompt content includes retrieved source excerpts and is sent to the selected provider over HTTPS.
6. Model downloads fetch GGUF files from Hugging Face.
7. Live speech recognition invokes Android platform SpeechRecognizer; offline execution is not guaranteed by the inspected call.

## Policy inconsistencies
The in-app policy says “100% Offline — Your Data Never Leaves Your Device” and asserts no data is transmitted to any server or cloud service. Later it says optional cloud AI sends queries and relevant excerpts to OpenAI, Anthropic or Google. The README repeats “No data ever leaves your phone.” Update the headline promise to accurately distinguish local mode, optional cloud AI and platform speech services.

## Data-at-rest observations
Secure Storage protects API keys/settings. It does not, by itself, encrypt the imported original files or ObjectBox database. Those are written to app-private storage; app-private location is an access boundary, not proof of encryption at rest.

## Deletion and retention gaps
- Document deletion removes the file and its ObjectBox document/chunks.
- An extracted-text note is separately written with an ID derived from the document ID; the inspected delete path does not remove it.
- Settings “clear all” removes secure storage, ObjectBox records, document/model directories, but the visible implementation does not remove the recordings folder or all SharedPreferences keys.
- Settings → Clear All Data deletes the documents and models directories, but the inspected implementation does not delete the recordings directory or clear all SharedPreferences values. The current confirmation text promises all documents, embeddings, AI models and settings; that promise is broader than the observed cleanup path.
- Deleting a notebook removes only its notebook row; notes carrying that notebookId remain stored without a visible parent notebook.
- Test deletion across temporary files, recordings, notes, metadata, chats, notebooks, backups and cached artifacts.

## Required user-facing controls
- Separate local-only mode from cloud AI mode; default to local and require explicit consent before sending query plus source excerpts.
- Show provider, exact data categories and a link to provider privacy/retention terms at the point of switching.
- Let users disable live speech services or choose a verified on-device recognizer.
- Provide per-file deletion, complete account-free export, and verifiable delete-all with a clear explanation of any OS-managed backup limitations.
- Publish a policy that matches actual app behavior, legal operator identity/contact and applicable jurisdictions.

No network traffic capture, privacy-policy legal review or deletion test was performed.