.class public final LGCamAuxSocGuard;
.super Ljava/lang/Object;
.source "GCamAuxSocGuard.java"


# static fields
.field private static final CPU_SAFE_GPU_ZSL_FALSE:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final MOTIONBLUR_SPLIT_FLAGS:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final NON_QUALCOMM_DSP_FALSE:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final NON_TENSOR_FALSE:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final NON_TENSOR_TRUE:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final PORTRAIT_SPLIT_FLAGS:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final SMARTCAPTURE_SPLIT_FLAGS:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final SMARTZOOM_SPLIT_FLAGS:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public static final SOC_EXYNOS:I = 0x2

.field public static final SOC_MEDIATEK:I = 0x1

.field public static final SOC_OTHER:I = 0x0

.field public static final SOC_SNAPDRAGON:I = 0x4

.field public static final SOC_TENSOR:I = 0x3

.field private static final SPEECH_SPLIT_FLAGS:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final TAG:Ljava/lang/String; = "GCamAux"

.field private static volatile assetsChecked:Z

.field private static volatile cachedContext:Landroid/content/Context;

.field private static volatile hasDeepRestore:Z

.field private static volatile hasMotionBlur:Z

.field private static volatile hasPortraitModels:Z

.field private static volatile hasSmartCapture:Z

.field private static volatile hasSmartZoom:Z

.field private static volatile hasSpeechEnhancer:Z

.field private static volatile hasVendorOpenCl:Z

.field private static volatile lowMemoryDevice:Z

.field private static volatile socInitialized:Z

.field private static volatile socSignature:Ljava/lang/String;

.field private static volatile socVendor:I


# direct methods
.method static constructor <clinit>()V
    .locals 49

    .line 31
    const/4 v0, 0x0

    sput-boolean v0, LGCamAuxSocGuard;->socInitialized:Z

    .line 32
    sput-boolean v0, LGCamAuxSocGuard;->assetsChecked:Z

    .line 33
    const/4 v1, 0x0

    sput-object v1, LGCamAuxSocGuard;->cachedContext:Landroid/content/Context;

    .line 35
    sput v0, LGCamAuxSocGuard;->socVendor:I

    .line 36
    const-string v1, ""

    sput-object v1, LGCamAuxSocGuard;->socSignature:Ljava/lang/String;

    .line 37
    sput-boolean v0, LGCamAuxSocGuard;->lowMemoryDevice:Z

    .line 38
    sput-boolean v0, LGCamAuxSocGuard;->hasVendorOpenCl:Z

    .line 40
    const/4 v0, 0x1

    sput-boolean v0, LGCamAuxSocGuard;->hasPortraitModels:Z

    .line 41
    sput-boolean v0, LGCamAuxSocGuard;->hasSpeechEnhancer:Z

    .line 42
    sput-boolean v0, LGCamAuxSocGuard;->hasSmartCapture:Z

    .line 43
    sput-boolean v0, LGCamAuxSocGuard;->hasMotionBlur:Z

    .line 44
    sput-boolean v0, LGCamAuxSocGuard;->hasDeepRestore:Z

    .line 45
    sput-boolean v0, LGCamAuxSocGuard;->hasSmartZoom:Z

    .line 47
    const-string v47, "gcam.enable_opencl_cache_prewarm"

    const-string v48, "pd_image_format_is_raw_depth"

    const-string v1, "camcorder.sm_use_darwinn_tpu_delegate"

    const-string v2, "camera.artemis_tpu"

    const-string v3, "camera.mts_sc_accel_tpu"

    const-string v4, "camera.mts_nima_aesthetic_tpu"

    const-string v5, "camera.face_db"

    const-string v6, "camera.face_db_darwinn"

    const-string v7, "camera.face_db_tm"

    const-string v8, "camera.face_db_smart_emb"

    const-string v9, "camera.hawk_enabled"

    const-string v10, "camera.hawk_tpu_enabled"

    const-string v11, "camera.snowcrab_enabled"

    const-string v12, "camera.snowcrab_eligible"

    const-string v13, "camera.lasagna.use_darwinn"

    const-string v14, "camera.gouda.use_darwinn_offline_compilation"

    const-string v15, "camera.gouda.foreground_color_estimator_use_tpu"

    const-string v16, "camera.gouda.firefly_xeno_jet_cl"

    const-string v17, "camera.gouda.cl_seg"

    const-string v18, "camera.gouda.depth_use_opencl"

    const-string v19, "camera.gouda.portrait_depth_use_tpu"

    const-string v20, "camera.gouda.portrait_matting_use_tpu"

    const-string v21, "camera.gouda.hair_matting_use_tpu"

    const-string v22, "camera.gouda.portrait_segmenter_use_tpu"

    const-string v23, "segmenter_use_darwinn_tpu_delegate"

    const-string v24, "camera.almond_use_tpu"

    const-string v25, "camera.almond_use_tpu_server_flag"

    const-string v26, "camera.almond_enabled"

    const-string v27, "camera.cyclops_use_tpu"

    const-string v28, "camera.cottage_use_tpu"

    const-string v29, "gcam.walnut_enabled"

    const-string v30, "gcam.walnut_ml"

    const-string v31, "camera.mochi_enabled"

    const-string v32, "camera.bento_enabled"

    const-string v33, "camera.bento_use_separable_merge"

    const-string v34, "camera.bento_edamame_enabled"

    const-string v35, "camera.gouda.bento_enabled"

    const-string v36, "camera.nighthawk_nonlinear_enabled"

    const-string v37, "camera.nighthawk_linear_enabled"

    const-string v38, "camera.pecan_enabled"

    const-string v39, "camera.pecan_pie_enabled"

    const-string v40, "camera.pecan_v2_enabled"

    const-string v41, "camera.pecan_v2_eligible"

    const-string v42, "camera.pecan_light_mode_enabled"

    const-string v43, "camera.pecan_allow_tpu_graph_release"

    const-string v44, "camera.hdr_gxp.RESTART"

    const-string v45, "camera_hdr_gxp_restart_remote"

    const-string v46, "gcam.enable_finish_raw_opencl"

    filled-new-array/range {v1 .. v48}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, LGCamAuxSocGuard;->unmodifiableSet([Ljava/lang/String;)Ljava/util/Set;

    move-result-object v0

    sput-object v0, LGCamAuxSocGuard;->NON_TENSOR_FALSE:Ljava/util/Set;

    .line 98
    const-string v0, "camera.acat_cpu_warp"

    const-string v1, "segmenter_force_cpu_inference"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, LGCamAuxSocGuard;->unmodifiableSet([Ljava/lang/String;)Ljava/util/Set;

    move-result-object v0

    sput-object v0, LGCamAuxSocGuard;->NON_TENSOR_TRUE:Ljava/util/Set;

    .line 103
    const-string v10, "camera.gouda.shasta_zsl"

    const-string v11, "camera.kepler_v1_enabled"

    const-string v1, "camera.gpu_sampled_image"

    const-string v2, "camera.gpu_data_buffer"

    const-string v3, "portrait_enable_gpu_boost"

    const-string v4, "camera.mts_gpu"

    const-string v5, "camera.mts_gpu_yuv"

    const-string v6, "camera.face_db_gpu"

    const-string v7, "camera.spatial_rgb_enabled"

    const-string v8, "camera.shasta_psl"

    const-string v9, "camera.shasta_zsl"

    filled-new-array/range {v1 .. v11}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, LGCamAuxSocGuard;->unmodifiableSet([Ljava/lang/String;)Ljava/util/Set;

    move-result-object v0

    sput-object v0, LGCamAuxSocGuard;->CPU_SAFE_GPU_ZSL_FALSE:Ljava/util/Set;

    .line 117
    const-string v0, "camera.artemis_dsp"

    const-string v1, "camera.artemis_dsp_in_video"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, LGCamAuxSocGuard;->unmodifiableSet([Ljava/lang/String;)Ljava/util/Set;

    move-result-object v0

    sput-object v0, LGCamAuxSocGuard;->NON_QUALCOMM_DSP_FALSE:Ljava/util/Set;

    .line 122
    const-string v14, "camera.gouda.enable_edam"

    const-string v15, "camera.gouda.enable_lancet"

    const-string v1, "camera.gouda.matting_enabled"

    const-string v2, "camera.gouda.firefly_enabled"

    const-string v3, "portrait_use_ml"

    const-string v4, "camera.gouda.rear_rgbpd"

    const-string v5, "camera.gouda.front_learned"

    const-string v6, "camera.gouda.front_learned_v2"

    const-string v7, "camera.gouda.enable_physeter"

    const-string v8, "camera.gouda.enable_physeter_v2"

    const-string v9, "camera.gouda.enable_physeter_v3"

    const-string v10, "camera.gouda.enable_front_physeter_v3"

    const-string v11, "camera.gouda.stdepth"

    const-string v12, "camera.gouda.stdepth_mantis"

    const-string v13, "camera.gouda.pirate_enable"

    filled-new-array/range {v1 .. v15}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, LGCamAuxSocGuard;->unmodifiableSet([Ljava/lang/String;)Ljava/util/Set;

    move-result-object v0

    sput-object v0, LGCamAuxSocGuard;->PORTRAIT_SPLIT_FLAGS:Ljava/util/Set;

    .line 140
    const-string v0, "camcorder.sm_nf"

    const-string v1, "camcorder.sm_edu_v2"

    const-string v2, "camcorder.sm"

    const-string v3, "camcorder.sm_r"

    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, LGCamAuxSocGuard;->unmodifiableSet([Ljava/lang/String;)Ljava/util/Set;

    move-result-object v0

    sput-object v0, LGCamAuxSocGuard;->SPEECH_SPLIT_FLAGS:Ljava/util/Set;

    .line 147
    const-string v5, "camera.familiar_faces_v2"

    const-string v6, "camera.enable_standalone_ff"

    const-string v1, "camera.mts_smartcapturenet_enable"

    const-string v2, "camera.mts_smartcapturenet_2"

    const-string v3, "camera.familiar_faces"

    const-string v4, "camera.familiar_faces_awb"

    filled-new-array/range {v1 .. v6}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, LGCamAuxSocGuard;->unmodifiableSet([Ljava/lang/String;)Ljava/util/Set;

    move-result-object v0

    sput-object v0, LGCamAuxSocGuard;->SMARTCAPTURE_SPLIT_FLAGS:Ljava/util/Set;

    .line 156
    const-string v0, "camera.mts_smart_zoom"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, LGCamAuxSocGuard;->unmodifiableSet([Ljava/lang/String;)Ljava/util/Set;

    move-result-object v0

    sput-object v0, LGCamAuxSocGuard;->SMARTZOOM_SPLIT_FLAGS:Ljava/util/Set;

    .line 160
    const-string v0, "camera.lasagna_long_exposure"

    const-string v1, "camera.lasagna_bottom_layer"

    const-string v2, "camera.lasagna"

    const-string v3, "camera.lasagna_action"

    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, LGCamAuxSocGuard;->unmodifiableSet([Ljava/lang/String;)Ljava/util/Set;

    move-result-object v0

    sput-object v0, LGCamAuxSocGuard;->MOTIONBLUR_SPLIT_FLAGS:Ljava/util/Set;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 173
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static assetExists(Landroid/content/res/AssetManager;Ljava/lang/String;)Z
    .locals 1

    .line 398
    const/4 v0, 0x0

    if-eqz p0, :cond_3

    if-nez p1, :cond_0

    goto :goto_1

    .line 401
    :cond_0
    :try_start_0
    invoke-virtual {p0, p1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p0

    .line 402
    if-eqz p0, :cond_1

    const/4 p1, 0x1

    goto :goto_0

    :cond_1
    move p1, v0

    .line 403
    :goto_0
    if-eqz p0, :cond_2

    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 402
    :cond_2
    return p1

    .line 403
    :catchall_0
    move-exception p0

    .line 404
    return v0

    .line 399
    :cond_3
    :goto_1
    return v0
.end method

.method private static varargs containsAny(Ljava/lang/String;[Ljava/lang/String;)Z
    .locals 4

    .line 385
    array-length v0, p1

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v2, v0, :cond_1

    aget-object v3, p1, v2

    .line 386
    invoke-virtual {p0, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 387
    const/4 p0, 0x1

    return p0

    .line 385
    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 390
    :cond_1
    return v1
.end method

.method private static detectSocAndOpenCl()V
    .locals 37

    .line 270
    const-string v0, "SOC_MANUFACTURER"

    invoke-static {v0}, LGCamAuxSocGuard;->readBuildField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 271
    const-string v1, "SOC_MODEL"

    invoke-static {v1}, LGCamAuxSocGuard;->readBuildField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 272
    const-string v2, "ro.soc.manufacturer"

    invoke-static {v2}, LGCamAuxSocGuard;->readSysProp(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 273
    const-string v3, "ro.soc.model"

    invoke-static {v3}, LGCamAuxSocGuard;->readSysProp(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 274
    const-string v4, "ro.board.platform"

    invoke-static {v4}, LGCamAuxSocGuard;->readSysProp(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 275
    const-string v5, "ro.mediatek.platform"

    invoke-static {v5}, LGCamAuxSocGuard;->readSysProp(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 276
    sget-object v6, Landroid/os/Build;->HARDWARE:Ljava/lang/String;

    const-string v7, ""

    if-eqz v6, :cond_0

    sget-object v6, Landroid/os/Build;->HARDWARE:Ljava/lang/String;

    goto :goto_0

    :cond_0
    move-object v6, v7

    .line 277
    :goto_0
    sget-object v8, Landroid/os/Build;->BOARD:Ljava/lang/String;

    if-eqz v8, :cond_1

    sget-object v8, Landroid/os/Build;->BOARD:Ljava/lang/String;

    goto :goto_1

    :cond_1
    move-object v8, v7

    .line 278
    :goto_1
    sget-object v9, Landroid/os/Build;->MANUFACTURER:Ljava/lang/String;

    if-eqz v9, :cond_2

    sget-object v9, Landroid/os/Build;->MANUFACTURER:Ljava/lang/String;

    goto :goto_2

    :cond_2
    move-object v9, v7

    .line 279
    :goto_2
    sget-object v10, Landroid/os/Build;->DEVICE:Ljava/lang/String;

    if-eqz v10, :cond_3

    sget-object v7, Landroid/os/Build;->DEVICE:Ljava/lang/String;

    .line 281
    :cond_3
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v10, " "

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    .line 282
    invoke-virtual {v0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    .line 283
    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    const-string v2, "\\s+"

    const-string v3, "|"

    invoke-virtual {v1, v2, v3}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    sput-object v1, LGCamAuxSocGuard;->socSignature:Ljava/lang/String;

    .line 285
    const-string v14, "ripcurrent"

    const-string v15, "laguna"

    const-string v10, "tensor"

    const-string v11, "gs101"

    const-string v12, "gs201"

    const-string v13, "zuma"

    filled-new-array/range {v10 .. v15}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, LGCamAuxSocGuard;->containsAny(Ljava/lang/String;[Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-nez v1, :cond_a

    .line 286
    const-string v1, "google"

    invoke-virtual {v1, v9}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_4

    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v7, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    const-string v28, "blazer"

    const-string v29, "rango"

    const-string v10, "oriole"

    const-string v11, "raven"

    const-string v12, "bluejay"

    const-string v13, "panther"

    const-string v14, "cheetah"

    const-string v15, "lynx"

    const-string v16, "felix"

    const-string v17, "tangorpro"

    const-string v18, "shiba"

    const-string v19, "husky"

    const-string v20, "akita"

    const-string v21, "tokay"

    const-string v22, "caiman"

    const-string v23, "komodo"

    const-string v24, "comet"

    const-string v25, "tegu"

    const-string v26, "frankel"

    const-string v27, "mustang"

    filled-new-array/range {v10 .. v29}, [Ljava/lang/String;

    move-result-object v7

    invoke-static {v1, v7}, LGCamAuxSocGuard;->containsAny(Ljava/lang/String;[Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_4

    goto/16 :goto_5

    .line 291
    :cond_4
    const-string v19, "rosemary"

    const-string v20, "cannong"

    const-string v10, "mediatek"

    const-string v11, "mtk"

    const-string v12, "dimensity"

    const-string v13, "helio"

    const-string v14, "mt6"

    const-string v15, "mt8"

    const-string v16, "merlin"

    const-string v17, "lancelot"

    const-string v18, "begonia"

    filled-new-array/range {v10 .. v20}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, LGCamAuxSocGuard;->containsAny(Ljava/lang/String;[Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_9

    .line 293
    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_9

    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    .line 294
    invoke-virtual {v4, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    const-string v4, "k6"

    invoke-static {v1, v4}, LGCamAuxSocGuard;->startsWordPrefix(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_9

    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    .line 295
    invoke-virtual {v6, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    const-string v4, "mt"

    invoke-static {v1, v4}, LGCamAuxSocGuard;->startsWordPrefix(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_5

    goto/16 :goto_4

    .line 297
    :cond_5
    const-string v1, "samsungexynos"

    const-string v4, "erd"

    const-string v5, "exynos"

    const-string v6, "s5e"

    filled-new-array {v5, v6, v1, v4}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, LGCamAuxSocGuard;->containsAny(Ljava/lang/String;[Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_8

    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    .line 298
    invoke-virtual {v9, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    const-string v4, "samsung"

    invoke-virtual {v1, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_6

    const-string v1, "universal"

    filled-new-array {v1, v5}, [Ljava/lang/String;

    move-result-object v1

    .line 299
    invoke-static {v0, v1}, LGCamAuxSocGuard;->containsAny(Ljava/lang/String;[Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_6

    goto :goto_3

    .line 301
    :cond_6
    const-string v35, "matrix"

    const-string v36, "volcano"

    const-string v4, "qti"

    const-string v5, "qualcomm"

    const-string v6, "qcom"

    const-string v7, "snapdragon"

    const-string v8, "msm"

    const-string v9, "sdm"

    const-string v10, "sm4"

    const-string v11, "sm6"

    const-string v12, "sm7"

    const-string v13, "sm8"

    const-string v14, "lahaina"

    const-string v15, "taro"

    const-string v16, "cape"

    const-string v17, "kalama"

    const-string v18, "pineapple"

    const-string v19, "sun"

    const-string v20, "cliffs"

    const-string v21, "crow"

    const-string v22, "kodiak"

    const-string v23, "holi"

    const-string v24, "bengal"

    const-string v25, "khaje"

    const-string v26, "trinket"

    const-string v27, "atoll"

    const-string v28, "kona"

    const-string v29, "lito"

    const-string v30, "lagoon"

    const-string v31, "waipio"

    const-string v32, "garnet"

    const-string v33, "parakeet"

    const-string v34, "pitti"

    filled-new-array/range {v4 .. v36}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, LGCamAuxSocGuard;->containsAny(Ljava/lang/String;[Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_7

    .line 307
    const/4 v0, 0x4

    sput v0, LGCamAuxSocGuard;->socVendor:I

    goto :goto_6

    .line 309
    :cond_7
    sput v2, LGCamAuxSocGuard;->socVendor:I

    goto :goto_6

    .line 300
    :cond_8
    :goto_3
    const/4 v0, 0x2

    sput v0, LGCamAuxSocGuard;->socVendor:I

    goto :goto_6

    .line 296
    :cond_9
    :goto_4
    sput v3, LGCamAuxSocGuard;->socVendor:I

    goto :goto_6

    .line 290
    :cond_a
    :goto_5
    const/4 v0, 0x3

    sput v0, LGCamAuxSocGuard;->socVendor:I

    .line 312
    :goto_6
    new-instance v0, Ljava/io/File;

    const-string v1, "/vendor/lib64/libOpenCL.so"

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_b

    new-instance v0, Ljava/io/File;

    const-string v1, "/system/vendor/lib64/libOpenCL.so"

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 313
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_b

    new-instance v0, Ljava/io/File;

    const-string v1, "/vendor/lib64/egl/libOpenCL.so"

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 314
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_c

    :cond_b
    move v2, v3

    :cond_c
    sput-boolean v2, LGCamAuxSocGuard;->hasVendorOpenCl:Z

    .line 315
    return-void
.end method

.method private static ensureInit()V
    .locals 1

    .line 204
    sget-boolean v0, LGCamAuxSocGuard;->socInitialized:Z

    if-eqz v0, :cond_0

    sget-boolean v0, LGCamAuxSocGuard;->assetsChecked:Z

    if-nez v0, :cond_1

    .line 205
    :cond_0
    sget-object v0, LGCamAuxSocGuard;->cachedContext:Landroid/content/Context;

    invoke-static {v0}, LGCamAuxSocGuard;->init(Landroid/content/Context;)V

    .line 207
    :cond_1
    return-void
.end method

.method public static getSocVendor()I
    .locals 1

    .line 210
    invoke-static {}, LGCamAuxSocGuard;->ensureInit()V

    .line 211
    sget v0, LGCamAuxSocGuard;->socVendor:I

    return v0
.end method

.method public static declared-synchronized init(Landroid/content/Context;)V
    .locals 3

    const-class v0, LGCamAuxSocGuard;

    monitor-enter v0

    .line 177
    :try_start_0
    sget-boolean v1, LGCamAuxSocGuard;->socInitialized:Z

    const/4 v2, 0x1

    if-nez v1, :cond_0

    .line 178
    invoke-static {}, LGCamAuxSocGuard;->detectSocAndOpenCl()V

    .line 179
    sput-boolean v2, LGCamAuxSocGuard;->socInitialized:Z

    .line 181
    :cond_0
    if-eqz p0, :cond_2

    sget-object v1, LGCamAuxSocGuard;->cachedContext:Landroid/content/Context;

    if-nez v1, :cond_2

    .line 182
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    .line 183
    if-eqz v1, :cond_1

    move-object p0, v1

    :cond_1
    sput-object p0, LGCamAuxSocGuard;->cachedContext:Landroid/content/Context;

    .line 185
    :cond_2
    sget-object p0, LGCamAuxSocGuard;->cachedContext:Landroid/content/Context;

    if-eqz p0, :cond_3

    sget-object p0, LGCamAuxSocGuard;->cachedContext:Landroid/content/Context;

    goto :goto_0

    :cond_3
    invoke-static {}, LGCamAuxSocGuard;->resolveCurrentApplication()Landroid/content/Context;

    move-result-object p0

    .line 186
    :goto_0
    if-eqz p0, :cond_4

    sget-boolean v1, LGCamAuxSocGuard;->assetsChecked:Z

    if-nez v1, :cond_4

    .line 187
    sput-object p0, LGCamAuxSocGuard;->cachedContext:Landroid/content/Context;

    .line 188
    invoke-static {p0}, LGCamAuxSocGuard;->probeMemoryAndSplits(Landroid/content/Context;)V

    .line 189
    sput-boolean v2, LGCamAuxSocGuard;->assetsChecked:Z

    .line 190
    const-string p0, "GCamAux"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "SocGuard vendor="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget v2, LGCamAuxSocGuard;->socVendor:I

    invoke-static {v2}, LGCamAuxSocGuard;->vendorName(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " sig="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v2, LGCamAuxSocGuard;->socSignature:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " lowMem="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-boolean v2, LGCamAuxSocGuard;->lowMemoryDevice:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " openClLib="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-boolean v2, LGCamAuxSocGuard;->hasVendorOpenCl:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " splits[portrait="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-boolean v2, LGCamAuxSocGuard;->hasPortraitModels:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ",speech="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-boolean v2, LGCamAuxSocGuard;->hasSpeechEnhancer:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ",sc="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-boolean v2, LGCamAuxSocGuard;->hasSmartCapture:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ",sz="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-boolean v2, LGCamAuxSocGuard;->hasSmartZoom:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ",blur="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-boolean v2, LGCamAuxSocGuard;->hasMotionBlur:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ",dr="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-boolean v2, LGCamAuxSocGuard;->hasDeepRestore:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "]"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 201
    :cond_4
    monitor-exit v0

    return-void

    .line 176
    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method public static isCpuGpuGuardActive()Z
    .locals 3

    .line 215
    invoke-static {}, LGCamAuxSocGuard;->ensureInit()V

    .line 216
    sget v0, LGCamAuxSocGuard;->socVendor:I

    const/4 v1, 0x3

    const/4 v2, 0x0

    if-ne v0, v1, :cond_0

    .line 217
    return v2

    .line 219
    :cond_0
    sget v0, LGCamAuxSocGuard;->socVendor:I

    const/4 v1, 0x4

    if-ne v0, v1, :cond_1

    sget-boolean v0, LGCamAuxSocGuard;->lowMemoryDevice:Z

    if-nez v0, :cond_1

    sget-boolean v0, LGCamAuxSocGuard;->hasVendorOpenCl:Z

    if-nez v0, :cond_2

    :cond_1
    const/4 v2, 0x1

    :cond_2
    return v2
.end method

.method private static libExists(Landroid/content/Context;Ljava/lang/String;)Z
    .locals 1

    .line 410
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object p0

    .line 411
    if-eqz p0, :cond_0

    iget-object v0, p0, Landroid/content/pm/ApplicationInfo;->nativeLibraryDir:Ljava/lang/String;

    if-eqz v0, :cond_0

    .line 412
    new-instance v0, Ljava/io/File;

    iget-object p0, p0, Landroid/content/pm/ApplicationInfo;->nativeLibraryDir:Ljava/lang/String;

    invoke-direct {v0, p0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    .line 414
    :catchall_0
    move-exception p0

    :cond_0
    nop

    .line 415
    const/4 p0, 0x0

    return p0
.end method

.method public static overrideFlag(Ljava/lang/String;)I
    .locals 4

    .line 227
    const/4 v0, -0x1

    if-nez p0, :cond_0

    .line 228
    return v0

    .line 230
    :cond_0
    invoke-static {}, LGCamAuxSocGuard;->ensureInit()V

    .line 232
    sget-boolean v1, LGCamAuxSocGuard;->hasPortraitModels:Z

    const/4 v2, 0x0

    if-nez v1, :cond_1

    sget-object v1, LGCamAuxSocGuard;->PORTRAIT_SPLIT_FLAGS:Ljava/util/Set;

    invoke-interface {v1, p0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 233
    return v2

    .line 235
    :cond_1
    sget-boolean v1, LGCamAuxSocGuard;->hasSpeechEnhancer:Z

    if-nez v1, :cond_2

    sget-object v1, LGCamAuxSocGuard;->SPEECH_SPLIT_FLAGS:Ljava/util/Set;

    invoke-interface {v1, p0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 236
    return v2

    .line 238
    :cond_2
    sget-boolean v1, LGCamAuxSocGuard;->hasSmartCapture:Z

    if-nez v1, :cond_3

    sget-object v1, LGCamAuxSocGuard;->SMARTCAPTURE_SPLIT_FLAGS:Ljava/util/Set;

    invoke-interface {v1, p0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 239
    return v2

    .line 241
    :cond_3
    sget-boolean v1, LGCamAuxSocGuard;->hasSmartZoom:Z

    if-nez v1, :cond_4

    sget-object v1, LGCamAuxSocGuard;->SMARTZOOM_SPLIT_FLAGS:Ljava/util/Set;

    invoke-interface {v1, p0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4

    .line 242
    return v2

    .line 244
    :cond_4
    sget-boolean v1, LGCamAuxSocGuard;->hasMotionBlur:Z

    if-nez v1, :cond_5

    sget-object v1, LGCamAuxSocGuard;->MOTIONBLUR_SPLIT_FLAGS:Ljava/util/Set;

    invoke-interface {v1, p0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_5

    .line 245
    return v2

    .line 247
    :cond_5
    sget-boolean v1, LGCamAuxSocGuard;->hasDeepRestore:Z

    if-nez v1, :cond_6

    const-string v1, "camera.face_db"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_6

    .line 248
    return v2

    .line 251
    :cond_6
    sget v1, LGCamAuxSocGuard;->socVendor:I

    const/4 v3, 0x3

    if-ne v1, v3, :cond_7

    .line 252
    return v0

    .line 254
    :cond_7
    sget-object v1, LGCamAuxSocGuard;->NON_TENSOR_FALSE:Ljava/util/Set;

    invoke-interface {v1, p0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_8

    .line 255
    return v2

    .line 257
    :cond_8
    sget-object v1, LGCamAuxSocGuard;->NON_TENSOR_TRUE:Ljava/util/Set;

    invoke-interface {v1, p0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_9

    .line 258
    const/4 p0, 0x1

    return p0

    .line 260
    :cond_9
    sget v1, LGCamAuxSocGuard;->socVendor:I

    const/4 v3, 0x4

    if-eq v1, v3, :cond_a

    sget-object v1, LGCamAuxSocGuard;->NON_QUALCOMM_DSP_FALSE:Ljava/util/Set;

    invoke-interface {v1, p0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_a

    .line 261
    return v2

    .line 263
    :cond_a
    invoke-static {}, LGCamAuxSocGuard;->isCpuGpuGuardActive()Z

    move-result v1

    if-eqz v1, :cond_b

    sget-object v1, LGCamAuxSocGuard;->CPU_SAFE_GPU_ZSL_FALSE:Ljava/util/Set;

    invoke-interface {v1, p0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_b

    .line 264
    return v2

    .line 266
    :cond_b
    return v0
.end method

.method private static probeMemoryAndSplits(Landroid/content/Context;)V
    .locals 7

    .line 319
    const/4 v0, 0x1

    :try_start_0
    const-string v1, "activity"

    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/ActivityManager;

    .line 320
    if-eqz v1, :cond_1

    .line 321
    invoke-virtual {v1}, Landroid/app/ActivityManager;->isLowRamDevice()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 322
    sput-boolean v0, LGCamAuxSocGuard;->lowMemoryDevice:Z

    goto :goto_0

    .line 324
    :cond_0
    new-instance v2, Landroid/app/ActivityManager$MemoryInfo;

    invoke-direct {v2}, Landroid/app/ActivityManager$MemoryInfo;-><init>()V

    .line 325
    invoke-virtual {v1, v2}, Landroid/app/ActivityManager;->getMemoryInfo(Landroid/app/ActivityManager$MemoryInfo;)V

    .line 326
    iget-wide v3, v2, Landroid/app/ActivityManager$MemoryInfo;->totalMem:J

    const-wide/16 v5, 0x0

    cmp-long v1, v3, v5

    if-lez v1, :cond_1

    iget-wide v1, v2, Landroid/app/ActivityManager$MemoryInfo;->totalMem:J

    const-wide v3, 0x11e1a3000L

    cmp-long v1, v1, v3

    if-gtz v1, :cond_1

    .line 327
    sput-boolean v0, LGCamAuxSocGuard;->lowMemoryDevice:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 331
    :catchall_0
    move-exception v1

    :cond_1
    :goto_0
    nop

    .line 334
    :try_start_1
    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v1

    .line 335
    const-string v2, "1c33c30c31a74d99b66f54c22014a27a/1c33c30c31a74d99b66f54c22014a27a.uncompressed"

    invoke-static {v1, v2}, LGCamAuxSocGuard;->assetExists(Landroid/content/res/AssetManager;Ljava/lang/String;)Z

    move-result v2

    const/4 v3, 0x0

    if-nez v2, :cond_3

    const-string v2, "06f781358e5e41a3b18d0a1f4c59c526/06f781358e5e41a3b18d0a1f4c59c526.uncompressed"

    .line 336
    invoke-static {v1, v2}, LGCamAuxSocGuard;->assetExists(Landroid/content/res/AssetManager;Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_3

    const-string v2, "matting_v2_768.f16.tflite.uncompressed"

    .line 337
    invoke-static {v1, v2}, LGCamAuxSocGuard;->assetExists(Landroid/content/res/AssetManager;Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_2

    goto :goto_1

    :cond_2
    move v2, v3

    goto :goto_2

    :cond_3
    :goto_1
    move v2, v0

    :goto_2
    sput-boolean v2, LGCamAuxSocGuard;->hasPortraitModels:Z

    .line 338
    const-string v2, "libspeechenhancer_jni_avenhrealtimenative.so"

    invoke-static {p0, v2}, LGCamAuxSocGuard;->libExists(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_5

    const-string v2, "avenh-model0-rio.tflite.uncompressed"

    .line 339
    invoke-static {v1, v2}, LGCamAuxSocGuard;->assetExists(Landroid/content/res/AssetManager;Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_4

    goto :goto_3

    :cond_4
    move v2, v3

    goto :goto_4

    :cond_5
    :goto_3
    move v2, v0

    :goto_4
    sput-boolean v2, LGCamAuxSocGuard;->hasSpeechEnhancer:Z

    .line 340
    const-string v2, "libsmartcapture_native.so"

    invoke-static {p0, v2}, LGCamAuxSocGuard;->libExists(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_7

    const-string v2, "smartcapture_faceattr_v2_3_custom-op-zumapro.tflite.uncompressed"

    .line 341
    invoke-static {v1, v2}, LGCamAuxSocGuard;->assetExists(Landroid/content/res/AssetManager;Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_6

    goto :goto_5

    :cond_6
    move v2, v3

    goto :goto_6

    :cond_7
    :goto_5
    move v2, v0

    :goto_6
    sput-boolean v2, LGCamAuxSocGuard;->hasSmartCapture:Z

    .line 342
    const-string v2, "motion-custom_op-p23.tflite.uncompressed"

    invoke-static {v1, v2}, LGCamAuxSocGuard;->assetExists(Landroid/content/res/AssetManager;Ljava/lang/String;)Z

    move-result v2

    sput-boolean v2, LGCamAuxSocGuard;->hasMotionBlur:Z

    .line 343
    const-string v2, "deeprestore_face_float32_512x512_v13_rc2_float-graph-custom_op_p23.tflite.uncompressed"

    invoke-static {v1, v2}, LGCamAuxSocGuard;->assetExists(Landroid/content/res/AssetManager;Ljava/lang/String;)Z

    move-result v1

    sput-boolean v1, LGCamAuxSocGuard;->hasDeepRestore:Z

    .line 344
    const-string v1, "libsaliency_predictor_jni.so"

    invoke-static {p0, v1}, LGCamAuxSocGuard;->libExists(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_9

    const-string v1, "libsegmentation_predictor_jni.so"

    .line 345
    invoke-static {p0, v1}, LGCamAuxSocGuard;->libExists(Landroid/content/Context;Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_8

    goto :goto_7

    :cond_8
    move v0, v3

    goto :goto_8

    :cond_9
    :goto_7
    nop

    :goto_8
    sput-boolean v0, LGCamAuxSocGuard;->hasSmartZoom:Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_9

    .line 346
    :catchall_1
    move-exception p0

    :goto_9
    nop

    .line 347
    return-void
.end method

.method private static readBuildField(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 361
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1f

    const-string v2, ""

    if-ge v0, v1, :cond_0

    .line 362
    return-object v2

    .line 365
    :cond_0
    :try_start_0
    const-class v0, Landroid/os/Build;

    invoke-virtual {v0, p0}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p0

    .line 366
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 367
    if-eqz p0, :cond_1

    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_1
    return-object v2

    .line 368
    :catchall_0
    move-exception p0

    .line 369
    return-object v2
.end method

.method private static readSysProp(Ljava/lang/String;)Ljava/lang/String;
    .locals 5

    .line 375
    const-string v0, ""

    :try_start_0
    const-string v1, "android.os.SystemProperties"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 376
    const-string v2, "get"

    const-class v3, Ljava/lang/String;

    const-class v4, Ljava/lang/String;

    filled-new-array {v3, v4}, [Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 377
    filled-new-array {p0, v0}, [Ljava/lang/Object;

    move-result-object p0

    const/4 v2, 0x0

    invoke-virtual {v1, v2, p0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 378
    if-eqz p0, :cond_0

    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    return-object v0

    .line 379
    :catchall_0
    move-exception p0

    .line 380
    return-object v0
.end method

.method private static resolveCurrentApplication()Landroid/content/Context;
    .locals 5

    .line 351
    const/4 v0, 0x0

    :try_start_0
    const-string v1, "android.app.ActivityThread"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 352
    const-string v2, "currentApplication"

    const/4 v3, 0x0

    new-array v4, v3, [Ljava/lang/Class;

    invoke-virtual {v1, v2, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 353
    new-array v2, v3, [Ljava/lang/Object;

    invoke-virtual {v1, v0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 354
    instance-of v2, v1, Landroid/content/Context;

    if-eqz v2, :cond_0

    check-cast v1, Landroid/content/Context;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-object v0, v1

    :cond_0
    return-object v0

    .line 355
    :catchall_0
    move-exception v1

    .line 356
    return-object v0
.end method

.method private static startsWordPrefix(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 0

    .line 394
    if-eqz p0, :cond_0

    invoke-virtual {p0, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private static varargs unmodifiableSet([Ljava/lang/String;)Ljava/util/Set;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 168
    new-instance v0, Ljava/util/HashSet;

    array-length v1, p0

    mul-int/lit8 v1, v1, 0x2

    invoke-direct {v0, v1}, Ljava/util/HashSet;-><init>(I)V

    .line 169
    invoke-static {v0, p0}, Ljava/util/Collections;->addAll(Ljava/util/Collection;[Ljava/lang/Object;)Z

    .line 170
    invoke-static {v0}, Ljava/util/Collections;->unmodifiableSet(Ljava/util/Set;)Ljava/util/Set;

    move-result-object p0

    return-object p0
.end method

.method private static vendorName(I)Ljava/lang/String;
    .locals 0

    .line 419
    packed-switch p0, :pswitch_data_0

    .line 424
    const-string p0, "Other"

    return-object p0

    .line 423
    :pswitch_0
    const-string p0, "Snapdragon"

    return-object p0

    .line 422
    :pswitch_1
    const-string p0, "Tensor"

    return-object p0

    .line 421
    :pswitch_2
    const-string p0, "Exynos"

    return-object p0

    .line 420
    :pswitch_3
    const-string p0, "MediaTek"

    return-object p0

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
