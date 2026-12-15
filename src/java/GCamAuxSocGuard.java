import android.app.ActivityManager;
import android.content.Context;
import android.content.pm.ApplicationInfo;
import android.content.res.AssetManager;
import android.graphics.ImageFormat;
import android.hardware.camera2.CameraCharacteristics;
import android.hardware.camera2.CameraManager;
import android.hardware.camera2.CameraMetadata;
import android.hardware.camera2.params.StreamConfigurationMap;
import android.os.Build;
import android.util.Log;
import android.util.Size;

import java.io.File;
import java.io.InputStream;
import java.lang.reflect.Field;
import java.lang.reflect.Method;
import java.util.Collections;
import java.util.HashSet;
import java.util.Locale;
import java.util.Set;

/**
 * Runtime SoC (MediaTek / Snapdragon / Exynos / Tensor) and tiered-split asset/library
 * compatibility guard for Pixel Camera Pro. Eliminates Darwinn TPU, OpenCL, Hexagon DSP,
 * Shasta ZSL, and missing split-module crashes across non-Pixel devices.
 */
public final class GCamAuxSocGuard {
    private static final String TAG = "GCamAux";

    public static final int SOC_OTHER = 0;
    public static final int SOC_MEDIATEK = 1;
    public static final int SOC_EXYNOS = 2;
    public static final int SOC_TENSOR = 3;
    public static final int SOC_SNAPDRAGON = 4;

    private static volatile boolean socInitialized = false;
    private static volatile boolean assetsChecked = false;
    private static volatile Context cachedContext = null;

    private static volatile int socVendor = SOC_OTHER;
    private static volatile String socSignature = "";
    private static volatile boolean lowMemoryDevice = false;
    private static volatile boolean hasVendorOpenCl = false;

    private static volatile boolean hasPortraitModels = true;
    private static volatile boolean hasSpeechEnhancer = true;
    private static volatile boolean hasSmartCapture = true;
    private static volatile boolean hasMotionBlur = true;
    private static volatile boolean hasDeepRestore = true;
    private static volatile boolean hasSmartZoom = true;
    private static volatile boolean hasMadeYouLook = true;
    private static volatile boolean hasHotshot = true;

    private static volatile boolean camera2Probed = false;
    private static volatile boolean hasRearRawSensor = true;
    private static volatile boolean hasManualSensor = true;
    private static volatile boolean isLimitedHardware = false;

    private static final Set<String> NON_TENSOR_FALSE = unmodifiableSet(
        "camcorder.sm_use_darwinn_tpu_delegate",
        "camera.artemis_tpu",
        "camera.mts_sc_accel_tpu",
        "camera.mts_nima_aesthetic_tpu",
        "camera.face_db",
        "camera.face_db_darwinn",
        "camera.face_db_tm",
        "camera.face_db_smart_emb",
        "camera.hawk_enabled",
        "camera.hawk_tpu_enabled",
        "camera.snowcrab_enabled",
        "camera.snowcrab_eligible",
        "camera.lasagna.use_darwinn",
        "camera.gouda.use_darwinn_offline_compilation",
        "camera.gouda.foreground_color_estimator_use_tpu",
        "camera.gouda.firefly_xeno_jet_cl",
        "camera.gouda.cl_seg",
        "camera.gouda.depth_use_opencl",
        "camera.gouda.portrait_depth_use_tpu",
        "camera.gouda.portrait_matting_use_tpu",
        "camera.gouda.hair_matting_use_tpu",
        "camera.gouda.portrait_segmenter_use_tpu",
        "segmenter_use_darwinn_tpu_delegate",
        "camera.almond_use_tpu",
        "camera.almond_use_tpu_server_flag",
        "camera.almond_enabled",
        "camera.cyclops_use_tpu",
        "camera.cottage_use_tpu",
        "gcam.walnut_enabled",
        "gcam.walnut_ml",
        "camera.mochi_enabled",
        "camera.bento_enabled",
        "camera.bento_use_separable_merge",
        "camera.bento_edamame_enabled",
        "camera.gouda.bento_enabled",
        "camera.nighthawk_nonlinear_enabled",
        "camera.nighthawk_linear_enabled",
        "camera.pecan_enabled",
        "camera.pecan_pie_enabled",
        "camera.pecan_v2_enabled",
        "camera.pecan_v2_eligible",
        "camera.pecan_light_mode_enabled",
        "camera.pecan_allow_tpu_graph_release",
        "camera.hdr_gxp.RESTART",
        "camera_hdr_gxp_restart_remote",
        "gcam.enable_finish_raw_opencl",
        "gcam.enable_opencl_cache_prewarm",
        "pd_image_format_is_raw_depth"
    );

    private static final Set<String> NON_TENSOR_TRUE = unmodifiableSet(
        "camera.acat_cpu_warp",
        "segmenter_force_cpu_inference"
    );

    private static final Set<String> CPU_SAFE_GPU_ZSL_FALSE = unmodifiableSet(
        "camera.gpu_sampled_image",
        "camera.gpu_data_buffer",
        "portrait_enable_gpu_boost",
        "camera.mts_gpu",
        "camera.mts_gpu_yuv",
        "camera.face_db_gpu",
        "camera.spatial_rgb_enabled",
        "camera.shasta_psl",
        "camera.shasta_zsl",
        "camera.gouda.shasta_zsl",
        "camera.kepler_v1_enabled"
    );

    private static final Set<String> NON_QUALCOMM_DSP_FALSE = unmodifiableSet(
        "camera.artemis_dsp",
        "camera.artemis_dsp_in_video"
    );

    private static final Set<String> PORTRAIT_SPLIT_FLAGS = unmodifiableSet(
        "camera.gouda.matting_enabled",
        "camera.gouda.firefly_enabled",
        "camera.gouda.firefly_cpu",
        "portrait_use_ml",
        "camera.gouda.rear_rgbpd",
        "camera.gouda.front_learned",
        "camera.gouda.front_learned_v2",
        "camera.gouda.enable_physeter",
        "camera.gouda.enable_physeter_v2",
        "camera.gouda.enable_physeter_v3",
        "camera.gouda.enable_front_physeter_v3",
        "camera.gouda.stdepth",
        "camera.gouda.stdepth_mantis",
        "camera.gouda.pirate_enable",
        "camera.gouda.enable_edam",
        "camera.gouda.enable_lancet"
    );

    private static final Set<String> FOLD_SPLIT_FLAGS = unmodifiableSet(
        "jupiter_enable",
        "camera.unfold_preference",
        "camera.debug_default_made_you_look_animation_type"
    );

    private static final Set<String> HOTSHOT_SPLIT_FLAGS = unmodifiableSet(
        "camera.hotshot",
        "camera.hotshot_malatao",
        "camera.hotshot_malatao_totem",
        "camera.hotshot_malatao_totem_non_tb",
        "camera.hotshot_malatao_loden",
        "camera.hotshot_cheiron"
    );

    private static final Set<String> RAW_FALLBACK_FLAGS = unmodifiableSet(
        "camera.raw_mode",
        "camera.enable_raw_setting",
        "enable_camera_raw_folder_burst",
        "camera.lobster.default",
        "camera.crawfish_enabled"
    );

    private static final Set<String> MANUAL_SENSOR_FLAGS = unmodifiableSet(
        "camera.ark_focus_available",
        "camera.ark_shutter_speed_available",
        "camera.ark_ISO_available"
    );

    private static final Set<String> SPEECH_SPLIT_FLAGS = unmodifiableSet(
        "camcorder.sm",
        "camcorder.sm_r",
        "camcorder.sm_nf",
        "camcorder.sm_edu_v2"
    );

    private static final Set<String> SMARTCAPTURE_SPLIT_FLAGS = unmodifiableSet(
        "camera.mts_smartcapturenet_enable",
        "camera.mts_smartcapturenet_2",
        "camera.familiar_faces",
        "camera.familiar_faces_awb",
        "camera.familiar_faces_v2",
        "camera.enable_standalone_ff"
    );

    private static final Set<String> SMARTZOOM_SPLIT_FLAGS = unmodifiableSet(
        "camera.mts_smart_zoom"
    );

    private static final Set<String> MOTIONBLUR_SPLIT_FLAGS = unmodifiableSet(
        "camera.lasagna",
        "camera.lasagna_action",
        "camera.lasagna_long_exposure",
        "camera.lasagna_bottom_layer"
    );

    private static Set<String> unmodifiableSet(String... items) {
        Set<String> s = new HashSet<>(items.length * 2);
        Collections.addAll(s, items);
        return Collections.unmodifiableSet(s);
    }

    private GCamAuxSocGuard() {}

    /** Initialize SoC vendor detection and optional tiered-split probes from context. */
    public static synchronized void init(Context ctx) {
        if (!socInitialized) {
            detectSocAndOpenCl();
            socInitialized = true;
        }
        if (ctx != null && cachedContext == null) {
            Context app = ctx.getApplicationContext();
            cachedContext = (app != null) ? app : ctx;
        }
        Context target = cachedContext != null ? cachedContext : resolveCurrentApplication();
        if (target != null && !assetsChecked) {
            cachedContext = target;
            probeMemoryAndSplits(target);
            assetsChecked = true;
            probeCamera2Capabilities(target);
            Log.i(TAG, "SocGuard vendor=" + vendorName(socVendor)
                    + " sig=" + socSignature
                    + " lowMem=" + lowMemoryDevice
                    + " openClLib=" + hasVendorOpenCl
                    + " cam2[raw=" + hasRearRawSensor
                    + ",manual=" + hasManualSensor
                    + ",limited=" + isLimitedHardware + "]"
                    + " splits[portrait=" + hasPortraitModels
                    + ",speech=" + hasSpeechEnhancer
                    + ",sc=" + hasSmartCapture
                    + ",sz=" + hasSmartZoom
                    + ",blur=" + hasMotionBlur
                    + ",dr=" + hasDeepRestore
                    + ",fold=" + hasMadeYouLook
                    + ",hotshot=" + hasHotshot + "]");
        } else if (target != null && !camera2Probed) {
            probeCamera2Capabilities(target);
        }
    }

    private static void ensureInit() {
        if (!socInitialized || !assetsChecked || !camera2Probed) {
            init(cachedContext);
        }
    }

    public static int getSocVendor() {
        ensureInit();
        return socVendor;
    }

    public static boolean isCpuGpuGuardActive() {
        ensureInit();
        if (socVendor == SOC_TENSOR) {
            return false;
        }
        return socVendor != SOC_SNAPDRAGON || lowMemoryDevice || !hasVendorOpenCl || isLimitedHardware;
    }

    /**
     * Returns 0 (force false), 1 (force true), or -1 (leave upstream override / default intact).
     * Invoked at the top of Lksv.patchFlagOverride so all boolean Gflags respect hardware & tier bounds.
     */
    public static int overrideFlag(String key) {
        if (key == null) {
            return -1;
        }
        ensureInit();

        if (!hasPortraitModels && PORTRAIT_SPLIT_FLAGS.contains(key)) {
            return 0;
        }
        if (!hasMadeYouLook && FOLD_SPLIT_FLAGS.contains(key)) {
            return 0;
        }
        if (!hasHotshot && HOTSHOT_SPLIT_FLAGS.contains(key)) {
            return 0;
        }
        if (!hasSpeechEnhancer && SPEECH_SPLIT_FLAGS.contains(key)) {
            return 0;
        }
        if (!hasSmartCapture && SMARTCAPTURE_SPLIT_FLAGS.contains(key)) {
            return 0;
        }
        if (!hasSmartZoom && SMARTZOOM_SPLIT_FLAGS.contains(key)) {
            return 0;
        }
        if (!hasMotionBlur && MOTIONBLUR_SPLIT_FLAGS.contains(key)) {
            return 0;
        }
        if (!hasDeepRestore && "camera.face_db".equals(key)) {
            return 0;
        }
        if (!hasRearRawSensor && RAW_FALLBACK_FLAGS.contains(key)) {
            return 0;
        }
        if ((!hasManualSensor || isLimitedHardware) && MANUAL_SENSOR_FLAGS.contains(key)) {
            return 0;
        }

        if (socVendor == SOC_TENSOR) {
            return -1;
        }
        if (NON_TENSOR_FALSE.contains(key)) {
            return 0;
        }
        if (NON_TENSOR_TRUE.contains(key)) {
            return 1;
        }
        if (socVendor != SOC_SNAPDRAGON && NON_QUALCOMM_DSP_FALSE.contains(key)) {
            return 0;
        }
        if (isCpuGpuGuardActive() && CPU_SAFE_GPU_ZSL_FALSE.contains(key)) {
            return 0;
        }
        return -1;
    }

    private static void detectSocAndOpenCl() {
        String socMan = readBuildField("SOC_MANUFACTURER");
        String socMod = readBuildField("SOC_MODEL");
        String propMan = readSysProp("ro.soc.manufacturer");
        String propMod = readSysProp("ro.soc.model");
        String plat = readSysProp("ro.board.platform");
        String mtkPlat = readSysProp("ro.mediatek.platform");
        String hw = Build.HARDWARE != null ? Build.HARDWARE : "";
        String board = Build.BOARD != null ? Build.BOARD : "";
        String manuf = Build.MANUFACTURER != null ? Build.MANUFACTURER : "";
        String device = Build.DEVICE != null ? Build.DEVICE : "";

        String combined = (socMan + " " + socMod + " " + propMan + " " + propMod + " "
                + plat + " " + mtkPlat + " " + hw + " " + board).toLowerCase(Locale.ROOT);
        socSignature = combined.trim().replaceAll("\\s+", "|");

        if (containsAny(combined, "tensor", "gs101", "gs201", "zuma", "ripcurrent", "laguna")
                || ("google".equalsIgnoreCase(manuf) && containsAny(device.toLowerCase(Locale.ROOT),
                "oriole", "raven", "bluejay", "panther", "cheetah", "lynx", "felix",
                "tangorpro", "shiba", "husky", "akita", "tokay", "caiman", "komodo",
                "comet", "tegu", "frankel", "mustang", "blazer", "rango"))) {
            socVendor = SOC_TENSOR;
        } else if (containsAny(combined, "mediatek", "mtk", "dimensity", "helio",
                "mt6", "mt67", "mt68", "mt69", "mt8", "k68", "k69",
                "merlin", "lancelot", "begonia", "rosemary", "cannong")
                || !mtkPlat.isEmpty()
                || startsWordPrefix(plat.toLowerCase(Locale.ROOT), "k6")
                || startsWordPrefix(hw.toLowerCase(Locale.ROOT), "mt")) {
            socVendor = SOC_MEDIATEK;
        } else if (containsAny(combined, "exynos", "s5e", "samsungexynos", "erd",
                "exynos9825", "exynos990", "exynos2100", "exynos2200", "exynos2400", "exynos2500",
                "exynos1280", "exynos1380", "exynos1480", "exynos1580",
                "s5e8825", "s5e8835", "s5e8845", "s5e8855", "s5e9925", "s5e9945",
                "universal9825", "universal990", "universal2100")
                || (manuf.toLowerCase(Locale.ROOT).contains("samsung")
                && containsAny(combined, "universal", "exynos"))) {
            socVendor = SOC_EXYNOS;
        } else if (containsAny(combined, "qti", "qualcomm", "qcom", "snapdragon",
                "msm", "sdm", "sm4", "sm6", "sm7", "sm8",
                "sm6150", "sm7125", "sm7150", "sm7225", "sm7250", "sm7325", "sm7450", "sm7475", "sm7550", "sm7635",
                "sm8250", "sm8350", "sm8450", "sm8475", "sm8550", "sm8650", "sm8750",
                "lahaina", "taro", "cape", "kalama", "pineapple", "sun", "cliffs", "pakala",
                "yupik", "ukee", "blair", "parrot", "ravelin", "lanai", "pine",
                "crow", "kodiak", "holi", "bengal", "khaje", "trinket", "atoll",
                "kona", "lito", "lagoon", "waipio", "garnet", "parakeet", "pitti",
                "matrix", "volcano")) {
            socVendor = SOC_SNAPDRAGON;
        } else {
            socVendor = SOC_OTHER;
        }

        hasVendorOpenCl = new File("/vendor/lib64/libOpenCL.so").exists()
                || new File("/system/vendor/lib64/libOpenCL.so").exists()
                || new File("/vendor/lib64/egl/libOpenCL.so").exists();
    }

    private static void probeMemoryAndSplits(Context ctx) {
        try {
            ActivityManager am = (ActivityManager) ctx.getSystemService(Context.ACTIVITY_SERVICE);
            if (am != null) {
                if (am.isLowRamDevice()) {
                    lowMemoryDevice = true;
                } else {
                    ActivityManager.MemoryInfo mi = new ActivityManager.MemoryInfo();
                    am.getMemoryInfo(mi);
                    if (mi.totalMem > 0L && mi.totalMem <= 4_800_000_000L) {
                        lowMemoryDevice = true;
                    }
                }
            }
        } catch (Throwable ignored) {}

        try {
            AssetManager am = ctx.getAssets();
            hasPortraitModels = assetExists(am, "1c33c30c31a74d99b66f54c22014a27a/1c33c30c31a74d99b66f54c22014a27a.uncompressed")
                    || assetExists(am, "06f781358e5e41a3b18d0a1f4c59c526/06f781358e5e41a3b18d0a1f4c59c526.uncompressed")
                    || assetExists(am, "matting_v2_768.f16.tflite.uncompressed");
            hasSpeechEnhancer = libExists(ctx, "libspeechenhancer_jni_avenhrealtimenative.so")
                    || assetExists(am, "avenh-model0-rio.tflite.uncompressed");
            hasSmartCapture = libExists(ctx, "libsmartcapture_native.so")
                    || assetExists(am, "smartcapture_faceattr_v2_3_custom-op-zumapro.tflite.uncompressed");
            hasMotionBlur = assetExists(am, "motion-custom_op-p23.tflite.uncompressed");
            hasDeepRestore = assetExists(am, "deeprestore_face_float32_512x512_v13_rc2_float-graph-custom_op_p23.tflite.uncompressed");
            hasSmartZoom = libExists(ctx, "libsaliency_predictor_jni.so")
                    || libExists(ctx, "libsegmentation_predictor_jni.so");
            hasMadeYouLook = assetExists(am, "GS100_Chicken_LayerBG_v12.json")
                    || assetExists(am, "GS200_Fish_LayerBG_v17.json");
            hasHotshot = libExists(ctx, "libhotshot_object_detector_jni.so")
                    || libExists(ctx, "libhotshot_jni.so");
        } catch (Throwable ignored) {}
    }

    private static void probeCamera2Capabilities(Context ctx) {
        if (ctx == null || camera2Probed) {
            return;
        }
        try {
            CameraManager cm = (CameraManager) ctx.getSystemService(Context.CAMERA_SERVICE);
            if (cm == null) {
                return;
            }
            String[] ids = cm.getCameraIdList();
            if (ids == null || ids.length == 0) {
                return;
            }
            String rearId = null;
            for (String id : ids) {
                if ("0".equals(id)) {
                    rearId = id;
                    break;
                }
            }
            if (rearId == null) {
                for (String id : ids) {
                    CameraCharacteristics cc = cm.getCameraCharacteristics(id);
                    Integer facing = cc.get(CameraCharacteristics.LENS_FACING);
                    if (facing != null && facing == CameraMetadata.LENS_FACING_BACK) {
                        rearId = id;
                        break;
                    }
                }
            }
            if (rearId == null) {
                rearId = ids[0];
            }
            CameraCharacteristics cc = cm.getCameraCharacteristics(rearId);
            evaluateRearCharacteristics(cc);
            camera2Probed = true;
        } catch (Throwable ignored) {}
    }

    /** Evaluates rear main CameraCharacteristics for RAW, MANUAL_SENSOR, and LIMITED/LEGACY flags. */
    static void evaluateRearCharacteristics(CameraCharacteristics cc) {
        if (cc == null) {
            return;
        }
        Integer hwLevel = cc.get(CameraCharacteristics.INFO_SUPPORTED_HARDWARE_LEVEL);
        if (hwLevel != null) {
            isLimitedHardware = (hwLevel == CameraCharacteristics.INFO_SUPPORTED_HARDWARE_LEVEL_LIMITED
                    || hwLevel == CameraCharacteristics.INFO_SUPPORTED_HARDWARE_LEVEL_LEGACY);
        }

        int[] caps = cc.get(CameraCharacteristics.REQUEST_AVAILABLE_CAPABILITIES);
        boolean rawCap = false;
        boolean manualCap = false;
        if (caps != null) {
            for (int c : caps) {
                if (c == CameraMetadata.REQUEST_AVAILABLE_CAPABILITIES_RAW) {
                    rawCap = true;
                } else if (c == CameraMetadata.REQUEST_AVAILABLE_CAPABILITIES_MANUAL_SENSOR) {
                    manualCap = true;
                }
            }
        }
        boolean rawSizesOk = false;
        if (rawCap) {
            StreamConfigurationMap map = cc.get(CameraCharacteristics.SCALER_STREAM_CONFIGURATION_MAP);
            Size[] rawSizes = map != null ? map.getOutputSizes(ImageFormat.RAW_SENSOR) : null;
            rawSizesOk = (rawSizes != null && rawSizes.length > 0);
        }
        hasRearRawSensor = rawCap && rawSizesOk;
        hasManualSensor = manualCap;
    }

    /**
     * Filters unsafe hidden/physical camera IDs (LEGACY, monochrome/NIR depth, <=2MP macro,
     * and non-FULL vendor logical IDs on Samsung/Oppo/OnePlus/Realme).
     */
    public static boolean isAuxCameraSafe(CameraCharacteristics cc, String camId, boolean inOfficialList) {
        if (inOfficialList) {
            return true;
        }
        if (cc == null) {
            return false;
        }
        try {
            Integer hwLevel = cc.get(CameraCharacteristics.INFO_SUPPORTED_HARDWARE_LEVEL);
            if (hwLevel != null && hwLevel == CameraCharacteristics.INFO_SUPPORTED_HARDWARE_LEVEL_LEGACY) {
                return false;
            }
            Integer cfa = cc.get(CameraCharacteristics.SENSOR_INFO_COLOR_FILTER_ARRANGEMENT);
            if (cfa != null && (cfa == 5 || cfa == 6)) {
                return false;
            }
            StreamConfigurationMap map = cc.get(CameraCharacteristics.SCALER_STREAM_CONFIGURATION_MAP);
            Size[] jpegSizes = map != null ? map.getOutputSizes(ImageFormat.JPEG) : null;
            long maxArea = 0L;
            if (jpegSizes != null) {
                for (Size sz : jpegSizes) {
                    if (sz != null) {
                        long area = (long) sz.getWidth() * (long) sz.getHeight();
                        if (area > maxArea) {
                            maxArea = area;
                        }
                    }
                }
            }
            if (maxArea < 3_500_000L) {
                return false;
            }
            String manuf = Build.MANUFACTURER != null ? Build.MANUFACTURER.toLowerCase(Locale.ROOT) : "";
            if (containsAny(manuf, "samsung", "oppo", "oneplus", "realme") && camId != null) {
                try {
                    int idNum = Integer.parseInt(camId.trim());
                    if (idNum >= 5) {
                        boolean fullOrL3 = hwLevel != null
                                && (hwLevel == CameraCharacteristics.INFO_SUPPORTED_HARDWARE_LEVEL_FULL
                                || hwLevel == CameraCharacteristics.INFO_SUPPORTED_HARDWARE_LEVEL_3);
                        if (!fullOrL3) {
                            return false;
                        }
                    }
                } catch (NumberFormatException ignored) {}
            }
            return true;
        } catch (Throwable ignored) {
            return false;
        }
    }

    private static Context resolveCurrentApplication() {
        try {
            Class<?> at = Class.forName("android.app.ActivityThread");
            Method m = at.getMethod("currentApplication");
            Object res = m.invoke(null);
            return (res instanceof Context) ? (Context) res : null;
        } catch (Throwable ignored) {
            return null;
        }
    }

    private static String readBuildField(String name) {
        if (Build.VERSION.SDK_INT < 31) {
            return "";
        }
        try {
            Field f = Build.class.getField(name);
            Object v = f.get(null);
            return v != null ? String.valueOf(v) : "";
        } catch (Throwable ignored) {
            return "";
        }
    }

    private static String readSysProp(String key) {
        try {
            Class<?> sp = Class.forName("android.os.SystemProperties");
            Method m = sp.getMethod("get", String.class, String.class);
            Object v = m.invoke(null, key, "");
            return v != null ? String.valueOf(v) : "";
        } catch (Throwable ignored) {
            return "";
        }
    }

    private static boolean containsAny(String haystack, String... needles) {
        for (String n : needles) {
            if (haystack.contains(n)) {
                return true;
            }
        }
        return false;
    }

    private static boolean startsWordPrefix(String value, String prefix) {
        return value != null && value.startsWith(prefix);
    }

    private static boolean assetExists(AssetManager am, String path) {
        if (am == null || path == null) {
            return false;
        }
        try (InputStream is = am.open(path)) {
            return is != null;
        } catch (Throwable ignored) {
            return false;
        }
    }

    private static boolean libExists(Context ctx, String soName) {
        try {
            ApplicationInfo ai = ctx.getApplicationInfo();
            if (ai != null && ai.nativeLibraryDir != null) {
                return new File(ai.nativeLibraryDir, soName).exists();
            }
        } catch (Throwable ignored) {}
        return false;
    }

    private static String vendorName(int v) {
        switch (v) {
            case SOC_MEDIATEK: return "MediaTek";
            case SOC_EXYNOS: return "Exynos";
            case SOC_TENSOR: return "Tensor";
            case SOC_SNAPDRAGON: return "Snapdragon";
            default: return "Other";
        }
    }
}
