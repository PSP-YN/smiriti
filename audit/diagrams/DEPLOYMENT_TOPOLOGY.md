# Deployment Topology

```mermaid
flowchart TB
  Device[Android / iOS device]
  Device --> Flutter[Flutter app]
  Flutter --> LocalDB[ObjectBox local database]
  Flutter --> LocalFiles[App-private document and model files]
  Flutter --> HF[Hugging Face model download]
  Flutter --> Provider[Optional BYOK LLM provider]
  Flutter --> Platform[Android platform speech/TTS]
  CI[GitHub Actions workflow definitions] -. configured, not executed .-> Build[Build artifacts]
```

No first-party cloud backend or production deployment was found in the inspected source. CI workflow files exist; workflow execution was not verified.