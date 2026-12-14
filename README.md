# Pixel Camera Pro (`11.3.038`)

Universal Android 11+ (`minSdk 30`, `targetSdk 36`, `arm64-v8a`) build of Google Pixel Camera `11.3.038.1025013078.20` engineered for cross-OEM compatibility via dynamic Camera2 capability probing (no device hardcoding).

## Repository Layout

- `app/` — Full decompiled APK project (`AndroidManifest.xml`, `apktool.yml`, `res/`, `smali*`, `assets/`, `lib/arm64-v8a/`, `unknown/`), manifest-cleaned (`minSdkVersion 30`, split-bundle requirements stripped).
- `src/java/` — Custom Java sources (`GCamAuxBokeh.java`, `GCamAuxVideoRelay.java`).
- `scripts/` — Standalone universal APK packaging script (`build_standalone_universal.py`) that merges the compiled base APK with Play feature split native libraries and ML/camera assets.

## Features & Engineering Highlights

- **Cross-OEM Compatibility (Android 11+)**: Dynamic Camera2 characteristic discovery with `CONTROL_ZOOM_RATIO` and `SCALER_CROP_REGION` (vivo/iQOO) fallback paths. Requires `arm64-v8a` with Camera2 `FULL` / `LEVEL_3`.
- **Photo & Zoom (`0.6×` UW to `50×`)**:
  - Cold-starts cleanly to `1×` with `[0.6, 1×, 2, 5, 10, 30]` pills and full `50×` slider range.
  - `12MP`, `24MP`, and `50MP` (`Pro`) resolution controls.
  - Hardware-safe capture crop clamping (`clampZoomToHwMax`) paired with HDR+ JPEG post-crop (`GCamAuxPostProc`) to avoid `libgcam` `CropSchedule` minimum-size aborts at high zoom.
- **Selfie `HD` Mode**: High-detail front capture (`HD` pill overlay) with EXIF metadata (`Software` + camera tags) preservation and defensive null guards.
- **Portrait Photo & Portrait Video (`AMBER`)**:
  - GPU GLES video relay (`GCamAuxVideoRelay`) and face-aware JPEG bokeh post-processing (`GCamAuxBokeh`) with `12MP / 24MP / 50MP` Portrait `Pro` controls and safe vendor-key guards.
- **Video Modes & Framerates**:
  - Rear `1080p` (`24/30/60/120fps`), `4K` (`30/60fps`), `8K`, and `0.6×` Ultra Wide (`1080p/4K`).
  - Selfie Video (`720p / 1080p / 4K` with safe hardware fallback, defaulting to `1080p 60fps`).
- **Night Sight, Panorama & Photo Sphere (`360°`)**:
  - Night Sight `Pro` (`12/24/50MP`) + manual exposure slider up to `40s`.
  - Legacy `Camera.open` retry lock (`openLegacyCameraWithRetry`) and Scoped Storage directory fallback for smooth Panorama and Photo Sphere switching.

## Hardware Limitation Note

- **Add Me (`COTTAGE`)**: Remains disabled on non-Pixel HALs (`Ltse.a == null`) because `libgcastartup.so` (`AllInCriticalPr`) requires Pixel EdgeTPU/darwinn hardware and triggers a native `SIGSEGV` at `0x0` even when CPU/GPU TFLite models are supplied.

## Download Standalone APK

Download `PixelCamera_11.3_Universal_Android11Plus.apk` (~`789 MB`, all split modules bundled, zero extra split APKs required) from the **GitHub Releases** page of this repository.

## Rebuilding from Source

1. Extract prebuilt `lib/arm64-v8a/*.so` from the Release APK into `app/lib/arm64-v8a/` (excluded from Git to keep binary blobs and C2PA embedded key test strings out of source history; stock Google API key literals in smali are also redacted to `YOUR_API_KEY_HERE`).
2. Compile `app/` with Apktool:
   ```bash
   apktool b -o dist/base_unsigned.apk app/
   ```
3. If you have the optional feature split APKs in `splits/`, merge them into a single standalone APK:
   ```bash
   python scripts/build_standalone_universal.py --base dist/base_unsigned.apk --splits-dir splits/ --out dist/merged.apk
   ```
4. Page-align and sign with your own keystore:
   ```bash
   zipalign -f -p 4 dist/merged.apk dist/aligned.apk
   apksigner sign --ks your_release.keystore --out PixelCamera_Universal.apk dist/aligned.apk
   ```
