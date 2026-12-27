# Performance and Scalability Review — Smriti

## Scaling model

Smriti is currently a single-device local application. Backend horizontal scaling and microservices are NOT APPLICABLE to the current architecture. The relevant scaling dimensions are document corpus size, embedding/model memory, parser cost, device storage, battery, thermal behavior and UI responsiveness.

## Risks identified from source

- RAG retrieval scans stored chunks and computes similarity in Dart; no measured corpus-size limit or query benchmark is present.
- The model metadata declares RAM requirements but the download eligibility method only checks connectivity; no enforced RAM/storage gate is evident.
- OCR preprocessing decodes and transforms images; the result mapping synchronously reads/decodes the image to obtain dimensions.
- PDF extraction reads the full file into memory before parsing.
- No background isolate/worker strategy or cancellation contract was verified for large imports.
- No model inference exists yet, so actual latency/RAM/thermal characteristics cannot be estimated from source.
- No crash-free session, battery, storage-growth or large-corpus telemetry was inspected.

## Required measurements

Test representative low-, mid- and high-memory Android devices with cold start, model download/load, tokens per second, peak RAM, import/OCR latency, retrieval latency at 100/1,000/10,000 chunks, battery drain, storage pressure, cancellation and recovery.

## Strategy

Start with one supported Android device tier and a bounded corpus. Use measured model compatibility gates, bounded file sizes, background parsing, paginated/limited retrieval and explicit storage controls. Do not claim scale beyond tested device/corpus envelopes.

## Status

No performance, load, stress, memory, battery or thermal tests were executed. All capacity estimates remain UNVERIFIED.