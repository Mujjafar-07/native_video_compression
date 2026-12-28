## 0.0.1

Initial release.

* Native hardware video compression — AndroidX Media3 Transformer on Android,
  AVAssetExportSession on iOS.
* One-pass trim + scale + H.264/AAC transcode into an `.mp4` container, with
  aspect ratio and rotation preserved and no upscaling (long edge capped at
  1280 / 720p).
* Metadata-based skip: already-compliant H.264 sources are byte-copied instead
  of re-encoded.
* Progress stream (~4×/second) and cancellation support.
* All heavy work runs off the platform main thread.
