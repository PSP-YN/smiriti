# System Architecture — Smriti

## Current architecture

A Flutter client with local ObjectBox persistence, app-private document/model files, OCR/PDF extraction, RAG orchestration, simulated local LLM generation and optional direct BYOK provider adapters. Android has platform speech/TTS channels and a stub JNI LLM bridge. No first-party backend was found.

## Target architecture

- Flutter presentation layer with one state owner per flow.
- Domain use cases for import, indexing, query, export and deletion.
- Data repositories wrapping ObjectBox and encrypted file storage.
- Independent OCR, PDF, embedding and LLM runtime interfaces.
- A local retrieval pipeline with validated citations and abstention.
- Explicitly separate cloud-provider adapter requiring consent.
- Capability registry reporting actual readiness and unsupported states.

## Architecture rule

Keep a modular monolith. Do not add microservices, sync or a hosted database until customer evidence requires them. See 10_SYSTEM_DESIGN.md and 38_ARCHITECTURE_DECISION_RECORDS.md.

## Status

Target architecture only. Current implementation does not meet the local inference, embedding integrity, encrypted persistence or deletion requirements.