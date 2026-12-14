.class public final Lcom/google/android/patch/cameralooks/TomteCameraSettings;
.super Ljava/lang/Object;


# direct methods
.method public static addPreferences(Landroidx/preference/PreferenceGroup;)V
    .locals 9

    if-nez p0, :cond_0

    return-void

    :cond_0
    invoke-static {p0}, Lcom/google/android/patch/cameralooks/TomteCameraSettings;->migrateRawPreference(Landroidx/preference/PreferenceGroup;)V

    invoke-static {p0}, Lcom/google/android/patch/cameralooks/TomteCameraSettings;->reserveSectionOrders(Landroidx/preference/PreferenceGroup;)V

    iget-object v0, p0, Landroidx/preference/Preference;->j:Landroid/content/Context;

    const-string v2, "pref_category_general"

    invoke-virtual {p0, v2}, Landroidx/preference/PreferenceGroup;->l(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v6

    check-cast v6, Landroidx/preference/PreferenceCategory;

    if-eqz v6, :cond_1

    new-instance v1, Landroidx/preference/ListPreference;

    invoke-direct {v1, v0}, Landroidx/preference/ListPreference;-><init>(Landroid/content/Context;)V

    const-string v2, "pref_camera_photo_viewer"

    const-string v3, "Photo viewer"

    const-string v4, "Choose the app that opens photos and videos from the camera thumbnail"

    const v5, 0x7f08033d

    invoke-static {v1, v2, v3, v4, v5}, Lcom/google/android/patch/cameralooks/TomteCameraSettings;->configure(Landroidx/preference/Preference;Ljava/lang/String;Ljava/lang/CharSequence;Ljava/lang/CharSequence;I)V

    invoke-static {v1}, Lcom/google/android/patch/cameralooks/TomtePhotoViewer;->populate(Landroidx/preference/ListPreference;)V

    invoke-virtual {v6, v1}, Landroidx/preference/PreferenceGroup;->ai(Landroidx/preference/Preference;)V

    :cond_1
    const-string v2, "pref_advanced_capture"

    invoke-virtual {p0, v2}, Landroidx/preference/PreferenceGroup;->l(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v6

    check-cast v6, Landroidx/preference/PreferenceCategory;

    if-nez v6, :cond_2

    const-string v2, "pref_category_general"

    invoke-virtual {p0, v2}, Landroidx/preference/PreferenceGroup;->l(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v6

    check-cast v6, Landroidx/preference/PreferenceCategory;

    if-eqz v6, :cond_3

    :cond_2
    new-instance v1, Landroidx/preference/SwitchPreferenceCompat;

    invoke-direct {v1, v0}, Landroidx/preference/SwitchPreferenceCompat;-><init>(Landroid/content/Context;)V

    const-string v2, "pref_camera_max_brightness_key"

    const-string v3, "Max display brightness"

    const-string v4, "Set display backlight to 100% in viewfinder for accurate low-light exposure preview"

    const v5, 0x7f0802bc

    invoke-static {v1, v2, v3, v4, v5}, Lcom/google/android/patch/cameralooks/TomteCameraSettings;->configure(Landroidx/preference/Preference;Ljava/lang/String;Ljava/lang/CharSequence;Ljava/lang/CharSequence;I)V

    sget-object v2, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    iput-object v2, v1, Landroidx/preference/Preference;->v:Ljava/lang/Object;

    invoke-virtual {v6, v1}, Landroidx/preference/PreferenceGroup;->ai(Landroidx/preference/Preference;)V

    const/4 v2, 0x3

    invoke-virtual {v1, v2}, Landroidx/preference/Preference;->L(I)V

    :cond_3
    new-instance v6, Landroidx/preference/PreferenceCategory;

    invoke-direct {v6, v0}, Landroidx/preference/PreferenceCategory;-><init>(Landroid/content/Context;)V

    const-string v2, "pref_category_advanced_settings"

    invoke-virtual {v6, v2}, Landroidx/preference/Preference;->J(Ljava/lang/String;)V

    const-string v2, "Advanced photo settings"

    invoke-virtual {v6, v2}, Landroidx/preference/Preference;->P(Ljava/lang/CharSequence;)V

    const-string v2, "pref_category_resolution_camera"

    const/4 v3, 0x1

    invoke-static {p0, v2, v3}, Lcom/google/android/patch/cameralooks/TomteCameraSettings;->orderAfter(Landroidx/preference/PreferenceGroup;Ljava/lang/CharSequence;I)I

    move-result v2

    invoke-virtual {v6, v2}, Landroidx/preference/Preference;->L(I)V

    invoke-virtual {p0, v6}, Landroidx/preference/PreferenceGroup;->ai(Landroidx/preference/Preference;)V

    invoke-static {v6}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->addLutManagerPreference(Landroidx/preference/PreferenceCategory;)V

    new-instance v1, Lcom/google/android/apps/camera/ui/preference/ListWithDescriptionsPreferenceCompat;

    invoke-direct {v1, v0}, Lcom/google/android/apps/camera/ui/preference/ListWithDescriptionsPreferenceCompat;-><init>(Landroid/content/Context;)V

    const-string v2, "pref_camera_jpeg_quality_key"

    const-string v3, "JPEG Quality"

    const-string v4, "%s"

    const v5, 0x7f080310

    invoke-static {v1, v2, v3, v4, v5}, Lcom/google/android/patch/cameralooks/TomteCameraSettings;->configure(Landroidx/preference/Preference;Ljava/lang/String;Ljava/lang/CharSequence;Ljava/lang/CharSequence;I)V

    const-string v2, "Maximum (100%)"

    const-string v3, "High (98%)"

    const-string v4, "Camera default (95%)"

    filled-new-array {v2, v3, v4}, [Ljava/lang/CharSequence;

    move-result-object v2

    iput-object v2, v1, Landroidx/preference/ListPreference;->g:[Ljava/lang/CharSequence;

    const-string v2, "100"

    const-string v3, "98"

    const-string v4, "95"

    filled-new-array {v2, v3, v4}, [Ljava/lang/CharSequence;

    move-result-object v2

    iput-object v2, v1, Landroidx/preference/ListPreference;->h:[Ljava/lang/CharSequence;

    const-string v2, "Keeps the most detail and uses the most storage."

    const-string v3, "Keeps more detail with a smaller file than Maximum."

    const-string v4, "Uses the camera\u2019s usual JPEG settings."

    filled-new-array {v2, v3, v4}, [Ljava/lang/CharSequence;

    move-result-object v2

    iput-object v2, v1, Lcom/google/android/apps/camera/ui/preference/ListWithDescriptionsPreferenceCompat;->E:[Ljava/lang/CharSequence;

    const-string v2, "100"

    iput-object v2, v1, Landroidx/preference/Preference;->v:Ljava/lang/Object;

    invoke-virtual {v6, v1}, Landroidx/preference/PreferenceGroup;->ai(Landroidx/preference/Preference;)V

    new-instance v1, Lcom/google/android/apps/camera/ui/preference/ListWithDescriptionsPreferenceCompat;

    invoke-direct {v1, v0}, Lcom/google/android/apps/camera/ui/preference/ListWithDescriptionsPreferenceCompat;-><init>(Landroid/content/Context;)V

    const-string v2, "pref_camera_noise_reduction_key"

    const-string v3, "Photo noise reduction"

    const-string v4, "%s"

    const v5, 0x7f080368

    invoke-static {v1, v2, v3, v4, v5}, Lcom/google/android/patch/cameralooks/TomteCameraSettings;->configure(Landroidx/preference/Preference;Ljava/lang/String;Ljava/lang/CharSequence;Ljava/lang/CharSequence;I)V

    const-string v2, "Camera default"

    const-string v3, "Light"

    const-string v4, "Off"

    filled-new-array {v2, v3, v4}, [Ljava/lang/CharSequence;

    move-result-object v2

    iput-object v2, v1, Landroidx/preference/ListPreference;->g:[Ljava/lang/CharSequence;

    const-string v2, "stock"

    const-string v3, "minimal"

    const-string v4, "off"

    filled-new-array {v2, v3, v4}, [Ljava/lang/CharSequence;

    move-result-object v2

    iput-object v2, v1, Landroidx/preference/ListPreference;->h:[Ljava/lang/CharSequence;

    const-string v2, "Uses the camera\u2019s usual smoothing."

    const-string v3, "Gently smooths noise in flat areas of saved photos while preserving edges."

    const-string v4, "Keeps more texture. Noise may be more visible, especially in low light."

    filled-new-array {v2, v3, v4}, [Ljava/lang/CharSequence;

    move-result-object v2

    iput-object v2, v1, Lcom/google/android/apps/camera/ui/preference/ListWithDescriptionsPreferenceCompat;->E:[Ljava/lang/CharSequence;

    const-string v2, "stock"

    iput-object v2, v1, Landroidx/preference/Preference;->v:Ljava/lang/Object;

    invoke-virtual {v6, v1}, Landroidx/preference/PreferenceGroup;->ai(Landroidx/preference/Preference;)V

    new-instance v1, Lcom/google/android/apps/camera/ui/preference/ListWithDescriptionsPreferenceCompat;

    invoke-direct {v1, v0}, Lcom/google/android/apps/camera/ui/preference/ListWithDescriptionsPreferenceCompat;-><init>(Landroid/content/Context;)V

    const-string v2, "pref_camera_sharpness_key"

    const-string v3, "Photo sharpness"

    const-string v4, "%s"

    const v5, 0x7f0802df

    invoke-static {v1, v2, v3, v4, v5}, Lcom/google/android/patch/cameralooks/TomteCameraSettings;->configure(Landroidx/preference/Preference;Ljava/lang/String;Ljava/lang/CharSequence;Ljava/lang/CharSequence;I)V

    const-string v2, "Camera default"

    const-string v3, "Natural"

    const-string v4, "Soft"

    filled-new-array {v2, v3, v4}, [Ljava/lang/CharSequence;

    move-result-object v2

    iput-object v2, v1, Landroidx/preference/ListPreference;->g:[Ljava/lang/CharSequence;

    const-string v2, "standard"

    const-string v3, "natural"

    const-string v4, "soft"

    filled-new-array {v2, v3, v4}, [Ljava/lang/CharSequence;

    move-result-object v2

    iput-object v2, v1, Landroidx/preference/ListPreference;->h:[Ljava/lang/CharSequence;

    const-string v2, "Uses the camera\u2019s usual sharpening."

    const-string v3, "Softens hard outlines slightly."

    const-string v4, "Softens hard outlines for a gentler look."

    filled-new-array {v2, v3, v4}, [Ljava/lang/CharSequence;

    move-result-object v2

    iput-object v2, v1, Lcom/google/android/apps/camera/ui/preference/ListWithDescriptionsPreferenceCompat;->E:[Ljava/lang/CharSequence;

    const-string v2, "standard"

    iput-object v2, v1, Landroidx/preference/Preference;->v:Ljava/lang/Object;

    invoke-virtual {v6, v1}, Landroidx/preference/PreferenceGroup;->ai(Landroidx/preference/Preference;)V

    new-instance v1, Landroidx/preference/SwitchPreferenceCompat;

    invoke-direct {v1, v0}, Landroidx/preference/SwitchPreferenceCompat;-><init>(Landroid/content/Context;)V

    const-string v2, "pref_camera_focal_length_cycling_key"

    const-string v3, "More zoom choices at 1\u00d7"

    const-string v4, "Tap 1\u00d7 again to switch between three framings (24, 28, and 35 mm)."

    const v5, 0x7f08033c

    invoke-static {v1, v2, v3, v4, v5}, Lcom/google/android/patch/cameralooks/TomteCameraSettings;->configure(Landroidx/preference/Preference;Ljava/lang/String;Ljava/lang/CharSequence;Ljava/lang/CharSequence;I)V

    sget-object v2, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    iput-object v2, v1, Landroidx/preference/Preference;->v:Ljava/lang/Object;

    invoke-virtual {v6, v1}, Landroidx/preference/PreferenceGroup;->ai(Landroidx/preference/Preference;)V

    new-instance v1, Landroidx/preference/SwitchPreferenceCompat;

    invoke-direct {v1, v0}, Landroidx/preference/SwitchPreferenceCompat;-><init>(Landroid/content/Context;)V

    const-string v2, "pref_camera_raw_compression_key"

    const-string v3, "Uncompressed RAW"

    const-string v4, "Saves larger, uncompressed DNG files when on and smaller, compressed files when off. Applies when RAW capture is enabled."

    const v5, 0x7f080340

    invoke-static {v1, v2, v3, v4, v5}, Lcom/google/android/patch/cameralooks/TomteCameraSettings;->configure(Landroidx/preference/Preference;Ljava/lang/String;Ljava/lang/CharSequence;Ljava/lang/CharSequence;I)V

    sget-object v2, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    iput-object v2, v1, Landroidx/preference/Preference;->v:Ljava/lang/Object;

    invoke-virtual {v6, v1}, Landroidx/preference/PreferenceGroup;->ai(Landroidx/preference/Preference;)V

    new-instance v1, Landroidx/preference/SwitchPreferenceCompat;

    invoke-direct {v1, v0}, Landroidx/preference/SwitchPreferenceCompat;-><init>(Landroid/content/Context;)V

    const-string v2, "pref_camera_raw_separate_folder_key"

    const-string v3, "Separate folder for RAW photos"

    const-string v4, "Saves RAW photos in Pictures/Raw so you can manage them separately."

    const v5, 0x7f080340

    invoke-static {v1, v2, v3, v4, v5}, Lcom/google/android/patch/cameralooks/TomteCameraSettings;->configure(Landroidx/preference/Preference;Ljava/lang/String;Ljava/lang/CharSequence;Ljava/lang/CharSequence;I)V

    sget-object v2, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    iput-object v2, v1, Landroidx/preference/Preference;->v:Ljava/lang/Object;

    invoke-virtual {v6, v1}, Landroidx/preference/PreferenceGroup;->ai(Landroidx/preference/Preference;)V

    new-instance v6, Landroidx/preference/PreferenceCategory;

    invoke-direct {v6, v0}, Landroidx/preference/PreferenceCategory;-><init>(Landroid/content/Context;)V

    const-string v2, "pref_category_advanced_video"

    invoke-virtual {v6, v2}, Landroidx/preference/Preference;->J(Ljava/lang/String;)V

    const-string v2, "Advanced video settings"

    invoke-virtual {v6, v2}, Landroidx/preference/Preference;->P(Ljava/lang/CharSequence;)V

    const-string v2, "pref_category_resolution_video"

    const/4 v3, 0x1

    invoke-static {p0, v2, v3}, Lcom/google/android/patch/cameralooks/TomteCameraSettings;->orderAfter(Landroidx/preference/PreferenceGroup;Ljava/lang/CharSequence;I)I

    move-result v2

    invoke-virtual {v6, v2}, Landroidx/preference/Preference;->L(I)V

    invoke-virtual {p0, v6}, Landroidx/preference/PreferenceGroup;->ai(Landroidx/preference/Preference;)V

    new-instance v1, Lcom/google/android/apps/camera/ui/preference/ListWithDescriptionsPreferenceCompat;

    invoke-direct {v1, v0}, Lcom/google/android/apps/camera/ui/preference/ListWithDescriptionsPreferenceCompat;-><init>(Landroid/content/Context;)V

    const-string v2, "pref_video_sharpness_key"

    const-string v3, "Video sharpness"

    const-string v4, "%s"

    const v5, 0x7f0802df

    invoke-static {v1, v2, v3, v4, v5}, Lcom/google/android/patch/cameralooks/TomteCameraSettings;->configure(Landroidx/preference/Preference;Ljava/lang/String;Ljava/lang/CharSequence;Ljava/lang/CharSequence;I)V

    const-string v2, "Camera default"

    const-string v3, "Fast"

    const-string v4, "Off"

    filled-new-array {v2, v3, v4}, [Ljava/lang/CharSequence;

    move-result-object v2

    iput-object v2, v1, Landroidx/preference/ListPreference;->g:[Ljava/lang/CharSequence;

    const-string v2, "stock"

    const-string v3, "reduced"

    const-string v4, "off"

    filled-new-array {v2, v3, v4}, [Ljava/lang/CharSequence;

    move-result-object v2

    iput-object v2, v1, Landroidx/preference/ListPreference;->h:[Ljava/lang/CharSequence;

    const-string v2, "Uses the camera\u2019s usual sharpening."

    const-string v3, "Uses the camera\u2019s faster sharpening mode."

    const-string v4, "Turns off added sharpening where supported."

    filled-new-array {v2, v3, v4}, [Ljava/lang/CharSequence;

    move-result-object v2

    iput-object v2, v1, Lcom/google/android/apps/camera/ui/preference/ListWithDescriptionsPreferenceCompat;->E:[Ljava/lang/CharSequence;

    const-string v2, "stock"

    iput-object v2, v1, Landroidx/preference/Preference;->v:Ljava/lang/Object;

    invoke-virtual {v6, v1}, Landroidx/preference/PreferenceGroup;->ai(Landroidx/preference/Preference;)V

    new-instance v1, Lcom/google/android/apps/camera/ui/preference/ListWithDescriptionsPreferenceCompat;

    invoke-direct {v1, v0}, Lcom/google/android/apps/camera/ui/preference/ListWithDescriptionsPreferenceCompat;-><init>(Landroid/content/Context;)V

    const-string v2, "pref_video_noise_reduction_key"

    const-string v3, "Video noise reduction"

    const-string v4, "%s"

    const v5, 0x7f080368

    invoke-static {v1, v2, v3, v4, v5}, Lcom/google/android/patch/cameralooks/TomteCameraSettings;->configure(Landroidx/preference/Preference;Ljava/lang/String;Ljava/lang/CharSequence;Ljava/lang/CharSequence;I)V

    const-string v2, "Camera default"

    const-string v3, "Fast"

    const-string v4, "Off"

    filled-new-array {v2, v3, v4}, [Ljava/lang/CharSequence;

    move-result-object v2

    iput-object v2, v1, Landroidx/preference/ListPreference;->g:[Ljava/lang/CharSequence;

    const-string v2, "stock"

    const-string v3, "minimal"

    const-string v4, "off"

    filled-new-array {v2, v3, v4}, [Ljava/lang/CharSequence;

    move-result-object v2

    iput-object v2, v1, Landroidx/preference/ListPreference;->h:[Ljava/lang/CharSequence;

    const-string v2, "Uses the camera\u2019s usual smoothing."

    const-string v3, "Uses the camera\u2019s faster smoothing mode."

    const-string v4, "Turns off added smoothing where supported. Grain may be more visible."

    filled-new-array {v2, v3, v4}, [Ljava/lang/CharSequence;

    move-result-object v2

    iput-object v2, v1, Lcom/google/android/apps/camera/ui/preference/ListWithDescriptionsPreferenceCompat;->E:[Ljava/lang/CharSequence;

    const-string v2, "stock"

    iput-object v2, v1, Landroidx/preference/Preference;->v:Ljava/lang/Object;

    invoke-virtual {v6, v1}, Landroidx/preference/PreferenceGroup;->ai(Landroidx/preference/Preference;)V

    new-instance v1, Lcom/google/android/apps/camera/ui/preference/ListWithDescriptionsPreferenceCompat;

    invoke-direct {v1, v0}, Lcom/google/android/apps/camera/ui/preference/ListWithDescriptionsPreferenceCompat;-><init>(Landroid/content/Context;)V

    const-string v2, "pref_video_bitrate_key"

    const-string v3, "Video quality"

    const-string v4, "%s"

    const v5, 0x7f080384

    invoke-static {v1, v2, v3, v4, v5}, Lcom/google/android/patch/cameralooks/TomteCameraSettings;->configure(Landroidx/preference/Preference;Ljava/lang/String;Ljava/lang/CharSequence;Ljava/lang/CharSequence;I)V

    const-string v2, "Camera default"

    const-string v3, "High"

    const-string v4, "Ultra"

    filled-new-array {v2, v3, v4}, [Ljava/lang/CharSequence;

    move-result-object v2

    iput-object v2, v1, Landroidx/preference/ListPreference;->g:[Ljava/lang/CharSequence;

    const-string v2, "stock"

    const-string v3, "high"

    const-string v4, "ultra"

    filled-new-array {v2, v3, v4}, [Ljava/lang/CharSequence;

    move-result-object v2

    iput-object v2, v1, Landroidx/preference/ListPreference;->h:[Ljava/lang/CharSequence;

    const-string v2, "Uses the camera\u2019s usual recording quality and file size."

    const-string v3, "Keeps more detail in motion and uses more storage."

    const-string v4, "Uses the highest available quality setting and the most storage."

    filled-new-array {v2, v3, v4}, [Ljava/lang/CharSequence;

    move-result-object v2

    iput-object v2, v1, Lcom/google/android/apps/camera/ui/preference/ListWithDescriptionsPreferenceCompat;->E:[Ljava/lang/CharSequence;

    const-string v2, "stock"

    iput-object v2, v1, Landroidx/preference/Preference;->v:Ljava/lang/Object;

    invoke-virtual {v6, v1}, Landroidx/preference/PreferenceGroup;->ai(Landroidx/preference/Preference;)V

    new-instance v1, Lcom/google/android/apps/camera/ui/preference/ListWithDescriptionsPreferenceCompat;

    invoke-direct {v1, v0}, Lcom/google/android/apps/camera/ui/preference/ListWithDescriptionsPreferenceCompat;-><init>(Landroid/content/Context;)V

    const-string v2, "pref_video_stabilization_mode_key"

    const-string v3, "Video stabilization"

    const-string v4, "%s"

    const v5, 0x7f080382

    invoke-static {v1, v2, v3, v4, v5}, Lcom/google/android/patch/cameralooks/TomteCameraSettings;->configure(Landroidx/preference/Preference;Ljava/lang/String;Ljava/lang/CharSequence;Ljava/lang/CharSequence;I)V

    const-string v2, "Camera default"

    const-string v3, "Lens only"

    const-string v4, "Off"

    filled-new-array {v2, v3, v4}, [Ljava/lang/CharSequence;

    move-result-object v2

    iput-object v2, v1, Landroidx/preference/ListPreference;->g:[Ljava/lang/CharSequence;

    const-string v2, "standard"

    const-string v3, "ois_only"

    const-string v4, "off"

    filled-new-array {v2, v3, v4}, [Ljava/lang/CharSequence;

    move-result-object v2

    iput-object v2, v1, Landroidx/preference/ListPreference;->h:[Ljava/lang/CharSequence;

    const-string v2, "Uses the stabilization mode selected in the camera."

    const-string v3, "Uses the lens to reduce shake where supported."

    const-string v4, "Turns off shake reduction where supported."

    filled-new-array {v2, v3, v4}, [Ljava/lang/CharSequence;

    move-result-object v2

    iput-object v2, v1, Lcom/google/android/apps/camera/ui/preference/ListWithDescriptionsPreferenceCompat;->E:[Ljava/lang/CharSequence;

    const-string v2, "standard"

    iput-object v2, v1, Landroidx/preference/Preference;->v:Ljava/lang/Object;

    invoke-virtual {v6, v1}, Landroidx/preference/PreferenceGroup;->ai(Landroidx/preference/Preference;)V

    new-instance v6, Landroidx/preference/PreferenceCategory;

    invoke-direct {v6, v0}, Landroidx/preference/PreferenceCategory;-><init>(Landroid/content/Context;)V

    const-string v2, "pref_category_photo_timestamp"

    invoke-virtual {v6, v2}, Landroidx/preference/Preference;->J(Ljava/lang/String;)V

    const-string v2, ""

    invoke-virtual {v6, v2}, Landroidx/preference/Preference;->P(Ljava/lang/CharSequence;)V

    const-string v2, "pref_category_resolution_camera"

    const/4 v3, 0x2

    invoke-static {p0, v2, v3}, Lcom/google/android/patch/cameralooks/TomteCameraSettings;->orderAfter(Landroidx/preference/PreferenceGroup;Ljava/lang/CharSequence;I)I

    move-result v2

    invoke-virtual {v6, v2}, Landroidx/preference/Preference;->L(I)V

    invoke-virtual {p0, v6}, Landroidx/preference/PreferenceGroup;->ai(Landroidx/preference/Preference;)V

    new-instance v1, Landroidx/preference/SwitchPreferenceCompat;

    invoke-direct {v1, v0}, Landroidx/preference/SwitchPreferenceCompat;-><init>(Landroid/content/Context;)V

    const-string v2, "pref_camera_timestamp_enabled_key"

    const-string v3, "Photo timestamp"

    const-string v4, "Stamp saved photos with the details you choose"

    const v5, 0x7f08033c

    invoke-static {v1, v2, v3, v4, v5}, Lcom/google/android/patch/cameralooks/TomteCameraSettings;->configure(Landroidx/preference/Preference;Ljava/lang/String;Ljava/lang/CharSequence;Ljava/lang/CharSequence;I)V

    sget-object v2, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    iput-object v2, v1, Landroidx/preference/Preference;->v:Ljava/lang/Object;

    invoke-virtual {v6, v1}, Landroidx/preference/PreferenceGroup;->ai(Landroidx/preference/Preference;)V

    move-object v7, v1

    const/4 v8, 0x4

    new-array v8, v8, [Landroidx/preference/Preference;

    new-instance v1, Landroidx/preference/SwitchPreferenceCompat;

    invoke-direct {v1, v0}, Landroidx/preference/SwitchPreferenceCompat;-><init>(Landroid/content/Context;)V

    const-string v2, "pref_camera_timestamp_model_key"

    const-string v3, "Phone model"

    const-string v4, ""

    const v5, 0x7f08054d

    invoke-static {v1, v2, v3, v4, v5}, Lcom/google/android/patch/cameralooks/TomteCameraSettings;->configure(Landroidx/preference/Preference;Ljava/lang/String;Ljava/lang/CharSequence;Ljava/lang/CharSequence;I)V

    sget-object v2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    iput-object v2, v1, Landroidx/preference/Preference;->v:Ljava/lang/Object;

    invoke-virtual {v6, v1}, Landroidx/preference/PreferenceGroup;->ai(Landroidx/preference/Preference;)V

    const/4 v2, 0x0

    aput-object v1, v8, v2

    new-instance v1, Landroidx/preference/SwitchPreferenceCompat;

    invoke-direct {v1, v0}, Landroidx/preference/SwitchPreferenceCompat;-><init>(Landroid/content/Context;)V

    const-string v2, "pref_camera_timestamp_date_key"

    const-string v3, "Date"

    const-string v4, ""

    const v5, 0x7f0806a8

    invoke-static {v1, v2, v3, v4, v5}, Lcom/google/android/patch/cameralooks/TomteCameraSettings;->configure(Landroidx/preference/Preference;Ljava/lang/String;Ljava/lang/CharSequence;Ljava/lang/CharSequence;I)V

    sget-object v2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    iput-object v2, v1, Landroidx/preference/Preference;->v:Ljava/lang/Object;

    invoke-virtual {v6, v1}, Landroidx/preference/PreferenceGroup;->ai(Landroidx/preference/Preference;)V

    const/4 v2, 0x1

    aput-object v1, v8, v2

    new-instance v1, Landroidx/preference/SwitchPreferenceCompat;

    invoke-direct {v1, v0}, Landroidx/preference/SwitchPreferenceCompat;-><init>(Landroid/content/Context;)V

    const-string v2, "pref_camera_timestamp_time_key"

    const-string v3, "Time"

    const-string v4, ""

    const v5, 0x7f080378

    invoke-static {v1, v2, v3, v4, v5}, Lcom/google/android/patch/cameralooks/TomteCameraSettings;->configure(Landroidx/preference/Preference;Ljava/lang/String;Ljava/lang/CharSequence;Ljava/lang/CharSequence;I)V

    sget-object v2, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    iput-object v2, v1, Landroidx/preference/Preference;->v:Ljava/lang/Object;

    invoke-virtual {v6, v1}, Landroidx/preference/PreferenceGroup;->ai(Landroidx/preference/Preference;)V

    const/4 v2, 0x2

    aput-object v1, v8, v2

    new-instance v1, Landroidx/preference/SwitchPreferenceCompat;

    invoke-direct {v1, v0}, Landroidx/preference/SwitchPreferenceCompat;-><init>(Landroid/content/Context;)V

    const-string v2, "pref_camera_timestamp_look_key"

    const-string v3, "Look name"

    const-string v4, ""

    const v5, 0x7f0802d5

    invoke-static {v1, v2, v3, v4, v5}, Lcom/google/android/patch/cameralooks/TomteCameraSettings;->configure(Landroidx/preference/Preference;Ljava/lang/String;Ljava/lang/CharSequence;Ljava/lang/CharSequence;I)V

    sget-object v2, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    iput-object v2, v1, Landroidx/preference/Preference;->v:Ljava/lang/Object;

    invoke-virtual {v6, v1}, Landroidx/preference/PreferenceGroup;->ai(Landroidx/preference/Preference;)V

    const/4 v2, 0x3

    aput-object v1, v8, v2

    new-instance v1, Lcom/google/android/patch/cameralooks/TomteTimestampVisibility;

    invoke-direct {v1, v8}, Lcom/google/android/patch/cameralooks/TomteTimestampVisibility;-><init>([Landroidx/preference/Preference;)V

    invoke-virtual {v7, v1}, Landroidx/preference/Preference;->K(Lgdx;)V

    iget-boolean v2, v7, Landroidx/preference/TwoStatePreference;->a:Z

    invoke-virtual {v1, v2}, Lcom/google/android/patch/cameralooks/TomteTimestampVisibility;->show(Z)V

    const-string v2, "pref_category_help_and_feedback"

    invoke-virtual {p0, v2}, Landroidx/preference/PreferenceGroup;->l(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v6

    check-cast v6, Landroidx/preference/PreferenceCategory;

    if-nez v6, :cond_4

    new-instance v6, Landroidx/preference/PreferenceCategory;

    invoke-direct {v6, v0}, Landroidx/preference/PreferenceCategory;-><init>(Landroid/content/Context;)V

    :cond_4
    const-string v2, "pref_launch_help"

    invoke-static {v6, v2}, Lcom/google/android/patch/cameralooks/TomteCameraSettings;->removeRow(Landroidx/preference/PreferenceGroup;Ljava/lang/CharSequence;)V

    const-string v2, "pref_launch_feedback"

    invoke-static {v6, v2}, Lcom/google/android/patch/cameralooks/TomteCameraSettings;->removeRow(Landroidx/preference/PreferenceGroup;Ljava/lang/CharSequence;)V

    const-string v2, "pref_category_about"

    invoke-virtual {v6, v2}, Landroidx/preference/Preference;->J(Ljava/lang/String;)V

    const-string v2, "About"

    invoke-virtual {v6, v2}, Landroidx/preference/Preference;->P(Ljava/lang/CharSequence;)V

    const v2, 0x7ffffffe

    invoke-virtual {v6, v2}, Landroidx/preference/Preference;->L(I)V

    const/4 v2, 0x1

    invoke-virtual {v6, v2}, Landroidx/preference/Preference;->Q(Z)V

    invoke-virtual {p0, v6}, Landroidx/preference/PreferenceGroup;->ai(Landroidx/preference/Preference;)V

    new-instance v1, Landroidx/preference/Preference;

    invoke-direct {v1, v0}, Landroidx/preference/Preference;-><init>(Landroid/content/Context;)V

    const-string v2, "pref_about_key"

    const-string v3, "Pixel Camera"

    const-string v4, "version 11.3.038.1025013078.20 (v1.1.6)"

    const v5, 0x7f0805d2

    invoke-static {v1, v2, v3, v4, v5}, Lcom/google/android/patch/cameralooks/TomteCameraSettings;->configure(Landroidx/preference/Preference;Ljava/lang/String;Ljava/lang/CharSequence;Ljava/lang/CharSequence;I)V

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroidx/preference/Preference;->L(I)V

    invoke-virtual {v6, v1}, Landroidx/preference/PreferenceGroup;->ai(Landroidx/preference/Preference;)V

    return-void
.end method

.method private static configure(Landroidx/preference/Preference;Ljava/lang/String;Ljava/lang/CharSequence;Ljava/lang/CharSequence;I)V
    .locals 4

    invoke-virtual {p0, p1}, Landroidx/preference/Preference;->J(Ljava/lang/String;)V

    invoke-virtual {p0, p2}, Landroidx/preference/Preference;->P(Ljava/lang/CharSequence;)V

    invoke-virtual {p0, p3}, Landroidx/preference/Preference;->n(Ljava/lang/CharSequence;)V

    invoke-virtual {p0, p4}, Landroidx/preference/Preference;->H(I)V

    invoke-virtual {p0}, Landroidx/preference/Preference;->r()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    iget-object v2, p0, Landroidx/preference/Preference;->j:Landroid/content/Context;

    const v3, 0x1010429

    filled-new-array {v3}, [I

    move-result-object v1

    invoke-virtual {v2, v1}, Landroid/content/Context;->obtainStyledAttributes([I)Landroid/content/res/TypedArray;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/content/res/TypedArray;->getColorStateList(I)Landroid/content/res/ColorStateList;

    move-result-object v1

    invoke-virtual {v2}, Landroid/content/res/TypedArray;->recycle()V

    if-eqz v1, :cond_0

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/Drawable;->setTintList(Landroid/content/res/ColorStateList;)V

    :cond_0
    return-void
.end method

.method private static migrateBoolPref(Landroid/content/SharedPreferences;Ljava/lang/String;)V
    .locals 2

    invoke-interface {p0}, Landroid/content/SharedPreferences;->getAll()Ljava/util/Map;

    move-result-object v0

    if-eqz v0, :cond_4

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_4

    instance-of v1, v0, Ljava/lang/Boolean;

    if-nez v1, :cond_4

    instance-of v1, v0, Ljava/lang/String;

    if-eqz v1, :cond_0

    check-cast v0, Ljava/lang/String;

    const-string v1, "1"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, "true"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, "uncompressed"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1

    goto :goto_0

    :cond_0
    instance-of v1, v0, Ljava/lang/Number;

    if-eqz v1, :cond_3

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    if-eqz v0, :cond_2

    :cond_1
    const/4 v0, 0x1

    goto :goto_1

    :cond_2
    :goto_0
    const/4 v0, 0x0

    :goto_1
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1, p1, v0}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void

    :cond_3
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1, p1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    :cond_4
    return-void
.end method

.method private static migrateRawPreference(Landroidx/preference/PreferenceGroup;)V
    .locals 2

    iget-object v0, p0, Landroidx/preference/Preference;->k:Lgep;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lgep;->d()Landroid/content/SharedPreferences;

    move-result-object v0

    if-eqz v0, :cond_0

    const-string v1, "pref_camera_raw_compression_key"

    invoke-static {v0, v1}, Lcom/google/android/patch/cameralooks/TomteCameraSettings;->migrateBoolPref(Landroid/content/SharedPreferences;Ljava/lang/String;)V

    const-string v1, "pref_camera_max_brightness_key"

    invoke-static {v0, v1}, Lcom/google/android/patch/cameralooks/TomteCameraSettings;->migrateBoolPref(Landroid/content/SharedPreferences;Ljava/lang/String;)V

    const-string v1, "pref_camera_focal_length_cycling_key"

    invoke-static {v0, v1}, Lcom/google/android/patch/cameralooks/TomteCameraSettings;->migrateBoolPref(Landroid/content/SharedPreferences;Ljava/lang/String;)V

    const-string v1, "pref_camera_raw_separate_folder_key"

    invoke-static {v0, v1}, Lcom/google/android/patch/cameralooks/TomteCameraSettings;->migrateBoolPref(Landroid/content/SharedPreferences;Ljava/lang/String;)V

    const-string v1, "pref_camera_timestamp_enabled_key"

    invoke-static {v0, v1}, Lcom/google/android/patch/cameralooks/TomteCameraSettings;->migrateBoolPref(Landroid/content/SharedPreferences;Ljava/lang/String;)V

    const-string v1, "pref_camera_timestamp_model_key"

    invoke-static {v0, v1}, Lcom/google/android/patch/cameralooks/TomteCameraSettings;->migrateBoolPref(Landroid/content/SharedPreferences;Ljava/lang/String;)V

    const-string v1, "pref_camera_timestamp_date_key"

    invoke-static {v0, v1}, Lcom/google/android/patch/cameralooks/TomteCameraSettings;->migrateBoolPref(Landroid/content/SharedPreferences;Ljava/lang/String;)V

    const-string v1, "pref_camera_timestamp_time_key"

    invoke-static {v0, v1}, Lcom/google/android/patch/cameralooks/TomteCameraSettings;->migrateBoolPref(Landroid/content/SharedPreferences;Ljava/lang/String;)V

    const-string v1, "pref_camera_timestamp_look_key"

    invoke-static {v0, v1}, Lcom/google/android/patch/cameralooks/TomteCameraSettings;->migrateBoolPref(Landroid/content/SharedPreferences;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method private static orderAfter(Landroidx/preference/PreferenceGroup;Ljava/lang/CharSequence;I)I
    .locals 1

    invoke-virtual {p0, p1}, Landroidx/preference/PreferenceGroup;->l(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v0

    if-eqz v0, :cond_0

    iget v0, v0, Landroidx/preference/Preference;->p:I

    add-int/2addr p2, v0

    return p2

    :cond_0
    const v0, 0x7ffffff8

    add-int/2addr p2, v0

    return p2
.end method

.method private static removeRow(Landroidx/preference/PreferenceGroup;Ljava/lang/CharSequence;)V
    .locals 1

    invoke-virtual {p0, p1}, Landroidx/preference/PreferenceGroup;->l(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {p0, v0}, Landroidx/preference/PreferenceGroup;->ag(Landroidx/preference/Preference;)Z

    :cond_0
    return-void
.end method

.method private static reserveSectionOrders(Landroidx/preference/PreferenceGroup;)V
    .locals 5

    iget-object v0, p0, Landroidx/preference/PreferenceGroup;->b:Ljava/util/List;

    invoke-static {v0}, Ljava/util/Collections;->sort(Ljava/util/List;)V

    const/4 v1, 0x0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    :goto_0
    if-ge v1, v2, :cond_0

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroidx/preference/Preference;

    shl-int/lit8 v4, v1, 0x2

    invoke-virtual {v3, v4}, Landroidx/preference/Preference;->L(I)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public static restartForTuning(Landroidx/preference/Preference;)V
    .locals 3

    iget-object v0, p0, Landroidx/preference/Preference;->r:Ljava/lang/String;

    const-string v1, "pref_camera_noise_reduction_key"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    const-string v1, "pref_camera_sharpness_key"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    const-string v1, "pref_video_sharpness_key"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    const-string v1, "pref_video_noise_reduction_key"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    const-string v1, "pref_video_bitrate_key"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    const-string v1, "pref_video_stabilization_mode_key"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Landroidx/preference/Preference;->j:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "com.android.camera.CameraLauncher"

    new-instance p0, Landroid/content/ComponentName;

    invoke-direct {p0, v1, v2}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {p0}, Landroid/content/Intent;->makeRestartActivityTask(Landroid/content/ComponentName;)Landroid/content/Intent;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    return-void
.end method
