window.PIXEL_CAM_BUILDS = {
  pro: {
    id: "pro",
    badge: "PRO · FLAGSHIP",
    title: "Pixel Camera Pro — Pro Edition",
    shortName: "Pro (arm64-v8a)",
    filename: "PixelCamera_11.3_Pro_arm64-v8a.apk",
    version: "11.3.038.1025013078.20",
    versionCode: "69858628",
    releaseTag: "v11.3.038-tiers",
    url: "https://github.com/smartworldarafath/Pixel_Camera_Pro/releases/download/v11.3.038-tiers/PixelCamera_11.3_Pro_arm64-v8a.apk",
    sizeLabel: "438.04 MiB",
    bytesLabel: "459,318,944 bytes",
    savingsLabel: "44.5% smaller than Universal",
    abi: "arm64-v8a (64-bit)",
    androidRange: "Android 11 – 16+ (minSdk 30 · targetSdk 36)",
    camera2Req: "Camera2 FULL or LEVEL_3",
    nativeLibsCount: "22 compressed (.so)",
    assetsCount: "61 bundled",
    sha256: "11226be7f26c7beb9bb43991f57ab5de23b237bac05d177b3f90f4b280330aee",
    certSha256: "9da2031ef80a3e2c268c4dc05bc2428c08ab851eb796f5aa2c0c2b7baa5bcbc8",
    verifiedNote: "Structurally verified (SocGuard JVM suite, zipalign, apksigner v1/v2/v3, aapt2, extractNativeLibs=true). Runtime MediaTek/Exynos/Snapdragon open-app testing after hardening pending on hardware.",
    previewScreen: "assets/screen-pro.jpg",
    previewCaption: "Pro 12MP / 24MP / 50MP & RAW",
    included: [
      "GCamAuxSocGuard runtime hardening for MediaTek, Exynos & Snapdragon (CPU finish fallback, TPU/GXP/OpenCL crash blocks)",
      "Core libgcastartup engine & HDR+ / Sabre / Night Sight 40s",
      "Full 0.6× Ultra Wide to 50× Pro Zoom & Capture Crop Clamp",
      "Selfie HD Mode + Portrait 1.5×–5× & AMBER Portrait Video",
      "Video 1080p (24/30/60/120fps), 4K (30/60fps), 8K & Macro",
      "Panorama (libcyclops), 360° Photo Sphere, Face Unblur, Action Pan, Top Shot, SmartZoom & Audio Speech Enhancer"
    ],
    trimmed: [
      "Unusable Pixel EdgeTPU Add Me (210 MiB — non-Pixel SoC HW blocked)",
      "Hotshot Guided Frame (32 MiB) & Pixel Fold Lottie animations (5.4 MiB)",
      "Darwinn ROI tracking & Focus Stack TPU models (1.5 MiB)"
    ]
  },
  balanced: {
    id: "balanced",
    badge: "BALANCED · MID-RANGE",
    title: "Pixel Camera Pro — Balanced Edition",
    shortName: "Balanced (arm64-v8a)",
    filename: "PixelCamera_11.3_Balanced_arm64-v8a.apk",
    version: "11.3.038.1025013078.20",
    versionCode: "69858628",
    releaseTag: "v11.3.038-tiers",
    url: "https://github.com/smartworldarafath/Pixel_Camera_Pro/releases/download/v11.3.038-tiers/PixelCamera_11.3_Balanced_arm64-v8a.apk",
    sizeLabel: "367.38 MiB",
    bytesLabel: "385,221,033 bytes",
    savingsLabel: "53.4% smaller than Universal",
    abi: "arm64-v8a (64-bit)",
    androidRange: "Android 11 – 16+ (minSdk 30 · targetSdk 36)",
    camera2Req: "Camera2 FULL or LEVEL_3",
    nativeLibsCount: "18 compressed (.so)",
    assetsCount: "53 bundled",
    sha256: "f1a13a5f60d7dadb230ae2ec71aea1325539c123b9579674e5ac3f85f9f6f3a1",
    certSha256: "9da2031ef80a3e2c268c4dc05bc2428c08ab851eb796f5aa2c0c2b7baa5bcbc8",
    verifiedNote: "Structurally verified (SocGuard JVM suite, zipalign, apksigner v1/v2/v3, extractNativeLibs=true). Trims heavy TPU/audio packs & guards missing split calls dynamically.",
    previewScreen: "assets/screen-portrait.jpg",
    previewCaption: "Portrait 1.5×–5× & AMBER Bokeh",
    included: [
      "GCamAuxSocGuard runtime MediaTek/Exynos/Snapdragon protection & omitted-split gating",
      "Core libgcastartup engine & full HDR+ / AWB color tables",
      "Photo 0.6×–50× Zoom, 12MP / 24MP / 50MP Pro & Selfie HD",
      "Full Pixel Portrait depth models (103 MiB) + GCamAuxBokeh + AMBER Video",
      "Video 1080p / 4K / 8K + Macro Focus",
      "Night Sight up to 40s + Panorama & 360° Photo Sphere + VKP"
    ],
    trimmed: [
      "Heavy extra packs: Speech Enhancer audio, Action Pan, Face Unblur, Top Shot, SmartZoom",
      "Add Me TPU (210 MiB), Hotshot (32 MiB) & Pixel Fold animations"
    ]
  },
  lite: {
    id: "lite",
    badge: "LITE · BUDGET / LOW STORAGE",
    title: "Pixel Camera Pro — Lite Edition",
    shortName: "Lite (arm64-v8a)",
    filename: "PixelCamera_11.3_Lite_arm64-v8a.apk",
    version: "11.3.038.1025013078.20",
    versionCode: "69858628",
    releaseTag: "v11.3.038-tiers",
    url: "https://github.com/smartworldarafath/Pixel_Camera_Pro/releases/download/v11.3.038-tiers/PixelCamera_11.3_Lite_arm64-v8a.apk",
    sizeLabel: "264.23 MiB",
    bytesLabel: "277,068,025 bytes",
    savingsLabel: "66.5% smaller (1/3rd size)",
    abi: "arm64-v8a (64-bit ONLY)",
    androidRange: "Android 11 – 16+ (minSdk 30 · targetSdk 36)",
    camera2Req: "Camera2 FULL or LEVEL_3",
    nativeLibsCount: "18 compressed (.so)",
    assetsCount: "33 bundled (incl. camera_vkp)",
    sha256: "760fa5e8f608de303a2934aa1889235be067dcdc799cc92cc2b01c573525430a",
    certSha256: "9da2031ef80a3e2c268c4dc05bc2428c08ab851eb796f5aa2c0c2b7baa5bcbc8",
    verifiedNote: "Structurally verified slim APK for 4GB RAM / 64GB 64-bit phones. Includes camera_vkp startup assets, low-RAM GPU/ZSL guard & CPU GCamAuxBokeh portrait blur.",
    previewScreen: "assets/screen-night.jpg",
    previewCaption: "Night Sight 40s & HDR+ Core",
    included: [
      "GCamAuxSocGuard low-memory (<=4.5GB) GPU/ZSL guard & omitted-split gating",
      "Core libgcastartup engine & essential HDR+ / Night Sight models (85 MiB) + VKP startup assets",
      "Photo 0.6×–50× Zoom, 12/24/50MP Pro & Selfie HD",
      "Custom GCamAuxBokeh JPEG & AMBER GLES Portrait Video blur",
      "Video 1080p / 4K + Night Sight 40s Slider",
      "Panorama (libcyclops) & 360° Photo Sphere (liblightcycle)"
    ],
    trimmed: [
      "Pixel Portrait heavy matting models (103 MiB)",
      "All optional ML extras (Speech Enhancer, Face Unblur, Action Pan, Top Shot, Hotshot, Add Me)"
    ]
  },
  universal: {
    id: "universal",
    badge: "UNIVERSAL · VERIFIED COMPLETE",
    title: "Pixel Camera Pro — Universal Complete",
    shortName: "Universal (arm64-v8a)",
    filename: "PixelCamera_11.3_Universal_Android11Plus.apk",
    version: "11.3.038.1025013078.20",
    versionCode: "69858628",
    releaseTag: "v11.3.038-universal",
    url: "https://github.com/smartworldarafath/Pixel_Camera_Pro/releases/download/v11.3.038-universal/PixelCamera_11.3_Universal_Android11Plus.apk",
    sizeLabel: "788.94 MiB",
    bytesLabel: "827,267,901 bytes",
    savingsLabel: "SoC-hardened complete all-in-one bundle",
    abi: "arm64-v8a (64-bit)",
    androidRange: "Android 11 – 16+ (minSdk 30 · targetSdk 36)",
    camera2Req: "Camera2 FULL or LEVEL_3",
    nativeLibsCount: "23 stored uncompressed (.so)",
    assetsCount: "199 bundled",
    sha256: "b14bc3d6b9d224699f49cdfe6a585fe6bcebbd1e821274aa5c914db95a19199c",
    certSha256: "9da2031ef80a3e2c268c4dc05bc2428c08ab851eb796f5aa2c0c2b7baa5bcbc8",
    verifiedNote: "Complete all-18-split standalone package updated with GCamAuxSocGuard MediaTek/Exynos/Snapdragon protection (pre-hardening build was live-verified on hardware).",
    previewScreen: "assets/screen-photo.jpg",
    previewCaption: "All 18 Splits · SoC Hardened",
    included: [
      "GCamAuxSocGuard runtime hardening across MediaTek, Exynos & Snapdragon",
      "All 18 Play feature split packs + 23 uncompressed native libraries",
      "Zero APK install-time extraction delay (extractNativeLibs=false)",
      "Photo, Video 1080p120/4K60/8K, Portrait 1.5–5×, Night 40s & 360° Photo Sphere"
    ],
    trimmed: [
      "None — untouched full archive (Note: Add Me remains hardware-blocked on non-Pixel SoCs)"
    ]
  }
};

window.ANDROID_PHONES = [
  // === VIVO ===
  { id: "vivo-x200-pro", brand: "Vivo", name: "Vivo X200 Pro", modelCode: "V2405A / V2413", soc: "MediaTek Dimensity 9400", ram: "16 GB", os: "OriginOS 5 / FuntouchOS 15 (Android 15)", abi: "arm64-v8a", camera2: "LEVEL_3 · SCALER_CROP_REGION + Aux Zoom", cameras: "50MP LYT-818 + 200MP 3.7× Tele + 50MP UW · 32MP Front", tier: "pro", cutout: "center-punch", edgeStyle: "curved", osTag: "OriginOS 5", reason: "Flagship Dimensity 9400 + 16GB RAM runs full Pro 50MP RAW, 200MP sensor crop & 40s Astro effortlessly." },
  { id: "vivo-x100-pro", brand: "Vivo", name: "Vivo X100 Pro", modelCode: "V2324A / V2309", soc: "MediaTek Dimensity 9300", ram: "16 GB", os: "OriginOS 4 / FuntouchOS 14 (Android 14–15)", abi: "arm64-v8a", camera2: "LEVEL_3 · SCALER_CROP_REGION + Aux Zoom", cameras: "50MP 1-inch IMX989 + 50MP 4.3× Tele + 50MP UW · 32MP Front", tier: "pro", cutout: "center-punch", edgeStyle: "curved", osTag: "OriginOS 4", reason: "1-inch flagship sensor pairs seamlessly with Pro 50MP, AMBER Portrait Video & 0.6× UW transitions." },
  { id: "vivo-x90-pro", brand: "Vivo", name: "Vivo X90 Pro", modelCode: "V2219", soc: "MediaTek Dimensity 9200", ram: "12 GB", os: "OriginOS / FuntouchOS 14–15 (Android 13–15)", abi: "arm64-v8a", camera2: "LEVEL_3 · SCALER_CROP_REGION + Aux Zoom", cameras: "50MP 1-inch IMX989 + 50MP 2× Portrait + 12MP UW · 32MP Front", tier: "pro", cutout: "center-punch", edgeStyle: "curved", osTag: "OriginOS", reason: "Reference target device: full 0.6×–50× zoom, 12/24/50MP Pro, Selfie HD, 1080p 120fps, 4K60, 8K & 40s Astro." },
  { id: "vivo-x90", brand: "Vivo", name: "Vivo X90", modelCode: "V2218", soc: "MediaTek Dimensity 9200", ram: "8 / 12 GB", os: "OriginOS / FuntouchOS 14 (Android 13–14)", abi: "arm64-v8a", camera2: "LEVEL_3 · SCALER_CROP_REGION", cameras: "50MP IMX866 + 12MP 2× Tele + 12MP UW · 32MP Front", tier: "pro", cutout: "center-punch", edgeStyle: "curved", osTag: "OriginOS", reason: "Flagship Dimensity 9200 chip easily supports Pro Edition computational photography." },
  { id: "vivo-x80-pro", brand: "Vivo", name: "Vivo X80 Pro", modelCode: "V2145", soc: "Snapdragon 8 Gen 1 / Dimensity 9000", ram: "12 GB", os: "FuntouchOS 14 (Android 12–14)", abi: "arm64-v8a", camera2: "LEVEL_3 · Multi-Lens", cameras: "50MP GNV + 48MP UW + 12MP 2× + 8MP 5× · 32MP Front", tier: "pro", cutout: "center-punch", edgeStyle: "curved", osTag: "FuntouchOS", reason: "Quad-lens optical array + 12GB RAM handles Pro 50MP & Portrait 1.5–5× cleanly." },
  { id: "vivo-v40-pro", brand: "Vivo", name: "Vivo V40 Pro", modelCode: "V2347", soc: "MediaTek Dimensity 9200+", ram: "8 / 12 GB", os: "FuntouchOS 14 (Android 14)", abi: "arm64-v8a", camera2: "FULL · Multi-Lens", cameras: "50MP IMX921 + 50MP 2× Tele + 50MP UW · 50MP Selfie", tier: "pro", cutout: "center-punch", edgeStyle: "curved", osTag: "FuntouchOS", reason: "Dimensity 9200+ & 50MP triple camera makes full Pro Edition fast and stable." },
  { id: "vivo-v40", brand: "Vivo", name: "Vivo V40 / V30", modelCode: "V2348 / V2318", soc: "Snapdragon 7 Gen 3", ram: "8 GB", os: "FuntouchOS 14 (Android 14)", abi: "arm64-v8a", camera2: "FULL · Camera2 API", cameras: "50MP OIS + 50MP UW · 50MP Selfie", tier: "balanced", cutout: "center-punch", edgeStyle: "curved", osTag: "FuntouchOS", reason: "Mid-range Snapdragon 7 Gen 3 pairs best with Balanced Edition for fast HDR+ & full Portrait depth." },
  { id: "vivo-v29", brand: "Vivo", name: "Vivo V29 5G", modelCode: "V2250", soc: "Snapdragon 778G", ram: "8 GB", os: "FuntouchOS 14 (Android 13–14)", abi: "arm64-v8a", camera2: "FULL · Camera2 API", cameras: "50MP OIS + 8MP UW + 2MP · 50MP Front", tier: "balanced", cutout: "center-punch", edgeStyle: "curved", osTag: "FuntouchOS", reason: "Balanced Edition removes redundant TPU audio packs while preserving 50MP, Selfie HD & Portrait bokeh." },
  { id: "vivo-t3-ultra", brand: "Vivo", name: "Vivo T3 Ultra", modelCode: "V2426", soc: "MediaTek Dimensity 9200+", ram: "8 / 12 GB", os: "FuntouchOS 14 (Android 14)", abi: "arm64-v8a", camera2: "FULL · Camera2 API", cameras: "50MP IMX921 OIS + 8MP UW · 50MP Front", tier: "pro", cutout: "center-punch", edgeStyle: "curved", osTag: "FuntouchOS", reason: "Flagship-class SoC inside a sleek body handles Pro Edition smoothly." },
  { id: "vivo-y200e", brand: "Vivo", name: "Vivo Y200e 5G / Y58", modelCode: "V2336", soc: "Snapdragon 4 Gen 2", ram: "6 GB", os: "FuntouchOS 14 (Android 14)", abi: "arm64-v8a", camera2: "FULL / LIMITED · 64-bit", cameras: "50MP Main + 2MP · 16MP Front", tier: "lite", cutout: "center-punch", edgeStyle: "flat", osTag: "FuntouchOS", reason: "Entry Snapdragon 4 Gen 2 benefits most from Lite (262 MiB) for faster HDR+ processing & lower RAM load." },
  { id: "vivo-y17s", brand: "Vivo", name: "Vivo Y17s / Y16 (Entry)", modelCode: "V2310 / V2204", soc: "Helio G85 / P35", ram: "4 GB", os: "FuntouchOS 13–14", abi: "arm64-v8a (verify OS 64-bit)", camera2: "LIMITED / FULL (OEM Dependent)", cameras: "50MP + 2MP · 8MP Front", tier: "lite", cutout: "notch", edgeStyle: "flat", osTag: "FuntouchOS", reason: "Lightweight Lite APK minimizes RAM & storage footprint. Verify device runs 64-bit arm64-v8a OS & Camera2 FULL." },

  // === iQOO ===
  { id: "iqoo-13", brand: "iQOO", name: "iQOO 13", modelCode: "I2401", soc: "Snapdragon 8 Elite", ram: "12 / 16 GB", os: "OriginOS 5 / FuntouchOS 15 (Android 15)", abi: "arm64-v8a", camera2: "LEVEL_3 · SCALER_CROP_REGION", cameras: "50MP IMX921 + 50MP 2× + 50MP UW · 32MP Front", tier: "pro", cutout: "center-punch", edgeStyle: "flat", osTag: "OriginOS 5", reason: "Snapdragon 8 Elite easily drives full Pro Edition 50MP RAW, 4K60, 8K & 40s Night Sight." },
  { id: "iqoo-12", brand: "iQOO", name: "iQOO 12 / 12 Pro", modelCode: "I2220 / V2307A", soc: "Snapdragon 8 Gen 3", ram: "12 / 16 GB", os: "OriginOS 4 / FuntouchOS 14–15", abi: "arm64-v8a", camera2: "LEVEL_3 · Periscope 3×", cameras: "50MP OV50H + 64MP 3× Periscope + 50MP UW · 16MP Front", tier: "pro", cutout: "center-punch", edgeStyle: "flat", osTag: "OriginOS", reason: "64MP periscope + Snapdragon 8 Gen 3 shines on Pro 50× Super Res Zoom & Action Pan." },
  { id: "iqoo-neo-9-pro", brand: "iQOO", name: "iQOO Neo 9 Pro", modelCode: "I2304", soc: "Snapdragon 8 Gen 2", ram: "8 / 12 GB", os: "FuntouchOS 14 (Android 14)", abi: "arm64-v8a", camera2: "LEVEL_3 · IMX920", cameras: "50MP IMX920 OIS + 8MP UW · 16MP Front", tier: "pro", cutout: "center-punch", edgeStyle: "flat", osTag: "FuntouchOS", reason: "Flagship IMX920 sensor & 8 Gen 2 ISP handles full Pro Edition effortlessly." },
  { id: "iqoo-z9-s-pro", brand: "iQOO", name: "iQOO Z9s Pro / Z9", modelCode: "I2305 / I2302", soc: "Snapdragon 7 Gen 3 / Dimensity 7200", ram: "8 GB", os: "FuntouchOS 14 (Android 14)", abi: "arm64-v8a", camera2: "FULL · Camera2 API", cameras: "50MP IMX882 OIS + 8MP UW · 16MP Front", tier: "balanced", cutout: "center-punch", edgeStyle: "curved", osTag: "FuntouchOS", reason: "Mid-range 8GB RAM hits the sweet spot with Balanced (367 MiB) keeping full Portrait & HDR+." },
  { id: "iqoo-z6-lite", brand: "iQOO", name: "iQOO Z6 Lite / Z9x", modelCode: "I2208", soc: "Snapdragon 4 Gen 1 / 6 Gen 1", ram: "4 / 6 GB", os: "FuntouchOS 13–14", abi: "arm64-v8a", camera2: "FULL", cameras: "50MP Main + 2MP · 8MP Front", tier: "lite", cutout: "notch", edgeStyle: "flat", osTag: "FuntouchOS", reason: "Lite Edition keeps storage tiny while delivering clean HDR+ Night Sight & GCamAuxBokeh." },

  // === SAMSUNG ===
  { id: "samsung-s25-ultra", brand: "Samsung", name: "Samsung Galaxy S25 Ultra", modelCode: "SM-S938B / U", soc: "Snapdragon 8 Elite for Galaxy", ram: "12 / 16 GB", os: "One UI 7 (Android 15)", abi: "arm64-v8a", camera2: "LEVEL_3 · Aux Lenses", cameras: "200MP HP2 + 50MP 5× + 10MP 3× + 50MP UW · 12MP Front", tier: "pro", cutout: "center-punch", edgeStyle: "flat", osTag: "One UI 7", reason: "Top-tier Galaxy flagship runs full Pro Edition cleanly with 0.6×–50× zoom, 50MP RAW & 8K video." },
  { id: "samsung-s24-ultra", brand: "Samsung", name: "Samsung Galaxy S24 Ultra", modelCode: "SM-S928B / U", soc: "Snapdragon 8 Gen 3 for Galaxy", ram: "12 GB", os: "One UI 6.1 – 7 (Android 14–15)", abi: "arm64-v8a", camera2: "LEVEL_3 · Aux Lenses", cameras: "200MP + 50MP 5× Periscope + 10MP 3× + 12MP UW · 12MP Front", tier: "pro", cutout: "center-punch", edgeStyle: "flat", osTag: "One UI 6.1", reason: "Snapdragon 8 Gen 3 + 12GB RAM easily handles Pro Edition Face Unblur, Action Pan & 40s Astro." },
  { id: "samsung-s24", brand: "Samsung", name: "Samsung Galaxy S24 / S24+", modelCode: "SM-S921B / SM-S926B", soc: "Exynos 2400 / Snapdragon 8 Gen 3", ram: "8 / 12 GB", os: "One UI 6.1 (Android 14–15)", abi: "arm64-v8a", camera2: "LEVEL_3 · Multi-Lens", cameras: "50MP OIS + 10MP 3× + 12MP UW · 12MP Front", tier: "pro", cutout: "center-punch", edgeStyle: "flat", osTag: "One UI 6.1", reason: "Full flagship Camera2 LEVEL_3 pairs smoothly with Pro Edition." },
  { id: "samsung-s23-ultra", brand: "Samsung", name: "Samsung Galaxy S23 Ultra", modelCode: "SM-S918B / U", soc: "Snapdragon 8 Gen 2 for Galaxy", ram: "8 / 12 GB", os: "One UI 6.1 (Android 13–15)", abi: "arm64-v8a", camera2: "LEVEL_3 · Aux Lenses", cameras: "200MP + 10MP 10× + 10MP 3× + 12MP UW · 12MP Front", tier: "pro", cutout: "center-punch", edgeStyle: "curved", osTag: "One UI 6.1", reason: "Dual telephoto optical lenses + 8 Gen 2 give exceptional 10×–50× results in Pro Edition." },
  { id: "samsung-s23-fe", brand: "Samsung", name: "Samsung Galaxy S23 FE", modelCode: "SM-S711B", soc: "Exynos 2200 / SD 8 Gen 1", ram: "8 GB", os: "One UI 6.1 (Android 14)", abi: "arm64-v8a", camera2: "LEVEL_3", cameras: "50MP + 8MP 3× + 12MP UW · 10MP Front", tier: "balanced", cutout: "center-punch", edgeStyle: "flat", osTag: "One UI 6.1", reason: "8GB RAM Balanced Edition keeps HDR+ & Portrait fast without thermal overload on Exynos/8G1." },
  { id: "samsung-s22-ultra", brand: "Samsung", name: "Samsung Galaxy S22 Ultra", modelCode: "SM-S908B / E", soc: "Snapdragon 8 Gen 1 / Exynos 2200", ram: "8 / 12 GB", os: "One UI 6.1 (Android 12–15)", abi: "arm64-v8a", camera2: "LEVEL_3", cameras: "108MP + 10MP 10× + 10MP 3× + 12MP UW · 40MP Front", tier: "pro", cutout: "center-punch", edgeStyle: "curved", osTag: "One UI 6.1", reason: "Flagship optics & Selfie 40MP sensor unlock great detail with Pro Edition & Selfie HD." },
  { id: "samsung-z-fold6", brand: "Samsung", name: "Samsung Galaxy Z Fold6 / Flip6", modelCode: "SM-F956B / SM-F741B", soc: "Snapdragon 8 Gen 3", ram: "12 GB", os: "One UI 6.1.1 (Android 14–15)", abi: "arm64-v8a", camera2: "LEVEL_3", cameras: "50MP OIS + 12MP UW (+ 10MP Tele) · 10MP Cover", tier: "pro", cutout: "center-punch", edgeStyle: "flat", osTag: "One UI 6.1", reason: "Foldable flagship hardware smoothly supports Pro Edition features." },
  { id: "samsung-a55", brand: "Samsung", name: "Samsung Galaxy A55 5G", modelCode: "SM-A556E / B", soc: "Exynos 1480", ram: "8 / 12 GB", os: "One UI 6.1 (Android 14–15)", abi: "arm64-v8a", camera2: "FULL · Camera2 API", cameras: "50MP OIS IMX906 + 12MP UW + 5MP Macro · 32MP Front", tier: "balanced", cutout: "center-punch", edgeStyle: "flat", osTag: "One UI 6.1", reason: "Popular Samsung mid-ranger matches Balanced Edition for fast IMX906 HDR+ & 32MP Selfie HD." },
  { id: "samsung-a54", brand: "Samsung", name: "Samsung Galaxy A54 5G", modelCode: "SM-A546E / B", soc: "Exynos 1380", ram: "6 / 8 GB", os: "One UI 6.1 (Android 13–14)", abi: "arm64-v8a", camera2: "FULL", cameras: "50MP IMX766 + 12MP UW + 5MP · 32MP Front", tier: "balanced", cutout: "center-punch", edgeStyle: "flat", osTag: "One UI 6.1", reason: "Sony IMX766 sensor delivers strong Night Sight & Balanced Portrait performance." },
  { id: "samsung-a35", brand: "Samsung", name: "Samsung Galaxy A35 / A34 5G", modelCode: "SM-A356E / SM-A346E", soc: "Exynos 1380 / Dimensity 1080", ram: "6 / 8 GB", os: "One UI 6.1 (Android 14)", abi: "arm64-v8a", camera2: "FULL", cameras: "50MP OIS + 8MP UW + 5MP · 13MP Front", tier: "balanced", cutout: "center-punch", edgeStyle: "flat", osTag: "One UI 6.1", reason: "Balanced (367 MiB) keeps full Portrait depth models while saving 421 MiB of storage." },
  { id: "samsung-m35", brand: "Samsung", name: "Samsung Galaxy M35 / F55 5G", modelCode: "SM-M356B / SM-E556B", soc: "Exynos 1380 / SD 7 Gen 1", ram: "6 / 8 GB", os: "One UI 6.1 (Android 14)", abi: "arm64-v8a", camera2: "FULL", cameras: "50MP OIS + 8MP UW · 13MP / 50MP Front", tier: "balanced", cutout: "center-punch", edgeStyle: "flat", osTag: "One UI 6.1", reason: "Balanced Edition fits mid-range Exynos/SD7 cleanly with full HDR+ and Portrait." },
  { id: "samsung-a15", brand: "Samsung", name: "Samsung Galaxy A15 5G / A25", modelCode: "SM-A156E / SM-A256E", soc: "Dimensity 6100+ / Exynos 1280", ram: "4 / 6 GB", os: "One UI 6.1 (Android 14)", abi: "arm64-v8a", camera2: "FULL / LIMITED", cameras: "50MP + 5MP UW + 2MP · 13MP Front", tier: "lite", cutout: "notch", edgeStyle: "flat", osTag: "One UI 6", reason: "Budget 64-bit Galaxy models run best on Lite (262 MiB) using low RAM & GCamAuxBokeh." },
  { id: "samsung-a04e-v7a", brand: "Samsung", name: "Samsung Galaxy A04e / M04 (32-bit OS)", modelCode: "SM-A042F", soc: "Helio P35 (32-bit Binder OS)", ram: "3 GB", os: "One UI Core (32-bit armeabi-v7a)", abi: "armeabi-v7a ONLY", camera2: "LEGACY / LIMITED", cameras: "13MP + 2MP · 5MP Front", tier: "unsupported", cutout: "notch", edgeStyle: "flat", osTag: "One UI Core", reason: "Runs 32-bit armeabi-v7a Android OS. Pixel Camera 11.3 requires 64-bit arm64-v8a and will not install." },

  // === XIAOMI ===
  { id: "xiaomi-14-ultra", brand: "Xiaomi", name: "Xiaomi 14 Ultra", modelCode: "24030PN60G", soc: "Snapdragon 8 Gen 3", ram: "16 GB", os: "HyperOS 1–2 (Android 14–15)", abi: "arm64-v8a", camera2: "LEVEL_3 · Quad 50MP", cameras: "50MP LYT-900 1\" + 50MP 3.2× + 50MP 5× + 50MP UW · 32MP", tier: "pro", cutout: "center-punch", edgeStyle: "curved", osTag: "HyperOS", reason: "Leica 1-inch quad-50MP optics unleash every Pro Edition control cleanly." },
  { id: "xiaomi-14", brand: "Xiaomi", name: "Xiaomi 14", modelCode: "23127PN0CG", soc: "Snapdragon 8 Gen 3", ram: "12 GB", os: "HyperOS 1–2 (Android 14–15)", abi: "arm64-v8a", camera2: "LEVEL_3", cameras: "50MP Light Fusion 900 + 50MP 3.2× + 50MP UW · 32MP", tier: "pro", cutout: "center-punch", edgeStyle: "flat", osTag: "HyperOS", reason: "Compact Snapdragon 8 Gen 3 flagship runs Pro Edition with high speed & 4K60/8K." },
  { id: "xiaomi-13-pro", brand: "Xiaomi", name: "Xiaomi 13 Pro / 13 Ultra", modelCode: "2210132G / 2304FPN6DC", soc: "Snapdragon 8 Gen 2", ram: "12 GB", os: "HyperOS (Android 13–15)", abi: "arm64-v8a", camera2: "LEVEL_3", cameras: "50MP 1-inch IMX989 + 50MP Tele + 50MP UW · 32MP", tier: "pro", cutout: "center-punch", edgeStyle: "curved", osTag: "HyperOS", reason: "1-inch IMX989 + Snapdragon 8 Gen 2 fits Pro 50MP RAW & Night Sight 40s." },
  { id: "xiaomi-13t-pro", brand: "Xiaomi", name: "Xiaomi 13T Pro / 14T", modelCode: "23078PND5G", soc: "Dimensity 9200+ / 8300 Ultra", ram: "12 GB", os: "HyperOS (Android 14)", abi: "arm64-v8a", camera2: "LEVEL_3", cameras: "50MP IMX707 + 50MP 2× + 12MP UW · 20MP", tier: "pro", cutout: "center-punch", edgeStyle: "flat", osTag: "HyperOS", reason: "12GB RAM Dimensity flagship hardware pairs smoothly with Pro Edition." },
  { id: "xiaomi-11-ultra", brand: "Xiaomi", name: "Xiaomi 11 Ultra", modelCode: "M2102K1G", soc: "Snapdragon 888", ram: "12 GB", os: "HyperOS (Android 11–14)", abi: "arm64-v8a", camera2: "LEVEL_3", cameras: "50MP GN2 + 48MP 5× Periscope + 48MP UW · 20MP", tier: "pro", cutout: "left-punch", edgeStyle: "curved", osTag: "HyperOS", reason: "Legendary GN2 + 48MP periscope runs Pro Edition cleanly on Android 11+." },

  // === POCO ===
  { id: "poco-f6-pro", brand: "POCO", name: "POCO F6 Pro", modelCode: "23113RKC6G", soc: "Snapdragon 8 Gen 2", ram: "12 / 16 GB", os: "HyperOS (Android 14–15)", abi: "arm64-v8a", camera2: "LEVEL_3 · Verified", cameras: "50MP Light Fusion 800 + 8MP UW + 2MP · 16MP", tier: "pro", cutout: "center-punch", edgeStyle: "flat", osTag: "HyperOS", reason: "Verified Snapdragon 8 Gen 2 device: 1080p 120fps, 4K60, 8K, 50MP Pro & Selfie HD run fast." },
  { id: "poco-f6", brand: "POCO", name: "POCO F6", modelCode: "24069PC21G", soc: "Snapdragon 8s Gen 3", ram: "8 / 12 GB", os: "HyperOS (Android 14–15)", abi: "arm64-v8a", camera2: "LEVEL_3", cameras: "50MP IMX882 OIS + 8MP UW · 20MP Front", tier: "pro", cutout: "center-punch", edgeStyle: "flat", osTag: "HyperOS", reason: "Snapdragon 8s Gen 3 flagship-grade ISP runs full Pro Edition effortlessly." },
  { id: "poco-f5", brand: "POCO", name: "POCO F5 / F5 Pro", modelCode: "23049PCD8G", soc: "Snapdragon 7+ Gen 2 / 8+ Gen 1", ram: "8 / 12 GB", os: "HyperOS (Android 13–15)", abi: "arm64-v8a", camera2: "LEVEL_3", cameras: "64MP OIS + 8MP UW + 2MP · 16MP Front", tier: "pro", cutout: "center-punch", edgeStyle: "flat", osTag: "HyperOS", reason: "Snapdragon 7+ Gen 2 / 8+ Gen 1 easily unlocks Pro 50×, Night Sight 40s & AMBER Bokeh." },
  { id: "poco-x6-pro", brand: "POCO", name: "POCO X6 Pro", modelCode: "2311DRK48G", soc: "Dimensity 8300 Ultra", ram: "8 / 12 GB", os: "HyperOS (Android 14–15)", abi: "arm64-v8a", camera2: "LEVEL_3", cameras: "64MP OIS + 8MP UW + 2MP · 16MP Front", tier: "balanced", cutout: "center-punch", edgeStyle: "flat", osTag: "HyperOS", reason: "Balanced (367 MiB) pairs cleanly with Dimensity 8300 Ultra for fast HDR+ & Portrait Video." },
  { id: "poco-x6", brand: "POCO", name: "POCO X6 5G / X5 Pro", modelCode: "23122PCD1G", soc: "Snapdragon 7s Gen 2 / 778G", ram: "8 GB", os: "HyperOS (Android 14)", abi: "arm64-v8a", camera2: "FULL", cameras: "64MP OIS + 8MP UW + 2MP · 16MP Front", tier: "balanced", cutout: "center-punch", edgeStyle: "flat", osTag: "HyperOS", reason: "Ideal Snapdragon 7-series mid-ranger for Balanced Edition." },
  { id: "poco-m6-pro", brand: "POCO", name: "POCO M6 Pro 5G / C65", modelCode: "23076PC4BI", soc: "Snapdragon 4 Gen 2 / Helio G85", ram: "4 / 6 GB", os: "HyperOS / MIUI 14", abi: "arm64-v8a", camera2: "FULL / LIMITED", cameras: "50MP + 2MP · 8MP Front", tier: "lite", cutout: "center-punch", edgeStyle: "flat", osTag: "HyperOS", reason: "Lite (262 MiB) cuts memory load for 4–6GB RAM budget POCO models." },

  // === REDMI ===
  { id: "redmi-note-14-pro-plus", brand: "Redmi", name: "Redmi Note 14 Pro+ / 13 Pro+", modelCode: "24115RA8EC / 23090RA98G", soc: "SD 7s Gen 3 / Dimensity 7200 Ultra", ram: "8 / 12 GB", os: "HyperOS (Android 14–15)", abi: "arm64-v8a", camera2: "LEVEL_3", cameras: "200MP HP3 OIS / 50MP + 8MP UW · 16MP / 20MP", tier: "balanced", cutout: "center-punch", edgeStyle: "curved", osTag: "HyperOS", reason: "Curved mid-range champion fits Balanced Edition for crisp 50MP Pro & Portrait bokeh." },
  { id: "redmi-note-13-pro", brand: "Redmi", name: "Redmi Note 13 Pro 5G", modelCode: "2312DRA50G", soc: "Snapdragon 7s Gen 2", ram: "8 / 12 GB", os: "HyperOS (Android 14)", abi: "arm64-v8a", camera2: "FULL", cameras: "200MP HP3 OIS + 8MP UW + 2MP · 16MP Front", tier: "balanced", cutout: "center-punch", edgeStyle: "flat", osTag: "HyperOS", reason: "200MP HP3 sensor + Snapdragon 7s Gen 2 shines on Balanced Edition." },
  { id: "redmi-note-13-5g", brand: "Redmi", name: "Redmi Note 13 5G / Note 12 4G", modelCode: "2312DRAD3G", soc: "Dimensity 6080 / SD 685", ram: "6 / 8 GB", os: "HyperOS (Android 13–14)", abi: "arm64-v8a", camera2: "FULL", cameras: "108MP / 50MP + 8MP UW · 16MP Front", tier: "lite", cutout: "center-punch", edgeStyle: "flat", osTag: "HyperOS", reason: "Lite (262 MiB) runs smoothly without heavy portrait matting overhead on entry chips." },
  { id: "redmi-a3-go", brand: "Redmi", name: "Redmi A3 / A2 (32-bit Android Go)", modelCode: "23129RN51X", soc: "Helio G36 (32-bit Go Edition)", ram: "2 / 3 GB", os: "Android 13/14 Go (32-bit v7a)", abi: "armeabi-v7a ONLY", camera2: "LIMITED / LEGACY", cameras: "8MP + QVGA · 5MP Front", tier: "unsupported", cutout: "notch", edgeStyle: "flat", osTag: "Android Go", reason: "Uses 32-bit Android Go (armeabi-v7a) and lacks Camera2 FULL/LEVEL_3; Pixel Camera 11.3 requires 64-bit arm64-v8a." },

  // === ONEPLUS ===
  { id: "oneplus-13", brand: "OnePlus", name: "OnePlus 13", modelCode: "CPH2653 / PJZ110", soc: "Snapdragon 8 Elite", ram: "12 / 16 GB", os: "OxygenOS 15 (Android 15)", abi: "arm64-v8a", camera2: "LEVEL_3 · Hasselblad", cameras: "50MP LYT-808 + 50MP 3× + 50MP UW · 32MP Front", tier: "pro", cutout: "center-punch", edgeStyle: "curved", osTag: "OxygenOS 15", reason: "Snapdragon 8 Elite + LYT-808 runs full Pro Edition effortlessly." },
  { id: "oneplus-12", brand: "OnePlus", name: "OnePlus 12 / 12R", modelCode: "CPH2581 / CPH2609", soc: "Snapdragon 8 Gen 3 / 8 Gen 2", ram: "8 / 12 / 16 GB", os: "OxygenOS 14–15 (Android 14–15)", abi: "arm64-v8a", camera2: "LEVEL_3", cameras: "50MP LYT-808 + 64MP 3× / IMX890 + 48MP UW · 32MP", tier: "pro", cutout: "center-punch", edgeStyle: "curved", osTag: "OxygenOS", reason: "High-tier Snapdragon flagship runs Pro Edition with full 50× zoom & 4K60." },
  { id: "oneplus-11", brand: "OnePlus", name: "OnePlus 11 / 11R", modelCode: "CPH2449 / CPH2487", soc: "Snapdragon 8 Gen 2 / 8+ Gen 1", ram: "8 / 16 GB", os: "OxygenOS 14 (Android 13–14)", abi: "arm64-v8a", camera2: "LEVEL_3", cameras: "50MP IMX890 + 32MP 2× + 48MP UW · 16MP Front", tier: "pro", cutout: "left-punch", edgeStyle: "curved", osTag: "OxygenOS", reason: "IMX890 flagship optics + 8 Gen 2 power match Pro Edition cleanly." },
  { id: "oneplus-nord-4", brand: "OnePlus", name: "OnePlus Nord 4 / Nord CE 4", modelCode: "CPH2663 / CPH2613", soc: "Snapdragon 7+ Gen 3 / 7 Gen 3", ram: "8 / 12 GB", os: "OxygenOS 14 (Android 14)", abi: "arm64-v8a", camera2: "FULL", cameras: "50MP LYT-600 + 8MP UW · 16MP Front", tier: "balanced", cutout: "center-punch", edgeStyle: "flat", osTag: "OxygenOS", reason: "Balanced (367 MiB) gives fast mid-range HDR+ and crisp Portrait mode." },
  { id: "oneplus-nord-ce3-lite", brand: "OnePlus", name: "OnePlus Nord CE 3 Lite", modelCode: "CPH2467", soc: "Snapdragon 695", ram: "8 GB", os: "OxygenOS 14 (Android 13–14)", abi: "arm64-v8a", camera2: "FULL", cameras: "108MP HM6 + 2MP + 2MP · 16MP Front", tier: "lite", cutout: "center-punch", edgeStyle: "flat", osTag: "OxygenOS", reason: "Lite Edition keeps Snapdragon 695 cool and responsive." },

  // === OPPO & REALME ===
  { id: "oppo-find-x8-pro", brand: "Oppo", name: "Oppo Find X8 Pro / X7 Ultra", modelCode: "CPH2659 / PHY110", soc: "Dimensity 9400 / SD 8 Gen 3", ram: "12 / 16 GB", os: "ColorOS 14–15 (Android 14–15)", abi: "arm64-v8a", camera2: "LEVEL_3 · Dual Periscope", cameras: "Quad 50MP Hasselblad · 32MP Front", tier: "pro", cutout: "center-punch", edgeStyle: "curved", osTag: "ColorOS", reason: "Ultra-flagship quad 50MP hardware works seamlessly with Pro Edition." },
  { id: "oppo-reno-12-pro", brand: "Oppo", name: "Oppo Reno 12 Pro / 11 Pro", modelCode: "CPH2629 / CPH2607", soc: "Dimensity 7300 / 8200", ram: "8 / 12 GB", os: "ColorOS 14 (Android 14)", abi: "arm64-v8a", camera2: "FULL", cameras: "50MP LYT-600 + 50MP 2× + 8MP UW · 50MP Front", tier: "balanced", cutout: "center-punch", edgeStyle: "curved", osTag: "ColorOS", reason: "Balanced Edition preserves 50MP telephoto Portrait & 50MP Selfie HD cleanly." },
  { id: "realme-gt-6", brand: "Realme", name: "Realme GT 6 / GT 6T", modelCode: "RMX3851 / RMX3853", soc: "Snapdragon 8s Gen 3 / 7+ Gen 3", ram: "8 / 12 / 16 GB", os: "Realme UI 5 (Android 14–15)", abi: "arm64-v8a", camera2: "LEVEL_3", cameras: "50MP LYT-808 OIS + 50MP 2× + 8MP UW · 32MP Front", tier: "pro", cutout: "center-punch", edgeStyle: "curved", osTag: "Realme UI 5", reason: "Snapdragon 8s/7+ Gen 3 flagship-tier ISP flies with Pro Edition." },
  { id: "realme-13-pro-plus", brand: "Realme", name: "Realme 13 Pro+ / 12 Pro+", modelCode: "RMX3921 / RMX3840", soc: "Snapdragon 7s Gen 2", ram: "8 / 12 GB", os: "Realme UI 5 (Android 14)", abi: "arm64-v8a", camera2: "FULL", cameras: "50MP LYT-701 + 50MP 3× Periscope + 8MP UW · 32MP", tier: "balanced", cutout: "center-punch", edgeStyle: "curved", osTag: "Realme UI 5", reason: "Periscope 3× mid-range optics shine with Balanced Portrait 1.5–5× & 50× Pro zoom." },
  { id: "realme-12-5g", brand: "Realme", name: "Realme 12 5G / Narzo 70 / C67", modelCode: "RMX3999 / RMX3890", soc: "Dimensity 6100+ / SD 685", ram: "4 / 6 GB", os: "Realme UI 5 (Android 14)", abi: "arm64-v8a", camera2: "FULL", cameras: "108MP / 50MP Main · 8MP Front", tier: "lite", cutout: "center-punch", edgeStyle: "flat", osTag: "Realme UI 5", reason: "Lite Edition delivers HDR+ & Night Sight 40s with minimal footprint." },

  // === GOOGLE PIXEL ===
  { id: "pixel-9-pro-xl", brand: "Google Pixel", name: "Google Pixel 9 Pro / 9 Pro XL", modelCode: "GR83Y / GGX8B", soc: "Google Tensor G4 + EdgeTPU", ram: "16 GB", os: "Pixel Android 14–16", abi: "arm64-v8a", camera2: "LEVEL_3 · Pixel HAL", cameras: "50MP GNK + 48MP 5× + 48MP UW · 42MP Front", tier: "universal", cutout: "center-punch", edgeStyle: "flat", osTag: "Pixel UI", reason: "Native Pixel hardware supports EVERY feature including full 18 splits (recommended: Universal complete build or Pro)." },
  { id: "pixel-8-pro", brand: "Google Pixel", name: "Google Pixel 8 Pro / Pixel 8", modelCode: "GC3VE / GKWS6", soc: "Google Tensor G3", ram: "8 / 12 GB", os: "Pixel Android 14–16", abi: "arm64-v8a", camera2: "LEVEL_3 · Pixel HAL", cameras: "50MP GNK + 48MP 5× + 48MP UW · 10.5MP Front", tier: "pro", cutout: "center-punch", edgeStyle: "flat", osTag: "Pixel UI", reason: "Runs Pro Edition flawlessly and saves 350+ MiB over Universal." },
  { id: "pixel-7-pro", brand: "Google Pixel", name: "Google Pixel 7 Pro / 7a / 6a", modelCode: "GE2AE / GWKK3 / GX7AS", soc: "Google Tensor G2 / G1", ram: "6 / 8 / 12 GB", os: "Pixel Android 12–15", abi: "arm64-v8a", camera2: "LEVEL_3 · Pixel HAL", cameras: "50MP GN1 / 64MP + UW (+ 5× Tele)", tier: "balanced", cutout: "center-punch", edgeStyle: "curved", osTag: "Pixel UI", reason: "Balanced Edition brings Pixel 11.3 Pro UI & 40s Night Sight smoothly to earlier Tensor Pixels." },

  // === NOTHING / MOTOROLA / SONY / ASUS ===
  { id: "nothing-phone-2", brand: "Nothing", name: "Nothing Phone (2)", modelCode: "A065", soc: "Snapdragon 8+ Gen 1", ram: "8 / 12 GB", os: "Nothing OS 2.6 – 3.0 (Android 13–15)", abi: "arm64-v8a", camera2: "LEVEL_3", cameras: "50MP IMX890 OIS + 50MP UW · 32MP Front", tier: "pro", cutout: "center-punch", edgeStyle: "flat", osTag: "Nothing OS", reason: "Clean AOSP HAL + Snapdragon 8+ Gen 1 runs Pro Edition fast." },
  { id: "nothing-phone-2a", brand: "Nothing", name: "Nothing Phone (2a) / CMF Phone 1", modelCode: "A142 / A015", soc: "Dimensity 7200 Pro / 7300", ram: "8 / 12 GB", os: "Nothing OS 2.6 – 3.0 (Android 14–15)", abi: "arm64-v8a", camera2: "FULL", cameras: "50MP OIS + 50MP UW · 32MP Front", tier: "balanced", cutout: "center-punch", edgeStyle: "flat", osTag: "Nothing OS", reason: "Balanced (367 MiB) complements Nothing's lightweight Dimensity 7200 Pro build." },
  { id: "moto-edge-50-ultra", brand: "Motorola", name: "Motorola Edge 50 Ultra / 50 Pro", modelCode: "XT2401 / XT2403", soc: "SD 8s Gen 3 / SD 7 Gen 3", ram: "12 GB", os: "Hello UI (Android 14–15)", abi: "arm64-v8a", camera2: "LEVEL_3", cameras: "50MP OIS + 64MP 3× + 50MP UW · 50MP Front", tier: "pro", cutout: "center-punch", edgeStyle: "curved", osTag: "Hello UI", reason: "Near-stock Hello UI + Snapdragon 8s Gen 3 unlocks clean Pro HDR+ & 50MP Selfie." },
  { id: "moto-g85", brand: "Motorola", name: "Motorola Moto G85 / G64 / G34", modelCode: "XT2427", soc: "Snapdragon 6s Gen 3 / Dimensity 7025", ram: "4 / 8 GB", os: "Hello UI (Android 14)", abi: "arm64-v8a", camera2: "FULL", cameras: "50MP LYT-600 OIS + 8MP UW · 32MP Front", tier: "lite", cutout: "center-punch", edgeStyle: "curved", osTag: "Hello UI", reason: "Lite (262 MiB) keeps Motorola G-series snapping fast HDR+ shots." },
  { id: "sony-xperia-1-vi", brand: "Sony", name: "Sony Xperia 1 VI / 1 V / 5 V", modelCode: "XQ-EC72 / XQ-DQ72", soc: "Snapdragon 8 Gen 3 / 8 Gen 2", ram: "12 GB", os: "Xperia UI (Android 13–15)", abi: "arm64-v8a", camera2: "LEVEL_3 · True Full Screen", cameras: "48MP Exmor T + Variable Tele + 12MP UW · 12MP", tier: "pro", cutout: "bezel-full", edgeStyle: "flat", osTag: "Xperia UI", reason: "Signature notchless 19.5:9 / 21:9 Exmor T flagship works smoothly with Pro Edition." },
  { id: "rog-phone-9-pro", brand: "Asus / ROG", name: "ASUS ROG Phone 9 Pro / 8 Pro / Zenfone 11 Ultra", modelCode: "AI2501 / AI2401", soc: "Snapdragon 8 Elite / 8 Gen 3", ram: "16 / 24 GB", os: "ROG UI / ZenUI (Android 14–15)", abi: "arm64-v8a", camera2: "LEVEL_3 · Gaming Beast", cameras: "50MP Gimbal OIS + 32MP 3× + 13MP UW · 32MP", tier: "pro", cutout: "center-punch", edgeStyle: "gaming", osTag: "ROG UI", reason: "24GB RAM gaming flagship runs Pro Edition with maximum headroom." },

  // === TECNO / INFINIX / NUBIA / HONOR ===
  { id: "tecno-camon-30-premier", brand: "Tecno", name: "Tecno Camon 30 Premier / Pro 5G", modelCode: "CL9 / CL8", soc: "Dimensity 8200 Ultimate", ram: "12 GB", os: "HiOS 14 (Android 14)", abi: "arm64-v8a", camera2: "FULL", cameras: "50MP IMX890 + 50MP 3× + 50MP UW · 50MP Front", tier: "balanced", cutout: "center-punch", edgeStyle: "flat", osTag: "HiOS 14", reason: "Triple-50MP Sony IMX890 setup pairs cleanly with Balanced Edition." },
  { id: "tecno-pova-6-pro", brand: "Tecno", name: "Tecno Pova 6 Pro / Spark 20 Pro+", modelCode: "LI9 / KJ7", soc: "Dimensity 6080 / Helio G99", ram: "8 GB", os: "HiOS 14 (Android 14)", abi: "arm64-v8a", camera2: "FULL / LIMITED", cameras: "108MP Main · 32MP Front", tier: "lite", cutout: "center-punch", edgeStyle: "curved", osTag: "HiOS 14", reason: "Lite (262 MiB) keeps MediaTek Helio G99 / 6080 fast & cool." },
  { id: "infinix-gt-20-pro", brand: "Infinix", name: "Infinix GT 20 Pro / Zero 40 5G", modelCode: "X6871 / X6861", soc: "Dimensity 8200 Ultimate", ram: "8 / 12 GB", os: "XOS 14 (Android 14)", abi: "arm64-v8a", camera2: "FULL", cameras: "108MP HM6 OIS (+ 50MP UW) · 32MP Front", tier: "balanced", cutout: "center-punch", edgeStyle: "gaming", osTag: "XOS 14", reason: "Balanced Edition brings clean computational HDR+ and 60fps video." },
  { id: "infinix-note-40-pro", brand: "Infinix", name: "Infinix Note 40 Pro / Hot 50 5G", modelCode: "X6850 / X6720", soc: "Helio G99 Ultimate / Dimensity 6300", ram: "4 / 8 GB", os: "XOS 14 (Android 14)", abi: "arm64-v8a", camera2: "FULL / LIMITED", cameras: "108MP OIS / 48MP · 32MP Front", tier: "lite", cutout: "center-punch", edgeStyle: "curved", osTag: "XOS 14", reason: "Lite Edition delivers reliable HDR+ & 40s Night Sight on lightweight budget silicon." },
  { id: "redmagic-9s-pro", brand: "ZTE / Nubia", name: "RedMagic 9S Pro / Nubia Z60 Ultra", modelCode: "NX769J / NX721J", soc: "Snapdragon 8 Gen 3 Leading", ram: "12 / 16 GB", os: "RedMagic OS 9.5 / MyOS 14", abi: "arm64-v8a", camera2: "LEVEL_3 · Under-Display Cam", cameras: "50MP GN5 + 50MP UW (+ 64MP 3.3× on Z60U) · 16MP UDC", tier: "pro", cutout: "bezel-full", edgeStyle: "gaming", osTag: "RedMagic OS", reason: "Full uninterrupted under-display bezel + SD 8 Gen 3 pairs cleanly with Pro Edition." },
  { id: "honor-magic6-pro", brand: "Honor", name: "Honor Magic6 Pro / 200 Pro", modelCode: "BVL-N49 / ELP-NX9", soc: "Snapdragon 8 Gen 3 / 8s Gen 3", ram: "12 GB", os: "MagicOS 8 (Android 14–15)", abi: "arm64-v8a", camera2: "LEVEL_3 · Pill Cutout", cameras: "50MP Variable + 180MP / 50MP Tele + 50MP UW · 50MP + ToF", tier: "pro", cutout: "pill", edgeStyle: "curved", osTag: "MagicOS 8", reason: "Snapdragon 8-series flagship matches Pro Edition 50MP & Night Sight 40s." },
  { id: "itel-s24", brand: "itel", name: "itel S24 / P55 5G", modelCode: "S667LN", soc: "Helio G91 / Dimensity 6080", ram: "4 / 8 GB", os: "itel OS 13.5 (Android 13–14)", abi: "arm64-v8a", camera2: "LIMITED / FULL", cameras: "108MP Main · 8MP Front", tier: "lite", cutout: "center-punch", edgeStyle: "flat", osTag: "itel OS", reason: "Lite Edition minimizes RAM footprint on budget itel devices (requires 64-bit arm64-v8a OS & Camera2 FULL)." }
];

/**
 * Classifies a device's SoC string into MediaTek / Exynos / Snapdragon / Tensor / Dual / 32-bit
 * and returns the exact GCamAuxSocGuard runtime hardening behavior active in the APK.
 */
window.getSocProfile = function (phone) {
  if (!phone || phone.tier === "unsupported") {
    return {
      vendor: "32-bit OS Blocked",
      chipClass: "unsupported",
      engineMode: "Unsupported ABI (requires arm64-v8a)",
      stabilityNote: "32-bit armeabi-v7a Android cannot load 64-bit Pixel Camera 11.3 libraries."
    };
  }
  const s = `${phone.soc || ""} ${phone.name || ""}`.toLowerCase();
  const hasMtk = /dimensity|helio|mediatek|mt6|mt8/.test(s);
  const hasSd = /snapdragon|sd\s*\d|8 elite|8s?\s*gen|7[+s]?\s*gen|6s?\s*gen|4\s*gen|778g|695|685|888/.test(s);
  const hasExynos = /exynos/.test(s);
  const hasTensor = /tensor|pixel/.test(s);

  if (hasTensor) {
    return {
      vendor: "Tensor Native",
      chipClass: "tensor",
      engineMode: "Native Pixel Pipeline · EdgeTPU Active",
      stabilityNote: "Pixel Tensor silicon runs native HDR+, Sabre, and Pixel camera pipeline directly."
    };
  }
  if ((hasMtk && hasSd) || (hasExynos && hasSd)) {
    const pair = hasMtk ? "Snapdragon / MediaTek Dual" : "Snapdragon / Exynos Dual";
    return {
      vendor: `${pair} Guarded`,
      chipClass: hasMtk ? "dual" : "exynos",
      engineMode: "Auto SoC Guard · CPU HDR+ Finish (kCpu)",
      stabilityNote: "GCamAuxSocGuard auto-detects SoC at launch: disables Darwinn TPU/OpenCL prewarm everywhere, plus GPU sampled/Shasta ZSL guards on MediaTek/Exynos variants."
    };
  }
  if (hasMtk) {
    return {
      vendor: "MediaTek Guarded",
      chipClass: "mtk",
      engineMode: "CPU HDR+ Finish · OpenCL & Shasta OFF",
      stabilityNote: "MediaTek Dimensity/Helio guard forces kCpu HDR+ finish, CPU warp (acat_cpu_warp), and disables Mali/Immortalis OpenCL prewarm, SpatialRGB, Darwinn TPU & Shasta ZSL."
    };
  }
  if (hasExynos) {
    return {
      vendor: "Exynos Guarded",
      chipClass: "exynos",
      engineMode: "CPU HDR+ Finish · Xclipse/Mali Guarded",
      stabilityNote: "Exynos guard forces kCpu HDR+ finish, CPU warp, disables Hexagon DSP/Darwinn TPU flags, OpenCL kernel prewarm, SpatialRGB & Shasta ZSL HAL deadlocks."
    };
  }
  if (hasSd) {
    const lowRam = phone.tier === "lite";
    return {
      vendor: lowRam ? "Snapdragon Low-RAM Guard" : "Snapdragon Guarded",
      chipClass: "sd",
      engineMode: lowRam ? "CPU HDR+ Finish · Low-RAM ZSL Guard" : "CPU HDR+ Finish · TPU/GXP Blocked",
      stabilityNote: lowRam
        ? "Budget Snapdragon profile enforces CPU finish, disables Darwinn TPU/Walnut/OpenCL prewarm, and activates <=4.5GB RAM Shasta/GPU buffer guard."
        : "Snapdragon profile enforces CPU HDR+ finish (kCpu), blocks all EdgeTPU/Darwinn/GXP/Walnut/Almond Tensor delegates & OpenCL prewarm while keeping Sabre & 50MP."
    };
  }
  return {
    vendor: "Universal CPU Guard",
    chipClass: "mtk",
    engineMode: "CPU HDR+ Finish · Safe Non-Pixel",
    stabilityNote: "Safe CPU-only HDR+ finish & warp fallback with all EdgeTPU, Darwinn, OpenCL, and Shasta ZSL crash paths disabled."
  };
};

window.getPhoneImageSrc = function (phone) {
  if (!phone || phone.id === "custom-device") return null;
  return `assets/phones/${phone.id}.webp`;
};
