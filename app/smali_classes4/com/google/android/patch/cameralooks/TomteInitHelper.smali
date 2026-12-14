.class public Lcom/google/android/patch/cameralooks/TomteInitHelper;
.super Ljava/lang/Object;


# static fields
.field private static final captureLookByRequest:Ljava/util/Map;

.field public static volatile lastExposureTimeNs:J

.field public static sAppContext:Landroid/content/Context;

.field public static sCurrentActivity:Ljava/lang/ref/WeakReference;

.field public static volatile sCurrentModeOrdinal:I

.field public static sCustomLookObjects:[Lqym;

.field private static sDefaultFineTuneSharpness:F

.field public static sFineTuneContrast:F

.field public static volatile sFineTuneGrain:F

.field public static sFineTuneHighlights:F

.field public static sFineTuneShadows:F

.field public static volatile sFineTuneSharpness:F

.field public static sFineTuneTint:F

.field public static sFineTuneVibrance:F

.field public static sFineTuneWarmth:F

.field public static sHasCustomColor:Z

.field public static sHasCustomDetail:Z

.field public static sHasCustomTone:Z

.field public static volatile sIsFrontCamera:Z

.field public static sLastSelectedLook:Lqym;

.field private static volatile sLookChangeInProgress:Z

.field public static sLookManagerRef:Ljava/lang/ref/WeakReference;

.field public static volatile sSelectedLookId:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/4 v0, -0x1

    sput v0, Lcom/google/android/patch/cameralooks/TomteInitHelper;->sSelectedLookId:I

    const/high16 v0, 0x3f800000    # 1.0f

    sput v0, Lcom/google/android/patch/cameralooks/TomteInitHelper;->sFineTuneSharpness:F

    sput v0, Lcom/google/android/patch/cameralooks/TomteInitHelper;->sDefaultFineTuneSharpness:F

    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    invoke-static {v0}, Ljava/util/Collections;->synchronizedMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v0

    sput-object v0, Lcom/google/android/patch/cameralooks/TomteInitHelper;->captureLookByRequest:Ljava/util/Map;

    return-void
.end method

.method public static addLutManagerPreference(Landroidx/preference/PreferenceCategory;)V
    .locals 6

    if-nez p0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Landroidx/preference/Preference;->j:Landroid/content/Context;

    if-nez v0, :cond_1

    return-void

    :cond_1
    const-string v2, "pref_camera_user_luts_key"

    invoke-virtual {p0, v2}, Landroidx/preference/PreferenceGroup;->l(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v2

    if-eqz v2, :cond_2

    return-void

    :cond_2
    invoke-static {v0}, Lcom/google/android/patch/cameralooks/TomteLutManager;->ensureInitialized(Landroid/content/Context;)V

    new-instance v1, Landroidx/preference/Preference;

    invoke-direct {v1, v0}, Landroidx/preference/Preference;-><init>(Landroid/content/Context;)V

    const-string v2, "pref_camera_user_luts_key"

    invoke-virtual {v1, v2}, Landroidx/preference/Preference;->J(Ljava/lang/String;)V

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroidx/preference/Preference;->L(I)V

    const-string v2, "Custom looks"

    invoke-virtual {v1, v2}, Landroidx/preference/Preference;->P(Ljava/lang/CharSequence;)V

    invoke-static {}, Lcom/google/android/patch/cameralooks/TomteLutManager;->getIdsSnapshot()[I

    move-result-object v2

    array-length v2, v2

    if-lez v2, :cond_3

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " added \u00b7 Rename or remove looks"

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_0

    :cond_3
    const-string v2, "Add color looks for Camera Looks and photos"

    :goto_0
    invoke-virtual {v1, v2}, Landroidx/preference/Preference;->n(Ljava/lang/CharSequence;)V

    :try_start_0
    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const-string v3, "gs_colors_vd_theme_24"

    const-string v4, "drawable"

    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v3, v4, v5}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v2

    if-lez v2, :cond_4

    invoke-virtual {v1, v2}, Landroidx/preference/Preference;->H(I)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    :cond_4
    :goto_1
    new-instance v2, Landroid/content/Intent;

    const-class v3, Lcom/google/android/patch/cameralooks/TomteLutActivity;

    invoke-direct {v2, v0, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    iput-object v2, v1, Landroidx/preference/Preference;->s:Landroid/content/Intent;

    invoke-virtual {p0, v1}, Landroidx/preference/PreferenceGroup;->ai(Landroidx/preference/Preference;)V

    return-void
.end method

.method public static appendCustomLooksToImmutableList(Lyuu;)Lyuu;
    .locals 5

    invoke-static {}, Lcom/google/android/patch/cameralooks/TomteLutManager;->getIdsSnapshot()[I

    move-result-object v0

    array-length v1, v0

    if-nez v1, :cond_0

    return-object p0

    :cond_0
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2, p0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v1, :cond_1

    aget v4, v0, v3

    invoke-static {v4}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->getOrCreateCustomLook(I)Lqym;

    move-result-object v4

    invoke-interface {v2, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    invoke-static {v2}, Lzek;->ac(Ljava/util/Collection;)Lyuu;

    move-result-object v0

    return-object v0
.end method

.method public static appendCustomLooksToList(Ljava/util/List;)Ljava/util/List;
    .locals 5

    invoke-static {}, Lcom/google/android/patch/cameralooks/TomteLutManager;->getIdsSnapshot()[I

    move-result-object v0

    array-length v1, v0

    if-nez v1, :cond_0

    return-object p0

    :cond_0
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2, p0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v1, :cond_1

    aget v4, v0, v3

    invoke-static {v4}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->getOrCreateCustomLook(I)Lqym;

    move-result-object v4

    invoke-interface {v2, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    return-object v2
.end method

.method public static appendCustomPreviewUris(Lyuu;)Lyuu;
    .locals 7

    invoke-static {}, Lcom/google/android/patch/cameralooks/TomteLutManager;->getIdsSnapshot()[I

    move-result-object v0

    array-length v1, v0

    if-nez v1, :cond_0

    return-object p0

    :cond_0
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2, p0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v1, :cond_2

    aget v4, v0, v3

    const/4 v5, 0x0

    :goto_1
    const/4 v6, 0x6

    if-ge v5, v6, :cond_1

    invoke-static {v4, v5}, Lcom/google/android/patch/cameralooks/TomteLutManager;->getPreviewUri(II)Landroid/net/Uri;

    move-result-object v6

    invoke-interface {v2, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_2
    invoke-static {v2}, Lzek;->ac(Ljava/util/Collection;)Lyuu;

    move-result-object v0

    return-object v0
.end method

.method public static applyDisplayBrightness(Landroid/app/Activity;)V
    .locals 3

    invoke-static {}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->isMaxBrightnessEnabled()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v1

    const/high16 v2, 0x3f800000    # 1.0f

    iput v2, v1, Landroid/view/WindowManager$LayoutParams;->screenBrightness:F

    invoke-virtual {v0, v1}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    :cond_0
    return-void
.end method

.method public static applyLookExifTag(Lcom/google/android/libraries/camera/exif/ExifInterface;Lcom/google/googlex/gcam/ShotMetadata;Luhf;)V
    .locals 0

    if-eqz p0, :cond_0

    invoke-static {p1, p2}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->resolveCaptureLookTag(Lcom/google/googlex/gcam/ShotMetadata;Luhf;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->applyLookTagToExif(Lcom/google/android/libraries/camera/exif/ExifInterface;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public static applyLookSummary(Landroidx/preference/Preference;Lqym;I)V
    .locals 1

    if-nez p0, :cond_0

    return-void

    :cond_0
    invoke-static {p1}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->getCustomLookDisplayName(Lqym;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {p0, v0}, Landroidx/preference/Preference;->n(Ljava/lang/CharSequence;)V

    return-void

    :cond_1
    invoke-virtual {p0, p2}, Landroidx/preference/Preference;->M(I)V

    return-void
.end method

.method public static applyLookTagToExif(Lcom/google/android/libraries/camera/exif/ExifInterface;Ljava/lang/String;)V
    .locals 2

    if-eqz p0, :cond_1

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    :try_start_0
    const/16 v0, 0x10e

    invoke-virtual {p0, v0}, Lcom/google/android/libraries/camera/exif/ExifInterface;->h(I)Lvdf;

    move-result-object v1

    if-nez v1, :cond_0

    invoke-virtual {p0, v0, p1}, Lcom/google/android/libraries/camera/exif/ExifInterface;->f(ILjava/lang/Object;)Lvdf;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {p0, v0}, Lcom/google/android/libraries/camera/exif/ExifInterface;->s(Lvdf;)V

    :cond_0
    iget-object v0, p0, Lcom/google/android/libraries/camera/exif/ExifInterface;->d:Ljava/lang/String;

    invoke-static {v0, p1}, Lcom/google/android/patch/cameralooks/TomteLutManager;->mergeLookDescriptionIntoXmp(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/google/android/libraries/camera/exif/ExifInterface;->d:Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    :cond_1
    :goto_0
    return-void
.end method

.method public static applyPhotoIspToBuilder(Landroid/hardware/camera2/CaptureRequest$Builder;)V
    .locals 3

    if-nez p0, :cond_0

    return-void

    :cond_0
    sget v0, Lcom/google/android/patch/cameralooks/TomteInitHelper;->sCurrentModeOrdinal:I

    invoke-static {v0}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->isPhotoSettingsMode(I)Z

    move-result v0

    if-nez v0, :cond_1

    return-void

    :cond_1
    const/4 v2, 0x2

    :try_start_0
    invoke-static {}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->getEdgeMode()I

    move-result v0

    if-ge v0, v2, :cond_2

    invoke-static {}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->getCamera2EdgeMode()I

    move-result v0

    sget-object v1, Landroid/hardware/camera2/CaptureRequest;->EDGE_MODE:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p0, v1, v0}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_2
    :try_start_1
    const/4 v0, -0x1

    invoke-static {v0}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->filterPhotoNoiseReductionMode(I)I

    move-result v0

    if-ltz v0, :cond_3

    sget-object v1, Landroid/hardware/camera2/CaptureRequest;->NOISE_REDUCTION_MODE:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p0, v1, v0}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_1

    :catch_1
    :cond_3
    return-void
.end method

.method public static applyPhotoNoiseReduction(Lcom/google/googlex/gcam/ShotParams;Luhf;)V
    .locals 6

    sget v0, Lcom/google/android/patch/cameralooks/TomteInitHelper;->sCurrentModeOrdinal:I

    const/4 v1, 0x6

    if-eq v0, v1, :cond_7

    if-nez p0, :cond_0

    return-void

    :cond_0
    iget-wide v0, p0, Lcom/google/googlex/gcam/ShotParams;->a:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-nez v4, :cond_1

    return-void

    :cond_1
    const/4 v2, 0x2

    if-eqz p1, :cond_2

    iget-object v3, p1, Luhf;->patchCaptureLook:[F

    if-eqz v3, :cond_2

    const/16 v4, 0xf

    aget v2, v3, v4

    float-to-int v2, v2

    goto :goto_0

    :cond_2
    sget v3, Lcom/google/android/patch/cameralooks/TomteInitHelper;->sCurrentModeOrdinal:I

    invoke-static {v3}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->isPhotoSettingsMode(I)Z

    move-result v3

    if-eqz v3, :cond_3

    invoke-static {}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->getNoiseReductionMode()I

    move-result v2

    :cond_3
    :goto_0
    const/4 v3, 0x2

    const/4 v4, 0x0

    if-ge v2, v3, :cond_4

    invoke-static {v0, v1, p0, v4}, Lcom/google/googlex/gcam/GcamModuleJNI;->ShotParams_force_pecan_set(JLcom/google/googlex/gcam/ShotParams;Z)V

    invoke-static {v0, v1, p0, v4}, Lcom/google/googlex/gcam/GcamModuleJNI;->ShotParams_pecan_model_type_set(JLcom/google/googlex/gcam/ShotParams;I)V

    invoke-static {v0, v1, p0, v4}, Lcom/google/googlex/gcam/GcamModuleJNI;->ShotParams_walnut_enabled_set(JLcom/google/googlex/gcam/ShotParams;Z)V

    invoke-static {v0, v1, p0, v4}, Lcom/google/googlex/gcam/GcamModuleJNI;->ShotParams_walnut_option_set(JLcom/google/googlex/gcam/ShotParams;I)V

    invoke-static {v0, v1, p0, v4}, Lcom/google/googlex/gcam/GcamModuleJNI;->ShotParams_chess_enabled_set(JLcom/google/googlex/gcam/ShotParams;Z)V

    invoke-static {v0, v1, p0, v4}, Lcom/google/googlex/gcam/GcamModuleJNI;->ShotParams_force_chess_set(JLcom/google/googlex/gcam/ShotParams;Z)V

    invoke-static {v0, v1, p0, v4}, Lcom/google/googlex/gcam/GcamModuleJNI;->ShotParams_bento_edamame_enabled_set(JLcom/google/googlex/gcam/ShotParams;Z)V

    invoke-static {v0, v1, p0, v4}, Lcom/google/googlex/gcam/GcamModuleJNI;->ShotParams_bento_edamame_force_apply_set(JLcom/google/googlex/gcam/ShotParams;Z)V

    invoke-static {v0, v1, p0, v4}, Lcom/google/googlex/gcam/GcamModuleJNI;->ShotParams_almond_enabled_set(JLcom/google/googlex/gcam/ShotParams;Z)V

    invoke-static {v0, v1, p0, v4}, Lcom/google/googlex/gcam/GcamModuleJNI;->ShotParams_almond_force_apply_limited_by_times_set(JLcom/google/googlex/gcam/ShotParams;Z)V

    invoke-static {v0, v1, p0, v4}, Lcom/google/googlex/gcam/GcamModuleJNI;->ShotParams_mochi_enabled_set(JLcom/google/googlex/gcam/ShotParams;Z)V

    invoke-static {v0, v1, p0, v4}, Lcom/google/googlex/gcam/GcamModuleJNI;->ShotParams_mochi_force_apply_set(JLcom/google/googlex/gcam/ShotParams;Z)V

    invoke-static {v0, v1, p0, v4}, Lcom/google/googlex/gcam/GcamModuleJNI;->ShotParams_strengthen_denoise_for_sky_set(JLcom/google/googlex/gcam/ShotParams;Z)V

    invoke-static {v0, v1, p0, v4}, Lcom/google/googlex/gcam/GcamModuleJNI;->ShotParams_bento_enabled_set(JLcom/google/googlex/gcam/ShotParams;Z)V

    invoke-static {v0, v1, p0, v4}, Lcom/google/googlex/gcam/GcamModuleJNI;->ShotParams_bento_use_separable_merge_set(JLcom/google/googlex/gcam/ShotParams;Z)V

    invoke-static {v0, v1, p0, v4}, Lcom/google/googlex/gcam/GcamModuleJNI;->ShotParams_nighthawk_nonlinear_enabled_set(JLcom/google/googlex/gcam/ShotParams;Z)V

    invoke-static {v0, v1, p0, v4}, Lcom/google/googlex/gcam/GcamModuleJNI;->ShotParams_nighthawk_linear_enabled_set(JLcom/google/googlex/gcam/ShotParams;Z)V

    invoke-static {v0, v1, p0, v4}, Lcom/google/googlex/gcam/GcamModuleJNI;->ShotParams_eevee_enabled_set(JLcom/google/googlex/gcam/ShotParams;Z)V

    invoke-static {v0, v1, p0, v4}, Lcom/google/googlex/gcam/GcamModuleJNI;->ShotParams_cyclops_enabled_set(JLcom/google/googlex/gcam/ShotParams;Z)V

    invoke-static {v0, v1, p0, v4}, Lcom/google/googlex/gcam/GcamModuleJNI;->ShotParams_hazelnut_enabled_set(JLcom/google/googlex/gcam/ShotParams;Z)V

    invoke-static {v0, v1, p0, v4}, Lcom/google/googlex/gcam/GcamModuleJNI;->ShotParams_ghostshark_enabled_set(JLcom/google/googlex/gcam/ShotParams;Z)V

    if-nez v2, :cond_4

    invoke-static {v0, v1, p0, v4}, Lcom/google/googlex/gcam/GcamModuleJNI;->ShotParams_optimize_sky_set(JLcom/google/googlex/gcam/ShotParams;Z)V

    invoke-static {v0, v1, p0, v4}, Lcom/google/googlex/gcam/GcamModuleJNI;->ShotParams_bento_force_apply_set(JLcom/google/googlex/gcam/ShotParams;Z)V

    invoke-static {v0, v1, p0, v4}, Lcom/google/googlex/gcam/GcamModuleJNI;->ShotParams_apply_sgm_spatially_varying_set(JLcom/google/googlex/gcam/ShotParams;Z)V

    invoke-static {v0, v1, p0, v4}, Lcom/google/googlex/gcam/GcamModuleJNI;->ShotParams_apply_sgm_in_raw_to_yuv_set(JLcom/google/googlex/gcam/ShotParams;Z)V

    invoke-static {v0, v1, p0, v4}, Lcom/google/googlex/gcam/GcamModuleJNI;->ShotParams_allow_spatial_rgb_set(JLcom/google/googlex/gcam/ShotParams;Z)V

    invoke-static {v0, v1, p0, v4}, Lcom/google/googlex/gcam/GcamModuleJNI;->ShotParams_dual_stage_merge_enabled_set(JLcom/google/googlex/gcam/ShotParams;Z)V

    :cond_4
    const/4 v5, 0x2

    if-eqz p1, :cond_5

    iget-object v2, p1, Luhf;->patchCaptureLook:[F

    if-eqz v2, :cond_5

    const/16 v5, 0x8

    aget v2, v2, v5

    const/high16 v5, 0x3f800000    # 1.0f

    cmpg-float v2, v2, v5

    if-gez v2, :cond_6

    const/4 v5, 0x0

    goto :goto_1

    :cond_5
    sget v2, Lcom/google/android/patch/cameralooks/TomteInitHelper;->sCurrentModeOrdinal:I

    invoke-static {v2}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->isPhotoSettingsMode(I)Z

    move-result v2

    if-eqz v2, :cond_6

    invoke-static {}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->getEdgeMode()I

    move-result v5

    :cond_6
    :goto_1
    if-ge v5, v3, :cond_7

    invoke-static {v0, v1, p0, v4}, Lcom/google/googlex/gcam/GcamModuleJNI;->ShotParams_af_roi_sharpness_enabled_set(JLcom/google/googlex/gcam/ShotParams;Z)V

    invoke-static {v0, v1, p0, v4}, Lcom/google/googlex/gcam/GcamModuleJNI;->ShotParams_face_roi_only_sharpness_enabled_set(JLcom/google/googlex/gcam/ShotParams;Z)V

    invoke-static {v0, v1, p0, v4}, Lcom/google/googlex/gcam/GcamModuleJNI;->ShotParams_pet_face_sharpness_enabled_set(JLcom/google/googlex/gcam/ShotParams;Z)V

    :cond_7
    return-void
.end method

.method public static applyScreenBrightness(Landroid/app/Activity;)V
    .locals 3

    if-nez p0, :cond_0

    return-void

    :cond_0
    :try_start_0
    instance-of v0, p0, Lcom/google/android/apps/camera/activity/main/CameraActivity;

    if-eqz v0, :cond_1

    goto :goto_0

    :cond_1
    instance-of v0, p0, Lcom/google/android/apps/camera/activity/SecureCameraActivity;

    if-eqz v0, :cond_2

    goto :goto_0

    :cond_2
    instance-of v0, p0, Lcom/google/android/apps/camera/activity/CaptureActivity;

    if-eqz v0, :cond_7

    :goto_0
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lcom/google/android/patch/cameralooks/TomteInitHelper;->sCurrentActivity:Ljava/lang/ref/WeakReference;

    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    if-nez v0, :cond_3

    return-void

    :cond_3
    invoke-virtual {v0}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v1

    if-nez v1, :cond_4

    return-void

    :cond_4
    invoke-static {}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->isMaxBrightnessEnabled()Z

    move-result v2

    if-eqz v2, :cond_5

    const/high16 v2, 0x3f800000    # 1.0f

    iput v2, v1, Landroid/view/WindowManager$LayoutParams;->screenBrightness:F

    invoke-virtual {v0, v1}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    return-void

    :cond_5
    iget v2, v1, Landroid/view/WindowManager$LayoutParams;->screenBrightness:F

    const/4 p0, 0x0

    cmpl-float p0, v2, p0

    if-lez p0, :cond_6

    const/high16 p0, -0x40800000    # -1.0f

    iput p0, v1, Landroid/view/WindowManager$LayoutParams;->screenBrightness:F

    invoke-virtual {v0, v1}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    :cond_6
    return-void

    :cond_7
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    if-nez v0, :cond_8

    return-void

    :cond_8
    invoke-virtual {v0}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v1

    if-nez v1, :cond_9

    return-void

    :cond_9
    const/high16 v2, -0x40800000    # -1.0f

    iput v2, v1, Landroid/view/WindowManager$LayoutParams;->screenBrightness:F

    invoke-virtual {v0, v1}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    return-void
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method public static applyVideoEncodingPreferences(Landroid/media/MediaFormat;Landroid/media/MediaCodec;)V
    .locals 8

    :try_start_0
    invoke-static {}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->getVideoEncodingPreset()I

    move-result v0

    if-eqz v0, :cond_3

    const/4 v1, 0x1

    if-eq v0, v1, :cond_0

    const v0, 0x68e7780

    const v1, 0x8f0d180

    const v2, 0x2faf080

    const/high16 v3, 0x40080000    # 2.125f

    const/16 v4, 0xa

    const/16 v5, 0x14

    goto :goto_0

    :cond_0
    const v0, 0x42c1d80

    const v1, 0x5f5e100

    const v2, 0x2160ec0

    const/high16 v3, 0x3fd00000    # 1.625f

    const/16 v4, 0xc

    const/16 v5, 0x18

    :goto_0
    const-string v6, "width"

    invoke-virtual {p0, v6}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result v6

    const-string v7, "height"

    invoke-virtual {p0, v7}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result v7

    mul-int/2addr v6, v7

    const v7, 0x700000

    if-lt v6, v7, :cond_1

    const-string v6, "frame-rate"

    invoke-virtual {p0, v6}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result v6

    const/16 v7, 0x30

    if-lt v6, v7, :cond_2

    move v0, v1

    goto :goto_1

    :cond_1
    move v0, v2

    const v7, 0x1c0000

    if-ge v6, v7, :cond_2

    const-string v6, "bitrate"

    invoke-virtual {p0, v6}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result v0

    int-to-float v0, v0

    mul-float/2addr v0, v3

    float-to-int v0, v0

    :cond_2
    :goto_1
    const-string v1, "mime"

    invoke-virtual {p0, v1}, Landroid/media/MediaFormat;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1}, Landroid/media/MediaCodec;->getCodecInfo()Landroid/media/MediaCodecInfo;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/media/MediaCodecInfo;->getCapabilitiesForType(Ljava/lang/String;)Landroid/media/MediaCodecInfo$CodecCapabilities;

    move-result-object v2

    invoke-virtual {v2}, Landroid/media/MediaCodecInfo$CodecCapabilities;->getVideoCapabilities()Landroid/media/MediaCodecInfo$VideoCapabilities;

    move-result-object v2

    if-eqz v2, :cond_3

    invoke-virtual {v2}, Landroid/media/MediaCodecInfo$VideoCapabilities;->getBitrateRange()Landroid/util/Range;

    move-result-object v2

    invoke-static {v2, p0, p1}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->getVideoEncodingBitrateRange(Landroid/util/Range;Landroid/media/MediaFormat;Landroid/media/MediaCodec;)Landroid/util/Range;

    move-result-object v2

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/util/Range;->clamp(Ljava/lang/Comparable;)Ljava/lang/Comparable;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const-string v1, "bitrate"

    invoke-virtual {p0, v1, v0}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V

    const-string v1, "video-qp-min"

    invoke-virtual {p0, v1, v4}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V

    const-string v1, "video-qp-max"

    invoke-virtual {p0, v1, v5}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V

    invoke-static {p0, p1, v4, v5}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->applyVideoVendorQpBounds(Landroid/media/MediaFormat;Landroid/media/MediaCodec;II)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_3
    return-void
.end method

.method public static applyVideoIspToBuilder(Landroid/hardware/camera2/CaptureRequest$Builder;)V
    .locals 2

    if-nez p0, :cond_0

    return-void

    :cond_0
    invoke-static {}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->isVideoMode()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-static {p0}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->applyPhotoIspToBuilder(Landroid/hardware/camera2/CaptureRequest$Builder;)V

    invoke-static {p0}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->applyPhotoIspToBuilder(Landroid/hardware/camera2/CaptureRequest$Builder;)V

    return-void

    :cond_1
    :try_start_0
    invoke-static {}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->getVideoEdgeMode()I

    move-result v0

    if-ltz v0, :cond_2

    sget-object v1, Landroid/hardware/camera2/CaptureRequest;->EDGE_MODE:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p0, v1, v0}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_2
    :try_start_1
    invoke-static {}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->getVideoNoiseReductionMode()I

    move-result v0

    if-ltz v0, :cond_3

    sget-object v1, Landroid/hardware/camera2/CaptureRequest;->NOISE_REDUCTION_MODE:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p0, v1, v0}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_1

    :catch_1
    :cond_3
    :try_start_2
    invoke-static {}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->getVideoStabilizationMode()I

    move-result v0

    if-lez v0, :cond_5

    const/4 v1, 0x1

    if-ne v0, v1, :cond_4

    sget-object v0, Landroid/hardware/camera2/CaptureRequest;->CONTROL_VIDEO_STABILIZATION_MODE:Landroid/hardware/camera2/CaptureRequest$Key;

    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    sget-object v0, Landroid/hardware/camera2/CaptureRequest;->LENS_OPTICAL_STABILIZATION_MODE:Landroid/hardware/camera2/CaptureRequest$Key;

    const/4 v1, 0x1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    goto :goto_0

    :cond_4
    sget-object v0, Landroid/hardware/camera2/CaptureRequest;->CONTROL_VIDEO_STABILIZATION_MODE:Landroid/hardware/camera2/CaptureRequest$Key;

    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    sget-object v0, Landroid/hardware/camera2/CaptureRequest;->LENS_OPTICAL_STABILIZATION_MODE:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-virtual {p0, v0, v1}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V
    :try_end_2
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_2} :catch_2

    :catch_2
    :cond_5
    :goto_0
    return-void
.end method

.method public static applyVideoIspToBuilder(Landroid/hardware/camera2/CaptureRequest$Builder;I)V
    .locals 1

    const/4 v0, 0x3

    if-eq p1, v0, :cond_0

    invoke-static {}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->isVideoMode()Z

    move-result v0

    if-eqz v0, :cond_1

    :cond_0
    invoke-static {p0}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->applyVideoIspToBuilder(Landroid/hardware/camera2/CaptureRequest$Builder;)V

    :cond_1
    return-void
.end method

.method private static applyVideoVendorQpBounds(Landroid/media/MediaFormat;Landroid/media/MediaCodec;II)V
    .locals 6

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1f

    if-lt v0, v1, :cond_3

    invoke-virtual {p1}, Landroid/media/MediaCodec;->getSupportedVendorParameters()Ljava/util/List;

    move-result-object p1

    const-string v0, "vendor.sec-ext-enc-qp-range.I-minQP"

    invoke-interface {p1, v0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    const-string v1, "vendor.sec-ext-enc-qp-range.P-minQP"

    const-string v2, "vendor.sec-ext-enc-qp-range.B-minQP"

    const-string v3, "vendor.sec-ext-enc-qp-range.I-maxQP"

    const-string v4, "vendor.sec-ext-enc-qp-range.P-maxQP"

    const-string v5, "vendor.sec-ext-enc-qp-range.B-maxQP"

    filled-new-array/range {v0 .. v5}, [Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x3

    const/4 v3, 0x6

    :cond_0
    aget-object v4, v0, v1

    invoke-interface {p1, v4}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_2

    if-ge v1, v2, :cond_1

    invoke-virtual {p0, v4, p2}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V

    goto :goto_0

    :cond_1
    sub-int v5, v1, v2

    mul-int/2addr v5, v2

    add-int/2addr v5, p3

    invoke-virtual {p0, v4, v5}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V

    :cond_2
    :goto_0
    add-int/lit8 v1, v1, 0x1

    if-lt v1, v3, :cond_0

    :cond_3
    return-void
.end method

.method public static attachCaptureLook(Lcom/google/googlex/gcam/ShotMetadata;Luhf;)V
    .locals 1

    if-eqz p0, :cond_0

    if-eqz p1, :cond_0

    iget-object v0, p0, Lcom/google/googlex/gcam/ShotMetadata;->patchCaptureLook:[F

    if-nez v0, :cond_0

    iget-object v0, p1, Luhf;->patchCaptureLook:[F

    iput-object v0, p0, Lcom/google/googlex/gcam/ShotMetadata;->patchCaptureLook:[F

    :cond_0
    return-void
.end method

.method public static declared-synchronized captureLookForPhoto(Lpfv;)[F
    .locals 6

    const-class v5, Lcom/google/android/patch/cameralooks/TomteInitHelper;

    monitor-enter v5

    :try_start_0
    invoke-static {}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->getSelectedLookId()I

    move-result v4

    move v3, v4

    if-eqz p0, :cond_0

    iget-object v0, p0, Lpfv;->p:Lymt;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lymt;->h()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-virtual {v0}, Lymt;->c()Ljava/lang/Object;

    move-result-object v0

    instance-of v1, v0, Lqym;

    if-eqz v1, :cond_0

    check-cast v0, Lqym;

    iget v3, v0, Lqym;->d:I

    :cond_0
    const/16 v0, 0x11

    new-array v0, v0, [F

    const/4 v1, 0x0

    int-to-float v2, v3

    aput v2, v0, v1

    if-ne v3, v4, :cond_1

    const/4 v1, 0x1

    sget v2, Lcom/google/android/patch/cameralooks/TomteInitHelper;->sFineTuneContrast:F

    aput v2, v0, v1

    const/4 v1, 0x2

    sget v2, Lcom/google/android/patch/cameralooks/TomteInitHelper;->sFineTuneShadows:F

    aput v2, v0, v1

    const/4 v1, 0x3

    sget v2, Lcom/google/android/patch/cameralooks/TomteInitHelper;->sFineTuneHighlights:F

    aput v2, v0, v1

    const/4 v1, 0x4

    sget v2, Lcom/google/android/patch/cameralooks/TomteInitHelper;->sFineTuneVibrance:F

    aput v2, v0, v1

    const/4 v1, 0x5

    sget v2, Lcom/google/android/patch/cameralooks/TomteInitHelper;->sFineTuneTint:F

    aput v2, v0, v1

    const/4 v1, 0x6

    sget v2, Lcom/google/android/patch/cameralooks/TomteInitHelper;->sFineTuneWarmth:F

    aput v2, v0, v1

    const/4 v1, 0x7

    sget v2, Lcom/google/android/patch/cameralooks/TomteInitHelper;->sFineTuneSharpness:F

    aput v2, v0, v1

    const/16 v1, 0x8

    invoke-static {}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->getCaptureSharpnessFactor()F

    move-result v2

    aput v2, v0, v1

    const/16 v1, 0x9

    sget v2, Lcom/google/android/patch/cameralooks/TomteInitHelper;->sFineTuneGrain:F

    aput v2, v0, v1

    const/16 v1, 0xc

    sget-boolean v2, Lcom/google/android/patch/cameralooks/TomteInitHelper;->sHasCustomTone:Z

    int-to-float v2, v2

    aput v2, v0, v1

    const/16 v1, 0xd

    sget-boolean v2, Lcom/google/android/patch/cameralooks/TomteInitHelper;->sHasCustomColor:Z

    int-to-float v2, v2

    aput v2, v0, v1

    const/16 v1, 0xe

    sget-boolean v2, Lcom/google/android/patch/cameralooks/TomteInitHelper;->sHasCustomDetail:Z

    int-to-float v2, v2

    aput v2, v0, v1

    goto :goto_0

    :cond_1
    invoke-static {v3}, Lqwn;->f(I)Lqym;

    move-result-object v4

    const/4 v1, 0x7

    invoke-static {v4}, Lqxj;->n(Lqym;)F

    move-result v2

    aput v2, v0, v1

    const/16 v1, 0x8

    invoke-static {}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->getSharpnessFactor()F

    move-result v2

    aput v2, v0, v1

    const/16 v1, 0x9

    invoke-static {v4}, Lqxj;->m(Lqym;)F

    move-result v2

    aput v2, v0, v1

    :goto_0
    const/16 v1, 0xa

    sget v2, Lcom/google/android/patch/cameralooks/TomteInitHelper;->sCurrentModeOrdinal:I

    int-to-float v2, v2

    aput v2, v0, v1

    float-to-int v2, v2

    invoke-static {v2}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->isPhotoSettingsMode(I)Z

    move-result v2

    if-nez v2, :cond_2

    const/16 v1, 0x8

    const/high16 v2, 0x3f800000    # 1.0f

    aput v2, v0, v1

    const/4 v2, 0x2

    goto :goto_1

    :cond_2
    invoke-static {}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->getNoiseReductionMode()I

    move-result v2

    :goto_1
    int-to-float v2, v2

    const/16 v1, 0xf

    aput v2, v0, v1

    const/16 v1, 0xb

    invoke-static {}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->isFrontBacklightFixActive()Z

    move-result v2

    int-to-float v2, v2

    aput v2, v0, v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v5

    return-object v0

    :catchall_0
    move-exception v0

    monitor-exit v5

    throw v0
.end method

.method public static declared-synchronized captureLookForRequest(Lpfv;Lreq;)[F
    .locals 2

    sget-object v0, Lcom/google/android/patch/cameralooks/TomteInitHelper;->captureLookByRequest:Ljava/util/Map;

    if-eqz p1, :cond_0

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [F

    if-nez v1, :cond_1

    :cond_0
    invoke-static {p0}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->captureLookForPhoto(Lpfv;)[F

    move-result-object v1

    if-eqz p1, :cond_1

    invoke-interface {v0, p1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_1
    return-object v1
.end method

.method public static captureLookModel(Lqym;Luhf;)Lqym;
    .locals 2

    if-eqz p1, :cond_0

    iget-object v0, p1, Luhf;->patchCaptureLook:[F

    if-eqz v0, :cond_0

    const/16 v1, 0xa

    aget v1, v0, v1

    float-to-int v1, v1

    invoke-static {v1}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->isLookCaptureMode(I)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x0

    aget v0, v0, v1

    float-to-int v0, v0

    invoke-static {v0}, Lqwn;->f(I)Lqym;

    move-result-object p0

    :cond_0
    return-object p0
.end method

.method private static captureLookState(Lcom/google/googlex/gcam/ShotMetadata;)[F
    .locals 3

    if-eqz p0, :cond_0

    iget-object v0, p0, Lcom/google/googlex/gcam/ShotMetadata;->patchCaptureLook:[F

    if-nez v0, :cond_2

    :cond_0
    const/16 v0, 0x11

    new-array v0, v0, [F

    const/high16 v1, 0x3f800000    # 1.0f

    const/4 v2, 0x7

    aput v1, v0, v2

    sget v2, Lcom/google/android/patch/cameralooks/TomteInitHelper;->sCurrentModeOrdinal:I

    invoke-static {v2}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->isPhotoSettingsMode(I)Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-static {}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->getCaptureSharpnessFactor()F

    move-result v1

    invoke-static {}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->getNoiseReductionMode()I

    move-result v2

    goto :goto_0

    :cond_1
    const/4 v2, 0x2

    :goto_0
    const/16 p0, 0x8

    aput v1, v0, p0

    int-to-float v2, v2

    const/16 p0, 0xf

    aput v2, v0, p0

    :cond_2
    return-object v0
.end method

.method public static captureLookTypeForNative(ILuhf;)I
    .locals 2

    if-eqz p1, :cond_2

    iget-object v0, p1, Luhf;->patchCaptureLook:[F

    if-eqz v0, :cond_2

    const/16 v1, 0xa

    aget v1, v0, v1

    float-to-int v1, v1

    invoke-static {v1}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->isLookCaptureMode(I)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x0

    aget v0, v0, v1

    float-to-int v0, v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_1

    const/4 v1, 0x3

    if-eq v0, v1, :cond_1

    const/4 v1, 0x4

    if-eq v0, v1, :cond_1

    :cond_0
    const/4 v0, 0x0

    :cond_1
    return v0

    :cond_2
    return p0
.end method

.method public static captureVectorForNative([FLuhf;I)[F
    .locals 6

    if-eqz p1, :cond_a

    iget-object v0, p1, Luhf;->patchCaptureLook:[F

    if-eqz v0, :cond_a

    const/16 v1, 0xa

    aget v1, v0, v1

    float-to-int v1, v1

    invoke-static {v1}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->isLookCaptureMode(I)Z

    move-result v1

    if-eqz v1, :cond_a

    if-nez p2, :cond_1

    const/4 v1, 0x0

    invoke-static {v1, p1}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->captureLookTypeForNative(ILuhf;)I

    move-result v1

    if-nez v1, :cond_0

    const/4 v1, 0x3

    new-array v1, v1, [F

    return-object v1

    :cond_0
    const/4 v1, 0x1

    const/4 v2, 0x3

    const/4 v3, 0x3

    goto :goto_0

    :cond_1
    const/4 v1, 0x1

    if-ne p2, v1, :cond_2

    const/4 v1, 0x4

    const/4 v2, 0x3

    const/4 v3, 0x4

    goto :goto_0

    :cond_2
    const/4 v1, 0x7

    const/4 v2, 0x1

    const/4 v3, 0x2

    :goto_0
    const/4 v4, 0x0

    if-nez p0, :cond_3

    new-array p0, v3, [F

    goto :goto_1

    :cond_3
    array-length v5, p0

    if-le v5, v3, :cond_4

    move v3, v5

    :cond_4
    invoke-static {p0, v3}, Ljava/util/Arrays;->copyOf([FI)[F

    move-result-object p0

    :goto_1
    add-int/lit8 v3, p2, 0xc

    aget v3, v0, v3

    float-to-int v3, v3

    :goto_2
    if-ge v4, v2, :cond_8

    add-int v5, v1, v4

    aget v5, v0, v5

    if-nez v3, :cond_6

    const/4 p1, 0x2

    if-ne p2, p1, :cond_5

    const/high16 p1, 0x3f800000    # 1.0f

    cmpl-float p1, v5, p1

    if-eqz p1, :cond_7

    goto :goto_3

    :cond_5
    const/4 p1, 0x0

    cmpl-float p1, v5, p1

    if-eqz p1, :cond_7

    :cond_6
    :goto_3
    aput v5, p0, v4

    :cond_7
    add-int/lit8 v4, v4, 0x1

    goto :goto_2

    :cond_8
    const/4 v1, 0x2

    if-ne p2, v1, :cond_9

    const/4 v1, 0x1

    const/4 v2, 0x0

    aput v2, p0, v1

    :cond_9
    return-object p0

    :cond_a
    return-object p0
.end method

.method private static checkPrefValue(Ljava/lang/Object;Z)Z
    .locals 1

    if-nez p0, :cond_0

    return p1

    :cond_0
    instance-of v0, p0, Ljava/lang/Boolean;

    if-eqz v0, :cond_1

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0

    :cond_1
    instance-of v0, p0, Ljava/lang/CharSequence;

    if-eqz v0, :cond_5

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "1"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    const-string v0, "true"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3

    :cond_2
    const/4 p0, 0x1

    return p0

    :cond_3
    const-string v0, "0"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4

    const-string v0, "false"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_6

    :cond_4
    const/4 p0, 0x0

    return p0

    :cond_5
    instance-of v0, p0, Ljava/lang/Number;

    if-eqz v0, :cond_6

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    if-eqz p0, :cond_4

    const/4 p0, 0x1

    return p0

    :cond_6
    return p1
.end method

.method private static clearFineTuning(I)F
    .locals 2

    const/4 v0, 0x0

    sput v0, Lcom/google/android/patch/cameralooks/TomteInitHelper;->sFineTuneContrast:F

    sput v0, Lcom/google/android/patch/cameralooks/TomteInitHelper;->sFineTuneShadows:F

    sput v0, Lcom/google/android/patch/cameralooks/TomteInitHelper;->sFineTuneHighlights:F

    sput v0, Lcom/google/android/patch/cameralooks/TomteInitHelper;->sFineTuneVibrance:F

    sput v0, Lcom/google/android/patch/cameralooks/TomteInitHelper;->sFineTuneTint:F

    sput v0, Lcom/google/android/patch/cameralooks/TomteInitHelper;->sFineTuneWarmth:F

    const/4 v1, 0x0

    sput-boolean v1, Lcom/google/android/patch/cameralooks/TomteInitHelper;->sHasCustomTone:Z

    sput-boolean v1, Lcom/google/android/patch/cameralooks/TomteInitHelper;->sHasCustomColor:Z

    sput-boolean v1, Lcom/google/android/patch/cameralooks/TomteInitHelper;->sHasCustomDetail:Z

    if-ltz p0, :cond_0

    const/16 v0, 0xc

    if-le p0, v0, :cond_1

    :cond_0
    const/4 p0, 0x0

    :cond_1
    invoke-static {p0}, Lqwn;->f(I)Lqym;

    move-result-object p0

    invoke-static {p0}, Lqxj;->n(Lqym;)F

    move-result v1

    sput v1, Lcom/google/android/patch/cameralooks/TomteInitHelper;->sDefaultFineTuneSharpness:F

    sput v1, Lcom/google/android/patch/cameralooks/TomteInitHelper;->sFineTuneSharpness:F

    invoke-static {p0}, Lqxj;->m(Lqym;)F

    move-result v0

    return v0
.end method

.method public static closeGradedPreview(Landroid/hardware/HardwareBuffer;Landroid/hardware/HardwareBuffer;)V
    .locals 0

    if-eqz p0, :cond_0

    if-eq p0, p1, :cond_0

    invoke-virtual {p0}, Landroid/hardware/HardwareBuffer;->close()V

    :cond_0
    return-void
.end method

.method public static encodeCaptureRgbJpeg(Lcom/google/googlex/gcam/InterleavedReadViewU8;Lcom/google/googlex/gcam/InterleavedWriteViewU8;Lcom/google/googlex/gcam/LockedHardwareBuffer;Lcom/google/googlex/gcam/JpgEncodeOptions;Laaeb;Lcom/google/googlex/gcam/ShotMetadata;)Lymt;
    .locals 10

    invoke-static {p5}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->photoTimestampCaption(Lcom/google/googlex/gcam/ShotMetadata;)Ljava/lang/String;

    move-result-object v7

    const/4 v8, 0x1

    if-eqz v7, :cond_0

    invoke-static {p4, p5}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->photoTimestampOrientation(Laaeb;Lcom/google/googlex/gcam/ShotMetadata;)I

    move-result v8

    :cond_0
    invoke-static {p5}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->captureLookState(Lcom/google/googlex/gcam/ShotMetadata;)[F

    move-result-object v0

    move-object v9, v0

    const/16 v6, 0x9

    aget v6, v0, v6

    const/16 v1, 0x8

    aget v0, v0, v1

    const/high16 v1, 0x3f800000    # 1.0f

    cmpl-float v1, v0, v1

    if-nez v1, :cond_1

    if-nez v7, :cond_1

    invoke-static {v9}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->needsCaptureGrade([F)Z

    move-result v1

    if-nez v1, :cond_1

    invoke-static {v9}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->hasCustomPhotoDenoise([F)Z

    move-result v1

    if-nez v1, :cond_1

    const/4 v1, 0x0

    cmpl-float v1, v6, v1

    if-lez v1, :cond_5

    :cond_1
    if-eqz p2, :cond_4

    if-nez p1, :cond_4

    const/4 v1, 0x0

    move-object v2, v1

    move-object v3, v1

    :try_start_0
    invoke-virtual {p0}, Lcom/google/googlex/gcam/InterleavedReadViewU8;->d()I

    move-result v4

    invoke-virtual {p0}, Lcom/google/googlex/gcam/InterleavedReadViewU8;->c()I

    move-result v5

    invoke-virtual {p0}, Lcom/google/googlex/gcam/InterleavedReadViewU8;->b()I

    move-result p1

    new-instance p2, Lcom/google/googlex/gcam/InterleavedImageU8;

    invoke-direct {p2, v4, v5, p1}, Lcom/google/googlex/gcam/InterleavedImageU8;-><init>(III)V

    move-object v1, p2

    invoke-virtual {v1}, Lcom/google/googlex/gcam/InterleavedImageU8;->g()Lcom/google/googlex/gcam/InterleavedWriteViewU8;

    move-result-object v2

    sget-object v4, Laaeb;->b:Laaeb;

    invoke-static {p0, v4, v2}, Lcom/google/googlex/gcam/imageproc/Resample;->b(Lcom/google/googlex/gcam/InterleavedReadViewU8;Laaeb;Lcom/google/googlex/gcam/InterleavedWriteViewU8;)V

    invoke-virtual {v1}, Lcom/google/googlex/gcam/InterleavedImageU8;->f()Lcom/google/googlex/gcam/InterleavedReadViewU8;

    move-result-object v3

    invoke-static {v3, v9}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->gradeCapturedRgb(Lcom/google/googlex/gcam/InterleavedReadViewU8;[F)V

    invoke-static {v3, v0, v6, v9}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->finishJpegRgb(Lcom/google/googlex/gcam/InterleavedReadViewU8;FF[F)V

    invoke-static {v3, v8, v7}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->stampJpegRgb(Lcom/google/googlex/gcam/InterleavedReadViewU8;ILjava/lang/String;)V

    invoke-static {v3, p3, p4}, Lcom/google/googlex/gcam/imageio/JpgHelper;->a(Lcom/google/googlex/gcam/InterleavedReadViewU8;Lcom/google/googlex/gcam/JpgEncodeOptions;Laaeb;)Lymt;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    invoke-virtual {v3}, Lcom/google/googlex/gcam/InterleavedReadViewU8;->h()V

    invoke-virtual {v2}, Lcom/google/googlex/gcam/InterleavedWriteViewU8;->c()V

    invoke-virtual {v1}, Lcom/google/googlex/gcam/InterleavedImageU8;->h()V

    invoke-virtual {v0}, Lymt;->h()Z

    move-result v4

    if-eqz v4, :cond_5

    return-object v0

    :catch_0
    move-exception v0

    if-eqz v3, :cond_2

    invoke-virtual {v3}, Lcom/google/googlex/gcam/InterleavedReadViewU8;->h()V

    :cond_2
    if-eqz v2, :cond_3

    invoke-virtual {v2}, Lcom/google/googlex/gcam/InterleavedWriteViewU8;->c()V

    :cond_3
    if-eqz v1, :cond_5

    invoke-virtual {v1}, Lcom/google/googlex/gcam/InterleavedImageU8;->h()V

    goto :goto_0

    :cond_4
    invoke-static {p0, v9}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->gradeCapturedRgb(Lcom/google/googlex/gcam/InterleavedReadViewU8;[F)V

    invoke-static {p0, v0, v6, v9}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->finishJpegRgb(Lcom/google/googlex/gcam/InterleavedReadViewU8;FF[F)V

    invoke-static {p0, v8, v7}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->stampJpegRgb(Lcom/google/googlex/gcam/InterleavedReadViewU8;ILjava/lang/String;)V

    :cond_5
    :goto_0
    invoke-static {p0, p3, p4}, Lcom/google/googlex/gcam/imageio/JpgHelper;->a(Lcom/google/googlex/gcam/InterleavedReadViewU8;Lcom/google/googlex/gcam/JpgEncodeOptions;Laaeb;)Lymt;

    move-result-object v0

    return-object v0
.end method

.method public static enforceImmersiveFullscreen(Landroid/app/Activity;)V
    .locals 3

    if-nez p0, :cond_0

    return-void

    :cond_0
    :try_start_0
    invoke-virtual {p0}, Landroid/app/Activity;->isInMultiWindowMode()Z

    move-result v0

    if-eqz v0, :cond_1

    return-void

    :cond_1
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lcom/google/android/patch/cameralooks/TomteInitHelper;->sCurrentActivity:Ljava/lang/ref/WeakReference;

    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p0

    if-nez p0, :cond_2

    return-void

    :cond_2
    invoke-virtual {p0}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    if-eqz v0, :cond_3

    const/4 v1, 0x3

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->layoutInDisplayCutoutMode:I

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->rotationAnimation:I

    invoke-virtual {p0, v0}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    :cond_3
    const v0, -0x7ffffb00

    invoke-virtual {p0, v0}, Landroid/view/Window;->addFlags(I)V

    const v0, 0x4000800    # 1.5050001E-36f

    invoke-virtual {p0, v0}, Landroid/view/Window;->clearFlags(I)V

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/view/Window;->setDecorFitsSystemWindows(Z)V

    invoke-virtual {p0}, Landroid/view/Window;->isNavigationBarContrastEnforced()Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-virtual {p0, v0}, Landroid/view/Window;->setNavigationBarContrastEnforced(Z)V

    :cond_4
    invoke-virtual {p0}, Landroid/view/Window;->getInsetsController()Landroid/view/WindowInsetsController;

    move-result-object v0

    if-eqz v0, :cond_5

    const/4 v1, 0x2

    invoke-interface {v0, v1}, Landroid/view/WindowInsetsController;->setSystemBarsBehavior(I)V

    invoke-static {}, Landroid/view/WindowInsets$Type;->statusBars()I

    move-result v1

    invoke-interface {v0, v1}, Landroid/view/WindowInsetsController;->hide(I)V

    :cond_5
    invoke-virtual {p0}, Landroid/view/Window;->peekDecorView()Landroid/view/View;

    move-result-object v0

    if-nez v0, :cond_6

    invoke-virtual {p0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    :cond_6
    if-eqz v0, :cond_7

    const/16 p0, 0x1504

    invoke-virtual {v0, p0}, Landroid/view/View;->setSystemUiVisibility(I)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :cond_7
    return-void

    :catch_0
    move-exception v0

    return-void
.end method

.method public static ensureNativeLoaded()V
    .locals 1

    invoke-static {}, Lcom/google/android/patch/cameralooks/TomteProPatcherLoader;->isLoaded()Z

    move-result v0

    if-nez v0, :cond_0

    sget-object v0, Lcom/google/android/patch/cameralooks/TomteInitHelper;->sAppContext:Landroid/content/Context;

    if-eqz v0, :cond_1

    :try_start_0
    invoke-static {v0}, Lcom/google/android/patch/cameralooks/TomteProPatcherLoader;->load(Landroid/content/Context;)V

    invoke-static {v0}, Lcom/google/android/patch/cameralooks/TomteLutManager;->ensureInitialized(Landroid/content/Context;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :cond_0
    :try_start_1
    invoke-static {}, Lcom/google/android/patch/cameralooks/TomteLutManager;->syncIfContextAvailable()V
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_0

    :catch_0
    :cond_1
    :goto_0
    return-void
.end method

.method public static ensureProjection([Ljava/lang/String;)[Ljava/lang/String;
    .locals 3

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const/4 v0, 0x3

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "media_store_id"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string v2, "progress_percentage"

    aput-object v2, v0, v1

    const/4 v1, 0x2

    const-string v2, "progress_status"

    aput-object v2, v0, v1

    return-object v0
.end method

.method public static fillJpegSpecialType(Lj$/util/Optional;[BLhat;)Lj$/util/Optional;
    .locals 2

    sget-object v0, Lmkb;->a:Lmkb;

    invoke-virtual {p0, v0}, Lj$/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-ne v1, v0, :cond_0

    invoke-static {p2}, Lvrz;->g(Lhat;)Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_0

    invoke-static {v0, p1}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->jpegSpecialType(Lmkb;[B)Lmkb;

    move-result-object v1

    if-eq v0, v1, :cond_0

    invoke-static {v1}, Lj$/util/Optional;->of(Ljava/lang/Object;)Lj$/util/Optional;

    move-result-object p0

    :cond_0
    return-object p0
.end method

.method public static filterBrightness(F)F
    .locals 1

    invoke-static {}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->isMaxBrightnessEnabled()Z

    move-result v0

    if-eqz v0, :cond_0

    const/high16 p0, 0x3f800000    # 1.0f

    :cond_0
    return p0
.end method

.method public static filterCompressDng(Z)Z
    .locals 2

    const-string v0, "pref_camera_raw_compression_key"

    invoke-static {v0}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->getPrefEntry(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v1, v0}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    const-string v1, "uncompressed"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    :cond_0
    const/4 p0, 0x0

    :cond_1
    return p0
.end method

.method public static filterPhotoNoiseReductionMode(I)I
    .locals 2

    sget v0, Lcom/google/android/patch/cameralooks/TomteInitHelper;->sCurrentModeOrdinal:I

    const/4 v1, 0x6

    if-eq v0, v1, :cond_0

    invoke-static {v0}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->isPhotoSettingsMode(I)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->getNoiseReductionMode()I

    move-result v0

    const/4 v1, 0x2

    if-ge v0, v1, :cond_0

    return v0

    :cond_0
    return p0
.end method

.method private static find60FpsRange(Lvkn;Landroid/util/Range;I)Landroid/util/Range;
    .locals 6

    if-eqz p0, :cond_1

    sget-object v0, Landroid/hardware/camera2/CameraCharacteristics;->CONTROL_AE_AVAILABLE_TARGET_FPS_RANGES:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-interface {p0, v0}, Lvkn;->n(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Landroid/util/Range;

    if-eqz v0, :cond_1

    const/4 v5, 0x0

    const/4 v1, 0x0

    const/16 v2, 0x3c

    :cond_0
    :goto_0
    array-length v3, v0

    if-ge v5, v3, :cond_1

    aget-object v3, v0, v5

    add-int/lit8 v5, v5, 0x1

    invoke-virtual {v3}, Landroid/util/Range;->getUpper()Ljava/lang/Comparable;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    if-ne v4, v2, :cond_0

    invoke-virtual {v3}, Landroid/util/Range;->getLower()Ljava/lang/Comparable;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    if-gt v4, p2, :cond_0

    if-le v4, v1, :cond_0

    move v1, v4

    move-object p1, v3

    goto :goto_0

    :cond_1
    return-object p1
.end method

.method private static finishJpegRgb(Lcom/google/googlex/gcam/InterleavedReadViewU8;FF[F)V
    .locals 9

    invoke-static {p3}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->getPhotoDenoiseMode([F)I

    move-result v8

    const/4 v0, 0x2

    if-lt v8, v0, :cond_0

    const/high16 v0, 0x3f800000    # 1.0f

    cmpl-float v0, p1, v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    cmpl-float v0, p2, v0

    if-lez v0, :cond_1

    :cond_0
    if-eqz p0, :cond_1

    :try_start_0
    iget-wide v0, p0, Lcom/google/googlex/gcam/InterleavedReadViewU8;->a:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lcom/google/googlex/gcam/InterleavedReadViewU8;->b()I

    move-result v4

    invoke-static {p0}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->jpegRgbPixelStride(Lcom/google/googlex/gcam/InterleavedReadViewU8;)I

    move-result v4

    if-eqz v4, :cond_1

    invoke-virtual {p0}, Lcom/google/googlex/gcam/InterleavedReadViewU8;->d()I

    move-result v2

    invoke-virtual {p0}, Lcom/google/googlex/gcam/InterleavedReadViewU8;->c()I

    move-result v3

    invoke-virtual {p0}, Lcom/google/googlex/gcam/InterleavedReadViewU8;->f()I

    move-result v5

    invoke-virtual {p0}, Lcom/google/googlex/gcam/InterleavedReadViewU8;->g()Laaev;

    move-result-object v0

    if-eqz v0, :cond_1

    iget-wide v0, v0, Laaev;->a:J

    move v6, p1

    move v7, p2

    invoke-static {}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->ensureNativeLoaded()V

    invoke-static/range {v0 .. v8}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->nativeFinishPhotoJpegNr(JIIIIFFI)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :cond_1
    return-void

    :catch_0
    move-exception v0

    return-void
.end method

.method private static finishJpegYuv(Lcom/google/googlex/gcam/YuvReadView;Lcom/google/googlex/gcam/ShotMetadata;)V
    .locals 12

    invoke-static {p1}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->captureLookState(Lcom/google/googlex/gcam/ShotMetadata;)[F

    move-result-object v0

    invoke-static {v0}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->getPhotoDenoiseMode([F)I

    move-result v8

    const/16 v6, 0x8

    aget v6, v0, v6

    const/16 v7, 0x9

    aget v7, v0, v7

    const/4 v0, 0x2

    if-lt v8, v0, :cond_0

    const/high16 v0, 0x3f800000    # 1.0f

    cmpl-float v0, v6, v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    cmpl-float v0, v7, v0

    if-lez v0, :cond_2

    :cond_0
    if-eqz p0, :cond_2

    :try_start_0
    iget-wide v0, p0, Lcom/google/googlex/gcam/YuvReadView;->a:J

    const-wide/16 v9, 0x0

    cmp-long v2, v0, v9

    if-eqz v2, :cond_2

    invoke-static {v0, v1, p0}, Lcom/google/googlex/gcam/GcamModuleJNI;->YuvReadView_luma(JLcom/google/googlex/gcam/YuvReadView;)J

    move-result-wide v0

    cmp-long v2, v0, v9

    if-eqz v2, :cond_2

    new-instance v11, Lcom/google/googlex/gcam/GrayReadViewU8;

    const/4 v4, 0x1

    invoke-direct {v11, v0, v1, v4}, Lcom/google/googlex/gcam/GrayReadViewU8;-><init>(JZ)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :try_start_1
    invoke-virtual {v11}, Lcom/google/googlex/gcam/GrayReadViewU8;->a()I

    move-result v2

    if-ne v2, v4, :cond_1

    invoke-static {v0, v1, v11}, Lcom/google/googlex/gcam/GcamModuleJNI;->GrayReadViewU8_width(JLcom/google/googlex/gcam/GrayReadViewU8;)I

    move-result v2

    invoke-static {v0, v1, v11}, Lcom/google/googlex/gcam/GcamModuleJNI;->GrayReadViewU8_height(JLcom/google/googlex/gcam/GrayReadViewU8;)I

    move-result v3

    invoke-virtual {v11}, Lcom/google/googlex/gcam/GrayReadViewU8;->b()I

    move-result v5

    invoke-static {v0, v1, v11}, Lcom/google/googlex/gcam/GcamModuleJNI;->GrayReadViewU8_data(JLcom/google/googlex/gcam/GrayReadViewU8;)J

    move-result-wide v0

    invoke-static {}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->ensureNativeLoaded()V

    invoke-static/range {v0 .. v8}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->nativeFinishPhotoJpegNr(JIIIIFFI)V
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :cond_1
    :try_start_2
    invoke-virtual {v11}, Lcom/google/googlex/gcam/GrayReadViewU8;->c()V

    goto :goto_0

    :catchall_0
    move-exception v0

    invoke-virtual {v11}, Lcom/google/googlex/gcam/GrayReadViewU8;->c()V

    throw v0
    :try_end_2
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_2} :catch_0

    :cond_2
    :goto_0
    return-void

    :catch_0
    move-exception v0

    return-void
.end method

.method public static formatControlSliderDesc(Lqzm;Landroid/content/res/Resources;[Ljava/lang/Object;)Ljava/lang/String;
    .locals 2

    instance-of v0, p0, Lcom/google/android/patch/cameralooks/TomteLutPolishControl;

    if-eqz v0, :cond_0

    if-eqz p2, :cond_0

    array-length v0, p2

    if-lez v0, :cond_0

    check-cast p0, Lcom/google/android/patch/cameralooks/TomteLutPolishControl;

    invoke-virtual {p0}, Lcom/google/android/patch/cameralooks/TomteLutPolishControl;->getTitle()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v0, 0x0

    aget-object v0, p2, v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_0
    invoke-virtual {p0}, Lqzm;->v()I

    move-result v0

    invoke-virtual {p1, v0, p2}, Landroid/content/res/Resources;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static getAdditionalCameraResultsKey()Landroid/hardware/camera2/CaptureRequest$Key;
    .locals 2

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x25

    if-lt v0, v1, :cond_0

    sget-object v0, Landroid/hardware/camera2/CaptureRequest;->LOGICAL_MULTI_CAMERA_ADDITIONAL_RESULTS:Landroid/hardware/camera2/CaptureRequest$Key;

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public static getApplicationContext()Landroid/content/Context;
    .locals 1

    sget-object v0, Lcom/google/android/patch/cameralooks/TomteInitHelper;->sAppContext:Landroid/content/Context;

    return-object v0
.end method

.method public static getCamera2EdgeMode()I
    .locals 1

    :try_start_0
    invoke-static {}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->getEdgeMode()I

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return v0

    :cond_0
    const/4 v0, 0x1

    return v0
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    const/4 v0, 0x1

    return v0
.end method

.method private static getCaptureSharpnessFactor()F
    .locals 3

    invoke-static {}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->getSelectedLookId()I

    invoke-static {}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->getSharpnessFactor()F

    move-result v0

    sget v1, Lcom/google/android/patch/cameralooks/TomteInitHelper;->sFineTuneSharpness:F

    sget v2, Lcom/google/android/patch/cameralooks/TomteInitHelper;->sDefaultFineTuneSharpness:F

    sub-float/2addr v1, v2

    add-float/2addr v0, v1

    return v0
.end method

.method public static getCustomLookDisplayName(Lqym;)Ljava/lang/String;
    .locals 2

    if-eqz p0, :cond_0

    iget v0, p0, Lqym;->d:I

    const/16 v1, 0x64

    if-lt v0, v1, :cond_0

    invoke-static {v0}, Lcom/google/android/patch/cameralooks/TomteLutManager;->getLookName(I)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public static getEdgeMode()I
    .locals 2

    :try_start_0
    const-string v0, "pref_camera_sharpness_key"

    invoke-static {v0}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->getPrefEntry(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "soft"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_0

    const-string v1, "0"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    :cond_0
    const/4 v0, 0x0

    return v0

    :cond_1
    const-string v1, "natural"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    const/4 v0, 0x1

    return v0

    :cond_2
    const/4 v0, 0x2

    return v0
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    const/4 v0, 0x2

    return v0
.end method

.method public static getJpegQuality()I
    .locals 3

    :try_start_0
    const-string v0, "pref_camera_jpeg_quality_key"

    invoke-static {v0}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->getPrefEntry(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_1

    instance-of v1, v0, Ljava/lang/Number;

    if-eqz v1, :cond_0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    return v0

    :cond_0
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    :catch_0
    :cond_1
    const/16 v0, 0x64

    return v0
.end method

.method public static getLastExposureTime()J
    .locals 4

    sget-wide v0, Lcom/google/android/patch/cameralooks/TomteInitHelper;->lastExposureTimeNs:J

    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    if-gtz v2, :cond_0

    const-wide/32 v0, 0x1312d00

    :cond_0
    return-wide v0
.end method

.method public static getLastSelectedLook()Lqym;
    .locals 1

    sget-object v0, Lcom/google/android/patch/cameralooks/TomteInitHelper;->sLastSelectedLook:Lqym;

    return-object v0
.end method

.method public static getNoiseReductionMode()I
    .locals 2

    :try_start_0
    const-string v0, "pref_camera_noise_reduction_key"

    invoke-static {v0}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->getPrefEntry(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_4

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "off"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_0

    const-string v1, "0"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    :cond_0
    const/4 v0, 0x0

    return v0

    :cond_1
    const-string v1, "low"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2

    const/4 v0, 0x1

    return v0

    :cond_2
    const-string v1, "minimal"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_3

    const-string v1, "3"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    const-string v1, "1"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    :cond_3
    const/4 v0, 0x1

    return v0
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_4
    const/4 v0, 0x2

    return v0
.end method

.method public static getOrCreateCustomLook(I)Lqym;
    .locals 7

    const/16 v0, 0x64

    if-lt p0, v0, :cond_2

    const/16 v1, 0x78

    if-ge p0, v1, :cond_2

    invoke-static {p0}, Lcom/google/android/patch/cameralooks/TomteLutManager;->hasEntry(I)Z

    move-result v1

    if-eqz v1, :cond_2

    sub-int v6, p0, v0

    sget-object v0, Lcom/google/android/patch/cameralooks/TomteInitHelper;->sCustomLookObjects:[Lqym;

    if-nez v0, :cond_0

    const/16 v0, 0x14

    new-array v0, v0, [Lqym;

    sput-object v0, Lcom/google/android/patch/cameralooks/TomteInitHelper;->sCustomLookObjects:[Lqym;

    :cond_0
    aget-object v1, v0, v6

    if-nez v1, :cond_1

    new-instance v0, Lqym;

    const/4 v2, 0x1

    const/4 v3, 0x0

    const/4 v4, 0x1

    const/4 v5, 0x0

    move v1, p0

    invoke-direct/range {v0 .. v5}, Lqym;-><init>(IZZZZ)V

    sget-object v1, Lcom/google/android/patch/cameralooks/TomteInitHelper;->sCustomLookObjects:[Lqym;

    aput-object v0, v1, v6

    return-object v0

    :cond_1
    return-object v1

    :cond_2
    sget-object v0, Lqya;->a:Lqya;

    return-object v0
.end method

.method private static getPhotoDenoiseMode([F)I
    .locals 2

    if-eqz p0, :cond_1

    array-length v0, p0

    const/16 v1, 0x10

    if-lt v0, v1, :cond_1

    const/16 v0, 0xf

    aget v0, p0, v0

    float-to-int v0, v0

    if-ltz v0, :cond_1

    const/4 v1, 0x2

    if-gt v0, v1, :cond_0

    return v0

    :cond_0
    return v1

    :cond_1
    const/4 v0, 0x2

    return v0
.end method

.method public static getPrefEntry(Ljava/lang/String;)Ljava/lang/Object;
    .locals 5

    :try_start_0
    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    invoke-static {}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    if-nez v0, :cond_1

    const/4 p0, 0x0

    return-object p0

    :cond_1
    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "_preferences"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v0, v2, v3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v2

    if-eqz v2, :cond_2

    invoke-interface {v2}, Landroid/content/SharedPreferences;->getAll()Ljava/util/Map;

    move-result-object v2

    if-eqz v2, :cond_2

    invoke-interface {v2, p0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-interface {v2, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :cond_2

    return-object v2

    :cond_2
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "_preferences_camera"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1, v3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    if-eqz v0, :cond_3

    invoke-interface {v0}, Landroid/content/SharedPreferences;->getAll()Ljava/util/Map;

    move-result-object v0

    if-eqz v0, :cond_3

    invoke-interface {v0, p0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    :cond_3
    const/4 p0, 0x0

    return-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public static getSavedFocalLength(F)F
    .locals 4

    :try_start_0
    invoke-static {}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->isFocalLengthCyclingEnabled()Z

    move-result v0

    if-nez v0, :cond_0

    return p0

    :cond_0
    const v0, 0x3f733333    # 0.95f

    cmpg-float v0, p0, v0

    if-gez v0, :cond_1

    return p0

    :cond_1
    const v0, 0x3f933333    # 1.15f

    cmpl-float v0, p0, v0

    if-lez v0, :cond_2

    return p0

    :cond_2
    invoke-static {}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    if-nez v0, :cond_3

    return p0

    :cond_3
    const-string v1, "pixel_camera_focal_prefs"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    if-nez v0, :cond_4

    return p0

    :cond_4
    const-string v1, "pref_last_focal_length_key"

    invoke-interface {v0, v1, p0}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v0

    const v1, 0x3f733333    # 0.95f

    cmpg-float v1, v0, v1

    if-gez v1, :cond_5

    return p0

    :cond_5
    const v1, 0x3feccccd    # 1.85f

    cmpl-float v1, v0, v1

    if-lez v1, :cond_6

    return p0

    :cond_6
    const-string v1, "PixelCameraZoom"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Restored focal length: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return v0

    :catchall_0
    return p0
.end method

.method public static getSelectedLookId()I
    .locals 3

    sget v0, Lcom/google/android/patch/cameralooks/TomteInitHelper;->sSelectedLookId:I

    if-ltz v0, :cond_0

    return v0

    :cond_0
    :try_start_0
    const-string v0, "pref_sauce_key"

    invoke-static {v0}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->getPrefEntry(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_1

    const-string v0, "pref_hdr_sauce_key"

    invoke-static {v0}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->getPrefEntry(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    :cond_1
    if-eqz v0, :cond_4

    instance-of v1, v0, Ljava/lang/Integer;

    if-eqz v1, :cond_2

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    goto :goto_0

    :cond_2
    instance-of v1, v0, Ljava/lang/Number;

    if-eqz v1, :cond_3

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    goto :goto_0

    :cond_3
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    :goto_0
    invoke-static {v0}, Lqwn;->f(I)Lqym;

    move-result-object v0

    iget v0, v0, Lqym;->d:I

    sput v0, Lcom/google/android/patch/cameralooks/TomteInitHelper;->sSelectedLookId:I

    invoke-static {v0}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->loadFineTuningForLook(I)V

    return v0
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_4
    const/4 v0, 0x0

    sput v0, Lcom/google/android/patch/cameralooks/TomteInitHelper;->sSelectedLookId:I

    invoke-static {v0}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->loadFineTuningForLook(I)V

    return v0
.end method

.method public static getSharedPrefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    .locals 3

    if-nez p0, :cond_0

    invoke-static {}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "_preferences_camera"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    return-object p0
.end method

.method public static getSharpnessFactor()F
    .locals 2

    invoke-static {}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->getEdgeMode()I

    move-result v0

    int-to-float v0, v0

    const/high16 v1, 0x3f000000    # 0.5f

    mul-float/2addr v0, v1

    return v0
.end method

.method public static getShotParamsTomteType(I)I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public static getVideoEdgeMode()I
    .locals 2

    :try_start_0
    const-string v0, "pref_video_sharpness_key"

    invoke-static {v0}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->getPrefEntry(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_3

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "off"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_0

    const-string v1, "0"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    :cond_0
    const/4 v0, 0x0

    return v0

    :cond_1
    const-string v1, "reduced"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_2

    const-string v1, "fast"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_2

    const-string v1, "1"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    :cond_2
    const/4 v0, 0x1

    return v0

    :cond_3
    const/4 v0, -0x1

    return v0
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    const/4 v0, -0x1

    return v0
.end method

.method public static getVideoEncodingBitrateRange(Landroid/util/Range;Landroid/media/MediaFormat;Landroid/media/MediaCodec;)Landroid/util/Range;
    .locals 3

    :try_start_0
    if-eqz p0, :cond_0

    sget-object v0, Landroid/os/Build;->DEVICE:Ljava/lang/String;

    const-string v1, "husky"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p2}, Landroid/media/MediaCodec;->getName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "c2.google.av1.encoder"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->getVideoEncodingPreset()I

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "width"

    invoke-virtual {p1, v0}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result v0

    const-string v1, "height"

    invoke-virtual {p1, v1}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result v1

    mul-int/2addr v0, v1

    const v1, 0x7e9000

    if-ne v0, v1, :cond_0

    const v0, 0x8f0d180

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p0}, Landroid/util/Range;->getLower()Ljava/lang/Comparable;

    move-result-object v1

    invoke-virtual {p0, v1, v0}, Landroid/util/Range;->extend(Ljava/lang/Comparable;Ljava/lang/Comparable;)Landroid/util/Range;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_0
    return-object p0
.end method

.method private static getVideoEncodingPreset()I
    .locals 2

    const-string v0, "pref_video_bitrate_key"

    invoke-static {v0}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->getPrefEntry(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "high"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, "1"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, "ultra"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_0

    const-string v1, "2"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    :cond_0
    const/4 v0, 0x2

    return v0

    :cond_1
    const/4 v0, 0x1

    return v0

    :cond_2
    const/4 v0, 0x0

    return v0
.end method

.method public static getVideoNoiseReductionMode()I
    .locals 2

    :try_start_0
    const-string v0, "pref_video_noise_reduction_key"

    invoke-static {v0}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->getPrefEntry(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_3

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "off"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_0

    const-string v1, "0"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    :cond_0
    const/4 v0, 0x0

    return v0

    :cond_1
    const-string v1, "minimal"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_2

    const-string v1, "low"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_2

    const-string v1, "fast"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_2

    const-string v1, "1"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    :cond_2
    const/4 v0, 0x1

    return v0

    :cond_3
    const/4 v0, -0x1

    return v0
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    const/4 v0, -0x1

    return v0
.end method

.method public static getVideoStabilizationMode()I
    .locals 2

    :try_start_0
    const-string v0, "pref_video_stabilization_mode_key"

    invoke-static {v0}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->getPrefEntry(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_3

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ois_only"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_0

    const-string v1, "1"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    :cond_0
    const/4 v0, 0x1

    return v0

    :cond_1
    const-string v1, "off"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_2

    const-string v1, "2"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    :cond_2
    const/4 v0, 0x2

    return v0

    :cond_3
    const/4 v0, 0x0

    return v0
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    const/4 v0, 0x0

    return v0
.end method

.method private static gradeCapturedRgb(Lcom/google/googlex/gcam/InterleavedReadViewU8;[F)V
    .locals 9

    if-eqz p0, :cond_1

    invoke-static {p1}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->needsCaptureGrade([F)Z

    move-result v0

    if-eqz v0, :cond_1

    :try_start_0
    invoke-virtual {p0}, Lcom/google/googlex/gcam/InterleavedReadViewU8;->b()I

    move-result v4

    invoke-virtual {p0}, Lcom/google/googlex/gcam/InterleavedReadViewU8;->e()I

    move-result v0

    if-ne v0, v4, :cond_1

    invoke-virtual {p0}, Lcom/google/googlex/gcam/InterleavedReadViewU8;->d()I

    move-result v2

    invoke-virtual {p0}, Lcom/google/googlex/gcam/InterleavedReadViewU8;->c()I

    move-result v3

    invoke-virtual {p0}, Lcom/google/googlex/gcam/InterleavedReadViewU8;->f()I

    move-result v5

    invoke-virtual {p0}, Lcom/google/googlex/gcam/InterleavedReadViewU8;->g()Laaev;

    move-result-object v0

    if-eqz v0, :cond_1

    iget-wide v0, v0, Laaev;->a:J

    const/16 v8, 0xb

    aget v8, p1, v8

    float-to-int v8, v8

    invoke-static {}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->ensureNativeLoaded()V

    if-eqz v8, :cond_0

    invoke-static/range {v0 .. v5}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->nativeProcessFrontBacklightImage(JIIII)V

    :cond_0
    const/4 v6, 0x0

    aget v6, p1, v6

    float-to-int v6, v6

    move-object v7, p1

    invoke-static/range {v0 .. v7}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->nativeProcessRasterImage(JIIIII[F)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :cond_1
    return-void

    :catch_0
    move-exception v0

    return-void
.end method

.method public static gradeCapturedYuv(Lcom/google/googlex/gcam/YuvImage;Lcom/google/googlex/gcam/ShotMetadata;)V
    .locals 7

    if-eqz p0, :cond_3

    invoke-static {p1}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->captureLookState(Lcom/google/googlex/gcam/ShotMetadata;)[F

    move-result-object p1

    invoke-static {p1}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->needsCaptureGrade([F)Z

    move-result v0

    if-eqz v0, :cond_3

    const/4 v2, 0x0

    move-object v3, v2

    move-object v4, v2

    :try_start_0
    invoke-virtual {p0}, Lcom/google/googlex/gcam/YuvImage;->b()I

    move-result v0

    invoke-virtual {p0}, Lcom/google/googlex/gcam/YuvImage;->a()I

    move-result v1

    const/4 v5, 0x3

    new-instance v6, Lcom/google/googlex/gcam/InterleavedImageU8;

    invoke-direct {v6, v0, v1, v5}, Lcom/google/googlex/gcam/InterleavedImageU8;-><init>(III)V

    move-object v2, v6

    invoke-virtual {v2}, Lcom/google/googlex/gcam/InterleavedImageU8;->g()Lcom/google/googlex/gcam/InterleavedWriteViewU8;

    move-result-object v3

    invoke-static {p0, v3}, Lcom/google/googlex/gcam/image/YuvUtils;->c(Lcom/google/googlex/gcam/YuvImage;Lcom/google/googlex/gcam/InterleavedWriteViewU8;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {v2}, Lcom/google/googlex/gcam/InterleavedImageU8;->f()Lcom/google/googlex/gcam/InterleavedReadViewU8;

    move-result-object v4

    invoke-static {v4, p1}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->gradeCapturedRgb(Lcom/google/googlex/gcam/InterleavedReadViewU8;[F)V

    invoke-static {v4, p0}, Lcom/google/googlex/gcam/image/YuvUtils;->a(Lcom/google/googlex/gcam/InterleavedReadViewU8;Lcom/google/googlex/gcam/YuvImage;)Z
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    :cond_0
    :goto_0
    if-eqz v4, :cond_1

    invoke-virtual {v4}, Lcom/google/googlex/gcam/InterleavedReadViewU8;->h()V

    :cond_1
    if-eqz v3, :cond_2

    invoke-virtual {v3}, Lcom/google/googlex/gcam/InterleavedWriteViewU8;->c()V

    :cond_2
    if-eqz v2, :cond_3

    invoke-virtual {v2}, Lcom/google/googlex/gcam/InterleavedImageU8;->h()V

    :cond_3
    return-void
.end method

.method public static gradePreview(Landroid/hardware/HardwareBuffer;IJ)Landroid/hardware/HardwareBuffer;
    .locals 3

    sget v0, Lcom/google/android/patch/cameralooks/TomteInitHelper;->sCurrentModeOrdinal:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_0

    const/4 v1, 0x6

    if-eq v0, v1, :cond_0

    const/16 v1, 0x9

    if-ne v0, v1, :cond_3

    :cond_0
    sget-boolean v1, Lcom/google/android/patch/cameralooks/TomteInitHelper;->sLookChangeInProgress:Z

    if-nez v1, :cond_4

    :try_start_0
    invoke-static {}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->getSelectedLookId()I

    move-result v0

    if-gtz v0, :cond_1

    invoke-static {}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->hasActiveFineTuning()Z

    move-result v1

    if-eqz v1, :cond_3

    :cond_1
    invoke-static {}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->ensureNativeLoaded()V

    invoke-static {p0, v0, p1, p2, p3}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->nativeGradePreview(Landroid/hardware/HardwareBuffer;IIJ)Landroid/hardware/HardwareBuffer;

    move-result-object v2

    sget-boolean v1, Lcom/google/android/patch/cameralooks/TomteInitHelper;->sLookChangeInProgress:Z

    if-nez v1, :cond_2

    sget v1, Lcom/google/android/patch/cameralooks/TomteInitHelper;->sSelectedLookId:I

    if-ne v0, v1, :cond_2

    return-object v2

    :cond_2
    invoke-static {v2, p0}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->closeGradedPreview(Landroid/hardware/HardwareBuffer;Landroid/hardware/HardwareBuffer;)V

    goto :goto_0
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    move-exception v0

    :cond_3
    return-object p0

    :cond_4
    :goto_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public static hasActiveFineTuning()Z
    .locals 3

    sget v0, Lcom/google/android/patch/cameralooks/TomteInitHelper;->sFineTuneContrast:F

    const/4 v1, 0x0

    cmpl-float v2, v0, v1

    if-eqz v2, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    sget v0, Lcom/google/android/patch/cameralooks/TomteInitHelper;->sFineTuneShadows:F

    cmpl-float v2, v0, v1

    if-eqz v2, :cond_1

    const/4 v0, 0x1

    return v0

    :cond_1
    sget v0, Lcom/google/android/patch/cameralooks/TomteInitHelper;->sFineTuneHighlights:F

    cmpl-float v2, v0, v1

    if-eqz v2, :cond_2

    const/4 v0, 0x1

    return v0

    :cond_2
    sget v0, Lcom/google/android/patch/cameralooks/TomteInitHelper;->sFineTuneVibrance:F

    cmpl-float v2, v0, v1

    if-eqz v2, :cond_3

    const/4 v0, 0x1

    return v0

    :cond_3
    sget v0, Lcom/google/android/patch/cameralooks/TomteInitHelper;->sFineTuneTint:F

    cmpl-float v2, v0, v1

    if-eqz v2, :cond_4

    const/4 v0, 0x1

    return v0

    :cond_4
    sget v0, Lcom/google/android/patch/cameralooks/TomteInitHelper;->sFineTuneWarmth:F

    cmpl-float v2, v0, v1

    if-eqz v2, :cond_5

    const/4 v0, 0x1

    return v0

    :cond_5
    sget v0, Lcom/google/android/patch/cameralooks/TomteInitHelper;->sFineTuneSharpness:F

    const/high16 v1, 0x3f800000    # 1.0f

    sub-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    const v1, 0x3c23d70a    # 0.01f

    cmpl-float v0, v0, v1

    if-lez v0, :cond_6

    const/4 v0, 0x1

    return v0

    :cond_6
    const/4 v0, 0x0

    return v0
.end method

.method private static hasCaptureFineTuning([F)Z
    .locals 4

    const/4 v0, 0x1

    const/4 v1, 0x7

    const/4 v2, 0x0

    :goto_0
    if-ge v0, v1, :cond_0

    aget v3, p0, v0

    cmpl-float v3, v3, v2

    if-nez v3, :cond_1

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    aget v0, p0, v1

    const/high16 v1, 0x3f800000    # 1.0f

    sub-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    const v1, 0x3c23d70a    # 0.01f

    cmpl-float v0, v0, v1

    if-gtz v0, :cond_1

    const/4 v0, 0x0

    return v0

    :cond_1
    const/4 v0, 0x1

    return v0
.end method

.method private static hasCustomPhotoDenoise([F)Z
    .locals 1

    invoke-static {p0}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->getPhotoDenoiseMode([F)I

    move-result p0

    const/4 v0, 0x2

    if-ge p0, v0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public static inflatePolishSliderContainers(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;)V
    .locals 5

    if-eqz p0, :cond_0

    if-nez p1, :cond_1

    :cond_0
    return-void

    :cond_1
    const/4 v0, 0x0

    :goto_0
    const/4 v1, 0x3

    if-ge v0, v1, :cond_0

    const v1, 0x7f0d0280

    const/4 v2, 0x0

    invoke-virtual {p0, v1, p1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v1

    if-eqz v1, :cond_3

    mul-int/lit8 v2, v0, 0x2

    const v3, 0x7f0a0672

    add-int/2addr v3, v2

    invoke-virtual {v1, v3}, Landroid/view/View;->setId(I)V

    const v4, 0x7f0a0671

    invoke-virtual {v1, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    if-eqz v4, :cond_2

    add-int/lit8 v3, v3, 0x1

    invoke-virtual {v4, v3}, Landroid/view/View;->setId(I)V

    :cond_2
    invoke-virtual {p1, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    :cond_3
    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method

.method public static is60FpsHdrSupported()Z
    .locals 3

    sget-object v0, Landroid/os/Build;->DEVICE:Ljava/lang/String;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return v0

    :cond_0
    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "caiman"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    const/4 v0, 0x1

    return v0

    :cond_1
    const-string v1, "komodo"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    const/4 v0, 0x1

    return v0

    :cond_2
    const-string v1, "comet"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    const/4 v0, 0x1

    return v0

    :cond_3
    const/4 v0, 0x0

    return v0
.end method

.method public static isCustomLook(Lqym;)Z
    .locals 1

    if-nez p0, :cond_0

    const/4 v0, 0x0

    return v0

    :cond_0
    iget v0, p0, Lqym;->d:I

    invoke-static {v0}, Lcom/google/android/patch/cameralooks/TomteLutManager;->isUserLutId(I)Z

    move-result v0

    return v0
.end method

.method public static isCustomUserLut(Lqym;)Z
    .locals 2

    if-eqz p0, :cond_0

    iget v0, p0, Lqym;->d:I

    const/16 v1, 0x64

    if-lt v0, v1, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public static isFocalLengthCyclingEnabled()Z
    .locals 3

    :try_start_0
    const-string v0, "pref_camera_focal_length_cycling_key"

    invoke-static {v0}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->getPrefEntry(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->checkPrefValue(Ljava/lang/Object;Z)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    invoke-static {v0}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->getSharedPrefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    if-eqz v0, :cond_1

    const-string v2, "pref_camera_focal_length_cycling_key"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return v0

    :catchall_0
    :cond_1
    const/4 v0, 0x0

    return v0
.end method

.method public static isFrontBacklightFixActive()Z
    .locals 1

    invoke-static {}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->isFrontCameraActive()Z

    move-result v0

    return v0
.end method

.method public static isFrontCameraActive()Z
    .locals 1

    sget-boolean v0, Lcom/google/android/patch/cameralooks/TomteInitHelper;->sIsFrontCamera:Z

    return v0
.end method

.method public static isFrontPhoto()Z
    .locals 2

    sget-boolean v0, Lcom/google/android/patch/cameralooks/TomteInitHelper;->sIsFrontCamera:Z

    if-eqz v0, :cond_0

    sget v0, Lcom/google/android/patch/cameralooks/TomteInitHelper;->sCurrentModeOrdinal:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    return v1

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method private static isLookCaptureMode(I)Z
    .locals 2

    const/4 v1, 0x1

    if-eq p0, v1, :cond_0

    const/4 v1, 0x6

    if-eq p0, v1, :cond_0

    const/16 v1, 0x9

    if-ne p0, v1, :cond_1

    :cond_0
    const/4 v0, 0x1

    return v0

    :cond_1
    const/4 v0, 0x0

    return v0
.end method

.method public static isManualLensActive(Ljava/lang/Object;)Z
    .locals 4

    if-eqz p0, :cond_0

    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "as"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    invoke-virtual {v0, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_0

    instance-of v1, v0, Luvs;

    if-eqz v1, :cond_0

    check-cast v0, Luvs;

    invoke-interface {v0}, Luvs;->d()Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_0

    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v1, v0}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_0
    :try_start_1
    const-string v0, "pref_manual_lens"

    invoke-static {v0}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->getPrefEntry(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_4

    instance-of v1, v0, Ljava/lang/Integer;

    if-eqz v1, :cond_1

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_4

    return v1

    :cond_1
    instance-of v1, v0, Ljava/lang/Number;

    if-eqz v1, :cond_2

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_4

    return v1

    :cond_2
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "1"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    const-string v1, "true"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_4

    :cond_3
    const/4 v0, 0x1

    return v0

    :cond_4
    const/4 v0, 0x0

    invoke-static {v0}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->getSharedPrefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    if-eqz v0, :cond_7

    const-string v1, "pref_manual_lens"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    const/4 v3, 0x1

    if-ne v1, v3, :cond_5

    return v3

    :cond_5
    const-string v1, "pref_manual_lens"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_7

    const-string v1, "1"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_6

    const-string v1, "true"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_7

    :cond_6
    const/4 v0, 0x1

    return v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :catchall_1
    :cond_7
    const/4 v0, 0x0

    return v0
.end method

.method public static isMaxBrightnessEnabled()Z
    .locals 2

    const-string v0, "pref_camera_max_brightness_key"

    invoke-static {v0}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->getPrefEntry(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->checkPrefValue(Ljava/lang/Object;Z)Z

    move-result v0

    return v0
.end method

.method private static isPhotoSettingsMode(I)Z
    .locals 2

    if-eqz p0, :cond_0

    const/4 v1, 0x2

    if-eq p0, v1, :cond_0

    const/4 v1, 0x5

    if-eq p0, v1, :cond_0

    const/16 v1, 0x8

    if-eq p0, v1, :cond_0

    const/16 v1, 0xa

    if-eq p0, v1, :cond_0

    const/16 v1, 0xb

    if-eq p0, v1, :cond_0

    const/16 v1, 0xc

    if-eq p0, v1, :cond_0

    const/16 v1, 0x12

    if-eq p0, v1, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public static isPixel10Family()Z
    .locals 3

    :try_start_0
    sget-object v0, Landroid/os/Build;->MODEL:Ljava/lang/String;

    if-eqz v0, :cond_0

    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "pixel 10"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    sget-object v0, Landroid/os/Build;->DEVICE:Ljava/lang/String;

    if-eqz v0, :cond_2

    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "frankel"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, "blazer"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, "mustang"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, "rango"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    :cond_1
    const/4 v0, 0x1

    return v0

    :cond_2
    sget-object v0, Landroid/os/Build;->HARDWARE:Ljava/lang/String;

    if-eqz v0, :cond_3

    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "laguna"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz v0, :cond_3

    const/4 v0, 0x1

    return v0

    :catch_0
    :cond_3
    const/4 v0, 0x0

    return v0
.end method

.method public static isRawSeparateFolderEnabled()Z
    .locals 3

    :try_start_0
    const-string v0, "pref_camera_raw_separate_folder_key"

    invoke-static {v0}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->getPrefEntry(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->checkPrefValue(Ljava/lang/Object;Z)Z

    move-result v0

    return v0

    :cond_0
    const/4 v0, 0x0

    invoke-static {v0}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->getSharedPrefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    if-eqz v0, :cond_1

    const-string v2, "pref_camera_raw_separate_folder_key"

    const/4 v1, 0x0

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    return v0

    :cond_1
    const/4 v0, 0x0

    return v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    const/4 v0, 0x0

    return v0
.end method

.method public static isVideoMode()Z
    .locals 2

    sget v0, Lcom/google/android/patch/cameralooks/TomteInitHelper;->sCurrentModeOrdinal:I

    const/4 v1, 0x2

    if-eq v0, v1, :cond_0

    const/16 v1, 0x8

    if-eq v0, v1, :cond_0

    const/4 v0, 0x0

    return v0

    :cond_0
    const/4 v0, 0x1

    return v0
.end method

.method private static jpegRgbPixelStride(Lcom/google/googlex/gcam/InterleavedReadViewU8;)I
    .locals 3

    invoke-virtual {p0}, Lcom/google/googlex/gcam/InterleavedReadViewU8;->a()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_2

    invoke-virtual {p0}, Lcom/google/googlex/gcam/InterleavedReadViewU8;->b()I

    move-result v0

    invoke-virtual {p0}, Lcom/google/googlex/gcam/InterleavedReadViewU8;->e()I

    move-result v1

    const/4 v2, 0x4

    if-ne v0, v2, :cond_0

    if-eq v1, v2, :cond_1

    goto :goto_0

    :cond_0
    const/4 v2, 0x3

    if-ne v0, v2, :cond_2

    if-eq v1, v2, :cond_1

    const/4 v2, 0x4

    if-ne v1, v2, :cond_2

    :cond_1
    return v1

    :cond_2
    :goto_0
    const/4 v0, 0x0

    return v0
.end method

.method public static jpegSpecialType(Lmkb;[B)Lmkb;
    .locals 4

    sget-object v0, Lmkb;->a:Lmkb;

    if-ne p0, v0, :cond_0

    invoke-static {p1}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->parseJpegDimensions([B)[I

    move-result-object v0

    const/4 v1, 0x0

    aget v1, v0, v1

    const/4 v2, 0x1

    aget v0, v0, v2

    int-to-long v2, v1

    int-to-long v0, v0

    mul-long/2addr v0, v2

    const-wide/32 v2, 0x1312d00

    cmp-long v0, v0, v2

    if-lez v0, :cond_0

    sget-object p0, Lmkb;->p:Lmkb;

    :cond_0
    return-object p0
.end method

.method public static launchLutManager(Landroid/content/Context;)V
    .locals 0

    invoke-static {p0}, Lcom/google/android/patch/cameralooks/TomteLutActivity;->launch(Landroid/content/Context;)V

    return-void
.end method

.method public static loadFineTuningForLook(I)V
    .locals 5

    invoke-static {p0}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->clearFineTuning(I)F

    move-result v4

    :try_start_0
    if-ltz p0, :cond_2

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "pref_tomte_aura_key_"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->getPrefEntry(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, ","

    invoke-virtual {v1, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    array-length v2, v1

    const/4 v3, 0x3

    if-lt v2, v3, :cond_0

    const/4 v2, 0x0

    aget-object v2, v1, v2

    invoke-static {v2}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v2

    sput v2, Lcom/google/android/patch/cameralooks/TomteInitHelper;->sFineTuneContrast:F

    const/4 v2, 0x1

    aget-object v2, v1, v2

    invoke-static {v2}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v2

    sput v2, Lcom/google/android/patch/cameralooks/TomteInitHelper;->sFineTuneShadows:F

    const/4 v2, 0x2

    aget-object v1, v1, v2

    invoke-static {v1}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v1

    sput v1, Lcom/google/android/patch/cameralooks/TomteInitHelper;->sFineTuneHighlights:F

    const/4 v1, 0x1

    sput-boolean v1, Lcom/google/android/patch/cameralooks/TomteInitHelper;->sHasCustomTone:Z

    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "pref_tomte_caps_key_"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->getPrefEntry(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, ","

    invoke-virtual {v1, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    array-length v2, v1

    const/4 v3, 0x3

    if-lt v2, v3, :cond_1

    const/4 v2, 0x0

    aget-object v2, v1, v2

    invoke-static {v2}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v2

    sput v2, Lcom/google/android/patch/cameralooks/TomteInitHelper;->sFineTuneVibrance:F

    const/4 v2, 0x1

    aget-object v2, v1, v2

    invoke-static {v2}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v2

    sput v2, Lcom/google/android/patch/cameralooks/TomteInitHelper;->sFineTuneTint:F

    const/4 v2, 0x2

    aget-object v1, v1, v2

    invoke-static {v1}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v1

    sput v1, Lcom/google/android/patch/cameralooks/TomteInitHelper;->sFineTuneWarmth:F

    const/4 v1, 0x1

    sput-boolean v1, Lcom/google/android/patch/cameralooks/TomteInitHelper;->sHasCustomColor:Z

    goto :goto_0

    :cond_1
    :goto_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "pref_tomte_extra_key_"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->getPrefEntry(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_2

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, ","

    invoke-virtual {v1, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    array-length v2, v1

    const/4 v3, 0x1

    if-lt v2, v3, :cond_2

    const/4 v3, 0x0

    aget-object v3, v1, v3

    invoke-static {v3}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v3

    sput v3, Lcom/google/android/patch/cameralooks/TomteInitHelper;->sFineTuneSharpness:F

    const/4 v3, 0x1

    sput-boolean v3, Lcom/google/android/patch/cameralooks/TomteInitHelper;->sHasCustomDetail:Z

    const/4 v3, 0x2

    if-lt v2, v3, :cond_2

    const/4 v2, 0x1

    aget-object v1, v1, v2

    invoke-static {v1}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v1

    move v4, v1
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_2
    invoke-static {p0}, Lcom/google/android/patch/cameralooks/TomteLutManager;->getPresetSliders(I)[F

    move-result-object v0

    if-eqz v0, :cond_3

    array-length v1, v0

    const/16 v2, 0x8

    if-lt v1, v2, :cond_3

    const/4 v1, 0x0

    aget v1, v0, v1

    sput v1, Lcom/google/android/patch/cameralooks/TomteInitHelper;->sFineTuneContrast:F

    const/4 v1, 0x1

    aget v1, v0, v1

    sput v1, Lcom/google/android/patch/cameralooks/TomteInitHelper;->sFineTuneShadows:F

    const/4 v1, 0x2

    aget v1, v0, v1

    sput v1, Lcom/google/android/patch/cameralooks/TomteInitHelper;->sFineTuneHighlights:F

    const/4 v1, 0x3

    aget v1, v0, v1

    sput v1, Lcom/google/android/patch/cameralooks/TomteInitHelper;->sFineTuneVibrance:F

    const/4 v1, 0x4

    aget v1, v0, v1

    sput v1, Lcom/google/android/patch/cameralooks/TomteInitHelper;->sFineTuneTint:F

    const/4 v1, 0x5

    aget v1, v0, v1

    sput v1, Lcom/google/android/patch/cameralooks/TomteInitHelper;->sFineTuneWarmth:F

    const/4 v1, 0x6

    aget v1, v0, v1

    sput v1, Lcom/google/android/patch/cameralooks/TomteInitHelper;->sFineTuneSharpness:F

    const/4 v1, 0x7

    aget v4, v0, v1

    const/4 v1, 0x1

    sput-boolean v1, Lcom/google/android/patch/cameralooks/TomteInitHelper;->sHasCustomTone:Z

    sput-boolean v1, Lcom/google/android/patch/cameralooks/TomteInitHelper;->sHasCustomColor:Z

    sput-boolean v1, Lcom/google/android/patch/cameralooks/TomteInitHelper;->sHasCustomDetail:Z

    :cond_3
    sput v4, Lcom/google/android/patch/cameralooks/TomteInitHelper;->sFineTuneGrain:F

    invoke-static {}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->syncFineTuningToNative()V

    return-void
.end method

.method public static loadOptionDescriptions(Lcom/google/android/apps/camera/ui/preference/ListWithDescriptionsPreferenceCompat;)V
    .locals 5

    iget-object v0, p0, Lcom/google/android/apps/camera/ui/preference/ListWithDescriptionsPreferenceCompat;->E:[Ljava/lang/CharSequence;

    if-nez v0, :cond_0

    iget-object v0, p0, Landroidx/preference/Preference;->r:Ljava/lang/String;

    if-eqz v0, :cond_0

    const-string v1, "_key"

    invoke-virtual {v0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    add-int/lit8 v1, v1, -0x4

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    const-string v1, "_entrydescriptions"

    invoke-virtual {v0, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Landroidx/preference/Preference;->j:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    const-string v3, "array"

    invoke-virtual {v2, v0, v3, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {v2, v0}, Landroid/content/res/Resources;->getTextArray(I)[Ljava/lang/CharSequence;

    move-result-object v0

    iget-object v1, p0, Landroidx/preference/ListPreference;->g:[Ljava/lang/CharSequence;

    if-eqz v1, :cond_0

    array-length v3, v1

    array-length v4, v0

    if-ne v3, v4, :cond_0

    iput-object v0, p0, Lcom/google/android/apps/camera/ui/preference/ListWithDescriptionsPreferenceCompat;->E:[Ljava/lang/CharSequence;

    :cond_0
    return-void
.end method

.method private static native nativeFinishPhotoJpegNr(JIIIIFFI)V
.end method

.method private static native nativeGradePreview(Landroid/hardware/HardwareBuffer;IIJ)Landroid/hardware/HardwareBuffer;
.end method

.method public static native nativeProcessFrontBacklightImage(JIIII)V
.end method

.method public static native nativeProcessRasterImage(JIIIII[F)V
.end method

.method public static native nativeSetFineTuning(FFFFFFF)V
.end method

.method private static needsCaptureGrade([F)Z
    .locals 1

    if-eqz p0, :cond_1

    const/16 v0, 0xa

    aget v0, p0, v0

    float-to-int v0, v0

    invoke-static {v0}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->isLookCaptureMode(I)Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v0, 0x0

    aget v0, p0, v0

    float-to-int v0, v0

    if-nez v0, :cond_0

    const/16 v0, 0xb

    aget v0, p0, v0

    float-to-int v0, v0

    if-nez v0, :cond_0

    invoke-static {p0}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->hasCaptureFineTuning([F)Z

    move-result v0

    return v0

    :cond_0
    const/4 v0, 0x1

    return v0

    :cond_1
    const/4 v0, 0x0

    return v0
.end method

.method public static onBrightnessPrefChanged(Z)V
    .locals 3

    :try_start_0
    sget-object v0, Lcom/google/android/patch/cameralooks/TomteInitHelper;->sCurrentActivity:Ljava/lang/ref/WeakReference;

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/Activity;

    if-nez v0, :cond_1

    return-void

    :cond_1
    instance-of v1, v0, Lcom/google/android/apps/camera/activity/main/CameraActivity;

    if-nez v1, :cond_2

    instance-of v1, v0, Lcom/google/android/apps/camera/activity/SecureCameraActivity;

    if-nez v1, :cond_2

    instance-of v1, v0, Lcom/google/android/apps/camera/activity/CaptureActivity;

    if-nez v1, :cond_2

    return-void

    :cond_2
    invoke-virtual {v0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    if-nez v0, :cond_3

    return-void

    :cond_3
    invoke-virtual {v0}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v1

    if-nez v1, :cond_4

    return-void

    :cond_4
    if-eqz p0, :cond_5

    const/high16 v2, 0x3f800000    # 1.0f

    iput v2, v1, Landroid/view/WindowManager$LayoutParams;->screenBrightness:F

    goto :goto_0

    :cond_5
    const/high16 v2, -0x40800000    # -1.0f

    iput v2, v1, Landroid/view/WindowManager$LayoutParams;->screenBrightness:F

    :goto_0
    invoke-virtual {v0, v1}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method public static onLookObjectSelected(Lqym;)V
    .locals 2

    if-eqz p0, :cond_0

    sput-object p0, Lcom/google/android/patch/cameralooks/TomteInitHelper;->sLastSelectedLook:Lqym;

    iget v0, p0, Lqym;->d:I

    invoke-static {v0}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->onLookSelected(I)V

    return-void

    :cond_0
    return-void
.end method

.method public static declared-synchronized onLookSelected(I)V
    .locals 3

    const-class v2, Lcom/google/android/patch/cameralooks/TomteInitHelper;

    monitor-enter v2

    :try_start_0
    sget v0, Lcom/google/android/patch/cameralooks/TomteInitHelper;->sSelectedLookId:I

    if-eq v0, p0, :cond_0

    const/4 v0, 0x1

    sput-boolean v0, Lcom/google/android/patch/cameralooks/TomteInitHelper;->sLookChangeInProgress:Z

    invoke-static {}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->ensureNativeLoaded()V

    invoke-static {p0}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->loadFineTuningForLook(I)V

    sput p0, Lcom/google/android/patch/cameralooks/TomteInitHelper;->sSelectedLookId:I

    const/4 v0, 0x0

    sput-boolean v0, Lcom/google/android/patch/cameralooks/TomteInitHelper;->sLookChangeInProgress:Z

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "TomteInitHelper.onLookSelected: lookId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "PATCH_LOOKS"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    monitor-exit v2

    return-void

    :catchall_0
    move-exception v0

    const/4 v1, 0x0

    sput-boolean v1, Lcom/google/android/patch/cameralooks/TomteInitHelper;->sLookChangeInProgress:Z

    monitor-exit v2

    throw v0
.end method

.method public static onUserLutDeleted(Landroid/content/Context;I)V
    .locals 1

    invoke-static {}, Lcom/google/android/patch/cameralooks/TomteLutManager;->markDirtyForUi()V

    sget v0, Lcom/google/android/patch/cameralooks/TomteInitHelper;->sSelectedLookId:I

    if-ne v0, p1, :cond_0

    const/4 v0, 0x0

    invoke-static {p0, v0}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->selectUserLut(Landroid/content/Context;I)V

    :cond_0
    return-void
.end method

.method public static parseJpegDimensions([B)[I
    .locals 8

    const/4 v0, 0x2

    new-array v1, v0, [I

    if-eqz p0, :cond_9

    array-length v2, p0

    const/16 v3, 0xa

    if-ge v2, v3, :cond_0

    goto/16 :goto_3

    :cond_0
    const/4 v2, 0x0

    aget-byte v3, p0, v2

    and-int/lit16 v3, v3, 0xff

    const/16 v4, 0xff

    if-ne v3, v4, :cond_9

    const/4 v3, 0x1

    aget-byte v5, p0, v3

    and-int/lit16 v5, v5, 0xff

    const/16 v6, 0xd8

    if-eq v5, v6, :cond_1

    goto :goto_3

    :cond_1
    array-length v5, p0

    add-int/lit8 v5, v5, -0x8

    const/high16 v6, 0x40000

    if-le v5, v6, :cond_2

    const/high16 v5, 0x40000

    :cond_2
    :goto_0
    if-ge v0, v5, :cond_9

    aget-byte v6, p0, v0

    and-int/lit16 v6, v6, 0xff

    if-ne v6, v4, :cond_8

    add-int/lit8 v6, v0, 0x1

    aget-byte v6, p0, v6

    and-int/lit16 v6, v6, 0xff

    const/16 v7, 0xc0

    if-eq v6, v7, :cond_5

    const/16 v7, 0xc1

    if-eq v6, v7, :cond_5

    const/16 v7, 0xc2

    if-ne v6, v7, :cond_3

    goto :goto_1

    :cond_3
    const/16 v7, 0xda

    if-eq v6, v7, :cond_9

    const/16 v7, 0xd9

    if-ne v6, v7, :cond_4

    goto :goto_3

    :cond_4
    const/16 v7, 0xd8

    if-eq v6, v7, :cond_8

    if-eq v6, v3, :cond_8

    const/16 v7, 0xd0

    if-lt v6, v7, :cond_6

    const/16 v7, 0xd7

    if-gt v6, v7, :cond_6

    goto :goto_2

    :cond_5
    :goto_1
    add-int/lit8 v4, v0, 0x5

    aget-byte v4, p0, v4

    and-int/lit16 v4, v4, 0xff

    shl-int/lit8 v4, v4, 0x8

    add-int/lit8 v5, v0, 0x6

    aget-byte v5, p0, v5

    and-int/lit16 v5, v5, 0xff

    or-int/2addr v4, v5

    aput v4, v1, v3

    add-int/lit8 v3, v0, 0x7

    aget-byte v3, p0, v3

    and-int/lit16 v3, v3, 0xff

    shl-int/lit8 v3, v3, 0x8

    add-int/lit8 v0, v0, 0x8

    aget-byte p0, p0, v0

    and-int/lit16 p0, p0, 0xff

    or-int/2addr p0, v3

    aput p0, v1, v2

    return-object v1

    :cond_6
    add-int/lit8 v6, v0, 0x2

    aget-byte v6, p0, v6

    and-int/lit16 v6, v6, 0xff

    shl-int/lit8 v6, v6, 0x8

    add-int/lit8 v7, v0, 0x3

    aget-byte v7, p0, v7

    and-int/lit16 v7, v7, 0xff

    or-int/2addr v6, v7

    if-ge v6, v3, :cond_7

    goto :goto_3

    :cond_7
    add-int/lit8 v6, v6, 0x2

    add-int/2addr v0, v6

    goto :goto_0

    :cond_8
    :goto_2
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_9
    :goto_3
    return-object v1
.end method

.method private static photoTimestampCaption(Lcom/google/googlex/gcam/ShotMetadata;)Ljava/lang/String;
    .locals 5

    :try_start_0
    const-wide/16 v1, 0x0

    invoke-static {p0}, Lcom/google/googlex/gcam/ShotMetadata;->a(Lcom/google/googlex/gcam/ShotMetadata;)J

    move-result-wide v3

    cmp-long v0, v1, v3

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/google/googlex/gcam/ShotMetadata;->b()J

    move-result-wide v1

    :cond_0
    invoke-static {}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const/4 v3, 0x0

    invoke-static {p0, v3}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->resolveCaptureLookName(Lcom/google/googlex/gcam/ShotMetadata;Luhf;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v1, v2, v3}, Lcom/google/android/patch/cameralooks/TomtePhotoTimestamp;->caption(Landroid/content/Context;JLjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    move-exception v0

    const/4 v0, 0x0

    return-object v0
.end method

.method private static photoTimestampOrientation(Laaeb;Lcom/google/googlex/gcam/ShotMetadata;)I
    .locals 5

    const/4 v0, 0x1

    if-eqz p0, :cond_0

    iget v1, p0, Laaeb;->j:I

    if-le v1, v0, :cond_0

    return v1

    :cond_0
    :try_start_0
    invoke-static {p1}, Lcom/google/googlex/gcam/ShotMetadata;->a(Lcom/google/googlex/gcam/ShotMetadata;)J

    move-result-wide v1

    const-wide/16 v3, 0x0

    cmp-long v1, v1, v3

    if-eqz v1, :cond_1

    invoke-virtual {p1}, Lcom/google/googlex/gcam/ShotMetadata;->f()Laaeb;

    move-result-object v1

    if-eqz v1, :cond_1

    iget v1, v1, Laaeb;->j:I

    if-lt v1, v0, :cond_1

    return v1
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    move-exception v1

    :cond_1
    return v0
.end method

.method public static pickCustomNameOrFallback(Ljava/lang/String;Lqym;)Ljava/lang/String;
    .locals 1

    invoke-static {p1}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->getCustomLookDisplayName(Lqym;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    return-object v0

    :cond_0
    return-object p0
.end method

.method public static processJpegRgbCapture(Lcom/google/googlex/gcam/InterleavedReadViewU8;Lcom/google/googlex/gcam/ShotMetadata;)V
    .locals 4

    invoke-static {p1}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->captureLookState(Lcom/google/googlex/gcam/ShotMetadata;)[F

    move-result-object v0

    invoke-static {p0, v0}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->gradeCapturedRgb(Lcom/google/googlex/gcam/InterleavedReadViewU8;[F)V

    move-object v3, v0

    const/16 v1, 0x9

    aget v1, v0, v1

    const/16 v2, 0x8

    aget v0, v0, v2

    invoke-static {p0, v0, v1, v3}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->finishJpegRgb(Lcom/google/googlex/gcam/InterleavedReadViewU8;FF[F)V

    invoke-static {p1}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->photoTimestampCaption(Lcom/google/googlex/gcam/ShotMetadata;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_0

    const/4 v0, 0x0

    invoke-static {v0, p1}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->photoTimestampOrientation(Laaeb;Lcom/google/googlex/gcam/ShotMetadata;)I

    move-result v0

    invoke-static {p0, v0, v1}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->stampJpegRgb(Lcom/google/googlex/gcam/InterleavedReadViewU8;ILjava/lang/String;)V

    :cond_0
    return-void
.end method

.method public static processJpegYuvCapture(Lcom/google/googlex/gcam/YuvReadView;Lcom/google/googlex/gcam/ShotMetadata;)V
    .locals 13

    invoke-static {p0, p1}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->finishJpegYuv(Lcom/google/googlex/gcam/YuvReadView;Lcom/google/googlex/gcam/ShotMetadata;)V

    invoke-static {p1}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->photoTimestampCaption(Lcom/google/googlex/gcam/ShotMetadata;)Ljava/lang/String;

    move-result-object v10

    if-eqz p0, :cond_4

    if-eqz v10, :cond_4

    const/4 v11, 0x0

    const/4 v12, 0x0

    :try_start_0
    invoke-static {v11, p1}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->photoTimestampOrientation(Laaeb;Lcom/google/googlex/gcam/ShotMetadata;)I

    move-result v9

    iget-wide v0, p0, Lcom/google/googlex/gcam/YuvReadView;->a:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-eqz v4, :cond_2

    invoke-static {v0, v1, p0}, Lcom/google/googlex/gcam/GcamModuleJNI;->YuvReadView_luma(JLcom/google/googlex/gcam/YuvReadView;)J

    move-result-wide v6

    cmp-long v4, v6, v2

    if-eqz v4, :cond_2

    new-instance v0, Lcom/google/googlex/gcam/GrayReadViewU8;

    const/4 v4, 0x1

    invoke-direct {v0, v6, v7, v4}, Lcom/google/googlex/gcam/GrayReadViewU8;-><init>(JZ)V

    move-object v11, v0

    invoke-virtual {v11}, Lcom/google/googlex/gcam/GrayReadViewU8;->a()I

    move-result v0

    if-ne v0, v4, :cond_2

    invoke-static {v6, v7, v11}, Lcom/google/googlex/gcam/GcamModuleJNI;->GrayReadViewU8_width(JLcom/google/googlex/gcam/GrayReadViewU8;)I

    move-result v2

    invoke-static {v6, v7, v11}, Lcom/google/googlex/gcam/GcamModuleJNI;->GrayReadViewU8_height(JLcom/google/googlex/gcam/GrayReadViewU8;)I

    move-result v3

    invoke-virtual {v11}, Lcom/google/googlex/gcam/GrayReadViewU8;->b()I

    move-result v5

    invoke-static {v6, v7, v11}, Lcom/google/googlex/gcam/GcamModuleJNI;->GrayReadViewU8_data(JLcom/google/googlex/gcam/GrayReadViewU8;)J

    move-result-wide v0

    const-wide/16 v6, 0x0

    invoke-virtual {p0}, Lcom/google/googlex/gcam/YuvReadView;->c()Laafb;

    move-result-object p1

    sget-object v8, Laafb;->b:Laafb;

    if-eq p1, v8, :cond_0

    sget-object v8, Laafb;->c:Laafb;

    if-ne p1, v8, :cond_1

    :cond_0
    iget-wide v6, p0, Lcom/google/googlex/gcam/YuvReadView;->a:J

    invoke-static {v6, v7, p0}, Lcom/google/googlex/gcam/GcamModuleJNI;->YuvReadView_chroma(JLcom/google/googlex/gcam/YuvReadView;)J

    move-result-wide v6

    const-wide/16 p0, 0x0

    cmp-long v8, v6, p0

    if-eqz v8, :cond_1

    new-instance v8, Lcom/google/googlex/gcam/InterleavedReadViewU8;

    invoke-direct {v8, v6, v7}, Lcom/google/googlex/gcam/InterleavedReadViewU8;-><init>(J)V

    move-object v12, v8

    invoke-virtual {v12}, Lcom/google/googlex/gcam/InterleavedReadViewU8;->e()I

    move-result v8

    const/4 p0, 0x2

    if-ne v8, p0, :cond_1

    invoke-virtual {v12}, Lcom/google/googlex/gcam/InterleavedReadViewU8;->b()I

    move-result v8

    if-ne v8, p0, :cond_1

    invoke-virtual {v12}, Lcom/google/googlex/gcam/InterleavedReadViewU8;->c()I

    move-result v8

    add-int/lit8 p0, v3, 0x1

    shr-int/lit8 p0, p0, 0x1

    if-ne v8, p0, :cond_1

    invoke-virtual {v12}, Lcom/google/googlex/gcam/InterleavedReadViewU8;->g()Laaev;

    move-result-object v8

    if-eqz v8, :cond_1

    iget-wide v6, v8, Laaev;->a:J

    invoke-virtual {v12}, Lcom/google/googlex/gcam/InterleavedReadViewU8;->f()I

    move-result v8

    goto :goto_0

    :cond_1
    const-wide/16 v6, 0x0

    const/4 v8, 0x0

    :goto_0
    invoke-static {}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->ensureNativeLoaded()V

    invoke-static/range {v0 .. v10}, Lcom/google/android/patch/cameralooks/TomtePhotoTimestamp;->draw(JIIIIJIILjava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v0

    :cond_2
    :goto_1
    if-eqz v12, :cond_3

    invoke-virtual {v12}, Lcom/google/googlex/gcam/InterleavedReadViewU8;->h()V

    :cond_3
    if-eqz v11, :cond_4

    invoke-virtual {v11}, Lcom/google/googlex/gcam/GrayReadViewU8;->c()V

    :cond_4
    return-void
.end method

.method public static refreshLooksIfDirty()V
    .locals 2

    sget-object v0, Lcom/google/android/patch/cameralooks/TomteInitHelper;->sLookManagerRef:Ljava/lang/ref/WeakReference;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/google/android/patch/cameralooks/TomteLutManager;->consumeDirtyForUi()Z

    move-result v1

    if-eqz v1, :cond_0

    check-cast v0, Lraf;

    invoke-virtual {v0}, Lraf;->patchRefreshLookList()V

    :cond_0
    return-void
.end method

.method public static registerLookManager(Ljava/lang/Object;)V
    .locals 1

    if-eqz p0, :cond_0

    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lcom/google/android/patch/cameralooks/TomteInitHelper;->sLookManagerRef:Ljava/lang/ref/WeakReference;

    :cond_0
    sget-object v0, Lcom/google/android/patch/cameralooks/TomteInitHelper;->sAppContext:Landroid/content/Context;

    if-eqz v0, :cond_1

    invoke-static {v0}, Lcom/google/android/patch/cameralooks/TomteLutManager;->ensureInitialized(Landroid/content/Context;)V

    :cond_1
    return-void
.end method

.method public static resolve60FpsPreviewRange(Luws;Landroid/util/Range;Lvkn;)Landroid/util/Range;
    .locals 2

    sget-object v0, Luws;->d:Luws;

    if-ne p0, v0, :cond_0

    invoke-virtual {p1}, Landroid/util/Range;->getLower()Ljava/lang/Comparable;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const/16 v1, 0x3c

    if-ne v0, v1, :cond_0

    const/16 v0, 0x3b

    invoke-static {p2, p1, v0}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->find60FpsRange(Lvkn;Landroid/util/Range;I)Landroid/util/Range;

    move-result-object p1

    :cond_0
    return-object p1
.end method

.method public static resolveCaptureLookName(Lcom/google/googlex/gcam/ShotMetadata;Luhf;)Ljava/lang/String;
    .locals 5

    const/4 v0, 0x0

    if-eqz p0, :cond_0

    iget-object v1, p0, Lcom/google/googlex/gcam/ShotMetadata;->patchCaptureLook:[F

    goto :goto_0

    :cond_0
    move-object v1, v0

    :goto_0
    if-nez v1, :cond_1

    if-eqz p1, :cond_1

    iget-object v1, p1, Luhf;->patchCaptureLook:[F

    :cond_1
    if-eqz v1, :cond_4

    array-length v2, v1

    const/16 v3, 0xb

    if-lt v2, v3, :cond_4

    const/16 v2, 0xa

    aget v2, v1, v2

    float-to-int v2, v2

    const/4 v3, 0x1

    if-eq v2, v3, :cond_2

    const/4 v3, 0x6

    if-eq v2, v3, :cond_2

    const/16 v3, 0x9

    if-eq v2, v3, :cond_2

    const/16 v3, 0xe

    if-eq v2, v3, :cond_2

    const/16 v3, 0xf

    if-eq v2, v3, :cond_2

    const/16 v3, 0x11

    if-eq v2, v3, :cond_2

    const/16 v3, 0x13

    if-eq v2, v3, :cond_2

    return-object v0

    :cond_2
    const/4 v2, 0x0

    aget v1, v1, v2

    float-to-int v1, v1

    if-lez v1, :cond_4

    :try_start_0
    const/16 v2, 0x64

    if-lt v1, v2, :cond_3

    invoke-static {v1}, Lcom/google/android/patch/cameralooks/TomteLutManager;->getLookName(I)Ljava/lang/String;

    move-result-object v2

    goto :goto_1

    :cond_3
    invoke-static {v1}, Lqwn;->f(I)Lqym;

    move-result-object v2

    if-eqz v2, :cond_4

    iget-boolean v3, v2, Lqym;->e:Z

    if-nez v3, :cond_4

    sget-object v3, Lcom/google/android/patch/cameralooks/TomteInitHelper;->sAppContext:Landroid/content/Context;

    if-eqz v3, :cond_4

    new-instance v4, Lqzc;

    invoke-direct {v4}, Lqzc;-><init>()V

    invoke-virtual {v4, v2}, Lqzc;->b(Lqym;)I

    move-result v2

    invoke-virtual {v3, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    :goto_1
    if-eqz v2, :cond_4

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_4

    move-object v0, v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_4
    return-object v0

    :catchall_0
    move-exception v1

    return-object v0
.end method

.method public static resolveCaptureLookTag(Lcom/google/googlex/gcam/ShotMetadata;Luhf;)Ljava/lang/String;
    .locals 1

    invoke-static {p0, p1}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->resolveCaptureLookName(Lcom/google/googlex/gcam/ShotMetadata;Luhf;)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_0

    const-string p1, "Look: "

    invoke-virtual {p1, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public static resolveControlTitle(Lqzm;Landroid/content/res/Resources;)Ljava/lang/String;
    .locals 1

    instance-of v0, p0, Lcom/google/android/patch/cameralooks/TomteLutPolishControl;

    if-eqz v0, :cond_0

    check-cast p0, Lcom/google/android/patch/cameralooks/TomteLutPolishControl;

    invoke-virtual {p0}, Lcom/google/android/patch/cameralooks/TomteLutPolishControl;->getTitle()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_0
    invoke-virtual {p0}, Lqzm;->y()I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static resolveFixed60FpsRange(Luws;Landroid/util/Range;Lvkn;)Landroid/util/Range;
    .locals 1

    sget-object v0, Luws;->d:Luws;

    if-ne p0, v0, :cond_0

    const/16 v0, 0x3c

    invoke-static {p2, p1, v0}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->find60FpsRange(Lvkn;Landroid/util/Range;I)Landroid/util/Range;

    move-result-object p1

    :cond_0
    return-object p1
.end method

.method public static resolveLookDisplayName(Landroid/content/res/Resources;Lqym;I)Ljava/lang/String;
    .locals 1

    invoke-static {p1}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->getCustomLookDisplayName(Lqym;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    return-object v0

    :cond_0
    invoke-virtual {p0, p2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static resolveLookDisplayNameCtx(Landroid/content/Context;Lqym;I)Ljava/lang/String;
    .locals 1

    invoke-static {p1}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->getCustomLookDisplayName(Lqym;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    return-object v0

    :cond_0
    invoke-virtual {p0, p2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static restoreCaptureLook(Lcom/google/googlex/gcam/ShotMetadata;Lreq;)V
    .locals 1

    if-eqz p0, :cond_0

    if-eqz p1, :cond_0

    iget-object v0, p0, Lcom/google/googlex/gcam/ShotMetadata;->patchCaptureLook:[F

    if-nez v0, :cond_0

    sget-object v0, Lcom/google/android/patch/cameralooks/TomteInitHelper;->captureLookByRequest:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [F

    iput-object v0, p0, Lcom/google/googlex/gcam/ShotMetadata;->patchCaptureLook:[F

    :cond_0
    return-void
.end method

.method public static restoreLookTagToExif(Lcom/google/android/libraries/camera/exif/ExifInterface;)V
    .locals 2

    if-eqz p0, :cond_0

    :try_start_0
    iget-object v0, p0, Lcom/google/android/libraries/camera/exif/ExifInterface;->d:Ljava/lang/String;

    invoke-static {v0}, Lcom/google/android/patch/cameralooks/TomteLutManager;->extractLookDescriptionFromXmp(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    const/16 v1, 0x10e

    invoke-virtual {p0, v1, v0}, Lcom/google/android/libraries/camera/exif/ExifInterface;->f(ILjava/lang/Object;)Lvdf;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {p0, v0}, Lcom/google/android/libraries/camera/exif/ExifInterface;->s(Lvdf;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    :cond_0
    :goto_0
    return-void
.end method

.method public static safeLookMapGet(Ljava/util/Map;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    sget-object v0, Lqya;->a:Lqya;

    invoke-static {p0, p1, v0}, Lcom/google/android/patch/cameralooks/TomteLutManager;->safeLookMapGet(Ljava/util/Map;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public static sanitizeExposureTime(J)Ljava/lang/Long;
    .locals 4

    const-wide/16 v0, 0x0

    cmp-long v0, p0, v0

    if-gtz v0, :cond_0

    invoke-static {}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->getLastExposureTime()J

    move-result-wide p0

    :cond_0
    invoke-static {p0, p1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    return-object v0
.end method

.method private static saveCustomPresetSliders()V
    .locals 9

    sget v0, Lcom/google/android/patch/cameralooks/TomteInitHelper;->sSelectedLookId:I

    invoke-static {v0}, Lcom/google/android/patch/cameralooks/TomteLutManager;->isUserLutId(I)Z

    move-result v1

    if-eqz v1, :cond_0

    sget v1, Lcom/google/android/patch/cameralooks/TomteInitHelper;->sFineTuneContrast:F

    sget v2, Lcom/google/android/patch/cameralooks/TomteInitHelper;->sFineTuneShadows:F

    sget v3, Lcom/google/android/patch/cameralooks/TomteInitHelper;->sFineTuneHighlights:F

    sget v4, Lcom/google/android/patch/cameralooks/TomteInitHelper;->sFineTuneVibrance:F

    sget v5, Lcom/google/android/patch/cameralooks/TomteInitHelper;->sFineTuneTint:F

    sget v6, Lcom/google/android/patch/cameralooks/TomteInitHelper;->sFineTuneWarmth:F

    sget v7, Lcom/google/android/patch/cameralooks/TomteInitHelper;->sFineTuneSharpness:F

    sget v8, Lcom/google/android/patch/cameralooks/TomteInitHelper;->sFineTuneGrain:F

    invoke-static/range {v0 .. v8}, Lcom/google/android/patch/cameralooks/TomteLutManager;->savePresetSlidersAsync(IFFFFFFFF)V

    :cond_0
    return-void
.end method

.method public static saveFocalLength(F)V
    .locals 4

    :try_start_0
    invoke-static {}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->isFocalLengthCyclingEnabled()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-static {}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    if-nez v0, :cond_1

    return-void

    :cond_1
    const-string v1, "pixel_camera_focal_prefs"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    if-eqz v0, :cond_2

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    if-eqz v0, :cond_2

    const-string v1, "pref_last_focal_length_key"

    invoke-interface {v0, v1, p0}, Landroid/content/SharedPreferences$Editor;->putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    const-string v0, "PixelCameraZoom"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Saved focal length: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_2
    return-void
.end method

.method public static selectUserLut(Landroid/content/Context;I)V
    .locals 2

    if-eqz p0, :cond_0

    invoke-static {p0}, Lcom/google/android/patch/cameralooks/TomteLutManager;->ensureInitialized(Landroid/content/Context;)V

    :cond_0
    invoke-static {}, Lcom/google/android/patch/cameralooks/TomteLutManager;->markDirtyForUi()V

    sput p1, Lcom/google/android/patch/cameralooks/TomteInitHelper;->sSelectedLookId:I

    invoke-static {p1}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->loadFineTuningForLook(I)V

    invoke-static {}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->syncFineTuningToNative()V

    sget-object v0, Lcom/google/android/patch/cameralooks/TomteInitHelper;->sLookManagerRef:Ljava/lang/ref/WeakReference;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_1

    :try_start_0
    check-cast v0, Lraf;

    invoke-static {p1}, Lqwn;->f(I)Lqym;

    move-result-object v1

    invoke-virtual {v0, v1}, Lraf;->b(Lqym;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_1
    return-void
.end method

.method public static setCaptureColorSpace([FLaaem;)V
    .locals 2

    if-eqz p0, :cond_1

    if-eqz p1, :cond_1

    array-length v0, p0

    const/16 v1, 0x11

    if-lt v0, v1, :cond_1

    sget-object v0, Laaem;->b:Laaem;

    if-ne p1, v0, :cond_0

    const/high16 v0, 0x3f800000    # 1.0f

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    const/16 v1, 0x10

    aput v0, p0, v1

    :cond_1
    return-void
.end method

.method public static setContext(Landroid/content/Context;)V
    .locals 1

    if-eqz p0, :cond_0

    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_0

    move-object p0, v0
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_0
    sput-object p0, Lcom/google/android/patch/cameralooks/TomteInitHelper;->sAppContext:Landroid/content/Context;

    if-eqz p0, :cond_1

    :try_start_1
    invoke-static {p0}, Lcom/google/android/patch/cameralooks/TomteProPatcherLoader;->load(Landroid/content/Context;)V

    invoke-static {p0}, Lcom/google/android/patch/cameralooks/TomteLutManager;->ensureInitialized(Landroid/content/Context;)V
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_1

    :catch_1
    :cond_1
    return-void
.end method

.method public static setCurrentMode(I)V
    .locals 1

    sget v0, Lcom/google/android/patch/cameralooks/TomteInitHelper;->sCurrentModeOrdinal:I

    if-eq v0, p0, :cond_0

    sput p0, Lcom/google/android/patch/cameralooks/TomteInitHelper;->sCurrentModeOrdinal:I

    invoke-static {}, Lcom/google/android/patch/cameralooks/TomteVideoZoom;->resetTelephotoRamp()V

    :cond_0
    return-void
.end method

.method public static setFacing(Lvky;)V
    .locals 1

    sget-object v0, Lvky;->a:Lvky;

    if-ne p0, v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-static {v0}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->setFrontCameraActive(Z)V

    return-void
.end method

.method public static setFrontCameraActive(Z)V
    .locals 0

    sput-boolean p0, Lcom/google/android/patch/cameralooks/TomteInitHelper;->sIsFrontCamera:Z

    return-void
.end method

.method public static setLooksButtonText(Landroid/widget/TextView;Locy;I)V
    .locals 1

    if-nez p0, :cond_0

    return-void

    :cond_0
    if-eqz p1, :cond_1

    iget-object v0, p1, Locy;->e:Locz;

    instance-of v0, v0, Lcom/google/android/patch/cameralooks/TomteLutPolishControl;

    if-eqz v0, :cond_1

    iget-object v0, p1, Locy;->e:Locz;

    check-cast v0, Lcom/google/android/patch/cameralooks/TomteLutPolishControl;

    invoke-virtual {v0}, Lcom/google/android/patch/cameralooks/TomteLutPolishControl;->getTitle()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void

    :cond_1
    invoke-virtual {p0, p2}, Landroid/widget/TextView;->setText(I)V

    return-void
.end method

.method public static setPrefEntry(Ljava/lang/String;Ljava/lang/String;)V
    .locals 5

    :try_start_0
    if-eqz p0, :cond_4

    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    invoke-static {}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    if-nez v0, :cond_1

    goto :goto_0

    :cond_1
    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "_preferences"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v3

    if-eqz v3, :cond_2

    invoke-interface {v3}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    if-eqz v3, :cond_2

    invoke-interface {v3, p0, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    invoke-interface {v3}, Landroid/content/SharedPreferences$Editor;->commit()Z

    :cond_2
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "_preferences_camera"

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    if-eqz v0, :cond_3

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    if-eqz v0, :cond_3

    invoke-interface {v0, p0, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    :cond_3
    const-string v0, "PATCH_LOOKS"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setPrefEntry: synchronously committed key="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", value="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_4
    :goto_0
    return-void

    :catchall_0
    move-exception v0

    const-string v1, "PATCH_LOOKS"

    const-string v2, "setPrefEntry failed"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method public static setUncompressedRaw(Z)V
    .locals 1

    if-eqz p0, :cond_0

    const-string p0, "uncompressed"

    goto :goto_0

    :cond_0
    const-string p0, "compressed"

    :goto_0
    const-string v0, "pref_camera_raw_compression_key"

    invoke-static {v0, p0}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->setPrefEntry(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static shortenFrontPhotoBurst(Lcom/google/googlex/gcam/BuildPayloadBurstSpecOptions;Lmtm;)V
    .locals 2

    invoke-static {}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->isFrontPhoto()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-boolean v0, p1, Lmtm;->a:Z

    if-nez v0, :cond_0

    const/4 v0, 0x0

    iget v1, p1, Lmtm;->n:F

    cmpl-float v1, v1, v0

    if-gtz v1, :cond_0

    iget v1, p1, Lmtm;->o:F

    cmpl-float v1, v1, v0

    if-gtz v1, :cond_0

    const/high16 v0, 0x42480000    # 50.0f

    invoke-virtual {p0, v0}, Lcom/google/googlex/gcam/BuildPayloadBurstSpecOptions;->b(F)V

    const/high16 v0, 0x43a00000    # 320.0f

    invoke-virtual {p0, v0}, Lcom/google/googlex/gcam/BuildPayloadBurstSpecOptions;->c(F)V

    :cond_0
    return-void
.end method

.method public static shouldEnableKola(Z)Z
    .locals 2

    if-nez p0, :cond_0

    sget v0, Lcom/google/android/patch/cameralooks/TomteInitHelper;->sCurrentModeOrdinal:I

    const/4 v1, 0x2

    if-eq v0, v1, :cond_1

    const/4 v1, 0x4

    if-eq v0, v1, :cond_1

    const/16 v1, 0xe

    if-eq v0, v1, :cond_1

    const/16 v1, 0xf

    if-eq v0, v1, :cond_1

    invoke-static {}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->getSelectedLookId()I

    move-result v0

    if-lez v0, :cond_1

    :cond_0
    const/4 p0, 0x1

    :cond_1
    return p0
.end method

.method public static showCameraLooksHelp(Landroid/content/Context;)V
    .locals 4

    const/16 v1, 0x10

    :goto_0
    instance-of v0, p0, Landroid/app/Activity;

    if-nez v0, :cond_1

    if-lez v1, :cond_0

    instance-of v0, p0, Landroid/content/ContextWrapper;

    if-eqz v0, :cond_0

    check-cast p0, Landroid/content/ContextWrapper;

    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;

    move-result-object p0

    add-int/lit8 v1, v1, -0x1

    goto :goto_0

    :cond_0
    sget-object v0, Lcom/google/android/patch/cameralooks/TomteInitHelper;->sCurrentActivity:Ljava/lang/ref/WeakReference;

    if-eqz v0, :cond_3

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p0

    instance-of v0, p0, Landroid/app/Activity;

    if-eqz v0, :cond_3

    :cond_1
    check-cast p0, Landroid/app/Activity;

    invoke-virtual {p0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_3

    :try_start_0
    instance-of v0, p0, Lbf;

    if-eqz v0, :cond_2

    move-object v0, p0

    check-cast v0, Lbf;

    invoke-virtual {v0}, Lbf;->gz()Lby;

    move-result-object v0

    invoke-virtual {v0}, Lby;->Y()Z

    move-result v1

    if-nez v1, :cond_2

    new-instance v1, Lqyz;

    invoke-direct {v1}, Lqyz;-><init>()V

    const-string v2, "SauceOnboarding"

    invoke-virtual {v1, v0, v2}, Las;->l(Lby;Ljava/lang/String;)V

    return-void

    :cond_2
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v1, "Camera Looks"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    const-string v1, "Choose a base style for your photos, or select a creative preset. The preview shows the selected Look."

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    const v1, 0x104000a

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    :cond_3
    return-void

    :catch_0
    move-exception v0

    return-void
.end method

.method private static stampJpegRgb(Lcom/google/googlex/gcam/InterleavedReadViewU8;ILjava/lang/String;)V
    .locals 11

    if-eqz p0, :cond_0

    if-eqz p2, :cond_0

    :try_start_0
    iget-wide v0, p0, Lcom/google/googlex/gcam/InterleavedReadViewU8;->a:J

    const-wide/16 v6, 0x0

    cmp-long v0, v0, v6

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/google/googlex/gcam/InterleavedReadViewU8;->b()I

    move-result v4

    invoke-virtual {p0}, Lcom/google/googlex/gcam/InterleavedReadViewU8;->e()I

    move-result v0

    if-ne v0, v4, :cond_0

    invoke-virtual {p0}, Lcom/google/googlex/gcam/InterleavedReadViewU8;->d()I

    move-result v2

    invoke-virtual {p0}, Lcom/google/googlex/gcam/InterleavedReadViewU8;->c()I

    move-result v3

    invoke-virtual {p0}, Lcom/google/googlex/gcam/InterleavedReadViewU8;->f()I

    move-result v5

    invoke-virtual {p0}, Lcom/google/googlex/gcam/InterleavedReadViewU8;->g()Laaev;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-wide v0, v0, Laaev;->a:J

    const-wide/16 v6, 0x0

    const/4 v8, 0x0

    move v9, p1

    move-object v10, p2

    invoke-static {}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->ensureNativeLoaded()V

    invoke-static/range {v0 .. v10}, Lcom/google/android/patch/cameralooks/TomtePhotoTimestamp;->draw(JIIIIJIILjava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :cond_0
    return-void

    :catch_0
    move-exception v0

    return-void
.end method

.method public static syncFineTuningToNative()V
    .locals 7

    invoke-static {}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->ensureNativeLoaded()V

    :try_start_0
    sget v0, Lcom/google/android/patch/cameralooks/TomteInitHelper;->sFineTuneContrast:F

    sget v1, Lcom/google/android/patch/cameralooks/TomteInitHelper;->sFineTuneShadows:F

    sget v2, Lcom/google/android/patch/cameralooks/TomteInitHelper;->sFineTuneHighlights:F

    sget v3, Lcom/google/android/patch/cameralooks/TomteInitHelper;->sFineTuneVibrance:F

    sget v4, Lcom/google/android/patch/cameralooks/TomteInitHelper;->sFineTuneTint:F

    sget v5, Lcom/google/android/patch/cameralooks/TomteInitHelper;->sFineTuneWarmth:F

    sget v6, Lcom/google/android/patch/cameralooks/TomteInitHelper;->sFineTuneSharpness:F

    invoke-static/range {v0 .. v6}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->nativeSetFineTuning(FFFFFFF)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method public static updateColorFineTuning(IF)V
    .locals 1

    if-nez p0, :cond_0

    sput p1, Lcom/google/android/patch/cameralooks/TomteInitHelper;->sFineTuneVibrance:F

    goto :goto_0

    :cond_0
    const/4 v0, 0x1

    if-ne p0, v0, :cond_1

    sput p1, Lcom/google/android/patch/cameralooks/TomteInitHelper;->sFineTuneTint:F

    goto :goto_0

    :cond_1
    const/4 v0, 0x2

    if-ne p0, v0, :cond_2

    sput p1, Lcom/google/android/patch/cameralooks/TomteInitHelper;->sFineTuneWarmth:F

    :cond_2
    :goto_0
    const/4 v0, 0x1

    sput-boolean v0, Lcom/google/android/patch/cameralooks/TomteInitHelper;->sHasCustomColor:Z

    invoke-static {}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->syncFineTuningToNative()V

    invoke-static {}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->saveCustomPresetSliders()V

    return-void
.end method

.method public static updateDetailFineTuning(IF)V
    .locals 1

    if-nez p0, :cond_0

    sput p1, Lcom/google/android/patch/cameralooks/TomteInitHelper;->sFineTuneSharpness:F

    goto :goto_0

    :cond_0
    const/4 v0, 0x1

    if-ne p0, v0, :cond_1

    sput p1, Lcom/google/android/patch/cameralooks/TomteInitHelper;->sFineTuneGrain:F

    :cond_1
    :goto_0
    const/4 v0, 0x1

    sput-boolean v0, Lcom/google/android/patch/cameralooks/TomteInitHelper;->sHasCustomDetail:Z

    invoke-static {}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->syncFineTuningToNative()V

    invoke-static {}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->saveCustomPresetSliders()V

    return-void
.end method

.method public static updateLastExposureTime(J)V
    .locals 3

    const-wide/16 v0, 0x0

    cmp-long v0, p0, v0

    if-lez v0, :cond_0

    sput-wide p0, Lcom/google/android/patch/cameralooks/TomteInitHelper;->lastExposureTimeNs:J

    :cond_0
    return-void
.end method

.method public static updateTimestampVisibility(Landroidx/preference/Preference;Ljava/lang/String;Z)V
    .locals 1

    const-string v0, "pref_camera_timestamp_enabled_key"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    xor-int/lit8 p2, p2, 0x1

    invoke-virtual {p0, p2}, Landroidx/preference/Preference;->Q(Z)V

    :cond_0
    return-void
.end method

.method public static updateToneFineTuning(IF)V
    .locals 1

    if-nez p0, :cond_0

    sput p1, Lcom/google/android/patch/cameralooks/TomteInitHelper;->sFineTuneContrast:F

    goto :goto_0

    :cond_0
    const/4 v0, 0x1

    if-ne p0, v0, :cond_1

    sput p1, Lcom/google/android/patch/cameralooks/TomteInitHelper;->sFineTuneShadows:F

    goto :goto_0

    :cond_1
    const/4 v0, 0x2

    if-ne p0, v0, :cond_2

    sput p1, Lcom/google/android/patch/cameralooks/TomteInitHelper;->sFineTuneHighlights:F

    :cond_2
    :goto_0
    const/4 v0, 0x1

    sput-boolean v0, Lcom/google/android/patch/cameralooks/TomteInitHelper;->sHasCustomTone:Z

    invoke-static {}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->syncFineTuningToNative()V

    invoke-static {}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->saveCustomPresetSliders()V

    return-void
.end method
