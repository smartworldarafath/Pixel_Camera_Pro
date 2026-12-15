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

.field private static final FOLD_SPLIT_FLAGS:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final HOTSHOT_SPLIT_FLAGS:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final MANUAL_SENSOR_FLAGS:Ljava/util/Set;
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

.field private static final RAW_FALLBACK_FLAGS:Ljava/util/Set;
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

.field private static volatile camera2Probed:Z

.field private static volatile hasDeepRestore:Z

.field private static volatile hasHotshot:Z

.field private static volatile hasMadeYouLook:Z

.field private static volatile hasManualSensor:Z

.field private static volatile hasMotionBlur:Z

.field private static volatile hasPortraitModels:Z

.field private static volatile hasRearRawSensor:Z

.field private static volatile hasSmartCapture:Z

.field private static volatile hasSmartZoom:Z

.field private static volatile hasSpeechEnhancer:Z

.field private static volatile hasVendorOpenCl:Z

.field private static volatile isLimitedHardware:Z

.field private static volatile lowMemoryDevice:Z

.field private static volatile socInitialized:Z

.field private static volatile socSignature:Ljava/lang/String;

.field private static volatile socVendor:I


# direct methods
.method static constructor <clinit>()V
    .locals 20

    .line 37
    const/4 v0, 0x0

    sput-boolean v0, LGCamAuxSocGuard;->socInitialized:Z

    .line 38
    sput-boolean v0, LGCamAuxSocGuard;->assetsChecked:Z

    .line 39
    const/4 v1, 0x0

    sput-object v1, LGCamAuxSocGuard;->cachedContext:Landroid/content/Context;

    .line 41
    sput v0, LGCamAuxSocGuard;->socVendor:I

    .line 42
    const-string v1, ""

    sput-object v1, LGCamAuxSocGuard;->socSignature:Ljava/lang/String;

    .line 43
    sput-boolean v0, LGCamAuxSocGuard;->lowMemoryDevice:Z

    .line 44
    sput-boolean v0, LGCamAuxSocGuard;->hasVendorOpenCl:Z

    .line 46
    const/4 v1, 0x1

    sput-boolean v1, LGCamAuxSocGuard;->hasPortraitModels:Z

    .line 47
    sput-boolean v1, LGCamAuxSocGuard;->hasSpeechEnhancer:Z

    .line 48
    sput-boolean v1, LGCamAuxSocGuard;->hasSmartCapture:Z

    .line 49
    sput-boolean v1, LGCamAuxSocGuard;->hasMotionBlur:Z

    .line 50
    sput-boolean v1, LGCamAuxSocGuard;->hasDeepRestore:Z

    .line 51
    sput-boolean v1, LGCamAuxSocGuard;->hasSmartZoom:Z

    .line 52
    sput-boolean v1, LGCamAuxSocGuard;->hasMadeYouLook:Z

    .line 53
    sput-boolean v1, LGCamAuxSocGuard;->hasHotshot:Z

    .line 55
    sput-boolean v0, LGCamAuxSocGuard;->camera2Probed:Z

    .line 56
    sput-boolean v1, LGCamAuxSocGuard;->hasRearRawSensor:Z

    .line 57
    sput-boolean v1, LGCamAuxSocGuard;->hasManualSensor:Z

    .line 58
    sput-boolean v0, LGCamAuxSocGuard;->isLimitedHardware:Z

    .line 60
    const/16 v2, 0x30

    new-array v2, v2, [Ljava/lang/String;

    const-string v3, "camcorder.sm_use_darwinn_tpu_delegate"

    aput-object v3, v2, v0

    const-string v3, "camera.artemis_tpu"

    aput-object v3, v2, v1

    const-string v3, "camera.mts_sc_accel_tpu"

    const/4 v4, 0x2

    aput-object v3, v2, v4

    const-string v3, "camera.mts_nima_aesthetic_tpu"

    const/4 v5, 0x3

    aput-object v3, v2, v5

    const-string v3, "camera.face_db"

    const/4 v6, 0x4

    aput-object v3, v2, v6

    const-string v3, "camera.face_db_darwinn"

    const/4 v7, 0x5

    aput-object v3, v2, v7

    const-string v3, "camera.face_db_tm"

    const/4 v8, 0x6

    aput-object v3, v2, v8

    const-string v3, "camera.face_db_smart_emb"

    const/4 v9, 0x7

    aput-object v3, v2, v9

    const-string v3, "camera.hawk_enabled"

    const/16 v10, 0x8

    aput-object v3, v2, v10

    const-string v3, "camera.hawk_tpu_enabled"

    const/16 v11, 0x9

    aput-object v3, v2, v11

    const-string v3, "camera.snowcrab_enabled"

    const/16 v12, 0xa

    aput-object v3, v2, v12

    const-string v3, "camera.snowcrab_eligible"

    const/16 v13, 0xb

    aput-object v3, v2, v13

    const-string v3, "camera.lasagna.use_darwinn"

    const/16 v14, 0xc

    aput-object v3, v2, v14

    const-string v3, "camera.gouda.use_darwinn_offline_compilation"

    const/16 v15, 0xd

    aput-object v3, v2, v15

    const-string v3, "camera.gouda.foreground_color_estimator_use_tpu"

    const/16 v16, 0xe

    aput-object v3, v2, v16

    const-string v3, "camera.gouda.firefly_xeno_jet_cl"

    const/16 v17, 0xf

    aput-object v3, v2, v17

    const-string v3, "camera.gouda.cl_seg"

    move/from16 v18, v0

    const/16 v0, 0x10

    aput-object v3, v2, v0

    const/16 v3, 0x11

    const-string v19, "camera.gouda.depth_use_opencl"

    aput-object v19, v2, v3

    const/16 v3, 0x12

    const-string v19, "camera.gouda.portrait_depth_use_tpu"

    aput-object v19, v2, v3

    const/16 v3, 0x13

    const-string v19, "camera.gouda.portrait_matting_use_tpu"

    aput-object v19, v2, v3

    const/16 v3, 0x14

    const-string v19, "camera.gouda.hair_matting_use_tpu"

    aput-object v19, v2, v3

    const/16 v3, 0x15

    const-string v19, "camera.gouda.portrait_segmenter_use_tpu"

    aput-object v19, v2, v3

    const/16 v3, 0x16

    const-string v19, "segmenter_use_darwinn_tpu_delegate"

    aput-object v19, v2, v3

    const/16 v3, 0x17

    const-string v19, "camera.almond_use_tpu"

    aput-object v19, v2, v3

    const/16 v3, 0x18

    const-string v19, "camera.almond_use_tpu_server_flag"

    aput-object v19, v2, v3

    const/16 v3, 0x19

    const-string v19, "camera.almond_enabled"

    aput-object v19, v2, v3

    const/16 v3, 0x1a

    const-string v19, "camera.cyclops_use_tpu"

    aput-object v19, v2, v3

    const/16 v3, 0x1b

    const-string v19, "camera.cottage_use_tpu"

    aput-object v19, v2, v3

    const/16 v3, 0x1c

    const-string v19, "gcam.walnut_enabled"

    aput-object v19, v2, v3

    const/16 v3, 0x1d

    const-string v19, "gcam.walnut_ml"

    aput-object v19, v2, v3

    const/16 v3, 0x1e

    const-string v19, "camera.mochi_enabled"

    aput-object v19, v2, v3

    const/16 v3, 0x1f

    const-string v19, "camera.bento_enabled"

    aput-object v19, v2, v3

    const/16 v3, 0x20

    const-string v19, "camera.bento_use_separable_merge"

    aput-object v19, v2, v3

    const/16 v3, 0x21

    const-string v19, "camera.bento_edamame_enabled"

    aput-object v19, v2, v3

    const/16 v3, 0x22

    const-string v19, "camera.gouda.bento_enabled"

    aput-object v19, v2, v3

    const/16 v3, 0x23

    const-string v19, "camera.nighthawk_nonlinear_enabled"

    aput-object v19, v2, v3

    const/16 v3, 0x24

    const-string v19, "camera.nighthawk_linear_enabled"

    aput-object v19, v2, v3

    const/16 v3, 0x25

    const-string v19, "camera.pecan_enabled"

    aput-object v19, v2, v3

    const/16 v3, 0x26

    const-string v19, "camera.pecan_pie_enabled"

    aput-object v19, v2, v3

    const/16 v3, 0x27

    const-string v19, "camera.pecan_v2_enabled"

    aput-object v19, v2, v3

    const/16 v3, 0x28

    const-string v19, "camera.pecan_v2_eligible"

    aput-object v19, v2, v3

    const/16 v3, 0x29

    const-string v19, "camera.pecan_light_mode_enabled"

    aput-object v19, v2, v3

    const/16 v3, 0x2a

    const-string v19, "camera.pecan_allow_tpu_graph_release"

    aput-object v19, v2, v3

    const/16 v3, 0x2b

    const-string v19, "camera.hdr_gxp.RESTART"

    aput-object v19, v2, v3

    const/16 v3, 0x2c

    const-string v19, "camera_hdr_gxp_restart_remote"

    aput-object v19, v2, v3

    const/16 v3, 0x2d

    const-string v19, "gcam.enable_finish_raw_opencl"

    aput-object v19, v2, v3

    const/16 v3, 0x2e

    const-string v19, "gcam.enable_opencl_cache_prewarm"

    aput-object v19, v2, v3

    const/16 v3, 0x2f

    const-string v19, "pd_image_format_is_raw_depth"

    aput-object v19, v2, v3

    invoke-static {v2}, LGCamAuxSocGuard;->unmodifiableSet([Ljava/lang/String;)Ljava/util/Set;

    move-result-object v2

    sput-object v2, LGCamAuxSocGuard;->NON_TENSOR_FALSE:Ljava/util/Set;

    .line 111
    new-array v2, v4, [Ljava/lang/String;

    const-string v3, "camera.acat_cpu_warp"

    aput-object v3, v2, v18

    const-string v3, "segmenter_force_cpu_inference"

    aput-object v3, v2, v1

    invoke-static {v2}, LGCamAuxSocGuard;->unmodifiableSet([Ljava/lang/String;)Ljava/util/Set;

    move-result-object v2

    sput-object v2, LGCamAuxSocGuard;->NON_TENSOR_TRUE:Ljava/util/Set;

    .line 116
    new-array v2, v13, [Ljava/lang/String;

    const-string v3, "camera.gpu_sampled_image"

    aput-object v3, v2, v18

    const-string v3, "camera.gpu_data_buffer"

    aput-object v3, v2, v1

    const-string v3, "portrait_enable_gpu_boost"

    aput-object v3, v2, v4

    const-string v3, "camera.mts_gpu"

    aput-object v3, v2, v5

    const-string v3, "camera.mts_gpu_yuv"

    aput-object v3, v2, v6

    const-string v3, "camera.face_db_gpu"

    aput-object v3, v2, v7

    const-string v3, "camera.spatial_rgb_enabled"

    aput-object v3, v2, v8

    const-string v3, "camera.shasta_psl"

    aput-object v3, v2, v9

    const-string v3, "camera.shasta_zsl"

    aput-object v3, v2, v10

    const-string v3, "camera.gouda.shasta_zsl"

    aput-object v3, v2, v11

    const-string v3, "camera.kepler_v1_enabled"

    aput-object v3, v2, v12

    invoke-static {v2}, LGCamAuxSocGuard;->unmodifiableSet([Ljava/lang/String;)Ljava/util/Set;

    move-result-object v2

    sput-object v2, LGCamAuxSocGuard;->CPU_SAFE_GPU_ZSL_FALSE:Ljava/util/Set;

    .line 130
    new-array v2, v4, [Ljava/lang/String;

    const-string v3, "camera.artemis_dsp"

    aput-object v3, v2, v18

    const-string v3, "camera.artemis_dsp_in_video"

    aput-object v3, v2, v1

    invoke-static {v2}, LGCamAuxSocGuard;->unmodifiableSet([Ljava/lang/String;)Ljava/util/Set;

    move-result-object v2

    sput-object v2, LGCamAuxSocGuard;->NON_QUALCOMM_DSP_FALSE:Ljava/util/Set;

    .line 135
    new-array v0, v0, [Ljava/lang/String;

    const-string v2, "camera.gouda.matting_enabled"

    aput-object v2, v0, v18

    const-string v2, "camera.gouda.firefly_enabled"

    aput-object v2, v0, v1

    const-string v2, "camera.gouda.firefly_cpu"

    aput-object v2, v0, v4

    const-string v2, "portrait_use_ml"

    aput-object v2, v0, v5

    const-string v2, "camera.gouda.rear_rgbpd"

    aput-object v2, v0, v6

    const-string v2, "camera.gouda.front_learned"

    aput-object v2, v0, v7

    const-string v2, "camera.gouda.front_learned_v2"

    aput-object v2, v0, v8

    const-string v2, "camera.gouda.enable_physeter"

    aput-object v2, v0, v9

    const-string v2, "camera.gouda.enable_physeter_v2"

    aput-object v2, v0, v10

    const-string v2, "camera.gouda.enable_physeter_v3"

    aput-object v2, v0, v11

    const-string v2, "camera.gouda.enable_front_physeter_v3"

    aput-object v2, v0, v12

    const-string v2, "camera.gouda.stdepth"

    aput-object v2, v0, v13

    const-string v2, "camera.gouda.stdepth_mantis"

    aput-object v2, v0, v14

    const-string v2, "camera.gouda.pirate_enable"

    aput-object v2, v0, v15

    const-string v2, "camera.gouda.enable_edam"

    aput-object v2, v0, v16

    const-string v2, "camera.gouda.enable_lancet"

    aput-object v2, v0, v17

    invoke-static {v0}, LGCamAuxSocGuard;->unmodifiableSet([Ljava/lang/String;)Ljava/util/Set;

    move-result-object v0

    sput-object v0, LGCamAuxSocGuard;->PORTRAIT_SPLIT_FLAGS:Ljava/util/Set;

    .line 154
    new-array v0, v5, [Ljava/lang/String;

    const-string v2, "jupiter_enable"

    aput-object v2, v0, v18

    const-string v2, "camera.unfold_preference"

    aput-object v2, v0, v1

    const-string v2, "camera.debug_default_made_you_look_animation_type"

    aput-object v2, v0, v4

    invoke-static {v0}, LGCamAuxSocGuard;->unmodifiableSet([Ljava/lang/String;)Ljava/util/Set;

    move-result-object v0

    sput-object v0, LGCamAuxSocGuard;->FOLD_SPLIT_FLAGS:Ljava/util/Set;

    .line 160
    new-array v0, v8, [Ljava/lang/String;

    const-string v2, "camera.hotshot"

    aput-object v2, v0, v18

    const-string v2, "camera.hotshot_malatao"

    aput-object v2, v0, v1

    const-string v2, "camera.hotshot_malatao_totem"

    aput-object v2, v0, v4

    const-string v2, "camera.hotshot_malatao_totem_non_tb"

    aput-object v2, v0, v5

    const-string v2, "camera.hotshot_malatao_loden"

    aput-object v2, v0, v6

    const-string v2, "camera.hotshot_cheiron"

    aput-object v2, v0, v7

    invoke-static {v0}, LGCamAuxSocGuard;->unmodifiableSet([Ljava/lang/String;)Ljava/util/Set;

    move-result-object v0

    sput-object v0, LGCamAuxSocGuard;->HOTSHOT_SPLIT_FLAGS:Ljava/util/Set;

    .line 169
    new-array v0, v7, [Ljava/lang/String;

    const-string v2, "camera.raw_mode"

    aput-object v2, v0, v18

    const-string v2, "camera.enable_raw_setting"

    aput-object v2, v0, v1

    const-string v2, "enable_camera_raw_folder_burst"

    aput-object v2, v0, v4

    const-string v2, "camera.lobster.default"

    aput-object v2, v0, v5

    const-string v2, "camera.crawfish_enabled"

    aput-object v2, v0, v6

    invoke-static {v0}, LGCamAuxSocGuard;->unmodifiableSet([Ljava/lang/String;)Ljava/util/Set;

    move-result-object v0

    sput-object v0, LGCamAuxSocGuard;->RAW_FALLBACK_FLAGS:Ljava/util/Set;

    .line 177
    new-array v0, v5, [Ljava/lang/String;

    const-string v2, "camera.ark_focus_available"

    aput-object v2, v0, v18

    const-string v2, "camera.ark_shutter_speed_available"

    aput-object v2, v0, v1

    const-string v2, "camera.ark_ISO_available"

    aput-object v2, v0, v4

    invoke-static {v0}, LGCamAuxSocGuard;->unmodifiableSet([Ljava/lang/String;)Ljava/util/Set;

    move-result-object v0

    sput-object v0, LGCamAuxSocGuard;->MANUAL_SENSOR_FLAGS:Ljava/util/Set;

    .line 183
    new-array v0, v6, [Ljava/lang/String;

    const-string v2, "camcorder.sm"

    aput-object v2, v0, v18

    const-string v2, "camcorder.sm_r"

    aput-object v2, v0, v1

    const-string v2, "camcorder.sm_nf"

    aput-object v2, v0, v4

    const-string v2, "camcorder.sm_edu_v2"

    aput-object v2, v0, v5

    invoke-static {v0}, LGCamAuxSocGuard;->unmodifiableSet([Ljava/lang/String;)Ljava/util/Set;

    move-result-object v0

    sput-object v0, LGCamAuxSocGuard;->SPEECH_SPLIT_FLAGS:Ljava/util/Set;

    .line 190
    new-array v0, v8, [Ljava/lang/String;

    const-string v2, "camera.mts_smartcapturenet_enable"

    aput-object v2, v0, v18

    const-string v2, "camera.mts_smartcapturenet_2"

    aput-object v2, v0, v1

    const-string v2, "camera.familiar_faces"

    aput-object v2, v0, v4

    const-string v2, "camera.familiar_faces_awb"

    aput-object v2, v0, v5

    const-string v2, "camera.familiar_faces_v2"

    aput-object v2, v0, v6

    const-string v2, "camera.enable_standalone_ff"

    aput-object v2, v0, v7

    invoke-static {v0}, LGCamAuxSocGuard;->unmodifiableSet([Ljava/lang/String;)Ljava/util/Set;

    move-result-object v0

    sput-object v0, LGCamAuxSocGuard;->SMARTCAPTURE_SPLIT_FLAGS:Ljava/util/Set;

    .line 199
    new-array v0, v1, [Ljava/lang/String;

    const-string v2, "camera.mts_smart_zoom"

    aput-object v2, v0, v18

    invoke-static {v0}, LGCamAuxSocGuard;->unmodifiableSet([Ljava/lang/String;)Ljava/util/Set;

    move-result-object v0

    sput-object v0, LGCamAuxSocGuard;->SMARTZOOM_SPLIT_FLAGS:Ljava/util/Set;

    .line 203
    new-array v0, v6, [Ljava/lang/String;

    const-string v2, "camera.lasagna"

    aput-object v2, v0, v18

    const-string v2, "camera.lasagna_action"

    aput-object v2, v0, v1

    const-string v1, "camera.lasagna_long_exposure"

    aput-object v1, v0, v4

    const-string v1, "camera.lasagna_bottom_layer"

    aput-object v1, v0, v5

    invoke-static {v0}, LGCamAuxSocGuard;->unmodifiableSet([Ljava/lang/String;)Ljava/util/Set;

    move-result-object v0

    sput-object v0, LGCamAuxSocGuard;->MOTIONBLUR_SPLIT_FLAGS:Ljava/util/Set;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 216
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static assetExists(Landroid/content/res/AssetManager;Ljava/lang/String;)Z
    .locals 1

    .line 601
    const/4 v0, 0x0

    if-eqz p0, :cond_3

    if-nez p1, :cond_0

    goto :goto_1

    .line 604
    :cond_0
    :try_start_0
    invoke-virtual {p0, p1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p0

    .line 605
    if-eqz p0, :cond_1

    const/4 p1, 0x1

    goto :goto_0

    :cond_1
    move p1, v0

    .line 606
    :goto_0
    if-eqz p0, :cond_2

    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 605
    :cond_2
    return p1

    .line 606
    :catchall_0
    move-exception p0

    .line 607
    return v0

    .line 602
    :cond_3
    :goto_1
    return v0
.end method

.method private static varargs containsAny(Ljava/lang/String;[Ljava/lang/String;)Z
    .locals 4

    .line 588
    array-length v0, p1

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v2, v0, :cond_1

    aget-object v3, p1, v2

    .line 589
    invoke-virtual {p0, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 590
    const/4 p0, 0x1

    return p0

    .line 588
    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 593
    :cond_1
    return v1
.end method

.method private static detectSocAndOpenCl()V
    .locals 29

    .line 333
    const-string v0, "SOC_MANUFACTURER"

    invoke-static {v0}, LGCamAuxSocGuard;->readBuildField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 334
    const-string v1, "SOC_MODEL"

    invoke-static {v1}, LGCamAuxSocGuard;->readBuildField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 335
    const-string v2, "ro.soc.manufacturer"

    invoke-static {v2}, LGCamAuxSocGuard;->readSysProp(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 336
    const-string v3, "ro.soc.model"

    invoke-static {v3}, LGCamAuxSocGuard;->readSysProp(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 337
    const-string v4, "ro.board.platform"

    invoke-static {v4}, LGCamAuxSocGuard;->readSysProp(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 338
    const-string v5, "ro.mediatek.platform"

    invoke-static {v5}, LGCamAuxSocGuard;->readSysProp(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 339
    sget-object v6, Landroid/os/Build;->HARDWARE:Ljava/lang/String;

    const-string v7, ""

    if-eqz v6, :cond_0

    sget-object v6, Landroid/os/Build;->HARDWARE:Ljava/lang/String;

    goto :goto_0

    :cond_0
    move-object v6, v7

    .line 340
    :goto_0
    sget-object v8, Landroid/os/Build;->BOARD:Ljava/lang/String;

    if-eqz v8, :cond_1

    sget-object v8, Landroid/os/Build;->BOARD:Ljava/lang/String;

    goto :goto_1

    :cond_1
    move-object v8, v7

    .line 341
    :goto_1
    sget-object v9, Landroid/os/Build;->MANUFACTURER:Ljava/lang/String;

    if-eqz v9, :cond_2

    sget-object v9, Landroid/os/Build;->MANUFACTURER:Ljava/lang/String;

    goto :goto_2

    :cond_2
    move-object v9, v7

    .line 342
    :goto_2
    sget-object v10, Landroid/os/Build;->DEVICE:Ljava/lang/String;

    if-eqz v10, :cond_3

    sget-object v7, Landroid/os/Build;->DEVICE:Ljava/lang/String;

    .line 344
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

    .line 345
    invoke-virtual {v0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    .line 346
    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    const-string v2, "\\s+"

    const-string v3, "|"

    invoke-virtual {v1, v2, v3}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    sput-object v1, LGCamAuxSocGuard;->socSignature:Ljava/lang/String;

    .line 348
    const/4 v1, 0x6

    new-array v2, v1, [Ljava/lang/String;

    const-string v3, "tensor"

    const/4 v8, 0x0

    aput-object v3, v2, v8

    const-string v3, "gs101"

    const/4 v10, 0x1

    aput-object v3, v2, v10

    const-string v3, "gs201"

    const/4 v11, 0x2

    aput-object v3, v2, v11

    const-string v3, "zuma"

    const/4 v12, 0x3

    aput-object v3, v2, v12

    const-string v3, "ripcurrent"

    const/4 v13, 0x4

    aput-object v3, v2, v13

    const-string v3, "laguna"

    const/4 v14, 0x5

    aput-object v3, v2, v14

    invoke-static {v0, v2}, LGCamAuxSocGuard;->containsAny(Ljava/lang/String;[Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_a

    .line 349
    const-string v2, "google"

    invoke-virtual {v2, v9}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    const/16 v15, 0x11

    move/from16 v16, v1

    const/16 v1, 0x14

    const/16 v17, 0xf

    const/16 v18, 0xe

    const/16 v19, 0xd

    const/16 v20, 0xc

    const/16 v21, 0xb

    const/16 v22, 0xa

    const/16 v23, 0x9

    const/16 v24, 0x8

    const/16 v25, 0x7

    const/16 v26, 0x12

    const/16 v3, 0x10

    if-eqz v2, :cond_4

    sget-object v2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v7, v2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    new-array v7, v1, [Ljava/lang/String;

    const-string v27, "oriole"

    aput-object v27, v7, v8

    const-string v27, "raven"

    aput-object v27, v7, v10

    const-string v27, "bluejay"

    aput-object v27, v7, v11

    const-string v27, "panther"

    aput-object v27, v7, v12

    const-string v27, "cheetah"

    aput-object v27, v7, v13

    const-string v27, "lynx"

    aput-object v27, v7, v14

    const-string v27, "felix"

    aput-object v27, v7, v16

    const-string v27, "tangorpro"

    aput-object v27, v7, v25

    const-string v27, "shiba"

    aput-object v27, v7, v24

    const-string v27, "husky"

    aput-object v27, v7, v23

    const-string v27, "akita"

    aput-object v27, v7, v22

    const-string v27, "tokay"

    aput-object v27, v7, v21

    const-string v27, "caiman"

    aput-object v27, v7, v20

    const-string v27, "komodo"

    aput-object v27, v7, v19

    const-string v27, "comet"

    aput-object v27, v7, v18

    const-string v27, "tegu"

    aput-object v27, v7, v17

    const-string v27, "frankel"

    aput-object v27, v7, v3

    const-string v27, "mustang"

    aput-object v27, v7, v15

    const-string v27, "blazer"

    aput-object v27, v7, v26

    const/16 v27, 0x13

    const-string v28, "rango"

    aput-object v28, v7, v27

    invoke-static {v2, v7}, LGCamAuxSocGuard;->containsAny(Ljava/lang/String;[Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_4

    goto/16 :goto_5

    .line 354
    :cond_4
    new-array v2, v3, [Ljava/lang/String;

    const-string v7, "mediatek"

    aput-object v7, v2, v8

    const-string v7, "mtk"

    aput-object v7, v2, v10

    const-string v7, "dimensity"

    aput-object v7, v2, v11

    const-string v7, "helio"

    aput-object v7, v2, v12

    const-string v7, "mt6"

    aput-object v7, v2, v13

    const-string v7, "mt67"

    aput-object v7, v2, v14

    const-string v7, "mt68"

    aput-object v7, v2, v16

    const-string v7, "mt69"

    aput-object v7, v2, v25

    const-string v7, "mt8"

    aput-object v7, v2, v24

    const-string v7, "k68"

    aput-object v7, v2, v23

    const-string v7, "k69"

    aput-object v7, v2, v22

    const-string v7, "merlin"

    aput-object v7, v2, v21

    const-string v7, "lancelot"

    aput-object v7, v2, v20

    const-string v7, "begonia"

    aput-object v7, v2, v19

    const-string v7, "rosemary"

    aput-object v7, v2, v18

    const-string v7, "cannong"

    aput-object v7, v2, v17

    invoke-static {v0, v2}, LGCamAuxSocGuard;->containsAny(Ljava/lang/String;[Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_9

    .line 357
    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_9

    sget-object v2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    .line 358
    invoke-virtual {v4, v2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    const-string v4, "k6"

    invoke-static {v2, v4}, LGCamAuxSocGuard;->startsWordPrefix(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_9

    sget-object v2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    .line 359
    invoke-virtual {v6, v2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    const-string v4, "mt"

    invoke-static {v2, v4}, LGCamAuxSocGuard;->startsWordPrefix(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_5

    goto/16 :goto_4

    .line 361
    :cond_5
    const/16 v2, 0x17

    new-array v2, v2, [Ljava/lang/String;

    const-string v4, "exynos"

    aput-object v4, v2, v8

    const-string v4, "s5e"

    aput-object v4, v2, v10

    const-string v4, "samsungexynos"

    aput-object v4, v2, v11

    const-string v4, "erd"

    aput-object v4, v2, v12

    const-string v4, "exynos9825"

    aput-object v4, v2, v13

    const-string v4, "exynos990"

    aput-object v4, v2, v14

    const-string v4, "exynos2100"

    aput-object v4, v2, v16

    const-string v4, "exynos2200"

    aput-object v4, v2, v25

    const-string v4, "exynos2400"

    aput-object v4, v2, v24

    const-string v4, "exynos2500"

    aput-object v4, v2, v23

    const-string v4, "exynos1280"

    aput-object v4, v2, v22

    const-string v4, "exynos1380"

    aput-object v4, v2, v21

    const-string v4, "exynos1480"

    aput-object v4, v2, v20

    const-string v4, "exynos1580"

    aput-object v4, v2, v19

    const-string v4, "s5e8825"

    aput-object v4, v2, v18

    const-string v4, "s5e8835"

    aput-object v4, v2, v17

    const-string v4, "s5e8845"

    aput-object v4, v2, v3

    const-string v4, "s5e8855"

    aput-object v4, v2, v15

    const-string v4, "s5e9925"

    aput-object v4, v2, v26

    const/16 v4, 0x13

    const-string v5, "s5e9945"

    aput-object v5, v2, v4

    const-string v4, "universal9825"

    aput-object v4, v2, v1

    const/16 v4, 0x15

    const-string v5, "universal990"

    aput-object v5, v2, v4

    const/16 v4, 0x16

    const-string v5, "universal2100"

    aput-object v5, v2, v4

    invoke-static {v0, v2}, LGCamAuxSocGuard;->containsAny(Ljava/lang/String;[Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_8

    sget-object v2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    .line 366
    invoke-virtual {v9, v2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    const-string v4, "samsung"

    invoke-virtual {v2, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_6

    new-array v2, v11, [Ljava/lang/String;

    const-string v4, "universal"

    aput-object v4, v2, v8

    const-string v4, "exynos"

    aput-object v4, v2, v10

    .line 367
    invoke-static {v0, v2}, LGCamAuxSocGuard;->containsAny(Ljava/lang/String;[Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_6

    goto/16 :goto_3

    .line 369
    :cond_6
    const/16 v2, 0x3a

    new-array v2, v2, [Ljava/lang/String;

    const-string v4, "qti"

    aput-object v4, v2, v8

    const-string v4, "qualcomm"

    aput-object v4, v2, v10

    const-string v4, "qcom"

    aput-object v4, v2, v11

    const-string v4, "snapdragon"

    aput-object v4, v2, v12

    const-string v4, "msm"

    aput-object v4, v2, v13

    const-string v4, "sdm"

    aput-object v4, v2, v14

    const-string v4, "sm4"

    aput-object v4, v2, v16

    const-string v4, "sm6"

    aput-object v4, v2, v25

    const-string v4, "sm7"

    aput-object v4, v2, v24

    const-string v4, "sm8"

    aput-object v4, v2, v23

    const-string v4, "sm6150"

    aput-object v4, v2, v22

    const-string v4, "sm7125"

    aput-object v4, v2, v21

    const-string v4, "sm7150"

    aput-object v4, v2, v20

    const-string v4, "sm7225"

    aput-object v4, v2, v19

    const-string v4, "sm7250"

    aput-object v4, v2, v18

    const-string v4, "sm7325"

    aput-object v4, v2, v17

    const-string v4, "sm7450"

    aput-object v4, v2, v3

    const-string v3, "sm7475"

    aput-object v3, v2, v15

    const-string v3, "sm7550"

    aput-object v3, v2, v26

    const/16 v3, 0x13

    const-string v4, "sm7635"

    aput-object v4, v2, v3

    const-string v3, "sm8250"

    aput-object v3, v2, v1

    const/16 v1, 0x15

    const-string v3, "sm8350"

    aput-object v3, v2, v1

    const/16 v1, 0x16

    const-string v3, "sm8450"

    aput-object v3, v2, v1

    const/16 v1, 0x17

    const-string v3, "sm8475"

    aput-object v3, v2, v1

    const/16 v1, 0x18

    const-string v3, "sm8550"

    aput-object v3, v2, v1

    const/16 v1, 0x19

    const-string v3, "sm8650"

    aput-object v3, v2, v1

    const/16 v1, 0x1a

    const-string v3, "sm8750"

    aput-object v3, v2, v1

    const/16 v1, 0x1b

    const-string v3, "lahaina"

    aput-object v3, v2, v1

    const/16 v1, 0x1c

    const-string v3, "taro"

    aput-object v3, v2, v1

    const/16 v1, 0x1d

    const-string v3, "cape"

    aput-object v3, v2, v1

    const/16 v1, 0x1e

    const-string v3, "kalama"

    aput-object v3, v2, v1

    const/16 v1, 0x1f

    const-string v3, "pineapple"

    aput-object v3, v2, v1

    const/16 v1, 0x20

    const-string v3, "sun"

    aput-object v3, v2, v1

    const/16 v1, 0x21

    const-string v3, "cliffs"

    aput-object v3, v2, v1

    const/16 v1, 0x22

    const-string v3, "pakala"

    aput-object v3, v2, v1

    const/16 v1, 0x23

    const-string v3, "yupik"

    aput-object v3, v2, v1

    const/16 v1, 0x24

    const-string v3, "ukee"

    aput-object v3, v2, v1

    const/16 v1, 0x25

    const-string v3, "blair"

    aput-object v3, v2, v1

    const/16 v1, 0x26

    const-string v3, "parrot"

    aput-object v3, v2, v1

    const/16 v1, 0x27

    const-string v3, "ravelin"

    aput-object v3, v2, v1

    const/16 v1, 0x28

    const-string v3, "lanai"

    aput-object v3, v2, v1

    const/16 v1, 0x29

    const-string v3, "pine"

    aput-object v3, v2, v1

    const/16 v1, 0x2a

    const-string v3, "crow"

    aput-object v3, v2, v1

    const/16 v1, 0x2b

    const-string v3, "kodiak"

    aput-object v3, v2, v1

    const/16 v1, 0x2c

    const-string v3, "holi"

    aput-object v3, v2, v1

    const/16 v1, 0x2d

    const-string v3, "bengal"

    aput-object v3, v2, v1

    const/16 v1, 0x2e

    const-string v3, "khaje"

    aput-object v3, v2, v1

    const/16 v1, 0x2f

    const-string v3, "trinket"

    aput-object v3, v2, v1

    const/16 v1, 0x30

    const-string v3, "atoll"

    aput-object v3, v2, v1

    const/16 v1, 0x31

    const-string v3, "kona"

    aput-object v3, v2, v1

    const/16 v1, 0x32

    const-string v3, "lito"

    aput-object v3, v2, v1

    const/16 v1, 0x33

    const-string v3, "lagoon"

    aput-object v3, v2, v1

    const/16 v1, 0x34

    const-string v3, "waipio"

    aput-object v3, v2, v1

    const/16 v1, 0x35

    const-string v3, "garnet"

    aput-object v3, v2, v1

    const/16 v1, 0x36

    const-string v3, "parakeet"

    aput-object v3, v2, v1

    const/16 v1, 0x37

    const-string v3, "pitti"

    aput-object v3, v2, v1

    const/16 v1, 0x38

    const-string v3, "matrix"

    aput-object v3, v2, v1

    const/16 v1, 0x39

    const-string v3, "volcano"

    aput-object v3, v2, v1

    invoke-static {v0, v2}, LGCamAuxSocGuard;->containsAny(Ljava/lang/String;[Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_7

    .line 378
    sput v13, LGCamAuxSocGuard;->socVendor:I

    goto :goto_6

    .line 380
    :cond_7
    sput v8, LGCamAuxSocGuard;->socVendor:I

    goto :goto_6

    .line 368
    :cond_8
    :goto_3
    sput v11, LGCamAuxSocGuard;->socVendor:I

    goto :goto_6

    .line 360
    :cond_9
    :goto_4
    sput v10, LGCamAuxSocGuard;->socVendor:I

    goto :goto_6

    .line 353
    :cond_a
    :goto_5
    sput v12, LGCamAuxSocGuard;->socVendor:I

    .line 383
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

    .line 384
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_b

    new-instance v0, Ljava/io/File;

    const-string v1, "/vendor/lib64/egl/libOpenCL.so"

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 385
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_c

    :cond_b
    move v8, v10

    :cond_c
    sput-boolean v8, LGCamAuxSocGuard;->hasVendorOpenCl:Z

    .line 386
    return-void
.end method

.method private static ensureInit()V
    .locals 1

    .line 255
    sget-boolean v0, LGCamAuxSocGuard;->socInitialized:Z

    if-eqz v0, :cond_0

    sget-boolean v0, LGCamAuxSocGuard;->assetsChecked:Z

    if-eqz v0, :cond_0

    sget-boolean v0, LGCamAuxSocGuard;->camera2Probed:Z

    if-nez v0, :cond_1

    .line 256
    :cond_0
    sget-object v0, LGCamAuxSocGuard;->cachedContext:Landroid/content/Context;

    invoke-static {v0}, LGCamAuxSocGuard;->init(Landroid/content/Context;)V

    .line 258
    :cond_1
    return-void
.end method

.method static evaluateRearCharacteristics(Landroid/hardware/camera2/CameraCharacteristics;)V
    .locals 9

    .line 465
    if-nez p0, :cond_0

    .line 466
    return-void

    .line 468
    :cond_0
    sget-object v0, Landroid/hardware/camera2/CameraCharacteristics;->INFO_SUPPORTED_HARDWARE_LEVEL:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {p0, v0}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    .line 469
    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_3

    .line 470
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v3

    if-eqz v3, :cond_2

    .line 471
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const/4 v3, 0x2

    if-ne v0, v3, :cond_1

    goto :goto_0

    :cond_1
    move v0, v2

    goto :goto_1

    :cond_2
    :goto_0
    move v0, v1

    :goto_1
    sput-boolean v0, LGCamAuxSocGuard;->isLimitedHardware:Z

    .line 474
    :cond_3
    sget-object v0, Landroid/hardware/camera2/CameraCharacteristics;->REQUEST_AVAILABLE_CAPABILITIES:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {p0, v0}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [I

    .line 475
    nop

    .line 476
    nop

    .line 477
    if-eqz v0, :cond_6

    .line 478
    array-length v3, v0

    move v4, v2

    move v5, v4

    move v6, v5

    :goto_2
    if-ge v4, v3, :cond_7

    aget v7, v0, v4

    .line 479
    const/4 v8, 0x3

    if-ne v7, v8, :cond_4

    .line 480
    move v5, v1

    goto :goto_3

    .line 481
    :cond_4
    if-ne v7, v1, :cond_5

    .line 482
    move v6, v1

    .line 478
    :cond_5
    :goto_3
    add-int/lit8 v4, v4, 0x1

    goto :goto_2

    .line 477
    :cond_6
    move v5, v2

    move v6, v5

    .line 486
    :cond_7
    nop

    .line 487
    if-eqz v5, :cond_a

    .line 488
    sget-object v0, Landroid/hardware/camera2/CameraCharacteristics;->SCALER_STREAM_CONFIGURATION_MAP:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {p0, v0}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/hardware/camera2/params/StreamConfigurationMap;

    .line 489
    if-eqz p0, :cond_8

    const/16 v0, 0x20

    invoke-virtual {p0, v0}, Landroid/hardware/camera2/params/StreamConfigurationMap;->getOutputSizes(I)[Landroid/util/Size;

    move-result-object p0

    goto :goto_4

    :cond_8
    const/4 p0, 0x0

    .line 490
    :goto_4
    if-eqz p0, :cond_9

    array-length p0, p0

    if-lez p0, :cond_9

    move p0, v1

    goto :goto_5

    :cond_9
    move p0, v2

    goto :goto_5

    .line 487
    :cond_a
    move p0, v2

    .line 492
    :goto_5
    if-eqz v5, :cond_b

    if-eqz p0, :cond_b

    goto :goto_6

    :cond_b
    move v1, v2

    :goto_6
    sput-boolean v1, LGCamAuxSocGuard;->hasRearRawSensor:Z

    .line 493
    sput-boolean v6, LGCamAuxSocGuard;->hasManualSensor:Z

    .line 494
    return-void
.end method

.method public static getSocVendor()I
    .locals 1

    .line 261
    invoke-static {}, LGCamAuxSocGuard;->ensureInit()V

    .line 262
    sget v0, LGCamAuxSocGuard;->socVendor:I

    return v0
.end method

.method public static declared-synchronized init(Landroid/content/Context;)V
    .locals 3

    const-class v0, LGCamAuxSocGuard;

    monitor-enter v0

    .line 220
    :try_start_0
    sget-boolean v1, LGCamAuxSocGuard;->socInitialized:Z

    const/4 v2, 0x1

    if-nez v1, :cond_0

    .line 221
    invoke-static {}, LGCamAuxSocGuard;->detectSocAndOpenCl()V

    .line 222
    sput-boolean v2, LGCamAuxSocGuard;->socInitialized:Z

    .line 224
    :cond_0
    if-eqz p0, :cond_2

    sget-object v1, LGCamAuxSocGuard;->cachedContext:Landroid/content/Context;

    if-nez v1, :cond_2

    .line 225
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    .line 226
    if-eqz v1, :cond_1

    move-object p0, v1

    :cond_1
    sput-object p0, LGCamAuxSocGuard;->cachedContext:Landroid/content/Context;

    .line 228
    :cond_2
    sget-object p0, LGCamAuxSocGuard;->cachedContext:Landroid/content/Context;

    if-eqz p0, :cond_3

    sget-object p0, LGCamAuxSocGuard;->cachedContext:Landroid/content/Context;

    goto :goto_0

    :cond_3
    invoke-static {}, LGCamAuxSocGuard;->resolveCurrentApplication()Landroid/content/Context;

    move-result-object p0

    .line 229
    :goto_0
    if-eqz p0, :cond_4

    sget-boolean v1, LGCamAuxSocGuard;->assetsChecked:Z

    if-nez v1, :cond_4

    .line 230
    sput-object p0, LGCamAuxSocGuard;->cachedContext:Landroid/content/Context;

    .line 231
    invoke-static {p0}, LGCamAuxSocGuard;->probeMemoryAndSplits(Landroid/content/Context;)V

    .line 232
    sput-boolean v2, LGCamAuxSocGuard;->assetsChecked:Z

    .line 233
    invoke-static {p0}, LGCamAuxSocGuard;->probeCamera2Capabilities(Landroid/content/Context;)V

    .line 234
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

    const-string v2, " cam2[raw="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-boolean v2, LGCamAuxSocGuard;->hasRearRawSensor:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ",manual="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-boolean v2, LGCamAuxSocGuard;->hasManualSensor:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ",limited="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-boolean v2, LGCamAuxSocGuard;->isLimitedHardware:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "] splits[portrait="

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

    const-string v2, ",fold="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-boolean v2, LGCamAuxSocGuard;->hasMadeYouLook:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ",hotshot="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-boolean v2, LGCamAuxSocGuard;->hasHotshot:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "]"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1

    .line 249
    :cond_4
    if-eqz p0, :cond_5

    sget-boolean v1, LGCamAuxSocGuard;->camera2Probed:Z

    if-nez v1, :cond_5

    .line 250
    invoke-static {p0}, LGCamAuxSocGuard;->probeCamera2Capabilities(Landroid/content/Context;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 252
    :cond_5
    :goto_1
    monitor-exit v0

    return-void

    .line 219
    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method public static isAuxCameraSafe(Landroid/hardware/camera2/CameraCharacteristics;Ljava/lang/String;Z)Z
    .locals 13

    .line 501
    const/4 v0, 0x1

    if-eqz p2, :cond_0

    .line 502
    return v0

    .line 504
    :cond_0
    const/4 p2, 0x0

    if-nez p0, :cond_1

    .line 505
    return p2

    .line 508
    :cond_1
    :try_start_0
    sget-object v1, Landroid/hardware/camera2/CameraCharacteristics;->INFO_SUPPORTED_HARDWARE_LEVEL:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {p0, v1}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    .line 509
    const/4 v2, 0x2

    if-eqz v1, :cond_2

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v3

    if-ne v3, v2, :cond_2

    .line 510
    return p2

    .line 512
    :cond_2
    sget-object v3, Landroid/hardware/camera2/CameraCharacteristics;->SENSOR_INFO_COLOR_FILTER_ARRANGEMENT:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {p0, v3}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    .line 513
    const/4 v4, 0x5

    if-eqz v3, :cond_4

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v5

    if-eq v5, v4, :cond_3

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    const/4 v5, 0x6

    if-ne v3, v5, :cond_4

    .line 514
    :cond_3
    return p2

    .line 516
    :cond_4
    sget-object v3, Landroid/hardware/camera2/CameraCharacteristics;->SCALER_STREAM_CONFIGURATION_MAP:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {p0, v3}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/hardware/camera2/params/StreamConfigurationMap;

    .line 517
    if-eqz p0, :cond_5

    const/16 v3, 0x100

    invoke-virtual {p0, v3}, Landroid/hardware/camera2/params/StreamConfigurationMap;->getOutputSizes(I)[Landroid/util/Size;

    move-result-object p0

    goto :goto_0

    :cond_5
    const/4 p0, 0x0

    .line 518
    :goto_0
    nop

    .line 519
    const-wide/16 v5, 0x0

    if-eqz p0, :cond_7

    .line 520
    array-length v3, p0

    move v7, p2

    :goto_1
    if-ge v7, v3, :cond_7

    aget-object v8, p0, v7

    .line 521
    if-eqz v8, :cond_6

    .line 522
    invoke-virtual {v8}, Landroid/util/Size;->getWidth()I

    move-result v9

    int-to-long v9, v9

    invoke-virtual {v8}, Landroid/util/Size;->getHeight()I

    move-result v8

    int-to-long v11, v8

    mul-long/2addr v9, v11

    .line 523
    cmp-long v8, v9, v5

    if-lez v8, :cond_6

    .line 524
    move-wide v5, v9

    .line 520
    :cond_6
    add-int/lit8 v7, v7, 0x1

    goto :goto_1

    .line 529
    :cond_7
    const-wide/32 v7, 0x3567e0

    cmp-long p0, v5, v7

    if-gez p0, :cond_8

    .line 530
    return p2

    .line 532
    :cond_8
    sget-object p0, Landroid/os/Build;->MANUFACTURER:Ljava/lang/String;

    if-eqz p0, :cond_9

    sget-object p0, Landroid/os/Build;->MANUFACTURER:Ljava/lang/String;

    sget-object v3, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v3}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    goto :goto_2

    :cond_9
    const-string p0, ""

    .line 533
    :goto_2
    const/4 v3, 0x4

    new-array v3, v3, [Ljava/lang/String;

    const-string v5, "samsung"

    aput-object v5, v3, p2

    const-string v5, "oppo"

    aput-object v5, v3, v0

    const-string v5, "oneplus"

    aput-object v5, v3, v2

    const-string v2, "realme"

    const/4 v5, 0x3

    aput-object v2, v3, v5

    invoke-static {p0, v3}, LGCamAuxSocGuard;->containsAny(Ljava/lang/String;[Ljava/lang/String;)Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz p0, :cond_d

    if-eqz p1, :cond_d

    .line 535
    :try_start_1
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0

    .line 536
    if-lt p0, v4, :cond_c

    .line 537
    if-eqz v1, :cond_b

    .line 538
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result p0

    if-eq p0, v0, :cond_a

    .line 539
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result p0
    :try_end_1
    .catch Ljava/lang/NumberFormatException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-ne p0, v5, :cond_b

    :cond_a
    move p0, v0

    goto :goto_3

    :cond_b
    move p0, p2

    .line 540
    :goto_3
    if-nez p0, :cond_c

    .line 541
    return p2

    .line 544
    :catch_0
    move-exception p0

    :cond_c
    nop

    .line 546
    :cond_d
    return v0

    .line 547
    :catchall_0
    move-exception p0

    .line 548
    return p2
.end method

.method public static isCpuGpuGuardActive()Z
    .locals 3

    .line 266
    invoke-static {}, LGCamAuxSocGuard;->ensureInit()V

    .line 267
    sget v0, LGCamAuxSocGuard;->socVendor:I

    const/4 v1, 0x3

    const/4 v2, 0x0

    if-ne v0, v1, :cond_0

    .line 268
    return v2

    .line 270
    :cond_0
    sget v0, LGCamAuxSocGuard;->socVendor:I

    const/4 v1, 0x4

    if-ne v0, v1, :cond_1

    sget-boolean v0, LGCamAuxSocGuard;->lowMemoryDevice:Z

    if-nez v0, :cond_1

    sget-boolean v0, LGCamAuxSocGuard;->hasVendorOpenCl:Z

    if-eqz v0, :cond_1

    sget-boolean v0, LGCamAuxSocGuard;->isLimitedHardware:Z

    if-eqz v0, :cond_2

    :cond_1
    const/4 v2, 0x1

    :cond_2
    return v2
.end method

.method private static libExists(Landroid/content/Context;Ljava/lang/String;)Z
    .locals 1

    .line 613
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object p0

    .line 614
    if-eqz p0, :cond_0

    iget-object v0, p0, Landroid/content/pm/ApplicationInfo;->nativeLibraryDir:Ljava/lang/String;

    if-eqz v0, :cond_0

    .line 615
    new-instance v0, Ljava/io/File;

    iget-object p0, p0, Landroid/content/pm/ApplicationInfo;->nativeLibraryDir:Ljava/lang/String;

    invoke-direct {v0, p0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    .line 617
    :catchall_0
    move-exception p0

    :cond_0
    nop

    .line 618
    const/4 p0, 0x0

    return p0
.end method

.method public static overrideFlag(Ljava/lang/String;)I
    .locals 4

    .line 278
    const/4 v0, -0x1

    if-nez p0, :cond_0

    .line 279
    return v0

    .line 281
    :cond_0
    invoke-static {}, LGCamAuxSocGuard;->ensureInit()V

    .line 283
    sget-boolean v1, LGCamAuxSocGuard;->hasPortraitModels:Z

    const/4 v2, 0x0

    if-nez v1, :cond_1

    sget-object v1, LGCamAuxSocGuard;->PORTRAIT_SPLIT_FLAGS:Ljava/util/Set;

    invoke-interface {v1, p0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 284
    return v2

    .line 286
    :cond_1
    sget-boolean v1, LGCamAuxSocGuard;->hasMadeYouLook:Z

    if-nez v1, :cond_2

    sget-object v1, LGCamAuxSocGuard;->FOLD_SPLIT_FLAGS:Ljava/util/Set;

    invoke-interface {v1, p0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 287
    return v2

    .line 289
    :cond_2
    sget-boolean v1, LGCamAuxSocGuard;->hasHotshot:Z

    if-nez v1, :cond_3

    sget-object v1, LGCamAuxSocGuard;->HOTSHOT_SPLIT_FLAGS:Ljava/util/Set;

    invoke-interface {v1, p0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 290
    return v2

    .line 292
    :cond_3
    sget-boolean v1, LGCamAuxSocGuard;->hasSpeechEnhancer:Z

    if-nez v1, :cond_4

    sget-object v1, LGCamAuxSocGuard;->SPEECH_SPLIT_FLAGS:Ljava/util/Set;

    invoke-interface {v1, p0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4

    .line 293
    return v2

    .line 295
    :cond_4
    sget-boolean v1, LGCamAuxSocGuard;->hasSmartCapture:Z

    if-nez v1, :cond_5

    sget-object v1, LGCamAuxSocGuard;->SMARTCAPTURE_SPLIT_FLAGS:Ljava/util/Set;

    invoke-interface {v1, p0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_5

    .line 296
    return v2

    .line 298
    :cond_5
    sget-boolean v1, LGCamAuxSocGuard;->hasSmartZoom:Z

    if-nez v1, :cond_6

    sget-object v1, LGCamAuxSocGuard;->SMARTZOOM_SPLIT_FLAGS:Ljava/util/Set;

    invoke-interface {v1, p0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_6

    .line 299
    return v2

    .line 301
    :cond_6
    sget-boolean v1, LGCamAuxSocGuard;->hasMotionBlur:Z

    if-nez v1, :cond_7

    sget-object v1, LGCamAuxSocGuard;->MOTIONBLUR_SPLIT_FLAGS:Ljava/util/Set;

    invoke-interface {v1, p0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_7

    .line 302
    return v2

    .line 304
    :cond_7
    sget-boolean v1, LGCamAuxSocGuard;->hasDeepRestore:Z

    if-nez v1, :cond_8

    const-string v1, "camera.face_db"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_8

    .line 305
    return v2

    .line 307
    :cond_8
    sget-boolean v1, LGCamAuxSocGuard;->hasRearRawSensor:Z

    if-nez v1, :cond_9

    sget-object v1, LGCamAuxSocGuard;->RAW_FALLBACK_FLAGS:Ljava/util/Set;

    invoke-interface {v1, p0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_9

    .line 308
    return v2

    .line 310
    :cond_9
    sget-boolean v1, LGCamAuxSocGuard;->hasManualSensor:Z

    if-eqz v1, :cond_a

    sget-boolean v1, LGCamAuxSocGuard;->isLimitedHardware:Z

    if-eqz v1, :cond_b

    :cond_a
    sget-object v1, LGCamAuxSocGuard;->MANUAL_SENSOR_FLAGS:Ljava/util/Set;

    invoke-interface {v1, p0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_b

    .line 311
    return v2

    .line 314
    :cond_b
    sget v1, LGCamAuxSocGuard;->socVendor:I

    const/4 v3, 0x3

    if-ne v1, v3, :cond_c

    .line 315
    return v0

    .line 317
    :cond_c
    sget-object v1, LGCamAuxSocGuard;->NON_TENSOR_FALSE:Ljava/util/Set;

    invoke-interface {v1, p0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_d

    .line 318
    return v2

    .line 320
    :cond_d
    sget-object v1, LGCamAuxSocGuard;->NON_TENSOR_TRUE:Ljava/util/Set;

    invoke-interface {v1, p0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_e

    .line 321
    const/4 p0, 0x1

    return p0

    .line 323
    :cond_e
    sget v1, LGCamAuxSocGuard;->socVendor:I

    const/4 v3, 0x4

    if-eq v1, v3, :cond_f

    sget-object v1, LGCamAuxSocGuard;->NON_QUALCOMM_DSP_FALSE:Ljava/util/Set;

    invoke-interface {v1, p0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_f

    .line 324
    return v2

    .line 326
    :cond_f
    invoke-static {}, LGCamAuxSocGuard;->isCpuGpuGuardActive()Z

    move-result v1

    if-eqz v1, :cond_10

    sget-object v1, LGCamAuxSocGuard;->CPU_SAFE_GPU_ZSL_FALSE:Ljava/util/Set;

    invoke-interface {v1, p0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_10

    .line 327
    return v2

    .line 329
    :cond_10
    return v0
.end method

.method private static probeCamera2Capabilities(Landroid/content/Context;)V
    .locals 9

    .line 425
    if-eqz p0, :cond_9

    sget-boolean v0, LGCamAuxSocGuard;->camera2Probed:Z

    if-eqz v0, :cond_0

    goto :goto_6

    .line 429
    :cond_0
    :try_start_0
    const-string v0, "camera"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/hardware/camera2/CameraManager;

    .line 430
    if-nez p0, :cond_1

    .line 431
    return-void

    .line 433
    :cond_1
    invoke-virtual {p0}, Landroid/hardware/camera2/CameraManager;->getCameraIdList()[Ljava/lang/String;

    move-result-object v0

    .line 434
    if-eqz v0, :cond_8

    array-length v1, v0

    if-nez v1, :cond_2

    goto :goto_4

    .line 437
    :cond_2
    nop

    .line 438
    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_4

    aget-object v4, v0, v3

    .line 439
    const-string v5, "0"

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_3

    .line 440
    nop

    .line 441
    goto :goto_1

    .line 438
    :cond_3
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_4
    const/4 v4, 0x0

    .line 444
    :goto_1
    const/4 v1, 0x1

    if-nez v4, :cond_6

    .line 445
    array-length v3, v0

    move v5, v2

    :goto_2
    if-ge v5, v3, :cond_6

    aget-object v6, v0, v5

    .line 446
    invoke-virtual {p0, v6}, Landroid/hardware/camera2/CameraManager;->getCameraCharacteristics(Ljava/lang/String;)Landroid/hardware/camera2/CameraCharacteristics;

    move-result-object v7

    .line 447
    sget-object v8, Landroid/hardware/camera2/CameraCharacteristics;->LENS_FACING:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {v7, v8}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Integer;

    .line 448
    if-eqz v7, :cond_5

    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v7

    if-ne v7, v1, :cond_5

    .line 449
    nop

    .line 450
    move-object v4, v6

    goto :goto_3

    .line 445
    :cond_5
    add-int/lit8 v5, v5, 0x1

    goto :goto_2

    .line 454
    :cond_6
    :goto_3
    if-nez v4, :cond_7

    .line 455
    aget-object v4, v0, v2

    .line 457
    :cond_7
    invoke-virtual {p0, v4}, Landroid/hardware/camera2/CameraManager;->getCameraCharacteristics(Ljava/lang/String;)Landroid/hardware/camera2/CameraCharacteristics;

    move-result-object p0

    .line 458
    invoke-static {p0}, LGCamAuxSocGuard;->evaluateRearCharacteristics(Landroid/hardware/camera2/CameraCharacteristics;)V

    .line 459
    sput-boolean v1, LGCamAuxSocGuard;->camera2Probed:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_5

    .line 435
    :cond_8
    :goto_4
    return-void

    .line 460
    :catchall_0
    move-exception p0

    :goto_5
    nop

    .line 461
    return-void

    .line 426
    :cond_9
    :goto_6
    return-void
.end method

.method private static probeMemoryAndSplits(Landroid/content/Context;)V
    .locals 7

    .line 390
    const/4 v0, 0x1

    :try_start_0
    const-string v1, "activity"

    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/ActivityManager;

    .line 391
    if-eqz v1, :cond_1

    .line 392
    invoke-virtual {v1}, Landroid/app/ActivityManager;->isLowRamDevice()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 393
    sput-boolean v0, LGCamAuxSocGuard;->lowMemoryDevice:Z

    goto :goto_0

    .line 395
    :cond_0
    new-instance v2, Landroid/app/ActivityManager$MemoryInfo;

    invoke-direct {v2}, Landroid/app/ActivityManager$MemoryInfo;-><init>()V

    .line 396
    invoke-virtual {v1, v2}, Landroid/app/ActivityManager;->getMemoryInfo(Landroid/app/ActivityManager$MemoryInfo;)V

    .line 397
    iget-wide v3, v2, Landroid/app/ActivityManager$MemoryInfo;->totalMem:J

    const-wide/16 v5, 0x0

    cmp-long v1, v3, v5

    if-lez v1, :cond_1

    iget-wide v1, v2, Landroid/app/ActivityManager$MemoryInfo;->totalMem:J

    const-wide v3, 0x11e1a3000L

    cmp-long v1, v1, v3

    if-gtz v1, :cond_1

    .line 398
    sput-boolean v0, LGCamAuxSocGuard;->lowMemoryDevice:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 402
    :catchall_0
    move-exception v1

    :cond_1
    :goto_0
    nop

    .line 405
    :try_start_1
    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v1

    .line 406
    const-string v2, "1c33c30c31a74d99b66f54c22014a27a/1c33c30c31a74d99b66f54c22014a27a.uncompressed"

    invoke-static {v1, v2}, LGCamAuxSocGuard;->assetExists(Landroid/content/res/AssetManager;Ljava/lang/String;)Z

    move-result v2

    const/4 v3, 0x0

    if-nez v2, :cond_3

    const-string v2, "06f781358e5e41a3b18d0a1f4c59c526/06f781358e5e41a3b18d0a1f4c59c526.uncompressed"

    .line 407
    invoke-static {v1, v2}, LGCamAuxSocGuard;->assetExists(Landroid/content/res/AssetManager;Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_3

    const-string v2, "matting_v2_768.f16.tflite.uncompressed"

    .line 408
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

    .line 409
    const-string v2, "libspeechenhancer_jni_avenhrealtimenative.so"

    invoke-static {p0, v2}, LGCamAuxSocGuard;->libExists(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_5

    const-string v2, "avenh-model0-rio.tflite.uncompressed"

    .line 410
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

    .line 411
    const-string v2, "libsmartcapture_native.so"

    invoke-static {p0, v2}, LGCamAuxSocGuard;->libExists(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_7

    const-string v2, "smartcapture_faceattr_v2_3_custom-op-zumapro.tflite.uncompressed"

    .line 412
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

    .line 413
    const-string v2, "motion-custom_op-p23.tflite.uncompressed"

    invoke-static {v1, v2}, LGCamAuxSocGuard;->assetExists(Landroid/content/res/AssetManager;Ljava/lang/String;)Z

    move-result v2

    sput-boolean v2, LGCamAuxSocGuard;->hasMotionBlur:Z

    .line 414
    const-string v2, "deeprestore_face_float32_512x512_v13_rc2_float-graph-custom_op_p23.tflite.uncompressed"

    invoke-static {v1, v2}, LGCamAuxSocGuard;->assetExists(Landroid/content/res/AssetManager;Ljava/lang/String;)Z

    move-result v2

    sput-boolean v2, LGCamAuxSocGuard;->hasDeepRestore:Z

    .line 415
    const-string v2, "libsaliency_predictor_jni.so"

    invoke-static {p0, v2}, LGCamAuxSocGuard;->libExists(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_9

    const-string v2, "libsegmentation_predictor_jni.so"

    .line 416
    invoke-static {p0, v2}, LGCamAuxSocGuard;->libExists(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_8

    goto :goto_7

    :cond_8
    move v2, v3

    goto :goto_8

    :cond_9
    :goto_7
    move v2, v0

    :goto_8
    sput-boolean v2, LGCamAuxSocGuard;->hasSmartZoom:Z

    .line 417
    const-string v2, "GS100_Chicken_LayerBG_v12.json"

    invoke-static {v1, v2}, LGCamAuxSocGuard;->assetExists(Landroid/content/res/AssetManager;Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_b

    const-string v2, "GS200_Fish_LayerBG_v17.json"

    .line 418
    invoke-static {v1, v2}, LGCamAuxSocGuard;->assetExists(Landroid/content/res/AssetManager;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_a

    goto :goto_9

    :cond_a
    move v1, v3

    goto :goto_a

    :cond_b
    :goto_9
    move v1, v0

    :goto_a
    sput-boolean v1, LGCamAuxSocGuard;->hasMadeYouLook:Z

    .line 419
    const-string v1, "libhotshot_object_detector_jni.so"

    invoke-static {p0, v1}, LGCamAuxSocGuard;->libExists(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_d

    const-string v1, "libhotshot_jni.so"

    .line 420
    invoke-static {p0, v1}, LGCamAuxSocGuard;->libExists(Landroid/content/Context;Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_c

    goto :goto_b

    :cond_c
    move v0, v3

    goto :goto_c

    :cond_d
    :goto_b
    nop

    :goto_c
    sput-boolean v0, LGCamAuxSocGuard;->hasHotshot:Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_d

    .line 421
    :catchall_1
    move-exception p0

    :goto_d
    nop

    .line 422
    return-void
.end method

.method private static readBuildField(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 564
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1f

    const-string v2, ""

    if-ge v0, v1, :cond_0

    .line 565
    return-object v2

    .line 568
    :cond_0
    :try_start_0
    const-class v0, Landroid/os/Build;

    invoke-virtual {v0, p0}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p0

    .line 569
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 570
    if-eqz p0, :cond_1

    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_1
    return-object v2

    .line 571
    :catchall_0
    move-exception p0

    .line 572
    return-object v2
.end method

.method private static readSysProp(Ljava/lang/String;)Ljava/lang/String;
    .locals 6

    .line 578
    const-string v0, ""

    :try_start_0
    const-string v1, "android.os.SystemProperties"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 579
    const-string v2, "get"

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/Class;

    const-class v4, Ljava/lang/String;

    const/4 v5, 0x0

    aput-object v4, v3, v5

    const-class v4, Ljava/lang/String;

    const/4 v5, 0x1

    aput-object v4, v3, v5

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 580
    filled-new-array {p0, v0}, [Ljava/lang/Object;

    move-result-object p0

    const/4 v2, 0x0

    invoke-virtual {v1, v2, p0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 581
    if-eqz p0, :cond_0

    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    return-object v0

    .line 582
    :catchall_0
    move-exception p0

    .line 583
    return-object v0
.end method

.method private static resolveCurrentApplication()Landroid/content/Context;
    .locals 5

    .line 554
    const/4 v0, 0x0

    :try_start_0
    const-string v1, "android.app.ActivityThread"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 555
    const-string v2, "currentApplication"

    const/4 v3, 0x0

    new-array v4, v3, [Ljava/lang/Class;

    invoke-virtual {v1, v2, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 556
    new-array v2, v3, [Ljava/lang/Object;

    invoke-virtual {v1, v0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 557
    instance-of v2, v1, Landroid/content/Context;

    if-eqz v2, :cond_0

    check-cast v1, Landroid/content/Context;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-object v0, v1

    :cond_0
    return-object v0

    .line 558
    :catchall_0
    move-exception v1

    .line 559
    return-object v0
.end method

.method private static startsWordPrefix(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 0

    .line 597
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

    .line 211
    new-instance v0, Ljava/util/HashSet;

    array-length v1, p0

    mul-int/lit8 v1, v1, 0x2

    invoke-direct {v0, v1}, Ljava/util/HashSet;-><init>(I)V

    .line 212
    invoke-static {v0, p0}, Ljava/util/Collections;->addAll(Ljava/util/Collection;[Ljava/lang/Object;)Z

    .line 213
    invoke-static {v0}, Ljava/util/Collections;->unmodifiableSet(Ljava/util/Set;)Ljava/util/Set;

    move-result-object p0

    return-object p0
.end method

.method private static vendorName(I)Ljava/lang/String;
    .locals 0

    .line 622
    packed-switch p0, :pswitch_data_0

    .line 627
    const-string p0, "Other"

    return-object p0

    .line 626
    :pswitch_0
    const-string p0, "Snapdragon"

    return-object p0

    .line 625
    :pswitch_1
    const-string p0, "Tensor"

    return-object p0

    .line 624
    :pswitch_2
    const-string p0, "Exynos"

    return-object p0

    .line 623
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
