(function () {
  const BUILDS = window.PIXEL_CAM_BUILDS || {};
  const PHONES = window.ANDROID_PHONES || [];

  let activeBrand = "All";
  let currentPhone = PHONES.find((p) => p.id === "vivo-x90-pro") || PHONES[0];
  let selectedTierId = currentPhone ? currentPhone.tier : "pro";
  let customModeOpen = false;
  let focusedDropIdx = -1;
  let currentMatches = [];

  // DOM refs
  const nav = document.getElementById("siteNav");
  const menuToggle = document.getElementById("menuToggle");
  const menuOverlay = document.getElementById("menuOverlay");
  const heroPhoto = document.querySelector(".hero-photo");
  const heroCountPill = document.getElementById("heroCountPill");

  const searchInput = document.getElementById("phoneSearch");
  const searchClear = document.getElementById("searchClear");
  const searchDropdown = document.getElementById("searchDropdown");
  const brandPills = document.getElementById("brandPills");
  const quickModels = document.getElementById("quickModels");
  const customPanel = document.getElementById("customPanel");

  const phoneShowcase = document.getElementById("phoneShowcase");
  const devicePhotoImg = document.getElementById("devicePhotoImg");
  const deviceFallbackSvg = document.getElementById("deviceFallbackSvg");
  const simPhoneTitle = document.getElementById("simPhoneTitle");
  const simCompatDot = document.getElementById("simCompatDot");
  const simDeviceSub = document.getElementById("simDeviceSub");
  const socEngineText = document.getElementById("socEngineText");
  const socStabilityNote = document.getElementById("socStabilityNote");

  const specCardHeading = document.getElementById("specCardHeading");
  const specCardCode = document.getElementById("specCardCode");
  const specSoc = document.getElementById("specSoc");
  const specRam = document.getElementById("specRam");
  const specOs = document.getElementById("specOs");
  const specAbi = document.getElementById("specAbi");
  const specSocBackend = document.getElementById("specSocBackend");
  const specCam2 = document.getElementById("specCam2");
  const specSensors = document.getElementById("specSensors");

  const recTierPill = document.getElementById("recTierPill");
  const recApkTitle = document.getElementById("recApkTitle");
  const recReason = document.getElementById("recReason");
  const tierSwitchRow = document.getElementById("tierSwitchRow");
  const unsupportedWarn = document.getElementById("unsupportedWarn");

  const metaSize = document.getElementById("metaSize");
  const metaAbi = document.getElementById("metaAbi");
  const metaAndroid = document.getElementById("metaAndroid");
  const metaVersion = document.getElementById("metaVersion");
  const metaLibs = document.getElementById("metaLibs");
  const metaTag = document.getElementById("metaTag");
  const listIncluded = document.getElementById("listIncluded");
  const listTrimmed = document.getElementById("listTrimmed");
  const metaSha = document.getElementById("metaSha");
  const copyShaBtn = document.getElementById("copyShaBtn");
  const metaVerifiedNote = document.getElementById("metaVerifiedNote");
  const openDownloadBtn = document.getElementById("openDownloadBtn");
  const downloadBtnLabel = document.getElementById("downloadBtnLabel");

  // Modal DOM
  const dlModal = document.getElementById("dlModal");
  const modalCloseBtn = document.getElementById("modalCloseBtn");
  const modalBadge = document.getElementById("modalBadge");
  const modalTitle = document.getElementById("modalTitle");
  const modalDeviceNote = document.getElementById("modalDeviceNote");
  const modalSize = document.getElementById("modalSize");
  const modalSdk = document.getElementById("modalSdk");
  const modalAbi = document.getElementById("modalAbi");
  const modalVer = document.getElementById("modalVer");
  const modalLibs = document.getElementById("modalLibs");
  const modalCam2 = document.getElementById("modalCam2");
  const modalSha = document.getElementById("modalSha");
  const modalCopySha = document.getElementById("modalCopySha");
  const modalCertSha = document.getElementById("modalCertSha");
  const modalVerifLi = document.getElementById("modalVerifLi");
  const modalDownloadStatus = document.getElementById("modalDownloadStatus");
  const modalRealDownloadLink = document.getElementById("modalRealDownloadLink");

  // 1. Setup word-by-word animation spans in About section
  const aboutTitle = document.getElementById("aboutWords");
  if (aboutTitle) {
    const words = aboutTitle.textContent.trim().split(/\s+/);
    aboutTitle.innerHTML = words
      .map((w, idx) => `<span class="w" style="--i:${idx}">${w}</span>`)
      .join(" ");
  }

  // 2. Dynamic hero count pill
  const uniqueBrands = Array.from(new Set(PHONES.map((p) => p.brand)));
  if (heroCountPill) {
    heroCountPill.textContent = `${PHONES.length} verified profiles · ${uniqueBrands.length} brands · Android 11–16+`;
  }

  // 3. Scroll-driven nav tone switching + parallax (--hp) + reveal observer
  const toneZones = Array.from(document.querySelectorAll("[data-tone-zone]"));
  function updateNavAndHero() {
    const scrollY = window.scrollY || 0;
    nav.setAttribute("data-solid", scrollY > 40 ? "true" : "false");

    const hero = document.getElementById("top");
    if (hero && heroPhoto) {
      const h = hero.offsetHeight || 900;
      const hp = Math.min(1, Math.max(0, scrollY / h));
      hero.style.setProperty("--hp", hp.toFixed(3));
    }

    // Determine active background tone under top 40px header
    const probeY = scrollY + 40;
    let activeTone = "dark";
    for (const z of toneZones) {
      const top = z.offsetTop;
      const bottom = top + z.offsetHeight;
      if (probeY >= top && probeY < bottom) {
        activeTone = z.getAttribute("data-tone-zone") || "light";
        break;
      }
    }
    nav.setAttribute("data-tone", activeTone);
  }
  window.addEventListener("scroll", updateNavAndHero, { passive: true });
  window.addEventListener("resize", updateNavAndHero, { passive: true });
  updateNavAndHero();

  const revealObs = new IntersectionObserver(
    (entries) => {
      for (const e of entries) {
        if (e.isIntersecting) {
          e.target.classList.add("in");
          revealObs.unobserve(e.target);
        }
      }
    },
    { threshold: 0.14 }
  );
  document.querySelectorAll("[data-r], .words").forEach((el) => revealObs.observe(el));

  // 4. Mobile / Desktop Menu Overlay
  function setMenuOpen(open) {
    nav.setAttribute("data-open", open ? "true" : "false");
    menuOverlay.classList.toggle("open", open);
    menuOverlay.setAttribute("aria-hidden", open ? "false" : "true");
    menuToggle.setAttribute("aria-expanded", open ? "true" : "false");
  }
  menuToggle.addEventListener("click", () => {
    const isOpen = nav.getAttribute("data-open") === "true";
    setMenuOpen(!isOpen);
  });
  document.querySelectorAll("[data-menu-link]").forEach((a) => {
    a.addEventListener("click", () => setMenuOpen(false));
  });

  // 5. Render Brand Chips & Quick Models
  const BRAND_ORDER = [
    "All",
    "Vivo",
    "iQOO",
    "Samsung",
    "Xiaomi",
    "Redmi",
    "POCO",
    "OnePlus",
    "Oppo",
    "Realme",
    "Google Pixel",
    "Nothing",
    "Motorola",
    "Sony",
    "Asus / ROG",
    "Tecno",
    "Infinix",
    "ZTE / Nubia",
    "Honor",
    "itel"
  ];

  function renderBrands() {
    const available = new Set(PHONES.map((p) => p.brand));
    const list = BRAND_ORDER.filter((b) => b === "All" || available.has(b));
    brandPills.innerHTML = "";
    list.forEach((b) => {
      const btn = document.createElement("button");
      btn.type = "button";
      btn.className = "chip-tag" + (!customModeOpen && activeBrand === b ? " active" : "");
      btn.textContent = b === "All" ? "All Brands" : b;
      btn.addEventListener("click", () => {
        customModeOpen = false;
        customPanel.classList.remove("open");
        activeBrand = b;
        renderBrands();
        renderQuickModels();
        if (b !== "All") {
          const firstOfBrand = PHONES.find((p) => p.brand === b);
          if (firstOfBrand) selectPhone(firstOfBrand, true);
        }
      });
      brandPills.appendChild(btn);
    });

    const customBtn = document.createElement("button");
    customBtn.type = "button";
    customBtn.className = "chip-tag outline" + (customModeOpen ? " active" : "");
    customBtn.textContent = customModeOpen ? "Close Custom Check" : "+ Unlisted Phone?";
    customBtn.addEventListener("click", () => {
      customModeOpen = !customModeOpen;
      customPanel.classList.toggle("open", customModeOpen);
      renderBrands();
    });
    brandPills.appendChild(customBtn);
  }

  function renderQuickModels() {
    const pool = activeBrand === "All" ? PHONES : PHONES.filter((p) => p.brand === activeBrand);
    const sample = activeBrand === "All"
      ? [
          "vivo-x90-pro",
          "samsung-s24-ultra",
          "poco-f6",
          "samsung-a55",
          "redmi-note-13-pro",
          "xiaomi-14-ultra",
          "oneplus-12",
          "pixel-9-pro-xl",
          "vivo-y200e",
          "redmi-a3-go"
        ]
          .map((id) => PHONES.find((p) => p.id === id))
          .filter(Boolean)
      : pool;

    quickModels.innerHTML = `<span>${activeBrand === "All" ? "Popular:" : `${activeBrand} models:`}</span>`;
    sample.forEach((p) => {
      const btn = document.createElement("button");
      btn.type = "button";
      btn.className = "quick-model-btn" + (currentPhone && currentPhone.id === p.id ? " active" : "");
      btn.textContent = p.name;
      btn.addEventListener("click", () => selectPhone(p, true));
      quickModels.appendChild(btn);
    });
  }

  // 6. Real-Time Autocomplete Search
  function matchPhones(q) {
    const clean = q.trim().toLowerCase();
    if (!clean) return [];
    const tokens = clean.split(/\s+/);
    return PHONES.filter((p) => {
      const hay = `${p.brand} ${p.name} ${p.modelCode} ${p.soc} ${p.osTag}`.toLowerCase();
      return tokens.every((t) => hay.includes(t));
    }).slice(0, 12);
  }

  function renderDropdown(matches) {
    currentMatches = matches;
    focusedDropIdx = -1;
    if (!matches.length) {
      if (searchInput.value.trim().length > 1) {
        searchDropdown.innerHTML = `<div class="drop-item">
          <div class="drop-left">
            <strong>No exact model match for "${escapeHtml(searchInput.value.trim())}"</strong>
            <span>Click "+ Unlisted Phone?" below to match by RAM &amp; Android architecture.</span>
          </div>
          <button type="button" class="tier-pill balanced" id="openCustomFromDrop">Check Custom</button>
        </div>`;
        searchDropdown.classList.add("open");
        const cBtn = document.getElementById("openCustomFromDrop");
        if (cBtn) {
          cBtn.addEventListener("click", () => {
            customModeOpen = true;
            customPanel.classList.add("open");
            document.getElementById("customModel").value = searchInput.value.trim();
            searchDropdown.classList.remove("open");
            renderBrands();
          });
        }
      } else {
        searchDropdown.classList.remove("open");
      }
      return;
    }

    searchDropdown.innerHTML = matches
      .map((p, idx) => {
        const tierLabel = p.tier === "unsupported" ? "32-BIT BLOCKED" : `${p.tier.toUpperCase()} APK`;
        return `<button type="button" class="drop-item" role="option" data-idx="${idx}">
          <div class="drop-left">
            <strong>${escapeHtml(p.name)}</strong>
            <span>${escapeHtml(p.modelCode)} · ${escapeHtml(p.soc)} · ${escapeHtml(p.ram)}</span>
          </div>
          <span class="tier-pill ${p.tier}">${tierLabel}</span>
        </button>`;
      })
      .join("");
    searchDropdown.classList.add("open");

    searchDropdown.querySelectorAll(".drop-item[data-idx]").forEach((btn) => {
      btn.addEventListener("click", () => {
        const idx = Number(btn.getAttribute("data-idx"));
        if (matches[idx]) {
          selectPhone(matches[idx], true);
          searchDropdown.classList.remove("open");
        }
      });
    });
  }

  searchInput.addEventListener("input", () => {
    const val = searchInput.value;
    searchClear.classList.toggle("show", val.length > 0);
    renderDropdown(matchPhones(val));
  });

  searchInput.addEventListener("keydown", (e) => {
    const items = searchDropdown.querySelectorAll(".drop-item[data-idx]");
    if (!items.length) return;
    if (e.key === "ArrowDown") {
      e.preventDefault();
      focusedDropIdx = Math.min(items.length - 1, focusedDropIdx + 1);
    } else if (e.key === "ArrowUp") {
      e.preventDefault();
      focusedDropIdx = Math.max(0, focusedDropIdx - 1);
    } else if (e.key === "Enter" && focusedDropIdx >= 0 && currentMatches[focusedDropIdx]) {
      e.preventDefault();
      selectPhone(currentMatches[focusedDropIdx], true);
      searchDropdown.classList.remove("open");
      return;
    } else if (e.key === "Escape") {
      searchDropdown.classList.remove("open");
      return;
    }
    items.forEach((el, i) => el.classList.toggle("focused", i === focusedDropIdx));
    if (focusedDropIdx >= 0 && items[focusedDropIdx]) {
      items[focusedDropIdx].scrollIntoView({ block: "nearest" });
    }
  });

  searchClear.addEventListener("click", () => {
    searchInput.value = "";
    searchClear.classList.remove("show");
    searchDropdown.classList.remove("open");
    searchInput.focus();
  });

  document.addEventListener("click", (e) => {
    if (!e.target.closest(".search-shell")) {
      searchDropdown.classList.remove("open");
    }
  });

  // 7. Custom Unlisted Device Matcher
  document.getElementById("applyCustomBtn").addEventListener("click", () => {
    const brand = document.getElementById("customBrand").value.trim() || "Android";
    const model = document.getElementById("customModel").value.trim() || "Custom Device";
    const socSel = document.getElementById("customSoc").value;
    const tier = document.getElementById("customRam").value;
    const isUnsupported = tier === "unsupported";
    const ramMap = {
      pro: "8–16 GB RAM",
      balanced: "6–8 GB RAM",
      lite: "4 GB RAM",
      unsupported: "2–3 GB RAM (32-bit OS)"
    };
    const customPhone = {
      id: "custom-device",
      brand,
      name: model,
      modelCode: "Custom Profile",
      soc: isUnsupported ? `${socSel} (32-bit Binder OS)` : socSel,
      ram: ramMap[tier],
      os: isUnsupported ? "Android Go / 32-bit Binder OS" : "Android 11 – 16+ (64-bit)",
      abi: isUnsupported ? "armeabi-v7a ONLY" : "arm64-v8a (64-bit)",
      camera2: isUnsupported ? "LEGACY / LIMITED" : "Camera2 FULL / LEVEL_3",
      cameras: "Main Multi-Lens + Front Camera (Dynamic Camera2 Probing)",
      tier,
      osTag: brand,
      reason: isUnsupported
        ? "32-bit armeabi-v7a Android OS cannot install Pixel Camera 11.3 (64-bit arm64-v8a native libraries only)."
        : `Matched for ${socSel} (${ramMap[tier]}) to Pixel Camera Pro ${tier.toUpperCase()} Edition with GCamAuxSocGuard enabled.`
    };
    selectPhone(customPhone, true);
  });

  // 8. Select Phone & Animate Real Product Render + SoC Compatibility + Recommendation
  function triggerPhoneAnimation() {
    phoneShowcase.classList.remove("swap-anim");
    void phoneShowcase.offsetWidth;
    phoneShowcase.classList.add("swap-anim");
  }

  devicePhotoImg.addEventListener("error", () => {
    devicePhotoImg.hidden = true;
    deviceFallbackSvg.hidden = false;
  });

  function selectPhone(phone, animate = true) {
    currentPhone = phone;
    selectedTierId = phone.tier === "unsupported" ? "lite" : phone.tier;

    const isBlocked = phone.tier === "unsupported";
    const socProf = typeof window.getSocProfile === "function" ? window.getSocProfile(phone) : {
      vendor: isBlocked ? "32-bit Blocked" : "SoC Guarded",
      chipClass: isBlocked ? "unsupported" : "sd",
      engineMode: "CPU HDR+ Finish",
      stabilityNote: ""
    };
    const imgSrc = typeof window.getPhoneImageSrc === "function" ? window.getPhoneImageSrc(phone) : null;

    if (imgSrc) {
      deviceFallbackSvg.hidden = true;
      devicePhotoImg.hidden = false;
      devicePhotoImg.src = imgSrc;
      devicePhotoImg.alt = `${phone.name} official front and back photo`;
    } else {
      devicePhotoImg.hidden = true;
      deviceFallbackSvg.hidden = false;
    }

    simPhoneTitle.textContent = phone.name;
    simCompatDot.textContent = socProf.vendor;
    simCompatDot.className = `soc-chip ${socProf.chipClass}`;

    const buildForScreen = BUILDS[selectedTierId];
    simDeviceSub.textContent = isBlocked
      ? `${phone.modelCode} · Requires 64-bit arm64-v8a`
      : `${phone.modelCode} · ${buildForScreen.shortName} · ${buildForScreen.sizeLabel}`;

    socEngineText.textContent = socProf.engineMode;
    socStabilityNote.textContent = socProf.stabilityNote;

    if (animate) triggerPhoneAnimation();

    // Update Device Details Card directly underneath showcase
    specCardHeading.textContent = phone.name;
    specCardCode.textContent = phone.modelCode;
    specSoc.textContent = phone.soc;
    specRam.textContent = phone.ram;
    specOs.textContent = phone.os;
    specAbi.textContent = phone.abi;
    specSocBackend.textContent = `${socProf.vendor} — ${socProf.engineMode}`;
    specCam2.textContent = phone.camera2;
    specSensors.textContent = phone.cameras;

    renderQuickModels();
    renderRecommendationPanel();
  }

  function renderRecommendationPanel() {
    const isBlocked = currentPhone.tier === "unsupported";
    const build = BUILDS[selectedTierId] || BUILDS.pro;
    const isRecommendedTier = !isBlocked && currentPhone.tier === selectedTierId;

    if (isBlocked) {
      recTierPill.className = "tier-pill unsupported";
      recTierPill.textContent = "UNSUPPORTED · 32-BIT ARMEABI-V7A OS";
      unsupportedWarn.style.display = "block";
      unsupportedWarn.innerHTML = `<strong>Incompatible Architecture:</strong> ${escapeHtml(currentPhone.name)} runs a 32-bit <code>armeabi-v7a</code> OS. Google Pixel Camera 11.3 only contains 64-bit <code>arm64-v8a</code> native libraries and will show <em>App not installed</em> if sideloaded. Showing <strong>${build.shortName}</strong> specs below for reference only.`;
    } else {
      unsupportedWarn.style.display = "none";
      recTierPill.className = `tier-pill ${build.id}`;
      recTierPill.textContent = isRecommendedTier
        ? `RECOMMENDED FOR ${currentPhone.brand.toUpperCase()} · ${build.badge}`
        : `MANUAL TIER · ${build.badge}`;
    }

    recApkTitle.textContent = build.filename;
    recReason.textContent = isRecommendedTier
      ? currentPhone.reason
      : isBlocked
        ? currentPhone.reason
        : `Previewing ${build.title} (${build.savingsLabel}). Your ${currentPhone.name}'s hardware recommendation is ${currentPhone.tier.toUpperCase()}.`;

    // Sync tier switcher tabs
    tierSwitchRow.querySelectorAll(".tier-tab").forEach((t) => {
      t.classList.toggle("active", t.getAttribute("data-tier") === selectedTierId);
    });

    // Metadata grid
    metaSize.textContent = `${build.sizeLabel} (${build.bytesLabel})`;
    metaAbi.textContent = build.abi;
    metaAndroid.textContent = build.androidRange;
    metaVersion.textContent = `${build.version} (${build.versionCode})`;
    metaLibs.textContent = `${build.nativeLibsCount} · ${build.assetsCount}`;
    metaTag.textContent = build.releaseTag;

    listIncluded.innerHTML = build.included.map((item) => `<li>${escapeHtml(item)}</li>`).join("");
    listTrimmed.innerHTML = build.trimmed.map((item) => `<li>${escapeHtml(item)}</li>`).join("");
    metaSha.textContent = build.sha256;
    metaVerifiedNote.textContent = build.verifiedNote;

    if (isBlocked) {
      openDownloadBtn.disabled = true;
      openDownloadBtn.setAttribute("aria-disabled", "true");
      openDownloadBtn.classList.add("disabled");
      downloadBtnLabel.textContent = "Requires 64-bit arm64-v8a Device";
    } else {
      openDownloadBtn.disabled = false;
      openDownloadBtn.setAttribute("aria-disabled", "false");
      openDownloadBtn.classList.remove("disabled");
      downloadBtnLabel.textContent = `Download ${build.shortName.split(" ")[0]} APK (${build.sizeLabel})`;
    }
  }

  tierSwitchRow.querySelectorAll(".tier-tab").forEach((tab) => {
    tab.addEventListener("click", () => {
      selectedTierId = tab.getAttribute("data-tier");
      renderRecommendationPanel();
    });
  });

  // Jump links from dark tier list back up to Finder
  document.querySelectorAll(".tier-jump").forEach((link) => {
    link.addEventListener("click", () => {
      selectedTierId = link.getAttribute("data-jump-tier") || "pro";
      if (currentPhone.tier === "unsupported") {
        currentPhone = PHONES.find((p) => p.id === "vivo-x90-pro") || PHONES[0];
      }
      renderRecommendationPanel();
    });
  });

  // Copy SHA-256 helper
  function attachCopy(btn, getter) {
    btn.addEventListener("click", async () => {
      const txt = getter();
      try {
        await navigator.clipboard.writeText(txt);
        const old = btn.textContent;
        btn.textContent = "Copied!";
        setTimeout(() => (btn.textContent = old), 1600);
      } catch {
        btn.textContent = "Select text";
      }
    });
  }
  attachCopy(copyShaBtn, () => metaSha.textContent);
  attachCopy(modalCopySha, () => modalSha.textContent);

  // 9. Pre-Download Sheet Modal showing FULL APK Details + Initiating Download
  function openDownloadModal() {
    if (currentPhone.tier === "unsupported") return;
    const build = BUILDS[selectedTierId] || BUILDS.pro;

    modalBadge.className = `tier-pill ${build.id}`;
    modalBadge.textContent = build.badge;
    modalTitle.textContent = build.filename;
    modalDeviceNote.textContent = `Target device: ${currentPhone.name} (${currentPhone.modelCode}) · ${currentPhone.abi}`;

    modalSize.textContent = `${build.sizeLabel} (${build.bytesLabel})`;
    modalSdk.textContent = build.androidRange;
    modalAbi.textContent = build.abi;
    modalVer.textContent = `${build.version} (${build.versionCode})`;
    modalLibs.textContent = `${build.nativeLibsCount} · ${build.assetsCount}`;
    modalCam2.textContent = build.camera2Req;

    modalSha.textContent = build.sha256;
    modalCertSha.textContent = build.certSha256;
    modalVerifLi.textContent = build.verifiedNote;

    modalRealDownloadLink.href = build.url;
    modalRealDownloadLink.setAttribute("download", build.filename);
    modalDownloadStatus.textContent = `Build ready (${build.sizeLabel}) — review full APK details below, then click "Download APK Now".`;

    dlModal.classList.add("open");
    dlModal.setAttribute("aria-hidden", "false");
  }

  openDownloadBtn.addEventListener("click", openDownloadModal);
  function closeModal() {
    dlModal.classList.remove("open");
    dlModal.setAttribute("aria-hidden", "true");
  }
  modalCloseBtn.addEventListener("click", closeModal);
  dlModal.addEventListener("click", (e) => {
    if (e.target === dlModal) closeModal();
  });
  document.addEventListener("keydown", (e) => {
    if (e.key === "Escape" && dlModal.classList.contains("open")) closeModal();
  });

  function escapeHtml(s) {
    return String(s)
      .replace(/&/g, "&amp;")
      .replace(/</g, "&lt;")
      .replace(/>/g, "&gt;")
      .replace(/"/g, "&quot;");
  }

  // Initial Mount
  renderBrands();
  if (currentPhone) selectPhone(currentPhone, false);
})();
