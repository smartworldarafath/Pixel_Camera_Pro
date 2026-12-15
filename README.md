<div align="center">

<img src="assets/icon.png" width="112" alt="Pixel Camera Pro" />

<h1>
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="assets/badges/title-dark.svg" />
    <img src="assets/badges/title-light.svg" alt="Pixel Camera Pro" />
  </picture>
</h1>

<a href="#overview"><img src="assets/badges/badge-pixel11.svg" alt="Pixel 11.3 Port" /></a>
<a href="#compatibility-and-limits"><img src="assets/badges/badge-android.svg" alt="Android 11 to 16+" /></a>
<a href="#setup-and-permissions"><img src="assets/badges/badge-noroot.svg" alt="Root Not Required" /></a>
<a href="#how-every-feature-works"><img src="assets/badges/badge-zoom.svg" alt="Pro Zoom Up To 50x" /></a>
<a href="#setup-and-permissions"><img src="assets/badges/badge-standalone.svg" alt="Standalone APK" /></a>

<p align="center">
  <a href="https://github.com/smartworldarafath/Pixel_Camera_Pro/releases"><img src="https://img.shields.io/github/downloads/smartworldarafath/Pixel_Camera_Pro/total?style=for-the-badge&logo=github&color=0ea5e9&label=Downloads" alt="Total Downloads" /></a>
  <a href="https://github.com/smartworldarafath/Pixel_Camera_Pro/graphs/traffic"><img src="https://raw.githubusercontent.com/smartworldarafath/smartworldarafath/main/assets/visits/Pixel_Camera_Pro.svg" alt="Total Visits" /></a>
  <a href="https://github.com/smartworldarafath/Pixel_Camera_Pro/watchers"><img src="https://img.shields.io/github/watchers/smartworldarafath/Pixel_Camera_Pro?style=for-the-badge&logo=github&color=10b981&label=Watching" alt="Watching" /></a>
</p>

</div>

<br />

<img src="assets/banner-showcase.png" alt="Pixel Camera Pro Viewfinder, Pro 50MP Settings and 40s Night Sight" width="100%" />

<br />

<div align="center">

### 🛠️ Languages & Tech Stack

<p>
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="https://raw.githubusercontent.com/smartworldarafath/smartworldarafath/main/assets/readme/dark/pill-smali.svg" />
    <source media="(prefers-color-scheme: light)" srcset="https://raw.githubusercontent.com/smartworldarafath/smartworldarafath/main/assets/readme/light/pill-smali.svg" />
    <img src="https://raw.githubusercontent.com/smartworldarafath/smartworldarafath/main/assets/readme/dark/pill-smali.svg" alt="Smali" />
  </picture>
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="https://raw.githubusercontent.com/smartworldarafath/smartworldarafath/main/assets/readme/dark/pill-java.svg" />
    <source media="(prefers-color-scheme: light)" srcset="https://raw.githubusercontent.com/smartworldarafath/smartworldarafath/main/assets/readme/light/pill-java.svg" />
    <img src="https://raw.githubusercontent.com/smartworldarafath/smartworldarafath/main/assets/readme/dark/pill-java.svg" alt="Java" />
  </picture>
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="https://raw.githubusercontent.com/smartworldarafath/smartworldarafath/main/assets/readme/dark/pill-python.svg" />
    <source media="(prefers-color-scheme: light)" srcset="https://raw.githubusercontent.com/smartworldarafath/smartworldarafath/main/assets/readme/light/pill-python.svg" />
    <img src="https://raw.githubusercontent.com/smartworldarafath/smartworldarafath/main/assets/readme/dark/pill-python.svg" alt="Python" />
  </picture>
</p>

</div>

## Overview

**Pixel Camera Pro** is ported from **Google Pixel Camera 11.3** (`11.3.038.1025013078.20`) and engineered to run reliably across **any arm64-v8a Android device** on **Android 11 through Android 16+** as a **single standalone APK** without root access or split-bundle installers.

Instead of relying on hardcoded Pixel device allowlists or closed Play feature splits, this build uses **dynamic Camera2 capability probing** (`CONTROL_ZOOM_RATIO` with `SCALER_CROP_REGION` fallback for Vivo/iQOO), **hardware-safe crop clamping**, **custom GLES `AMBER` Portrait Video blur**, **face-aware JPEG Bokeh post-processing**, **`12MP / 24MP / 50MP` Pro controls**, **`Selfie HD` capture**, and **`40s` Night Sight manual exposure**.

<br />

<img src="assets/banner-overview.png" alt="Pixel Camera Pro overview with Portrait Zoom and Multi-FPS Video Settings" width="100%" />

---

## Highlights

<table>
<tr>
<td width="33%" valign="top">

### Photo, Zoom & 50MP Pro
- Clean `1×` cold launch with `[0.6, 1×, 2, 5, 10, 30]` pills & full `50×` slider
- Selectable `12MP`, `24MP`, and `50MP` Pro resolutions plus Selfie `HD` mode
- Safe capture crop clamping + HDR+ post-crop (`GCamAuxPostProc`) up to `50×`

</td>
<td width="33%" valign="top">

### Video, Bokeh & 40s Night
- Rear `1080p` (`24/30/60/120fps`), `4K` (`30/60fps`), `8K` & `0.6×` UW video
- Custom GPU GLES `AMBER` Portrait Video (`GCamAuxVideoRelay`) & Photo Bokeh
- Night Sight `Pro` with `40s` exposure slider, Panorama & `360°` Photo Sphere

</td>
<td width="33%" valign="top">

### Universal Android 11–16+
- SoC & HAL-hardened (`GCamAuxSocGuard v2`) for MediaTek, Snapdragon, and Exynos (`LIMITED`/RAW/Fold/`isAuxCameraSafe`)
- Dynamic Camera2 probing across **263+** Samsung, Vivo/iQOO, Xiaomi/Redmi/POCO, Oppo/OnePlus & Nothing devices
- Zero root, zero Magisk, and zero external split APKs needed

</td>
</tr>
</table>

---

## Status Legend

| Badge | Meaning |
| :--- | :--- |
| <img src="assets/badges/status-working.svg" alt="Working" /> | Works reliably on non-root arm64-v8a Android 11–16+ devices (`FULL` / `LEVEL_3`). |
| <img src="assets/badges/status-os-blocked.svg" alt="OS Limited" /> | Subject to each OEM Camera2 HAL profile (`StreamConfigurationMap` / 10-bit HDR). |
| <img src="assets/badges/status-pixel-only.svg" alt="Pixel HW" /> | Depends on closed Pixel EdgeTPU / `darwinn` silicon unavailable on other SoCs. |

---

## How Every Feature Works

| Feature | Status | How It Works Across OEM Android |
| :--- | :---: | :--- |
| **Photo (`0.6×–50×` & `12/24/50MP` Pro)** | <img src="assets/badges/status-working.svg" alt="Working" /> | Queries Camera2 zoom & sensor capabilities dynamically, cold-starts at `1×`, and pairs `clampZoomToHwMax` with `GCamAuxPostProc` so high-zoom captures never abort `libgcam` `CropSchedule`. |
| **Selfie `HD` Capture** | <img src="assets/badges/status-working.svg" alt="Working" /> | Requests full native front-sensor resolution via the `HD` viewfinder toggle while preserving camera EXIF and `Software` metadata tags with defensive null guards. |
| **Portrait Photo (`1.5×–5×`) & `AMBER` Video** | <img src="assets/badges/status-working.svg" alt="Working" /> | Combines face-aware JPEG bokeh post-processing (`GCamAuxBokeh`), `12MP / 24MP / 50MP` Portrait Pro controls, and our real-time GLES `GCamAuxVideoRelay` shader pipeline for Portrait Video depth blur. |
| **Rear & Selfie Video (`720p / 1080p / 4K / 8K`)** | <img src="assets/badges/status-working.svg" alt="Working" /> | Unlocks `1080p` (`24/30/60/120fps`), `4K` (`30/60fps`), `8K`, Macro Focus, and `0.6×` Ultra Wide switching on rear lenses, while defaulting Selfie Video to `1080p 60fps` with safe profile fallbacks. |
| **Night Sight (`40s`), Panorama & `360°` Sphere** | <img src="assets/badges/status-working.svg" alt="Working" /> | Extends manual Night Sight exposure up to `40s` alongside `12/24/50MP` Pro mode, and adds `openLegacyCameraWithRetry` plus Scoped Storage fallbacks for smooth Panorama and `360°` Photo Sphere capture. |

---

## Compatibility and Limits

| Feature | Status | Technical Reason |
| :--- | :---: | :--- |
| **Add Me (`COTTAGE`)** | <img src="assets/badges/status-pixel-only.svg" alt="Pixel HW" /> | `libgcastartup.so` (`AllInCriticalPr`) binds directly to Pixel EdgeTPU/`darwinn` native pipelines and triggers a fatal `SIGSEGV` at `0x0` when `Ltse.a` is absent on non-Pixel SoCs. |
| **Selfie `4K` & `120fps` Streams** | <img src="assets/badges/status-os-blocked.svg" alt="OS Limited" /> | Availability of front-camera `4K` and rear `120fps` streams depends on the vendor's exposed Camera2 `StreamConfigurationMap`; unsupported targets safely fall back to `1080p 60fps`. |
| **10-Bit HDR Video (Mode Dependent)** | <img src="assets/badges/status-os-blocked.svg" alt="OS Limited" /> | Requires hardware Camera2 10-bit dynamic range support on the selected lens and automatically disables in restricted modes such as Portrait Video. |

---

## Setup and Permissions

1. Use the interactive **[Device Compatibility & APK Finder (`263+` models)](https://smartworldarafath.github.io/Pixel_Camera_Pro/)** or download the standalone **`arm64-v8a`** APK tailored for your phone from [`v11.3.038-tiers`](https://github.com/smartworldarafath/Pixel_Camera_Pro/releases/tag/v11.3.038-tiers) (`264.24–438.04 MiB` — or grab [`Universal` (`788.94 MiB`)](https://github.com/smartworldarafath/Pixel_Camera_Pro/releases/tag/v11.3.038-universal) with every module included).
2. Install the APK on any `arm64-v8a` device running **Android 11 to Android 16+** (`Camera2 LEVEL_3`, `FULL`, or `LIMITED` — safely guarded by `GCamAuxSocGuard v2`) and allow **Camera**, **Microphone**, and **Photos & videos** permissions when prompted.
3. On Vivo OriginOS, Xiaomi HyperOS, Oppo ColorOS, or Samsung One UI, allow **Background activity / Unrestricted battery** if you use long **Night Sight (`40s`)** or background HDR+ processing.

<details>
<summary><b>Repository Layout &amp; Rebuilding from Source</b></summary>

- `app/` — Full decompiled APK project (`AndroidManifest.xml`, `apktool.yml`, `res/`, `smali*`, `assets/`, `unknown/`), cleaned to `minSdkVersion 30` with split-bundle requirements stripped.
- `src/java/` — Custom Java sources (`GCamAuxBokeh.java`, `GCamAuxVideoRelay.java`, `GCamAuxSocGuard.java`).
- `docs/` — Interactive GitHub Pages Device Finder & Compatibility Portal (`https://smartworldarafath.github.io/Pixel_Camera_Pro/`) with `263` phone models & official product cutouts.
- `scripts/build_standalone_universal.py` — Standalone APK bundler merging the compiled base APK with native libraries and assets.

```bash
# 1. Place extracted arm64-v8a .so libs from the Release APK into app/lib/arm64-v8a/
apktool b -o dist/base_unsigned.apk app/

# 2. Optional: bundle split APKs into a single standalone universal APK
python scripts/build_standalone_universal.py --base dist/base_unsigned.apk --splits-dir splits/ --out dist/merged.apk

# 3. Page-align and sign with your own release keystore
zipalign -f -p 4 dist/merged.apk dist/aligned.apk
apksigner sign --ks your_release.keystore --out PixelCamera_Universal.apk dist/aligned.apk
```

</details>
