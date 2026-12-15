.class public final LGCamAux;
.super Ljava/lang/Object;


# static fields
.field private static final hwMaxZoomByCamId:Ljava/util/concurrent/ConcurrentHashMap;

.field private static volatile lastHwMax:F

.field public static volatile lastRequestedZoom:F

.field public static volatile appContext:Landroid/content/Context;

.field public static volatile selfieHdEnabled:Z

.field public static volatile rearResTier:I

.field private static volatile cachedCameraIds:[Ljava/lang/String;

.field private static volatile activeOxy:Ljava/lang/ref/WeakReference;

.field private static volatile cachedHas120Fps:I

.field private static volatile isVideoModeActive:Z

.field private static volatile isMacroActive:Z

.field private static volatile cachedMacroAfSupported:I

.field private static volatile previewSurfaceViewRef:Ljava/lang/ref/WeakReference;

.field private static volatile lastBufferFlingerMs:J

.field private static volatile lastFacingIsFront:Z

.field private static volatile selfieHdPillRef:Ljava/lang/ref/WeakReference;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    sput-object v0, LGCamAux;->hwMaxZoomByCamId:Ljava/util/concurrent/ConcurrentHashMap;

    const/high16 v0, 0x41200000    # 10.0f

    sput v0, LGCamAux;->lastHwMax:F

    const/high16 v0, 0x3f800000    # 1.0f

    sput v0, LGCamAux;->lastRequestedZoom:F

    const/4 v0, -0x1

    sput v0, LGCamAux;->cachedHas120Fps:I

    return-void
.end method

.method private static computeLensKey(Landroid/hardware/camera2/CameraCharacteristics;)I
    .locals 5

    const/4 v0, -0x1

    if-nez p0, :cond_0

    return v0

    :cond_0
    :try_start_0
    sget-object v1, Landroid/hardware/camera2/CameraCharacteristics;->REQUEST_AVAILABLE_CAPABILITIES:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {p0, v1}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [I

    if-nez v1, :cond_1

    return v0

    :cond_1
    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    array-length v4, v1

    if-ge v3, v4, :cond_3

    aget v4, v1, v3

    if-nez v4, :cond_2

    const/4 v2, 0x1

    goto :goto_1

    :cond_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_3
    :goto_1
    if-nez v2, :cond_4

    return v0

    :cond_4
    sget-object v1, Landroid/hardware/camera2/CameraCharacteristics;->LENS_FACING:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {p0, v1}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    if-nez v1, :cond_5

    return v0

    :cond_5
    sget-object v2, Landroid/hardware/camera2/CameraCharacteristics;->LENS_INFO_AVAILABLE_FOCAL_LENGTHS:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {p0, v2}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [F

    if-eqz v2, :cond_8

    array-length v3, v2

    if-nez v3, :cond_6

    goto :goto_2

    :cond_6
    sget-object v3, Landroid/hardware/camera2/CameraCharacteristics;->SCALER_STREAM_CONFIGURATION_MAP:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {p0, v3}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/hardware/camera2/params/StreamConfigurationMap;

    if-eqz p0, :cond_8

    const/16 v3, 0x100

    invoke-virtual {p0, v3}, Landroid/hardware/camera2/params/StreamConfigurationMap;->getOutputSizes(I)[Landroid/util/Size;

    move-result-object v3

    if-eqz v3, :cond_8

    array-length v3, v3

    if-eqz v3, :cond_8

    const/16 v3, 0x23

    invoke-virtual {p0, v3}, Landroid/hardware/camera2/params/StreamConfigurationMap;->getOutputSizes(I)[Landroid/util/Size;

    move-result-object p0

    if-eqz p0, :cond_8

    array-length p0, p0

    if-nez p0, :cond_7

    goto :goto_2

    :cond_7
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result p0

    and-int/lit8 p0, p0, 0x3

    shl-int/lit8 p0, p0, 0x14

    const/4 v1, 0x0

    aget v1, v2, v1

    const/high16 v2, 0x42c80000    # 100.0f

    mul-float/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const v0, 0xfffff

    and-int/2addr v1, v0

    or-int/2addr p0, v1

    return p0

    :catchall_0
    :cond_8
    :goto_2
    return v0
.end method

.method public static discoverAllCameraIds(Landroid/hardware/camera2/CameraManager;)[Ljava/lang/String;
    .locals 7

    if-nez p0, :cond_0

    const/4 p0, 0x0

    new-array p0, p0, [Ljava/lang/String;

    return-object p0

    :cond_0
    sget-object v0, LGCamAux;->cachedCameraIds:[Ljava/lang/String;

    if-eqz v0, :cond_1

    array-length v1, v0

    if-lez v1, :cond_1

    return-object v0

    :cond_1
    invoke-virtual {p0}, Landroid/hardware/camera2/CameraManager;->getCameraIdList()[Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_b

    array-length v1, v0

    if-nez v1, :cond_2

    goto/16 :goto_6

    :cond_2
    :try_start_0
    new-instance v1, Ljava/util/LinkedHashSet;

    invoke-direct {v1}, Ljava/util/LinkedHashSet;-><init>()V

    new-instance v2, Ljava/util/LinkedHashSet;

    invoke-direct {v2}, Ljava/util/LinkedHashSet;-><init>()V

    new-instance v3, Ljava/util/HashSet;

    invoke-direct {v3}, Ljava/util/HashSet;-><init>()V

    const/4 v4, 0x0

    :goto_0
    array-length v5, v0

    if-ge v4, v5, :cond_5

    aget-object v5, v0, v4

    if-eqz v5, :cond_4

    invoke-interface {v1, v5}, Ljava/util/Set;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    :try_start_1
    invoke-virtual {p0, v5}, Landroid/hardware/camera2/CameraManager;->getCameraCharacteristics(Ljava/lang/String;)Landroid/hardware/camera2/CameraCharacteristics;

    move-result-object v5

    invoke-static {v5}, LGCamAux;->computeLensKey(Landroid/hardware/camera2/CameraCharacteristics;)I

    move-result v6

    if-ltz v6, :cond_3

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v3, v6}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :cond_3
    invoke-virtual {v5}, Landroid/hardware/camera2/CameraCharacteristics;->getPhysicalCameraIds()Ljava/util/Set;

    move-result-object v5

    if-eqz v5, :cond_4

    invoke-interface {v2, v5}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catchall_0
    :cond_4
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_5
    const/4 v4, 0x2

    :goto_1
    const/16 v5, 0xf

    if-gt v4, v5, :cond_6

    invoke-static {v4}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v5

    invoke-interface {v2, v5}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :cond_6
    :try_start_2
    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :catchall_1
    :cond_7
    :goto_2
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_a

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    if-eqz v4, :cond_7

    invoke-interface {v1, v4}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v5
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_3

    if-nez v5, :cond_7

    :try_start_3
    invoke-virtual {p0, v4}, Landroid/hardware/camera2/CameraManager;->getCameraCharacteristics(Ljava/lang/String;)Landroid/hardware/camera2/CameraCharacteristics;

    move-result-object v5

    const/4 v6, 0x0

    invoke-static {v5, v4, v6}, LGCamAuxSocGuard;->isAuxCameraSafe(Landroid/hardware/camera2/CameraCharacteristics;Ljava/lang/String;Z)Z

    move-result v6

    if-eqz v6, :cond_7

    invoke-static {v5}, LGCamAux;->computeLensKey(Landroid/hardware/camera2/CameraCharacteristics;)I

    move-result v5

    if-ltz v5, :cond_7

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v3, v5}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_7

    invoke-interface {v3, v5}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    invoke-interface {v1, v4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_2

    :cond_a
    :try_start_4
    invoke-static {p0, v1}, LGCamAux;->promoteLogicalBackCamera(Landroid/hardware/camera2/CameraManager;Ljava/util/Set;)V

    invoke-interface {v1}, Ljava/util/Set;->size()I

    move-result p0

    new-array p0, p0, [Ljava/lang/String;

    invoke-interface {v1, p0}, Ljava/util/Set;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Ljava/lang/String;

    sput-object p0, LGCamAux;->cachedCameraIds:[Ljava/lang/String;
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    return-object p0

    :catchall_3
    sput-object v0, LGCamAux;->cachedCameraIds:[Ljava/lang/String;

    :cond_b
    :goto_6
    return-object v0
.end method

.method private static promoteLogicalBackCamera(Landroid/hardware/camera2/CameraManager;Ljava/util/Set;)V
    .locals 14

    if-eqz p0, :cond_ret

    if-nez p1, :cond_start

    goto/16 :cond_ret

    :cond_start
    :try_start_0
    new-instance v0, Ljava/util/LinkedHashSet;

    invoke-direct {v0, p1}, Ljava/util/LinkedHashSet;-><init>(Ljava/util/Collection;)V

    const/4 v1, 0x0

    :goto_scan
    const/16 v2, 0xf

    if-gt v1, v2, :cond_scan_done

    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_scan

    :cond_scan_done
    const/4 v1, 0x0

    const/4 v2, 0x0

    const/high16 v3, 0x3f800000    # 1.0f

    const/4 v4, 0x0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :catchall_item
    :cond_next
    :goto_item
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_pick_done

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    if-eqz v6, :cond_next
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_all

    :try_start_1
    invoke-virtual {p0, v6}, Landroid/hardware/camera2/CameraManager;->getCameraCharacteristics(Ljava/lang/String;)Landroid/hardware/camera2/CameraCharacteristics;

    move-result-object v7

    invoke-static {v7}, LGCamAux;->computeLensKey(Landroid/hardware/camera2/CameraCharacteristics;)I

    move-result v8

    if-ltz v8, :cond_next

    sget-object v8, Landroid/hardware/camera2/CameraCharacteristics;->LENS_FACING:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {v7, v8}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/Integer;

    if-eqz v8, :cond_next

    invoke-virtual {v8}, Ljava/lang/Integer;->intValue()I

    move-result v8

    const/4 v9, 0x1

    if-ne v8, v9, :cond_next

    sget-object v8, Landroid/hardware/camera2/CameraCharacteristics;->REQUEST_AVAILABLE_CAPABILITIES:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {v7, v8}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, [I

    if-eqz v8, :cond_next

    const/4 v9, 0x0

    const/4 v10, 0x0

    :goto_cap
    array-length v11, v8

    if-ge v10, v11, :cond_cap_done

    aget v11, v8, v10

    const/16 v12, 0xb

    if-ne v11, v12, :cond_cap_next

    const/4 v9, 0x1

    goto :goto_cap_done

    :cond_cap_next
    add-int/lit8 v10, v10, 0x1

    goto :goto_cap

    :cond_cap_done
    :goto_cap_done
    if-eqz v9, :cond_next

    invoke-virtual {v7}, Landroid/hardware/camera2/CameraCharacteristics;->getPhysicalCameraIds()Ljava/util/Set;

    move-result-object v8

    if-eqz v8, :cond_next

    invoke-interface {v8}, Ljava/util/Set;->size()I

    move-result v9

    const/4 v10, 0x2

    if-lt v9, v10, :cond_next

    sget-object v9, Landroid/hardware/camera2/CameraCharacteristics;->CONTROL_ZOOM_RATIO_RANGE:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {v7, v9}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/util/Range;

    if-eqz v7, :cond_next

    invoke-virtual {v7}, Landroid/util/Range;->getLower()Ljava/lang/Comparable;

    move-result-object v9

    check-cast v9, Ljava/lang/Float;

    invoke-virtual {v7}, Landroid/util/Range;->getUpper()Ljava/lang/Comparable;

    move-result-object v7

    check-cast v7, Ljava/lang/Float;

    if-eqz v9, :cond_next

    if-eqz v7, :cond_next

    invoke-virtual {v9}, Ljava/lang/Float;->floatValue()F

    move-result v9

    invoke-virtual {v7}, Ljava/lang/Float;->floatValue()F

    move-result v7

    const v10, 0x3f7d70a4    # 0.99f

    cmpg-float v10, v9, v10

    if-gez v10, :cond_next

    const/high16 v10, 0x40a00000    # 5.0f

    cmpl-float v10, v7, v10

    if-ltz v10, :cond_next

    if-eqz v1, :cond_take

    cmpg-float v10, v9, v3

    if-ltz v10, :cond_take

    cmpl-float v10, v9, v3

    if-nez v10, :cond_next

    cmpl-float v10, v7, v4

    if-lez v10, :cond_next

    :cond_take
    move-object v1, v6

    move-object v2, v8

    move v3, v9

    move v4, v7
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_item

    goto :goto_item

    :cond_pick_done
    if-eqz v1, :cond_log

    :try_start_2
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-interface {p1}, Ljava/util/Set;->clear()V

    invoke-interface {p1, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_readd
    :goto_readd
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_log

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    if-eqz v5, :cond_readd

    invoke-virtual {v5, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_readd

    if-eqz v2, :cond_keep

    invoke-interface {v2, v5}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_readd

    :cond_keep
    invoke-interface {p1, v5}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_readd

    :cond_log
    const-string v0, "GCamAux"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "discoverIds="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v6, " promoted="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " range=["

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v1, ","

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v1, "]"

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_all

    :catchall_all
    :cond_ret
    return-void
.end method

.method public static setContext(Landroid/content/Context;)V
    .locals 0

    if-eqz p0, :cond_0

    sput-object p0, LGCamAux;->appContext:Landroid/content/Context;

    invoke-static {p0}, LGCamAuxSocGuard;->init(Landroid/content/Context;)V

    :cond_0
    return-void
.end method

.method public static hasHardware50MP()Z
    .locals 12

    const/4 v0, 0x0

    sget-object v1, LGCamAux;->appContext:Landroid/content/Context;

    if-nez v1, :cond_0

    return v0

    :cond_0
    :try_start_0
    const-string v2, "camera"

    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/hardware/camera2/CameraManager;

    if-nez v1, :cond_1

    return v0

    :cond_1
    invoke-static {v1}, LGCamAux;->discoverAllCameraIds(Landroid/hardware/camera2/CameraManager;)[Ljava/lang/String;

    move-result-object v2

    array-length v3, v2

    const/4 v4, 0x0

    :goto_0
    if-ge v4, v3, :cond_3

    aget-object v5, v2, v4

    invoke-virtual {v1, v5}, Landroid/hardware/camera2/CameraManager;->getCameraCharacteristics(Ljava/lang/String;)Landroid/hardware/camera2/CameraCharacteristics;

    move-result-object v5

    sget-object v6, Landroid/hardware/camera2/CameraCharacteristics;->LENS_FACING:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {v5, v6}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Integer;

    if-eqz v6, :cond_2

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6

    const/4 v7, 0x1

    if-ne v6, v7, :cond_2

    sget-object v6, Landroid/hardware/camera2/CameraCharacteristics;->SENSOR_INFO_ACTIVE_ARRAY_SIZE_MAXIMUM_RESOLUTION:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {v5, v6}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v6

    sget-object v8, Landroid/hardware/camera2/CameraCharacteristics;->SCALER_STREAM_CONFIGURATION_MAP_MAXIMUM_RESOLUTION:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {v5, v8}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v5

    if-eqz v6, :cond_2

    if-eqz v5, :cond_2

    check-cast v5, Landroid/hardware/camera2/params/StreamConfigurationMap;

    const/16 v6, 0x25

    invoke-virtual {v5, v6}, Landroid/hardware/camera2/params/StreamConfigurationMap;->getOutputSizes(I)[Landroid/util/Size;

    move-result-object v5

    if-eqz v5, :cond_2

    const/4 v6, 0x0

    array-length v8, v5

    :goto_raw10
    if-ge v6, v8, :cond_2

    aget-object v9, v5, v6

    if-eqz v9, :cond_raw_next

    invoke-virtual {v9}, Landroid/util/Size;->getWidth()I

    move-result v10

    invoke-virtual {v9}, Landroid/util/Size;->getHeight()I

    move-result v11

    mul-int/2addr v10, v11

    const v11, 0x1312d00

    if-lt v10, v11, :cond_raw_next

    return v7

    :cond_raw_next
    add-int/lit8 v6, v6, 0x1

    goto :goto_raw10

    :cond_2
    add-int/lit8 v4, v4, 0x1

    goto :goto_0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_3
    return v0
.end method

.method public static initFlags(Lksv;)V
    .locals 5

    const/4 v0, 0x0

    sget-object v1, Lkrv;->aI:Lkqi;

    invoke-static {p0, v1, v0}, LGCamAux;->safeSetBool(Lksv;Lkqi;Z)V

    sget-object v1, Lkrv;->aJ:Lkqi;

    invoke-static {p0, v1, v0}, LGCamAux;->safeSetBool(Lksv;Lkqi;Z)V

    sget-object v1, Lkrv;->ay:Lkqi;

    invoke-static {p0, v1, v0}, LGCamAux;->safeSetBool(Lksv;Lkqi;Z)V

    sget-object v1, Lkrv;->az:Lkqi;

    invoke-static {p0, v1, v0}, LGCamAux;->safeSetBool(Lksv;Lkqi;Z)V

    sget-object v1, Lkrv;->M:Lkqi;

    invoke-static {p0, v1, v0}, LGCamAux;->safeSetBool(Lksv;Lkqi;Z)V

    sget-object v1, Lkrv;->R:Lkqi;

    invoke-static {p0, v1, v0}, LGCamAux;->safeSetBool(Lksv;Lkqi;Z)V

    # Cyclops Panorama CPU fallback + Portrait ML/RGB depth without EdgeTPU
    sget-object v1, Lkqc;->p:Lkqi;

    const/4 v2, 0x1

    invoke-static {p0, v1, v2}, LGCamAux;->safeSetBool(Lksv;Lkqi;Z)V

    sget-object v1, Lkqc;->q:Lkqi;

    invoke-static {p0, v1, v0}, LGCamAux;->safeSetBool(Lksv;Lkqi;Z)V

    sget-object v1, Lkrl;->r:Lkqi;

    invoke-static {p0, v1, v0}, LGCamAux;->safeSetBool(Lksv;Lkqi;Z)V

    sget-object v1, Lkrl;->t:Lkqi;

    invoke-static {p0, v1, v2}, LGCamAux;->safeSetBool(Lksv;Lkqi;Z)V

    sget-object v1, Lkrv;->W:Lkqi;

    invoke-static {p0, v1, v2}, LGCamAux;->safeSetBool(Lksv;Lkqi;Z)V

    sget-object v1, Lkrv;->U:Lkqi;

    invoke-static {p0, v1, v2}, LGCamAux;->safeSetBool(Lksv;Lkqi;Z)V

    sget-object v1, Lkrv;->V:Lkqi;

    invoke-static {p0, v1, v2}, LGCamAux;->safeSetBool(Lksv;Lkqi;Z)V

    sget-object v1, Lkrv;->aa:Lkqi;

    invoke-static {p0, v1, v2}, LGCamAux;->safeSetBool(Lksv;Lkqi;Z)V

    sget-object v1, Lkrv;->N:Lkqi;

    invoke-static {p0, v1, v2}, LGCamAux;->safeSetBool(Lksv;Lkqi;Z)V

    sget-object v1, Lkrv;->I:Lkqi;

    invoke-static {p0, v1, v2}, LGCamAux;->safeSetBool(Lksv;Lkqi;Z)V

    invoke-static {p0}, LGCamAuxPostProc;->initPortraitCpuModels(Lksv;)V

    sget-object v1, Lkrv;->aj:Lkqi;

    invoke-static {p0, v1, v0}, LGCamAux;->safeSetBool(Lksv;Lkqi;Z)V

    sget-object v1, Lkrv;->ak:Lkqi;

    invoke-static {p0, v1, v0}, LGCamAux;->safeSetBool(Lksv;Lkqi;Z)V

    sget-object v1, Lkrv;->al:Lkqi;

    invoke-static {p0, v1, v0}, LGCamAux;->safeSetBool(Lksv;Lkqi;Z)V

    sget-object v1, Lkrv;->am:Lkqi;

    invoke-static {p0, v1, v0}, LGCamAux;->safeSetBool(Lksv;Lkqi;Z)V

    sget-object v1, Lkrv;->ar:Lkqi;

    invoke-static {p0, v1, v0}, LGCamAux;->safeSetBool(Lksv;Lkqi;Z)V

    sget-object v1, Lkqx;->W:Lkqi;

    invoke-static {p0, v1, v0}, LGCamAux;->safeSetBool(Lksv;Lkqi;Z)V

    sget-object v1, Lkqx;->X:Lkqi;

    invoke-static {p0, v1, v0}, LGCamAux;->safeSetBool(Lksv;Lkqi;Z)V

    # Use SCALER_CROP_REGION (af=false) only on vivo/iqoo; keep CONTROL_ZOOM_RATIO (af=true) on all other OEMs
    sget-object v1, Landroid/os/Build;->MANUFACTURER:Ljava/lang/String;

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    sget-object v3, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v1, v3}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    const-string v3, "vivo"

    invoke-virtual {v1, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_0

    const-string v3, "iqoo"

    invoke-virtual {v1, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_1

    :cond_0
    move v2, v0

    :cond_1
    sget-object v1, Lkqt;->af:Lkqi;

    invoke-static {p0, v1, v2}, LGCamAux;->safeSetBool(Lksv;Lkqi;Z)V

    sget-object v1, Lkqy;->a:Lkqi;

    invoke-static {p0, v1, v0}, LGCamAux;->safeSetBool(Lksv;Lkqi;Z)V

    # Add Me non-TPU toggle
    sget-object v1, Lkpb;->R:Lkqi;

    invoke-static {p0, v1, v0}, LGCamAux;->safeSetBool(Lksv;Lkqi;Z)V

    # Disable Add Me on non-Pixel hardware (verified AllInCriticalPr SIGSEGV fault 0x0 in libgcastartup.so even with non-TPU models)
    sget-object v1, Ltse;->a:Landroid/hardware/camera2/CaptureRequest$Key;

    if-nez v1, :cond_cottage_pixel

    sget-object v1, Lkpb;->N:Lkqi;

    invoke-static {p0, v1, v0}, LGCamAux;->safeSetBool(Lksv;Lkqi;Z)V

    goto :cond_cottage_done

    :cond_cottage_pixel
    const/4 v0, 0x1

    sget-object v1, Lkpb;->N:Lkqi;

    invoke-static {p0, v1, v0}, LGCamAux;->safeSetBool(Lksv;Lkqi;Z)V

    :cond_cottage_done
    const/4 v0, 0x1

    sget-object v1, Lkrv;->O:Lkqi;

    invoke-static {p0, v1, v0}, LGCamAux;->safeSetBool(Lksv;Lkqi;Z)V

    sget-object v1, Lkrv;->D:Lkqi;

    invoke-static {p0, v1, v0}, LGCamAux;->safeSetBool(Lksv;Lkqi;Z)V

    sget-object v1, Lkrv;->E:Lkqi;

    invoke-static {p0, v1, v0}, LGCamAux;->safeSetBool(Lksv;Lkqi;Z)V

    sget-object v1, Lkqt;->by:Lkqi;

    invoke-static {p0, v1, v0}, LGCamAux;->safeSetBool(Lksv;Lkqi;Z)V

    # 50MP resolution setting & Lobster (enable resolution toggle on all devices; keep hardware MRIR strictly gated)
    invoke-static {}, LGCamAux;->hasHardware50MP()Z

    move-result v2

    sget-object v1, Lkqt;->bA:Lkqi;

    invoke-static {p0, v1, v0}, LGCamAux;->safeSetBool(Lksv;Lkqi;Z)V

    sget-object v1, Lkry;->d:Lkqi;

    invoke-static {p0, v1, v0}, LGCamAux;->safeSetBool(Lksv;Lkqi;Z)V

    sget-object v1, Lkry;->e:Lkqi;

    invoke-static {p0, v1, v0}, LGCamAux;->safeSetBool(Lksv;Lkqi;Z)V

    sget-object v1, Lkry;->n:Lkqi;

    invoke-static {p0, v1, v0}, LGCamAux;->safeSetBool(Lksv;Lkqi;Z)V

    sget-object v1, Lkry;->r:Lkqi;

    invoke-static {p0, v1, v0}, LGCamAux;->safeSetBool(Lksv;Lkqi;Z)V

    const/4 v3, 0x0

    sget-object v1, Lkry;->f:Lkqi;

    invoke-static {p0, v1, v3}, LGCamAux;->safeSetBool(Lksv;Lkqi;Z)V

    # Video 10-bit HDR (gated universally by Camera2 DYNAMIC_RANGE_TEN_BIT capability) & camcorder features
    sget-object v1, Lkph;->z:Lkqi;

    invoke-static {p0, v1, v0}, LGCamAux;->safeSetBool(Lksv;Lkqi;Z)V

    sget-object v1, Lkph;->x:Lkqi;

    invoke-static {p0, v1, v0}, LGCamAux;->safeSetBool(Lksv;Lkqi;Z)V

    sget-object v1, Lkph;->C:Lkqi;

    invoke-static {p0, v1, v0}, LGCamAux;->safeSetBool(Lksv;Lkqi;Z)V

    sget-object v1, Lkph;->ad:Lkqi;

    invoke-static {p0, v1, v0}, LGCamAux;->safeSetBool(Lksv;Lkqi;Z)V

    sget-object v1, Lkph;->af:Lkqi;

    invoke-static {p0, v1, v0}, LGCamAux;->safeSetBool(Lksv;Lkqi;Z)V

    sget-object v1, Lkph;->ag:Lkqi;

    invoke-static {p0, v1, v0}, LGCamAux;->safeSetBool(Lksv;Lkqi;Z)V

    sget-object v1, Lkph;->ah:Lkqi;

    invoke-static {p0, v1, v0}, LGCamAux;->safeSetBool(Lksv;Lkqi;Z)V

    sget-object v1, Lkph;->am:Lkqi;

    invoke-static {p0, v1, v3}, LGCamAux;->safeSetBool(Lksv;Lkqi;Z)V

    sget-object v1, Lkph;->ao:Lkqi;

    invoke-static {p0, v1, v3}, LGCamAux;->safeSetBool(Lksv;Lkqi;Z)V

    invoke-static {}, LGCamAux;->hasHardware10BitHDR()Z

    move-result v2

    sget-object v1, Lkqy;->b:Lkqi;

    invoke-static {p0, v1, v2}, LGCamAux;->safeSetBool(Lksv;Lkqi;Z)V

    sget-object v1, Lkqy;->c:Lkqi;

    invoke-static {p0, v1, v2}, LGCamAux;->safeSetBool(Lksv;Lkqi;Z)V

    sget-object v1, Lkqy;->d:Lkqi;

    invoke-static {p0, v1, v2}, LGCamAux;->safeSetBool(Lksv;Lkqi;Z)V

    sget-object v1, Lkqy;->f:Lkqi;

    invoke-static {p0, v1, v2}, LGCamAux;->safeSetBool(Lksv;Lkqi;Z)V

    # Night Sight up to 40s Max
    sget-object v1, Lkrj;->n:Lkqi;

    invoke-static {p0, v1, v0}, LGCamAux;->safeSetBool(Lksv;Lkqi;Z)V

    sget-object v1, Lkrj;->q:Lkqi;

    invoke-static {p0, v1, v0}, LGCamAux;->safeSetBool(Lksv;Lkqi;Z)V

    sget-object v1, Lkrj;->D:Lkqi;

    invoke-static {p0, v1, v0}, LGCamAux;->safeSetBool(Lksv;Lkqi;Z)V

    sget-object v1, Lkrj;->u:Lkqi;

    invoke-static {p0, v1, v0}, LGCamAux;->safeSetBool(Lksv;Lkqi;Z)V

    sget-object v1, Lkrj;->c:Lkqh;

    const/16 v2, 0x2d

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {p0, v1, v2}, LGCamAux;->safeSetInt(Lksv;Lkqh;Ljava/lang/Integer;)V

    sget-object v1, Lkrj;->i:Lkqh;

    invoke-static {p0, v1, v2}, LGCamAux;->safeSetInt(Lksv;Lkqh;Ljava/lang/Integer;)V

    sget-object v1, Lkrj;->h:Lkqh;

    const v2, 0xafc8

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {p0, v1, v2}, LGCamAux;->safeSetInt(Lksv;Lkqh;Ljava/lang/Integer;)V

    sget-object v1, Lkrj;->b:Lkqh;

    invoke-static {p0, v1, v2}, LGCamAux;->safeSetInt(Lksv;Lkqh;Ljava/lang/Integer;)V

    sget-object v1, Lkqu;->a:Lkqh;

    const v2, 0x9c40

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {p0, v1, v2}, LGCamAux;->safeSetInt(Lksv;Lkqh;Ljava/lang/Integer;)V

    sget-object v1, Lkrj;->N:Lkqi;

    const v2, 0x471c4000    # 40000.0f

    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v2

    invoke-static {p0, v1, v2}, LGCamAux;->safeSetFloat(Lksv;Lkqi;Ljava/lang/Float;)V

    # Macro focus + 360 Photo Sphere + Pro Controls
    sget-object v1, Lkre;->f:Lkqi;

    invoke-static {p0, v1, v0}, LGCamAux;->safeSetBool(Lksv;Lkqi;Z)V

    sget-object v1, Lkre;->g:Lkqi;

    invoke-static {p0, v1, v0}, LGCamAux;->safeSetBool(Lksv;Lkqi;Z)V

    sget-object v1, Lkre;->i:Lkqi;

    invoke-static {p0, v1, v0}, LGCamAux;->safeSetBool(Lksv;Lkqi;Z)V

    sget-object v1, Lkre;->k:Lkqi;

    invoke-static {p0, v1, v0}, LGCamAux;->safeSetBool(Lksv;Lkqi;Z)V

    sget-object v1, Lkre;->l:Lkqi;

    invoke-static {p0, v1, v0}, LGCamAux;->safeSetBool(Lksv;Lkqi;Z)V

    sget-object v1, Lkre;->j:Lkqi;

    invoke-static {p0, v1, v3}, LGCamAux;->safeSetBool(Lksv;Lkqi;Z)V

    sget-object v1, Lkrs;->b:Lkqi;

    invoke-static {p0, v1, v0}, LGCamAux;->safeSetBool(Lksv;Lkqi;Z)V

    sget-object v1, Lkrw;->o:Lkqi;

    invoke-static {p0, v1, v0}, LGCamAux;->safeSetBool(Lksv;Lkqi;Z)V

    sget-object v1, Lkrw;->p:Lkqi;

    invoke-static {p0, v1, v0}, LGCamAux;->safeSetBool(Lksv;Lkqi;Z)V

    sget-object v1, Lkrw;->q:Lkqi;

    invoke-static {p0, v1, v0}, LGCamAux;->safeSetBool(Lksv;Lkqi;Z)V

    sget-object v1, Lkrw;->r:Lkqi;

    invoke-static {p0, v1, v0}, LGCamAux;->safeSetBool(Lksv;Lkqi;Z)V

    sget-object v1, Lkrw;->s:Lkqi;

    invoke-static {p0, v1, v0}, LGCamAux;->safeSetBool(Lksv;Lkqi;Z)V

    sget-object v1, Lkpb;->t:Lkqi;

    const-string v2, "midasnet_mobilenetv2_dptmqn_dec256_sep_082421_384_384_fp16_opt.tflite.uncompressed"

    invoke-static {p0, v1, v2}, LGCamAux;->safeSetString(Lksv;Lkqi;Ljava/lang/String;)V

    sget-object v1, Lkrw;->n:Lkqi;

    const/high16 v2, 0x42480000    # 50.0f

    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v2

    invoke-static {p0, v1, v2}, LGCamAux;->safeSetFloat(Lksv;Lkqi;Ljava/lang/Float;)V

    invoke-static {p0}, LGCamAux;->applySocDefaults(Lksv;)V

    return-void
.end method

.method private static applySocDefaults(Lksv;)V
    .locals 3

    sget-object v0, LGCamAux;->appContext:Landroid/content/Context;

    invoke-static {v0}, LGCamAuxSocGuard;->init(Landroid/content/Context;)V

    invoke-static {}, LGCamAuxSocGuard;->getSocVendor()I

    move-result v0

    const/4 v1, 0x3

    if-ne v0, v1, :cond_non_tensor

    return-void

    :cond_non_tensor
    const/4 v0, 0x0

    const/4 v2, 0x1

    sget-object v1, Lksd;->d:Lkqi;

    invoke-static {p0, v1, v0}, LGCamAux;->safeSetBool(Lksv;Lkqi;Z)V

    sget-object v1, Lksf;->g:Lkqi;

    invoke-static {p0, v1, v0}, LGCamAux;->safeSetBool(Lksv;Lkqi;Z)V

    sget-object v1, Lkrh;->q:Lkqi;

    invoke-static {p0, v1, v0}, LGCamAux;->safeSetBool(Lksv;Lkqi;Z)V

    sget-object v1, Lkrh;->O:Lkqi;

    invoke-static {p0, v1, v0}, LGCamAux;->safeSetBool(Lksv;Lkqi;Z)V

    sget-object v1, Lkrv;->P:Lkqi;

    invoke-static {p0, v1, v0}, LGCamAux;->safeSetBool(Lksv;Lkqi;Z)V

    sget-object v1, Lkrv;->Q:Lkqi;

    invoke-static {p0, v1, v0}, LGCamAux;->safeSetBool(Lksv;Lkqi;Z)V

    sget-object v1, Lkrv;->ar:Lkqi;

    invoke-static {p0, v1, v0}, LGCamAux;->safeSetBool(Lksv;Lkqi;Z)V

    sget-object v1, Lkpx;->d:Lkqi;

    invoke-static {p0, v1, v0}, LGCamAux;->safeSetBool(Lksv;Lkqi;Z)V

    sget-object v1, Lkpx;->e:Lkqi;

    invoke-static {p0, v1, v0}, LGCamAux;->safeSetBool(Lksv;Lkqi;Z)V

    sget-object v1, Lkpx;->g:Lkqi;

    invoke-static {p0, v1, v0}, LGCamAux;->safeSetBool(Lksv;Lkqi;Z)V

    sget-object v1, Lkpx;->h:Lkqi;

    invoke-static {p0, v1, v0}, LGCamAux;->safeSetBool(Lksv;Lkqi;Z)V

    sget-object v1, Lkqc;->C:Lkqi;

    invoke-static {p0, v1, v0}, LGCamAux;->safeSetBool(Lksv;Lkqi;Z)V

    sget-object v1, Lkqc;->D:Lkqi;

    invoke-static {p0, v1, v0}, LGCamAux;->safeSetBool(Lksv;Lkqi;Z)V

    sget-object v1, Lkqc;->P:Lkqi;

    invoke-static {p0, v1, v0}, LGCamAux;->safeSetBool(Lksv;Lkqi;Z)V

    sget-object v1, Lkqc;->O:Lkqi;

    invoke-static {p0, v1, v0}, LGCamAux;->safeSetBool(Lksv;Lkqi;Z)V

    sget-object v1, Lkri;->j:Lkqi;

    invoke-static {p0, v1, v0}, LGCamAux;->safeSetBool(Lksv;Lkqi;Z)V

    sget-object v1, Lkqx;->aG:Lkqi;

    invoke-static {p0, v1, v0}, LGCamAux;->safeSetBool(Lksv;Lkqi;Z)V

    sget-object v1, Lkqx;->aH:Lkqi;

    invoke-static {p0, v1, v0}, LGCamAux;->safeSetBool(Lksv;Lkqi;Z)V

    sget-object v1, Lkqx;->aE:Lkqi;

    invoke-static {p0, v1, v0}, LGCamAux;->safeSetBool(Lksv;Lkqi;Z)V

    sget-object v1, Lkqx;->aB:Lkqi;

    invoke-static {p0, v1, v0}, LGCamAux;->safeSetBool(Lksv;Lkqi;Z)V

    sget-object v1, Lkqx;->aC:Lkqi;

    invoke-static {p0, v1, v0}, LGCamAux;->safeSetBool(Lksv;Lkqi;Z)V

    sget-object v1, Lkqx;->aI:Lkqi;

    invoke-static {p0, v1, v0}, LGCamAux;->safeSetBool(Lksv;Lkqi;Z)V

    sget-object v1, Lkqx;->aM:Lkqi;

    invoke-static {p0, v1, v0}, LGCamAux;->safeSetBool(Lksv;Lkqi;Z)V

    sget-object v1, Lkqx;->aW:Lkqi;

    invoke-static {p0, v1, v0}, LGCamAux;->safeSetBool(Lksv;Lkqi;Z)V

    sget-object v1, Lkqx;->O:Lkqi;

    invoke-static {p0, v1, v0}, LGCamAux;->safeSetBool(Lksv;Lkqi;Z)V

    sget-object v1, Lkqx;->N:Lkqi;

    invoke-static {p0, v1, v0}, LGCamAux;->safeSetBool(Lksv;Lkqi;Z)V

    sget-object v1, Lkrl;->k:Lkqi;

    invoke-static {p0, v1, v0}, LGCamAux;->safeSetBool(Lksv;Lkqi;Z)V

    sget-object v1, Lkrx;->e:Lkqi;

    invoke-static {p0, v1, v2}, LGCamAux;->safeSetBool(Lksv;Lkqi;Z)V

    invoke-static {}, LGCamAuxSocGuard;->getSocVendor()I

    move-result v1

    const/4 v2, 0x4

    if-eq v1, v2, :cond_check_gpu_guard

    sget-object v1, Lksf;->e:Lkqi;

    invoke-static {p0, v1, v0}, LGCamAux;->safeSetBool(Lksv;Lkqi;Z)V

    sget-object v1, Lksf;->f:Lkqi;

    invoke-static {p0, v1, v0}, LGCamAux;->safeSetBool(Lksv;Lkqi;Z)V

    :cond_check_gpu_guard
    invoke-static {}, LGCamAuxSocGuard;->isCpuGpuGuardActive()Z

    move-result v1

    if-eqz v1, :cond_done_soc

    sget-object v1, Lkqx;->am:Lkqi;

    invoke-static {p0, v1, v0}, LGCamAux;->safeSetBool(Lksv;Lkqi;Z)V

    sget-object v1, Lkqx;->an:Lkqi;

    invoke-static {p0, v1, v0}, LGCamAux;->safeSetBool(Lksv;Lkqi;Z)V

    sget-object v1, Lkrv;->ai:Lkqi;

    invoke-static {p0, v1, v0}, LGCamAux;->safeSetBool(Lksv;Lkqi;Z)V

    sget-object v1, Lkrh;->G:Lkqi;

    invoke-static {p0, v1, v0}, LGCamAux;->safeSetBool(Lksv;Lkqi;Z)V

    sget-object v1, Lkrh;->ac:Lkqi;

    invoke-static {p0, v1, v0}, LGCamAux;->safeSetBool(Lksv;Lkqi;Z)V

    sget-object v1, Lkpx;->f:Lkqi;

    invoke-static {p0, v1, v0}, LGCamAux;->safeSetBool(Lksv;Lkqi;Z)V

    sget-object v1, Lkqx;->aa:Lkqi;

    invoke-static {p0, v1, v0}, LGCamAux;->safeSetBool(Lksv;Lkqi;Z)V

    sget-object v1, Lkqx;->U:Lkqi;

    invoke-static {p0, v1, v0}, LGCamAux;->safeSetBool(Lksv;Lkqi;Z)V

    sget-object v1, Lkqx;->V:Lkqi;

    invoke-static {p0, v1, v0}, LGCamAux;->safeSetBool(Lksv;Lkqi;Z)V

    sget-object v1, Lkrv;->ab:Lkqi;

    invoke-static {p0, v1, v0}, LGCamAux;->safeSetBool(Lksv;Lkqi;Z)V

    sget-object v1, Lkqx;->Y:Lkqi;

    invoke-static {p0, v1, v0}, LGCamAux;->safeSetBool(Lksv;Lkqi;Z)V

    :cond_done_soc
    return-void
.end method

.method public static safeSetBool(Lksv;Lkqi;Z)V
    .locals 1

    if-eqz p0, :cond_0

    if-eqz p1, :cond_0

    :try_start_0
    invoke-virtual {p1}, Lkqg;->a()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0, p1, p2}, Lksv;->l(Lkqi;Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_0
    return-void
.end method

.method public static safeSetInt(Lksv;Lkqh;Ljava/lang/Integer;)V
    .locals 1

    if-eqz p0, :cond_0

    if-eqz p1, :cond_0

    :try_start_0
    invoke-virtual {p1}, Lkqg;->a()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0, p1, p2}, Lksv;->e(Lkqh;Ljava/lang/Integer;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_0
    return-void
.end method

.method public static safeSetFloat(Lksv;Lkqi;Ljava/lang/Float;)V
    .locals 1

    if-eqz p0, :cond_0

    if-eqz p1, :cond_0

    :try_start_0
    invoke-virtual {p1}, Lkqg;->a()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0, p1, p2}, Lksv;->q(Lkqi;Ljava/lang/Float;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_0
    return-void
.end method

.method public static safeSetString(Lksv;Lkqi;Ljava/lang/String;)V
    .locals 1

    if-eqz p0, :cond_0

    if-eqz p1, :cond_0

    :try_start_0
    invoke-virtual {p1}, Lkqg;->a()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0, p1, p2}, Lksv;->f(Lkqi;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_0
    return-void
.end method


.method private static supportsFastVideo(Lvkm;Landroid/util/Size;)Z
    .locals 5

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    :cond_0
    :try_start_0
    sget-object v1, Landroid/hardware/camera2/CameraCharacteristics;->SCALER_STREAM_CONFIGURATION_MAP:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {p0, v1}, Lvkm;->n(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/hardware/camera2/params/StreamConfigurationMap;

    if-eqz v1, :cond_1

    const-class v2, Landroid/media/MediaRecorder;

    invoke-virtual {v1, v2, p1}, Landroid/hardware/camera2/params/StreamConfigurationMap;->getOutputMinFrameDuration(Ljava/lang/Class;Landroid/util/Size;)J

    move-result-wide v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-wide/16 v3, 0x0

    cmp-long v3, v1, v3

    if-lez v3, :cond_1

    const-wide/32 v3, 0x1036640    # 17000000 ns (~58.8 fps)

    cmp-long v1, v1, v3

    if-gtz v1, :cond_1

    const/4 v0, 0x1

    return v0

    :catchall_0
    :cond_1
    return v0
.end method

.method private static hasUpperAtLeast60(Ljava/util/List;)Z
    .locals 3

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/util/Range;

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Landroid/util/Range;->getUpper()Ljava/lang/Comparable;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    const/16 v2, 0x3b

    if-lt v1, v2, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_1
    const/4 v0, 0x0

    return v0
.end method

.method private static addRangeIfMissing(Ljava/util/List;II)V
    .locals 1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    new-instance v0, Landroid/util/Range;

    invoke-direct {v0, p1, p2}, Landroid/util/Range;-><init>(Ljava/lang/Comparable;Ljava/lang/Comparable;)V

    invoke-interface {p0, v0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_0

    invoke-interface {p0, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    return-void
.end method

.method public static augmentFpsRanges(Lvkm;Ljava/util/List;)Ljava/util/List;
    .locals 3

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Lvkm;->m()Lvky;

    move-result-object v1

    sget-object v2, Lvky;->b:Lvky;

    if-ne v1, v2, :cond_1

    invoke-static {v0}, LGCamAux;->hasUpperAtLeast60(Ljava/util/List;)Z

    move-result v1

    if-nez v1, :cond_0

    new-instance v1, Landroid/util/Size;

    const/16 v2, 0x780

    const/16 p1, 0x438

    invoke-direct {v1, v2, p1}, Landroid/util/Size;-><init>(II)V

    invoke-static {p0, v1}, LGCamAux;->supportsFastVideo(Lvkm;Landroid/util/Size;)Z

    move-result v1

    if-eqz v1, :cond_1

    :cond_0
    const/16 p0, 0x1e

    const/16 p1, 0x3c

    invoke-static {v0, p0, p1}, LGCamAux;->addRangeIfMissing(Ljava/util/List;II)V

    invoke-static {v0, p1, p1}, LGCamAux;->addRangeIfMissing(Ljava/util/List;II)V

    :cond_1
    return-object v0
.end method

.method public static augmentHighSpeedFpsRanges(Lvkm;Landroid/util/Size;Ljava/util/List;)Ljava/util/List;
    .locals 2

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0, p2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    if-eqz p0, :cond_0

    if-eqz p1, :cond_0

    invoke-virtual {p0}, Lvkm;->m()Lvky;

    move-result-object p2

    sget-object v1, Lvky;->b:Lvky;

    if-ne p2, v1, :cond_0

    invoke-static {p0, p1}, LGCamAux;->supportsFastVideo(Lvkm;Landroid/util/Size;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/16 p0, 0x1e

    const/16 p2, 0x3c

    invoke-static {v0, p0, p2}, LGCamAux;->addRangeIfMissing(Ljava/util/List;II)V

    invoke-static {v0, p2, p2}, LGCamAux;->addRangeIfMissing(Ljava/util/List;II)V

    :cond_0
    return-object v0
.end method

.method public static getMaxZoom(Lvkm;F)F
    .locals 3

    if-eqz p0, :cond_1

    iget-object v0, p0, Lvkm;->a:Lvkq;

    if-eqz v0, :cond_0

    iget-object v0, v0, Lvkq;->a:Ljava/lang/String;

    if-eqz v0, :cond_0

    sget-object v1, LGCamAux;->hwMaxZoomByCamId:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v2

    invoke-virtual {v1, v0, v2}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    invoke-virtual {p0}, Lvkm;->m()Lvky;

    move-result-object v0

    sget-object v1, Lvky;->a:Lvky;

    if-ne v0, v1, :cond_front_false

    const/4 v1, 0x1

    goto :goto_front_set

    :cond_front_false
    const/4 v1, 0x0

    :goto_front_set
    invoke-static {v1}, LGCamAux;->updateLastFacingFront(Z)V

    sget-object v1, Lvky;->b:Lvky;

    if-ne v0, v1, :cond_1

    const/high16 v0, 0x3f800000    # 1.0f

    cmpl-float v0, p1, v0

    if-ltz v0, :cond_hw_skip

    sput p1, LGCamAux;->lastHwMax:F

    :cond_hw_skip
    const/high16 v0, 0x42480000    # 50.0f

    invoke-static {p1, v0}, Ljava/lang/Math;->max(FF)F

    move-result p1

    :cond_1
    return p1
.end method

.method public static clampHardwareZoom(Lpkd;Ljava/lang/Float;)Ljava/lang/Float;
    .locals 3

    if-nez p1, :cond_0

    return-object p1

    :cond_0
    const/high16 v0, 0x41200000    # 10.0f

    if-eqz p0, :cond_2

    :try_start_0
    iget-object v1, p0, Lpkd;->a:Ljava/lang/Object;

    check-cast v1, Ljid;

    if-eqz v1, :cond_2

    iget-object v2, v1, Ljid;->D:Lvky;

    sget-object v0, Lvky;->a:Lvky;

    if-ne v2, v0, :cond_face_back

    const/4 v0, 0x1

    goto :goto_face_set

    :cond_face_back
    const/4 v0, 0x0

    :goto_face_set
    invoke-static {v0}, LGCamAux;->updateLastFacingFront(Z)V

    iget-object v2, v1, Ljid;->X:Ltfc;

    invoke-static {v2}, LGCamAux;->onAppModeChanged(Ltfc;)V

    const/high16 v0, 0x41200000    # 10.0f

    iget-object v2, v1, Ljid;->b:Lvkq;

    if-eqz v2, :cond_1

    iget-object v2, v2, Lvkq;->a:Ljava/lang/String;

    if-eqz v2, :cond_1

    sget-object v1, LGCamAux;->hwMaxZoomByCamId:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v1, v2}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Float;

    if-eqz v1, :cond_2

    invoke-virtual {v1}, Ljava/lang/Float;->floatValue()F

    move-result v0

    goto :goto_0

    :cond_1
    iget-object v2, v1, Ljid;->a:Lvkq;

    if-eqz v2, :cond_2

    iget-object v2, v2, Lvkq;->a:Ljava/lang/String;

    if-eqz v2, :cond_2

    sget-object v1, LGCamAux;->hwMaxZoomByCamId:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v1, v2}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Float;

    if-eqz v1, :cond_2

    invoke-virtual {v1}, Ljava/lang/Float;->floatValue()F

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_2
    :goto_0
    sput v0, LGCamAux;->lastHwMax:F

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result v1

    sput v1, LGCamAux;->lastRequestedZoom:F

    cmpl-float v2, v1, v0

    if-lez v2, :cond_3

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    :cond_3
    invoke-static {}, LGCamAux;->applySurfaceViewExtraZoom()V

    return-object p1
.end method

.method public static cropRectForExtraZoom(Ljava/lang/Float;Landroid/graphics/Rect;)Landroid/graphics/Rect;
    .locals 0

    return-object p1
.end method

.method public static clampZoomToHwMax(F)F
    .locals 2

    sput p0, LGCamAux;->lastRequestedZoom:F

    invoke-static {}, LGCamAux;->applySurfaceViewExtraZoom()V

    sget v0, LGCamAux;->lastHwMax:F

    const/high16 v1, 0x3f800000    # 1.0f

    cmpg-float v1, v0, v1

    if-gez v1, :cond_0

    const/high16 v0, 0x41200000    # 10.0f

    :cond_0
    cmpl-float v1, p0, v0

    if-lez v1, :cond_1

    return v0

    :cond_1
    return p0
.end method

.method public static ensureSafeGcamCropRect(Landroid/graphics/Rect;Landroid/graphics/Rect;)V
    .locals 5

    if-eqz p0, :cond_4

    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Landroid/graphics/Rect;->width()I

    move-result v0

    invoke-virtual {p0}, Landroid/graphics/Rect;->height()I

    move-result v1

    const/16 v2, 0x100

    if-lt v0, v2, :cond_1

    if-lt v1, v2, :cond_1

    return-void

    :cond_1
    invoke-virtual {p1}, Landroid/graphics/Rect;->width()I

    move-result v3

    div-int/lit8 v3, v3, 0xa

    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    invoke-static {v0, v3}, Ljava/lang/Math;->max(II)I

    move-result v0

    invoke-virtual {p1}, Landroid/graphics/Rect;->height()I

    move-result v3

    div-int/lit8 v3, v3, 0xa

    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    invoke-virtual {p0}, Landroid/graphics/Rect;->centerX()I

    move-result v2

    invoke-virtual {p0}, Landroid/graphics/Rect;->centerY()I

    move-result v3

    div-int/lit8 v4, v0, 0x2

    sub-int/2addr v2, v4

    iget v4, p1, Landroid/graphics/Rect;->left:I

    if-ge v2, v4, :cond_2

    move v2, v4

    :cond_2
    div-int/lit8 v4, v1, 0x2

    sub-int/2addr v3, v4

    iget v4, p1, Landroid/graphics/Rect;->top:I

    if-ge v3, v4, :cond_3

    move v3, v4

    :cond_3
    add-int/2addr v0, v2

    add-int/2addr v1, v3

    invoke-virtual {p0, v2, v3, v0, v1}, Landroid/graphics/Rect;->set(IIII)V

    invoke-virtual {p0, p1}, Landroid/graphics/Rect;->intersect(Landroid/graphics/Rect;)Z

    :cond_4
    :goto_0
    return-void
.end method

.method public static ensureSafeGcamCropRectF(Landroid/graphics/RectF;)V
    .locals 6

    if-nez p0, :cond_0

    return-void

    :cond_0
    invoke-virtual {p0}, Landroid/graphics/RectF;->width()F

    move-result v0

    invoke-virtual {p0}, Landroid/graphics/RectF;->height()F

    move-result v1

    const v2, 0x3da3d70a    # 0.08f

    cmpl-float v3, v0, v2

    if-ltz v3, :cond_1

    cmpl-float v2, v1, v2

    if-ltz v2, :cond_1

    return-void

    :cond_1
    const v2, 0x3dcccccd    # 0.10f

    invoke-static {v0, v2}, Ljava/lang/Math;->max(FF)F

    move-result v0

    invoke-static {v1, v2}, Ljava/lang/Math;->max(FF)F

    move-result v1

    invoke-virtual {p0}, Landroid/graphics/RectF;->centerX()F

    move-result v2

    invoke-virtual {p0}, Landroid/graphics/RectF;->centerY()F

    move-result v3

    const/high16 v4, 0x3f000000    # 0.5f

    mul-float v5, v0, v4

    sub-float/2addr v2, v5

    const/4 v5, 0x0

    invoke-static {v5, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    mul-float/2addr v4, v1

    sub-float/2addr v3, v4

    invoke-static {v5, v3}, Ljava/lang/Math;->max(FF)F

    move-result v3

    const/high16 v4, 0x3f800000    # 1.0f

    sub-float v5, v4, v0

    invoke-static {v2, v5}, Ljava/lang/Math;->min(FF)F

    move-result v2

    sub-float/2addr v4, v1

    invoke-static {v3, v4}, Ljava/lang/Math;->min(FF)F

    move-result v3

    add-float/2addr v0, v2

    add-float/2addr v1, v3

    invoke-virtual {p0, v2, v3, v0, v1}, Landroid/graphics/RectF;->set(FFFF)V

    return-void
.end method

.method private static addUniqueSorted(Ljava/util/TreeSet;F)V
    .locals 0

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/util/TreeSet;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public static overrideZoomToggles(Ljava/util/List;)Ljava/util/List;
    .locals 9

    if-nez p0, :cond_0

    return-object p0

    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_a

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lkou;

    if-nez v2, :cond_1

    goto :goto_0

    :cond_1
    iget v3, v2, Lkou;->b:I

    sget-object v4, Lkos;->b:Lkos;

    iget v4, v4, Lkos;->e:I

    if-eq v3, v4, :cond_2

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_2
    iget v3, v2, Lkou;->c:I

    invoke-static {v3}, Lzhr;->b(I)Lzhr;

    move-result-object v3

    sget-object v4, Lzhr;->a:Lzhr;

    if-eq v3, v4, :cond_6

    sget-object v4, Lzhr;->b:Lzhr;

    if-eq v3, v4, :cond_6

    sget-object v4, Lzhr;->u:Lzhr;

    if-ne v3, v4, :cond_3

    goto :goto_2

    :cond_3
    sget-object v4, Lzhr;->s:Lzhr;

    if-ne v3, v4, :cond_5

    new-instance v3, Ljava/util/TreeSet;

    invoke-direct {v3}, Ljava/util/TreeSet;-><init>()V

    iget-object v4, v2, Lkou;->d:Labou;

    invoke-static {v3, v4}, LGCamAux;->copySmallPills(Ljava/util/TreeSet;Ljava/util/List;)V

    iget-object v4, v2, Lkou;->e:Labou;

    invoke-static {v3, v4}, LGCamAux;->copySmallPills(Ljava/util/TreeSet;Ljava/util/List;)V

    invoke-virtual {v3}, Ljava/util/TreeSet;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_4

    const/high16 v4, 0x3fc00000    # 1.5f

    invoke-static {v3, v4}, LGCamAux;->addUniqueSorted(Ljava/util/TreeSet;F)V

    const/high16 v4, 0x40000000    # 2.0f

    invoke-static {v3, v4}, LGCamAux;->addUniqueSorted(Ljava/util/TreeSet;F)V

    :cond_4
    const/high16 v4, 0x40200000    # 2.5f

    invoke-static {v3, v4}, LGCamAux;->addUniqueSorted(Ljava/util/TreeSet;F)V

    const/high16 v4, 0x40600000    # 3.5f

    invoke-static {v3, v4}, LGCamAux;->addUniqueSorted(Ljava/util/TreeSet;F)V

    const/high16 v4, 0x40a00000    # 5.0f

    invoke-static {v3, v4}, LGCamAux;->addUniqueSorted(Ljava/util/TreeSet;F)V

    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4, v3}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    const/high16 v5, -0x40800000    # -1.0f

    invoke-static {v2, v4, v4, v5}, LGCamAux;->cloneWithPills(Lkou;Ljava/util/List;Ljava/util/List;F)Lkou;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_5
    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_6
    :goto_2
    new-instance v3, Ljava/util/TreeSet;

    invoke-direct {v3}, Ljava/util/TreeSet;-><init>()V

    iget-object v4, v2, Lkou;->d:Labou;

    invoke-static {v3, v4}, LGCamAux;->copyBelowOrEqual(Ljava/util/TreeSet;Ljava/util/List;)V

    new-instance v4, Ljava/util/TreeSet;

    invoke-direct {v4}, Ljava/util/TreeSet;-><init>()V

    iget-object v5, v2, Lkou;->e:Labou;

    invoke-static {v4, v5}, LGCamAux;->copyBelowOrEqual(Ljava/util/TreeSet;Ljava/util/List;)V

    invoke-virtual {v3}, Ljava/util/TreeSet;->isEmpty()Z

    move-result v5

    const/high16 v6, 0x3f800000    # 1.0f

    if-eqz v5, :cond_7

    invoke-static {v3, v6}, LGCamAux;->addUniqueSorted(Ljava/util/TreeSet;F)V

    :cond_7
    invoke-virtual {v4}, Ljava/util/TreeSet;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_8

    invoke-virtual {v4, v3}, Ljava/util/TreeSet;->addAll(Ljava/util/Collection;)Z

    :cond_8
    invoke-static {v3, v6}, LGCamAux;->addUniqueSorted(Ljava/util/TreeSet;F)V

    invoke-static {v4, v6}, LGCamAux;->addUniqueSorted(Ljava/util/TreeSet;F)V

    const/high16 v5, 0x40000000    # 2.0f

    invoke-static {v3, v5}, LGCamAux;->addUniqueSorted(Ljava/util/TreeSet;F)V

    invoke-static {v4, v5}, LGCamAux;->addUniqueSorted(Ljava/util/TreeSet;F)V

    const/high16 v5, 0x40a00000    # 5.0f

    invoke-static {v3, v5}, LGCamAux;->addUniqueSorted(Ljava/util/TreeSet;F)V

    invoke-static {v4, v5}, LGCamAux;->addUniqueSorted(Ljava/util/TreeSet;F)V

    const/high16 v5, 0x41200000    # 10.0f

    invoke-static {v3, v5}, LGCamAux;->addUniqueSorted(Ljava/util/TreeSet;F)V

    invoke-static {v4, v5}, LGCamAux;->addUniqueSorted(Ljava/util/TreeSet;F)V

    const/high16 v5, 0x41f00000    # 30.0f

    invoke-static {v3, v5}, LGCamAux;->addUniqueSorted(Ljava/util/TreeSet;F)V

    invoke-static {v4, v5}, LGCamAux;->addUniqueSorted(Ljava/util/TreeSet;F)V

    const/high16 v5, 0x42480000    # 50.0f

    invoke-static {v4, v5}, LGCamAux;->addUniqueSorted(Ljava/util/TreeSet;F)V

    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5, v3}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6, v4}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    const/high16 v7, -0x40800000    # -1.0f

    invoke-static {v2, v5, v6, v7}, LGCamAux;->cloneWithPills(Lkou;Ljava/util/List;Ljava/util/List;F)Lkou;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto/16 :goto_0

    :cond_a
    return-object v0
.end method

.method private static copySmallPills(Ljava/util/TreeSet;Ljava/util/List;)V
    .locals 3

    if-nez p1, :cond_0

    return-void

    :cond_0
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_1
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Float;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v1

    const/high16 v2, 0x40100000    # 2.25f

    cmpg-float v1, v1, v2

    if-gtz v1, :cond_1

    invoke-virtual {p0, v0}, Ljava/util/TreeSet;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_2
    return-void
.end method

.method private static copyBelowOrEqual(Ljava/util/TreeSet;Ljava/util/List;)V
    .locals 3

    if-nez p1, :cond_0

    return-void

    :cond_0
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_1
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Float;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v1

    const/high16 v2, 0x40a00000    # 5.0f

    cmpg-float v1, v1, v2

    if-gtz v1, :cond_1

    invoke-virtual {p0, v0}, Ljava/util/TreeSet;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_2
    return-void
.end method

.method private static cloneWithPills(Lkou;Ljava/util/List;Ljava/util/List;F)Lkou;
    .locals 2

    invoke-virtual {p0}, Labop;->q()Labok;

    move-result-object p0

    invoke-virtual {p0}, Labok;->n()V

    iget-object v0, p0, Labok;->b:Labop;

    check-cast v0, Lkou;

    sget-object v1, Laboi;->a:Laboi;

    iput-object v1, v0, Lkou;->d:Labou;

    invoke-virtual {p0, p1}, Labok;->w(Ljava/lang/Iterable;)V

    invoke-virtual {p0}, Labok;->n()V

    iget-object p1, p0, Labok;->b:Labop;

    check-cast p1, Lkou;

    iput-object v1, p1, Lkou;->e:Labou;

    invoke-virtual {p0, p2}, Labok;->v(Ljava/lang/Iterable;)V

    const/4 p2, 0x0

    cmpl-float p2, p3, p2

    if-lez p2, :cond_0

    invoke-virtual {p0}, Labok;->n()V

    iget-object p2, p0, Labok;->b:Labop;

    check-cast p2, Lkou;

    iput p3, p2, Lkou;->g:F

    iget v0, p2, Lkou;->a:I

    or-int/lit8 v0, v0, 0x8

    iput v0, p2, Lkou;->a:I

    :cond_0
    invoke-virtual {p0}, Labok;->i()Labop;

    move-result-object p0

    check-cast p0, Lkou;

    return-object p0
.end method

.method public static safeFirstResolution(Ljava/util/List;)Luwu;
    .locals 1

    if-eqz p0, :cond_0

    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    invoke-interface {p0, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Luwu;

    return-object p0

    :cond_0
    sget-object p0, Luwu;->i:Luwu;

    return-object p0
.end method

.method private static hasHardware10BitHDR()Z
    .locals 9

    const/4 v0, 0x0

    sget-object v1, LGCamAux;->appContext:Landroid/content/Context;

    if-nez v1, :cond_0

    return v0

    :cond_0
    :try_start_0
    const-string v2, "camera"

    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/hardware/camera2/CameraManager;

    if-nez v1, :cond_1

    return v0

    :cond_1
    invoke-static {v1}, LGCamAux;->discoverAllCameraIds(Landroid/hardware/camera2/CameraManager;)[Ljava/lang/String;

    move-result-object v2

    array-length v3, v2

    const/4 v4, 0x0

    :goto_0
    if-ge v4, v3, :cond_5

    aget-object v5, v2, v4

    invoke-virtual {v1, v5}, Landroid/hardware/camera2/CameraManager;->getCameraCharacteristics(Ljava/lang/String;)Landroid/hardware/camera2/CameraCharacteristics;

    move-result-object v5

    sget-object v6, Landroid/hardware/camera2/CameraCharacteristics;->REQUEST_AVAILABLE_CAPABILITIES:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {v5, v6}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [I

    if-eqz v5, :cond_4

    array-length v6, v5

    const/4 v7, 0x0

    :goto_1
    if-ge v7, v6, :cond_4

    aget v8, v5, v7
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/16 v0, 0x12

    if-ne v8, v0, :cond_2

    const/4 v0, 0x1

    return v0

    :cond_2
    const/4 v0, 0x0

    add-int/lit8 v7, v7, 0x1

    goto :goto_1

    :cond_4
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :catchall_0
    :cond_5
    return v0
.end method

.method private static mapHfrToStdQuality(I)I
    .locals 0

    packed-switch p0, :pswitch_data_0

    const/4 p0, -0x1

    return p0

    :pswitch_0
    const/4 p0, 0x4

    return p0

    :pswitch_1
    const/4 p0, 0x5

    return p0

    :pswitch_2
    const/4 p0, 0x6

    return p0

    :pswitch_3
    const/16 p0, 0x8

    return p0

    :pswitch_data_0
    .packed-switch 0x7d2
        :pswitch_0
        :pswitch_1
        :pswitch_2
        :pswitch_3
    .end packed-switch
.end method

.method public static resolveExactVideoFpsRange(Luws;Landroid/util/Range;Lvkn;)Landroid/util/Range;
    .locals 9

    if-eqz p0, :cond_8

    if-nez p2, :cond_0

    goto :goto_3

    :cond_0
    sget-object v0, Luws;->a:Luws;

    if-ne p0, v0, :cond_1

    return-object p1

    :cond_1
    iget v0, p0, Luws;->k:I

    :try_start_0
    sget-object v1, Landroid/hardware/camera2/CameraCharacteristics;->CONTROL_AE_AVAILABLE_TARGET_FPS_RANGES:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-interface {p2, v1}, Lvkn;->n(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, [Landroid/util/Range;

    if-eqz p2, :cond_8

    const/4 v1, 0x0

    const/4 v2, -0x1

    const/4 v3, 0x0

    array-length v4, p2

    :goto_0
    if-ge v3, v4, :cond_6

    aget-object v5, p2, v3

    if-eqz v5, :cond_5

    invoke-virtual {v5}, Landroid/util/Range;->getUpper()Ljava/lang/Comparable;

    move-result-object v6

    check-cast v6, Ljava/lang/Integer;

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6

    invoke-virtual {v5}, Landroid/util/Range;->getLower()Ljava/lang/Comparable;

    move-result-object v7

    check-cast v7, Ljava/lang/Integer;

    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v7

    if-ne v6, v0, :cond_4

    if-ne v7, v0, :cond_2

    return-object v5

    :cond_2
    if-gt v7, v0, :cond_4

    if-le v7, v2, :cond_4

    move v2, v7

    move-object v1, v5

    :cond_4
    :cond_5
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_6
    if-eqz v1, :cond_8

    return-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_8
    :goto_3
    return-object p1
.end method

.method public static resolveExactPreviewFpsRange(Luws;Landroid/util/Range;Lvkn;)Landroid/util/Range;
    .locals 2

    if-eqz p0, :cond_3

    if-nez p2, :cond_0

    goto :goto_0

    :cond_0
    sget-object v0, Luws;->a:Luws;

    if-ne p0, v0, :cond_1

    return-object p1

    :cond_1
    iget v0, p0, Luws;->k:I

    const/16 v1, 0x78

    if-lt v0, v1, :cond_2

    return-object p1

    :cond_2
    invoke-static {p0, p1, p2}, LGCamAux;->resolveExactVideoFpsRange(Luws;Landroid/util/Range;Lvkn;)Landroid/util/Range;

    move-result-object p0

    return-object p0

    :cond_3
    :goto_0
    return-object p1
.end method

.method public static hasProfileOrStdFallback(II)Z
    .locals 3

    const/4 v0, 0x0

    :try_start_0
    invoke-static {p0, p1}, Landroid/media/CamcorderProfile;->hasProfile(II)Z

    move-result v1

    if-eqz v1, :cond_0

    return v1

    :cond_0
    invoke-static {p1}, LGCamAux;->mapHfrToStdQuality(I)I

    move-result v1

    if-ltz v1, :cond_2

    invoke-static {p0, v1}, Landroid/media/CamcorderProfile;->hasProfile(II)Z

    move-result v2

    if-eqz v2, :cond_1

    return v2

    :cond_1
    const/4 v2, 0x1

    invoke-static {p0, v2}, Landroid/media/CamcorderProfile;->hasProfile(II)Z

    move-result v2

    if-eqz v2, :cond_2

    return v2

    :cond_2
    const/4 v2, 0x2

    if-lt p0, v2, :cond_5

    invoke-static {v0, p1}, Landroid/media/CamcorderProfile;->hasProfile(II)Z

    move-result p0

    if-eqz p0, :cond_3

    return p0

    :cond_3
    if-ltz v1, :cond_4

    invoke-static {v0, v1}, Landroid/media/CamcorderProfile;->hasProfile(II)Z

    move-result p0

    if-eqz p0, :cond_4

    return p0

    :cond_4
    const/4 p0, 0x1

    invoke-static {v0, p0}, Landroid/media/CamcorderProfile;->hasProfile(II)Z

    move-result p0

    return p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_5
    return v0
.end method

.method public static getCamcorderProfileFallback(II)Landroid/media/CamcorderProfile;
    .locals 3

    const/4 v0, 0x0

    :try_start_0
    invoke-static {p0, p1}, Landroid/media/CamcorderProfile;->hasProfile(II)Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-static {p0, p1}, Landroid/media/CamcorderProfile;->get(II)Landroid/media/CamcorderProfile;

    move-result-object p0

    return-object p0

    :cond_0
    invoke-static {p1}, LGCamAux;->mapHfrToStdQuality(I)I

    move-result v1

    if-ltz v1, :cond_2

    invoke-static {p0, v1}, Landroid/media/CamcorderProfile;->hasProfile(II)Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-static {p0, v1}, Landroid/media/CamcorderProfile;->get(II)Landroid/media/CamcorderProfile;

    move-result-object p0

    return-object p0

    :cond_1
    const/4 v2, 0x1

    invoke-static {p0, v2}, Landroid/media/CamcorderProfile;->hasProfile(II)Z

    move-result v2

    if-eqz v2, :cond_2

    const/4 v1, 0x1

    invoke-static {p0, v1}, Landroid/media/CamcorderProfile;->get(II)Landroid/media/CamcorderProfile;

    move-result-object p0

    return-object p0

    :cond_2
    # Universal quality fallback on p0 itself before crossing to main camera 0 (prevents Selfie 4K crash when Front lacks QUALITY_2160P)
    const/16 v2, 0xd

    if-ne p1, v2, :cond_2b

    const/16 v2, 0x8

    invoke-static {p0, v2}, Landroid/media/CamcorderProfile;->hasProfile(II)Z

    move-result v2

    if-eqz v2, :cond_2b

    const/16 v2, 0x8

    invoke-static {p0, v2}, Landroid/media/CamcorderProfile;->get(II)Landroid/media/CamcorderProfile;

    move-result-object p0

    return-object p0

    :cond_2b
    const/4 v2, 0x6

    invoke-static {p0, v2}, Landroid/media/CamcorderProfile;->hasProfile(II)Z

    move-result v2

    if-eqz v2, :cond_2c

    const/4 v2, 0x6

    invoke-static {p0, v2}, Landroid/media/CamcorderProfile;->get(II)Landroid/media/CamcorderProfile;

    move-result-object p0

    return-object p0

    :cond_2c
    const/4 v2, 0x5

    invoke-static {p0, v2}, Landroid/media/CamcorderProfile;->hasProfile(II)Z

    move-result v2

    if-eqz v2, :cond_2d

    const/4 v2, 0x5

    invoke-static {p0, v2}, Landroid/media/CamcorderProfile;->get(II)Landroid/media/CamcorderProfile;

    move-result-object p0

    return-object p0

    :cond_2d
    const/4 v2, 0x4

    invoke-static {p0, v2}, Landroid/media/CamcorderProfile;->hasProfile(II)Z

    move-result v2

    if-eqz v2, :cond_2e

    const/4 v2, 0x4

    invoke-static {p0, v2}, Landroid/media/CamcorderProfile;->get(II)Landroid/media/CamcorderProfile;

    move-result-object p0

    return-object p0

    :cond_2e
    const/4 v2, 0x1

    invoke-static {p0, v2}, Landroid/media/CamcorderProfile;->hasProfile(II)Z

    move-result v2

    if-eqz v2, :cond_2f

    const/4 v2, 0x1

    invoke-static {p0, v2}, Landroid/media/CamcorderProfile;->get(II)Landroid/media/CamcorderProfile;

    move-result-object p0

    return-object p0

    :cond_2f
    if-eqz p0, :cond_5

    invoke-static {v0, p1}, Landroid/media/CamcorderProfile;->hasProfile(II)Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-static {v0, p1}, Landroid/media/CamcorderProfile;->get(II)Landroid/media/CamcorderProfile;

    move-result-object p0

    return-object p0

    :cond_3
    if-ltz v1, :cond_4

    invoke-static {v0, v1}, Landroid/media/CamcorderProfile;->hasProfile(II)Z

    move-result v2

    if-eqz v2, :cond_4

    invoke-static {v0, v1}, Landroid/media/CamcorderProfile;->get(II)Landroid/media/CamcorderProfile;

    move-result-object p0

    return-object p0

    :cond_4
    const/4 v1, 0x1

    invoke-static {v0, v1}, Landroid/media/CamcorderProfile;->hasProfile(II)Z

    move-result v2

    if-eqz v2, :cond_5

    invoke-static {v0, v1}, Landroid/media/CamcorderProfile;->get(II)Landroid/media/CamcorderProfile;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    :catchall_0
    :cond_5
    const/4 v1, 0x1

    invoke-static {v0, v1}, Landroid/media/CamcorderProfile;->hasProfile(II)Z

    move-result v2

    if-eqz v2, :cond_6

    invoke-static {v0, v1}, Landroid/media/CamcorderProfile;->get(II)Landroid/media/CamcorderProfile;

    move-result-object p0

    return-object p0

    :cond_6
    invoke-static {p0, p1}, Landroid/media/CamcorderProfile;->get(II)Landroid/media/CamcorderProfile;

    move-result-object p0

    return-object p0
.end method

.method public static setActiveOxy(Ljava/lang/Object;)V
    .locals 1

    if-eqz p0, :cond_0

    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, LGCamAux;->activeOxy:Ljava/lang/ref/WeakReference;

    :cond_0
    return-void
.end method

.method public static isFrontVideo720p()Z
    .locals 4

    const/4 v0, 0x0

    :try_start_0
    sget-object v1, LGCamAux;->appContext:Landroid/content/Context;

    if-nez v1, :cond_0

    return v0

    :cond_0
    const-string v2, "gcam_aux_prefs"

    invoke-virtual {v1, v2, v0}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "aux_front_video_res"

    const/16 v3, 0x438

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/16 v2, 0x2d0

    if-ne v1, v2, :cond_1

    const/4 v0, 0x1

    :cond_1
    return v0

    :catchall_0
    return v0
.end method

.method public static onFrontVideoResClicked(Lpsm;)V
    .locals 5

    if-nez p0, :cond_0

    return-void

    :cond_0
    :try_start_0
    sget-object v0, LGCamAux;->appContext:Landroid/content/Context;

    if-nez v0, :cond_1

    return-void

    :cond_1
    const-string v1, "gcam_aux_prefs"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "aux_front_video_res"

    const/16 v3, 0x438

    invoke-interface {v0, v1, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v4

    sget-object v2, Lpsm;->aS:Lpsm;

    if-ne p0, v2, :cond_2

    const/16 v3, 0x2d0

    goto :goto_0

    :cond_2
    sget-object v2, Lpsm;->G:Lpsm;

    if-ne p0, v2, :cond_3

    const/16 v3, 0x870

    :cond_3
    :goto_0
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0, v1, v3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    const/16 p0, 0x2d0

    if-eq v4, v3, :cond_5

    if-eq v4, p0, :cond_4

    if-ne v3, p0, :cond_5

    :cond_4
    sget-object p0, LGCamAux;->activeOxy:Ljava/lang/ref/WeakReference;

    if-eqz p0, :cond_5

    invoke-virtual {p0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p0

    instance-of v0, p0, Loxy;

    if-eqz v0, :cond_5

    check-cast p0, Loxy;

    sget-object v0, Ljfv;->e:Ljfv;

    invoke-virtual {p0, v0}, Loxy;->e(Ljfv;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_5
    return-void
.end method

.method public static hasHardware120Fps()Z
    .locals 10

    sget v0, LGCamAux;->cachedHas120Fps:I

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-ltz v0, :cond_1

    if-ne v0, v2, :cond_0

    move v1, v2

    :cond_0
    return v1

    :cond_1
    :try_start_0
    sget-object v0, LGCamAux;->appContext:Landroid/content/Context;

    if-nez v0, :cond_2

    return v1

    :cond_2
    const-string v3, "camera"

    invoke-virtual {v0, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/camera2/CameraManager;

    if-nez v0, :cond_3

    return v1

    :cond_3
    invoke-static {v0}, LGCamAux;->discoverAllCameraIds(Landroid/hardware/camera2/CameraManager;)[Ljava/lang/String;

    move-result-object v3

    array-length v4, v3

    const/4 v5, 0x0

    :goto_0
    if-ge v5, v4, :cond_9

    aget-object v6, v3, v5

    invoke-virtual {v0, v6}, Landroid/hardware/camera2/CameraManager;->getCameraCharacteristics(Ljava/lang/String;)Landroid/hardware/camera2/CameraCharacteristics;

    move-result-object v6

    sget-object v7, Landroid/hardware/camera2/CameraCharacteristics;->LENS_FACING:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {v6, v7}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Integer;

    if-eqz v7, :cond_8

    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v7

    if-ne v7, v2, :cond_8

    sget-object v7, Landroid/hardware/camera2/CameraCharacteristics;->CONTROL_AE_AVAILABLE_TARGET_FPS_RANGES:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {v6, v7}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, [Landroid/util/Range;

    if-eqz v7, :cond_6

    array-length v8, v7

    const/4 v9, 0x0

    :goto_1
    if-ge v9, v8, :cond_6

    aget-object v1, v7, v9

    if-eqz v1, :cond_5

    invoke-virtual {v1}, Landroid/util/Range;->getUpper()Ljava/lang/Comparable;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    const/16 v7, 0x78

    if-lt v1, v7, :cond_4

    sput v2, LGCamAux;->cachedHas120Fps:I

    return v2

    :cond_4
    sget-object v7, Landroid/hardware/camera2/CameraCharacteristics;->CONTROL_AE_AVAILABLE_TARGET_FPS_RANGES:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {v6, v7}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, [Landroid/util/Range;

    :cond_5
    add-int/lit8 v9, v9, 0x1

    goto :goto_1

    :cond_6
    sget-object v1, Landroid/hardware/camera2/CameraCharacteristics;->SCALER_STREAM_CONFIGURATION_MAP:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {v6, v1}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/hardware/camera2/params/StreamConfigurationMap;

    if-eqz v1, :cond_7

    new-instance v6, Landroid/util/Size;

    const/16 v7, 0x780

    const/16 v8, 0x438

    invoke-direct {v6, v7, v8}, Landroid/util/Size;-><init>(II)V

    invoke-virtual {v1, v6}, Landroid/hardware/camera2/params/StreamConfigurationMap;->getHighSpeedVideoFpsRangesFor(Landroid/util/Size;)[Landroid/util/Range;

    move-result-object v1

    if-eqz v1, :cond_7

    array-length v1, v1

    if-lez v1, :cond_7

    sput v2, LGCamAux;->cachedHas120Fps:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return v2

    :cond_7
    const/4 v1, 0x0

    :cond_8
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    :catchall_0
    :cond_9
    const/4 v0, 0x0

    sput v0, LGCamAux;->cachedHas120Fps:I

    return v0
.end method

.method public static adjustVideoFpsMenu(Lyuu;Luwu;Lvky;)Lyuu;
    .locals 2

    if-nez p0, :cond_0

    return-object p0

    :cond_0
    :try_start_0
    sget-object v0, Lvky;->a:Lvky;

    if-ne p2, v0, :cond_1

    sget-object p1, Luws;->c:Luws;

    sget-object p2, Luws;->d:Luws;

    invoke-static {p1, p2}, Lyuu;->m(Ljava/lang/Object;Ljava/lang/Object;)Lyuu;

    move-result-object p0

    return-object p0

    :cond_1
    if-eqz p1, :cond_3

    invoke-virtual {p1}, Luwu;->d()Z

    move-result p1

    if-eqz p1, :cond_3

    invoke-static {}, LGCamAux;->hasHardware120Fps()Z

    move-result p1

    if-eqz p1, :cond_2

    sget-object p1, Luws;->k:Luws;

    invoke-virtual {p0, p1}, Lyuu;->contains(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_2

    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2, p0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-interface {p2, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-static {p2}, Lyuu;->j(Ljava/util/Collection;)Lyuu;

    move-result-object p0

    :cond_2
    return-object p0

    :cond_3
    sget-object p1, Luws;->k:Luws;

    invoke-virtual {p0, p1}, Lyuu;->contains(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_4

    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2, p0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-interface {p2, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    invoke-static {p2}, Lyuu;->j(Ljava/util/Collection;)Lyuu;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_4
    return-object p0
.end method

.method public static syncVideoFacingFps(Lvky;Ljoc;Ljod;)V
    .locals 5

    if-eqz p0, :cond_6

    if-eqz p1, :cond_6

    if-nez p2, :cond_0

    goto/16 :goto_2

    :cond_0
    const/4 v0, 0x1

    sput-boolean v0, LGCamAux;->isVideoModeActive:Z

    sget-object v1, Lvky;->a:Lvky;

    if-ne p0, v1, :cond_face_vback

    goto :goto_face_vset

    :cond_face_vback
    const/4 v0, 0x0

    :goto_face_vset
    invoke-static {v0}, LGCamAux;->updateLastFacingFront(Z)V

    :try_start_0
    sget-object v0, LGCamAux;->appContext:Landroid/content/Context;

    if-nez v0, :cond_1

    return-void

    :cond_1
    const-string v1, "gcam_aux_prefs"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "last_video_facing"

    const/4 v2, -0x1

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    sget-object v4, Lvky;->a:Lvky;

    if-ne p0, v4, :cond_4

    const/4 p0, 0x1

    if-ne v2, p0, :cond_2

    invoke-virtual {p1}, Luwk;->d()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Luws;

    invoke-virtual {p0}, Luws;->name()Ljava/lang/String;

    move-result-object p0

    const-string v2, "rear_fps_1080"

    invoke-interface {v3, v2, p0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    invoke-virtual {p2}, Luwk;->d()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Luws;

    invoke-virtual {p0}, Luws;->name()Ljava/lang/String;

    move-result-object p0

    const-string v2, "rear_fps_4k"

    invoke-interface {v3, v2, p0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    :cond_2
    const/4 p0, 0x0

    invoke-interface {v3, v1, p0}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    invoke-interface {v3}, Landroid/content/SharedPreferences$Editor;->apply()V

    const-string p0, "front_fps_1080_v2_init"

    const/4 v1, 0x0

    invoke-interface {v0, p0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    const-string v1, "FPS_60"

    if-nez v2, :cond_f1080_ok

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    const/4 v4, 0x1

    invoke-interface {v2, p0, v4}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    const-string p0, "front_fps_1080"

    invoke-interface {v2, p0, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->apply()V

    :cond_f1080_ok
    const-string p0, "front_fps_1080"

    invoke-interface {v0, p0, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Luws;->d(Ljava/lang/String;)Luws;

    move-result-object p0

    invoke-virtual {p1}, Luwk;->d()Ljava/lang/Object;

    move-result-object v1

    if-eq v1, p0, :cond_3

    invoke-virtual {p1, p0}, Luwk;->a(Ljava/lang/Object;)V

    :cond_3
    const-string p0, "front_fps_4k"

    const-string p1, "FPS_30"

    invoke-interface {v0, p0, p1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Luws;->d(Ljava/lang/String;)Luws;

    move-result-object p0

    invoke-virtual {p2}, Luwk;->d()Ljava/lang/Object;

    move-result-object p1

    if-eq p1, p0, :cond_6

    invoke-virtual {p2, p0}, Luwk;->a(Ljava/lang/Object;)V

    return-void

    :cond_4
    if-nez v2, :cond_5

    invoke-virtual {p1}, Luwk;->d()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Luws;

    invoke-virtual {p0}, Luws;->name()Ljava/lang/String;

    move-result-object p0

    const-string v2, "front_fps_1080"

    invoke-interface {v3, v2, p0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    invoke-virtual {p2}, Luwk;->d()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Luws;

    invoke-virtual {p0}, Luws;->name()Ljava/lang/String;

    move-result-object p0

    const-string v2, "front_fps_4k"

    invoke-interface {v3, v2, p0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    const-string p0, "rear_fps_1080"

    const-string v2, "FPS_30"

    invoke-interface {v0, p0, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Luws;->d(Ljava/lang/String;)Luws;

    move-result-object p0

    invoke-virtual {p1}, Luwk;->d()Ljava/lang/Object;

    move-result-object v4

    if-eq v4, p0, :cond_5

    invoke-virtual {p1, p0}, Luwk;->a(Ljava/lang/Object;)V

    const-string p0, "rear_fps_4k"

    invoke-interface {v0, p0, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Luws;->d(Ljava/lang/String;)Luws;

    move-result-object p0

    invoke-virtual {p2}, Luwk;->d()Ljava/lang/Object;

    move-result-object p1

    if-eq p1, p0, :cond_5

    invoke-virtual {p2, p0}, Luwk;->a(Ljava/lang/Object;)V

    :cond_5
    const/4 p0, 0x1

    invoke-interface {v3, v1, p0}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    invoke-interface {v3}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_6
    :goto_2
    return-void
.end method

.method public static setVideoModeActive(Z)V
    .locals 0

    sput-boolean p0, LGCamAux;->isVideoModeActive:Z

    return-void
.end method

.method public static isVideoModeActive()Z
    .locals 1

    sget-boolean v0, LGCamAux;->isVideoModeActive:Z

    return v0
.end method

.method public static hasMacroAfSupport()Z
    .locals 6

    sget v0, LGCamAux;->cachedMacroAfSupported:I

    const/4 v1, 0x1

    const/4 v2, 0x2

    if-ne v0, v2, :cond_0

    return v1

    :cond_0
    const/4 v3, 0x0

    if-ne v0, v1, :cond_1

    return v3

    :cond_1
    :try_start_0
    sget-object v0, LGCamAux;->appContext:Landroid/content/Context;

    if-eqz v0, :cond_4

    const-string v4, "camera"

    invoke-virtual {v0, v4}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/camera2/CameraManager;

    if-eqz v0, :cond_4

    const-string v4, "0"

    invoke-virtual {v0, v4}, Landroid/hardware/camera2/CameraManager;->getCameraCharacteristics(Ljava/lang/String;)Landroid/hardware/camera2/CameraCharacteristics;

    move-result-object v0

    sget-object v4, Landroid/hardware/camera2/CameraCharacteristics;->CONTROL_AF_AVAILABLE_MODES:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {v0, v4}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [I

    if-eqz v0, :cond_4

    array-length v4, v0

    move v5, v3

    :goto_0
    if-ge v5, v4, :cond_3

    aget v3, v0, v5

    if-ne v3, v2, :cond_2

    sput v2, LGCamAux;->cachedMacroAfSupported:I

    return v1

    :cond_2
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    :cond_3
    const/4 v3, 0x0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_4
    sput v1, LGCamAux;->cachedMacroAfSupported:I

    return v3
.end method

.method public static macroBoolToCaptureParam(Ljava/lang/Object;)Lpjn;
    .locals 3

    const/4 v0, 0x0

    instance-of v1, p0, Ljava/lang/Boolean;

    if-eqz v1, :cond_bool_done

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    goto :cond_0

    :cond_bool_done
    instance-of v1, p0, Ljava/lang/Number;

    if-eqz v1, :cond_num_done

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    const/4 v1, 0x2

    if-ne p0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_check

    :cond_num_done
    instance-of v1, p0, Lrwr;

    if-eqz v1, :cond_0

    sget-object v1, Lrwr;->c:Lrwr;

    if-ne p0, v1, :cond_0

    const/4 v0, 0x1

    :cond_0
    :goto_check
    sput-boolean v0, LGCamAux;->isMacroActive:Z

    invoke-static {}, LGCamAux;->hasMacroAfSupport()Z

    move-result p0

    if-nez p0, :cond_1

    new-instance p0, Lpjn;

    sget-object v0, Lyzf;->a:Lyzf;

    invoke-direct {p0, v0}, Lpjn;-><init>(Ljava/util/Set;)V

    return-object p0

    :cond_1
    if-eqz v0, :cond_2

    const/4 p0, 0x2

    goto :goto_0

    :cond_2
    sget-boolean p0, LGCamAux;->isVideoModeActive:Z

    if-eqz p0, :cond_3

    const/4 p0, 0x3

    goto :goto_0

    :cond_3
    const/4 p0, 0x4

    :goto_0
    new-instance v0, Lvex;

    sget-object v1, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AF_MODE:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-direct {v0, v1, p0}, Lvex;-><init>(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    invoke-static {v0}, Ljava/util/Collections;->singleton(Ljava/lang/Object;)Ljava/util/Set;

    move-result-object p0

    new-instance v0, Lpjn;

    invoke-direct {v0, p0}, Lpjn;-><init>(Ljava/util/Set;)V

    return-object v0
.end method

.method public static getExtraZoomFactor()F
    .locals 4

    sget v0, LGCamAux;->lastHwMax:F

    const/high16 v1, 0x3f800000    # 1.0f

    cmpg-float v2, v0, v1

    if-gez v2, :cond_0

    const/high16 v0, 0x41200000    # 10.0f

    :cond_0
    sget v2, LGCamAux;->lastRequestedZoom:F

    const v3, 0x3f8147ae    # 1.01f

    mul-float/2addr v3, v0

    cmpg-float v3, v2, v3

    if-gtz v3, :cond_1

    return v1

    :cond_1
    div-float/2addr v2, v0

    const/high16 v0, 0x41200000    # 10.0f

    cmpl-float v1, v2, v0

    if-lez v1, :cond_2

    return v0

    :cond_2
    return v2
.end method

.method public static scaleExtraVideoZoomMatrix([F)V
    .locals 5

    if-nez p0, :cond_0

    return-void

    :cond_0
    invoke-static {}, LGCamAux;->getExtraZoomFactor()F

    move-result v0

    const v1, 0x3f8147ae    # 1.01f

    cmpg-float v1, v0, v1

    if-gtz v1, :cond_1

    return-void

    :cond_1
    const/high16 v1, 0x3f800000    # 1.0f

    div-float v0, v1, v0

    const/4 v2, 0x0

    const/high16 v3, 0x3f000000    # 0.5f

    const/4 v4, 0x0

    invoke-static {p0, v2, v3, v3, v4}, Landroid/opengl/Matrix;->translateM([FIFFF)V

    invoke-static {p0, v2, v0, v0, v1}, Landroid/opengl/Matrix;->scaleM([FIFFF)V

    const/high16 v0, -0x41000000    # -0.5f

    invoke-static {p0, v2, v0, v0, v4}, Landroid/opengl/Matrix;->translateM([FIFFF)V

    return-void
.end method

.method public static cropBufferFlingerRect(Landroid/hardware/HardwareBuffer;Landroid/graphics/Rect;)Landroid/graphics/Rect;
    .locals 5

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    sput-wide v0, LGCamAux;->lastBufferFlingerMs:J

    if-nez p1, :cond_0

    return-object p1

    :cond_0
    invoke-static {}, LGCamAux;->getExtraZoomFactor()F

    move-result v0

    const v1, 0x3f8147ae    # 1.01f

    cmpg-float v1, v0, v1

    if-gtz v1, :cond_1

    return-object p1

    :cond_1
    invoke-virtual {p1}, Landroid/graphics/Rect;->width()I

    move-result v1

    invoke-virtual {p1}, Landroid/graphics/Rect;->height()I

    move-result v2

    const/4 v3, 0x4

    if-le v1, v3, :cond_3

    if-gt v2, v3, :cond_2

    goto :goto_0

    :cond_2
    int-to-float v1, v1

    div-float/2addr v1, v0

    float-to-int v1, v1

    invoke-static {v3, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    int-to-float v2, v2

    div-float/2addr v2, v0

    float-to-int v0, v2

    invoke-static {v3, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    invoke-virtual {p1}, Landroid/graphics/Rect;->centerX()I

    move-result v2

    invoke-virtual {p1}, Landroid/graphics/Rect;->centerY()I

    move-result v3

    div-int/lit8 v1, v1, 0x2

    div-int/lit8 v0, v0, 0x2

    new-instance v4, Landroid/graphics/Rect;

    sub-int p0, v2, v1

    iget v2, p1, Landroid/graphics/Rect;->left:I

    invoke-static {v2, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    sub-int v2, v3, v0

    iget v3, p1, Landroid/graphics/Rect;->top:I

    invoke-static {v3, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    invoke-virtual {p1}, Landroid/graphics/Rect;->centerX()I

    move-result v3

    add-int/2addr v3, v1

    iget v1, p1, Landroid/graphics/Rect;->right:I

    invoke-static {v1, v3}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-virtual {p1}, Landroid/graphics/Rect;->centerY()I

    move-result v3

    add-int/2addr v3, v0

    iget p1, p1, Landroid/graphics/Rect;->bottom:I

    invoke-static {p1, v3}, Ljava/lang/Math;->min(II)I

    move-result p1

    invoke-direct {v4, p0, v2, v1, p1}, Landroid/graphics/Rect;-><init>(IIII)V

    return-object v4

    :cond_3
    :goto_0
    return-object p1
.end method

.method public static registerPreviewSurfaceView(Landroid/view/SurfaceView;)V
    .locals 1

    if-eqz p0, :cond_0

    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, LGCamAux;->previewSurfaceViewRef:Ljava/lang/ref/WeakReference;

    invoke-static {}, LGCamAux;->applySurfaceViewExtraZoom()V

    :cond_0
    return-void
.end method

.method public static applySurfaceViewExtraZoom()V
    .locals 5

    :try_start_0
    sget-object v0, LGCamAux;->previewSurfaceViewRef:Ljava/lang/ref/WeakReference;

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/SurfaceView;

    if-nez v0, :cond_1

    return-void

    :cond_1
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    sget-wide v3, LGCamAux;->lastBufferFlingerMs:J

    sub-long/2addr v1, v3

    const-wide/16 v3, 0x190

    cmp-long v1, v1, v3

    if-gez v1, :cond_2

    const/high16 v1, 0x3f800000    # 1.0f

    goto :goto_0

    :cond_2
    invoke-static {}, LGCamAux;->getExtraZoomFactor()F

    move-result v1

    :goto_0
    invoke-virtual {v0}, Landroid/view/SurfaceView;->getScaleX()F

    move-result v2

    sub-float/2addr v2, v1

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v2

    const v3, 0x3b83126f    # 0.004f

    cmpl-float v2, v2, v3

    if-lez v2, :cond_3

    new-instance v2, LGCamAuxSurfaceZoomRunnable;

    invoke-direct {v2, v0, v1}, LGCamAuxSurfaceZoomRunnable;-><init>(Landroid/view/SurfaceView;F)V

    invoke-virtual {v0, v2}, Landroid/view/SurfaceView;->post(Ljava/lang/Runnable;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_3
    return-void
.end method

.method public static updateLastFacingFront(Z)V
    .locals 1

    sget-boolean v0, LGCamAux;->lastFacingIsFront:Z

    if-eq v0, p0, :cond_0

    sput-boolean p0, LGCamAux;->lastFacingIsFront:Z

    invoke-static {}, LGCamAuxPostProc;->updateSelfieHdPillUi()V

    :cond_0
    return-void
.end method

.method public static loadAuxPrefs(Landroid/content/Context;)V
    .locals 3

    if-nez p0, :cond_0

    return-void

    :cond_0
    :try_start_0
    sget-object v0, LGCamAux;->appContext:Landroid/content/Context;

    if-nez v0, :cond_1

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_1

    sput-object v0, LGCamAux;->appContext:Landroid/content/Context;

    :cond_1
    const-string v0, "gcam_aux_prefs"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    if-eqz p0, :cond_2

    const-string v0, "selfie_hd_enabled"

    const/4 v2, 0x0

    invoke-interface {p0, v0, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, LGCamAux;->selfieHdEnabled:Z

    const-string v0, "rear_res_tier"

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p0

    sput p0, LGCamAux;->rearResTier:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_2
    return-void
.end method

.method public static saveSelfieHdPref()V
    .locals 3

    :try_start_0
    sget-object v0, LGCamAux;->appContext:Landroid/content/Context;

    if-eqz v0, :cond_0

    const-string v1, "gcam_aux_prefs"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "selfie_hd_enabled"

    sget-boolean v2, LGCamAux;->selfieHdEnabled:Z

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_0
    return-void
.end method

.method public static setSelfieHdPillView(Landroid/widget/TextView;)V
    .locals 1

    if-eqz p0, :cond_0

    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, LGCamAux;->selfieHdPillRef:Ljava/lang/ref/WeakReference;

    :cond_0
    return-void
.end method

.method public static getSelfieHdPillView()Landroid/widget/TextView;
    .locals 1

    sget-object v0, LGCamAux;->selfieHdPillRef:Ljava/lang/ref/WeakReference;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public static isLastFacingFront()Z
    .locals 1

    sget-boolean v0, LGCamAux;->lastFacingIsFront:Z

    return v0
.end method

.method public static shouldShowSelfieHdPill()Z
    .locals 1

    sget-boolean v0, LGCamAux;->lastFacingIsFront:Z

    if-eqz v0, :cond_0

    sget-boolean v0, LGCamAux;->isVideoModeActive:Z

    if-nez v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public static shouldSkipResReset()Z
    .locals 1

    sget-boolean v0, LGCamAux;->lastFacingIsFront:Z

    if-nez v0, :cond_1

    sget-boolean v0, LGCamAux;->isVideoModeActive:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    return v0

    :cond_1
    :goto_0
    const/4 v0, 0x1

    return v0
.end method

.method public static onCaptureResolutionChanged(Lpsm;)V
    .locals 3

    if-nez p0, :cond_0

    return-void

    :cond_0
    sget-object v0, Lpsm;->ay:Lpsm;

    if-ne p0, v0, :cond_1

    const/4 p0, 0x2

    goto :goto_0

    :cond_1
    sget-object v0, Lpsm;->aT:Lpsm;

    if-ne p0, v0, :cond_2

    const/4 p0, 0x1

    goto :goto_0

    :cond_2
    const/4 p0, 0x0

    :goto_0
    sput p0, LGCamAux;->rearResTier:I

    :try_start_0
    sget-object v0, LGCamAux;->appContext:Landroid/content/Context;

    if-eqz v0, :cond_3

    const-string v1, "gcam_aux_prefs"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "rear_res_tier"

    invoke-interface {v0, v1, p0}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_3
    return-void
.end method

.method public static onAppModeChanged(Ltfc;)V
    .locals 2

    if-nez p0, :cond_0

    return-void

    :cond_0
    :try_start_0
    invoke-virtual {p0}, Ltfc;->name()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, LGCamAuxVideoRelay;->setModeName(Ljava/lang/String;)V

    if-eqz p0, :cond_3

    const-string v0, "VIDEO"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_2

    const-string v0, "SLOW_MOTION"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    const-string v0, "TIMELAPSE"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    const-string v0, "AMBER"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    const-string v0, "ROOSTER"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    goto :goto_1

    :cond_2
    :goto_0
    const/4 p0, 0x1

    :goto_1
    sget-boolean v0, LGCamAux;->isVideoModeActive:Z

    if-eq v0, p0, :cond_3

    sput-boolean p0, LGCamAux;->isVideoModeActive:Z

    invoke-static {}, LGCamAux;->applySurfaceViewExtraZoom()V

    invoke-static {}, LGCamAuxPostProc;->updateSelfieHdPillUi()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_3
    return-void
.end method

.method public static attachSelfieHdOverlay(Landroid/app/Activity;)V
    .locals 0

    invoke-static {p0}, LGCamAuxPostProc;->attachSelfieHdOverlay(Landroid/app/Activity;)V

    return-void
.end method

.method public static onSelfieHdPillClicked(Landroid/view/View;)V
    .locals 0

    invoke-static {p0}, LGCamAuxPostProc;->onSelfieHdPillClicked(Landroid/view/View;)V

    return-void
.end method

.method public static postProcessEncodedJpeg([BLcom/google/googlex/gcam/ShotMetadata;)[B
    .locals 0

    invoke-static {p0, p1}, LGCamAuxPostProc;->postProcessEncodedJpeg([BLcom/google/googlex/gcam/ShotMetadata;)[B

    move-result-object p0

    return-object p0
.end method

.method public static safePrefGetString(Landroid/content/SharedPreferences;Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    const/4 v0, 0x0

    if-eqz p0, :cond_3

    if-nez p1, :cond_0

    goto :goto_1

    :cond_0
    :try_start_0
    invoke-interface {p0, p1, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/ClassCastException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    return-object p0

    :catch_0
    :try_start_1
    invoke-interface {p0}, Landroid/content/SharedPreferences;->getAll()Ljava/util/Map;

    move-result-object v1

    if-eqz v1, :cond_3

    invoke-interface {v1, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    instance-of v2, v1, Ljava/lang/Boolean;

    if-eqz v2, :cond_2

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    if-eqz v1, :cond_1

    const-string v1, "1"

    goto :goto_0

    :cond_1
    const-string v1, "0"

    goto :goto_0

    :cond_2
    if-eqz v1, :cond_3

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    :goto_0
    if-eqz v1, :cond_3

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0, p1, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    return-object v1

    :catchall_1
    :cond_3
    :goto_1
    return-object v0
.end method

.method public static adjustVideoAllFpsMenu(Lyuu;Lvky;)Lyuu;
    .locals 1

    if-nez p0, :cond_0

    return-object p0

    :cond_0
    sget-object v0, Luwu;->i:Luwu;

    invoke-static {p0, v0, p1}, LGCamAux;->adjustVideoFpsMenu(Lyuu;Luwu;Lvky;)Lyuu;

    move-result-object p0

    return-object p0
.end method

.method public static isRaw10SizeSupported(Lvkn;II)Z
    .locals 3

    const/4 v0, 0x0

    if-eqz p0, :cond_2

    if-lez p1, :cond_2

    if-lez p2, :cond_2

    :try_start_0
    new-instance v1, Landroid/util/Size;

    invoke-direct {v1, p1, p2}, Landroid/util/Size;-><init>(II)V

    const/16 p1, 0x25

    invoke-interface {p0, p1}, Lvkn;->C(I)Ljava/util/List;

    move-result-object p2

    const/4 v2, 0x1

    if-eqz p2, :cond_0

    invoke-interface {p2, v1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_0

    return v2

    :cond_0
    invoke-interface {p0, p1}, Lvkn;->x(I)Ljava/util/List;

    move-result-object p0

    if-eqz p0, :cond_1

    invoke-interface {p0, v1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz p0, :cond_1

    return v2

    :catchall_0
    :cond_1
    return v0

    :cond_2
    return v0
.end method

.method public static logOutputConfig(Landroid/hardware/camera2/params/OutputConfiguration;Landroid/util/Size;Ljava/lang/String;)V
    .locals 3

    :try_start_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "OutCfg size="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " phys="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " cfg="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, "GCamAux"

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method


.method public static resolveHighSpeedCamera(Llmb;Lvkq;Luws;Luwu;)Lvkq;
    .locals 12

    if-eqz p0, :cond_ret

    if-eqz p1, :cond_ret

    if-eqz p2, :cond_ret

    if-nez p3, :cond_0

    goto/16 :goto_ret

    :cond_0
    invoke-virtual {p2}, Luws;->h()Z

    move-result v0

    if-eqz v0, :cond_1

    return-object p1

    :cond_1
    :try_start_0
    iget-object p0, p0, Llmb;->b:Ljava/lang/Object;

    check-cast p0, Lvko;

    invoke-interface {p0, p1}, Lvko;->a(Lvkq;)Lvkn;

    move-result-object v0

    if-nez v0, :cond_2

    return-object p1

    :cond_2
    invoke-interface {v0}, Lvkn;->G()Ljava/util/Set;

    move-result-object v1

    if-eqz v1, :cond_ret

    invoke-interface {v1}, Ljava/util/Set;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_3

    goto/16 :goto_ret

    :cond_3
    new-instance v2, Ljava/util/HashSet;

    invoke-direct {v2}, Ljava/util/HashSet;-><init>()V

    sget-object v3, LGCamAux;->appContext:Landroid/content/Context;

    if-eqz v3, :cond_4

    const-string v4, "camera"

    invoke-virtual {v3, v4}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/hardware/camera2/CameraManager;

    if-eqz v3, :cond_4

    invoke-virtual {v3}, Landroid/hardware/camera2/CameraManager;->getCameraIdList()[Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_4

    invoke-static {v2, v3}, Ljava/util/Collections;->addAll(Ljava/util/Collection;[Ljava/lang/Object;)Z

    :cond_4
    invoke-virtual {p3}, Luwu;->b()Landroid/util/Size;

    move-result-object p3

    iget p2, p2, Luws;->k:I

    const/4 v3, 0x0

    const/high16 v4, -0x40800000    # -1.0f

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_5
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_a

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lvkq;

    if-eqz v5, :cond_5

    iget-object v6, v5, Lvkq;->a:Ljava/lang/String;

    if-eqz v6, :cond_5

    invoke-interface {v2}, Ljava/util/Set;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_6

    invoke-interface {v2, v6}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_6

    goto :goto_0

    :cond_6
    invoke-interface {p0, v5}, Lvko;->a(Lvkq;)Lvkn;

    move-result-object v6

    if-eqz v6, :cond_5

    sget-object v7, Landroid/hardware/camera2/CameraCharacteristics;->SCALER_STREAM_CONFIGURATION_MAP:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-interface {v6, v7}, Lvkn;->n(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/hardware/camera2/params/StreamConfigurationMap;

    if-eqz v7, :cond_5

    invoke-virtual {v7, p3}, Landroid/hardware/camera2/params/StreamConfigurationMap;->getHighSpeedVideoFpsRangesFor(Landroid/util/Size;)[Landroid/util/Range;

    move-result-object v7

    if-eqz v7, :cond_5

    const/4 v8, 0x0

    array-length v9, v7

    const/4 v10, 0x0

    :goto_1
    if-ge v10, v9, :cond_8

    aget-object v11, v7, v10

    if-eqz v11, :cond_7

    invoke-virtual {v11}, Landroid/util/Range;->getUpper()Ljava/lang/Comparable;

    move-result-object v11

    check-cast v11, Ljava/lang/Integer;

    invoke-virtual {v11}, Ljava/lang/Integer;->intValue()I

    move-result v11

    if-lt v11, p2, :cond_7

    const/4 v8, 0x1

    goto :goto_2

    :cond_7
    add-int/lit8 v10, v10, 0x1

    goto :goto_1

    :cond_8
    :goto_2
    if-eqz v8, :cond_5

    const/4 v7, 0x0

    sget-object v8, Landroid/hardware/camera2/CameraCharacteristics;->LENS_INFO_AVAILABLE_FOCAL_LENGTHS:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-interface {v6, v8}, Lvkn;->n(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, [F

    if-eqz v6, :cond_9

    array-length v8, v6

    if-lez v8, :cond_9

    const/4 v7, 0x0

    aget v7, v6, v7

    :cond_9
    if-eqz v3, :cond_9_set

    cmpl-float v6, v7, v4

    if-lez v6, :cond_5

    const/high16 v6, 0x41200000    # 10.0f

    cmpg-float v6, v7, v6

    if-gez v6, :cond_5

    :cond_9_set
    move-object v3, v5

    move v4, v7

    goto :goto_0

    :cond_a
    if-eqz v3, :cond_ret

    const-string p0, "GCamAux"

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "HighSpeed phys cam="

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p3, v3, Lvkq;->a:Ljava/lang/String;

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p3, " from="

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p3, p1, Lvkq;->a:Ljava/lang/String;

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p0, p2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v3

    :catchall_0
    :cond_ret
    :goto_ret
    return-object p1
.end method


.method public static isFrontTenBitHdrSupported()Z
    .locals 10

    const/4 v0, 0x0

    :try_start_0
    sget-object v1, LGCamAux;->appContext:Landroid/content/Context;

    if-nez v1, :cond_0

    return v0

    :cond_0
    const-string v2, "camera"

    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/hardware/camera2/CameraManager;

    if-nez v1, :cond_1

    return v0

    :cond_1
    invoke-virtual {v1}, Landroid/hardware/camera2/CameraManager;->getCameraIdList()[Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_2

    return v0

    :cond_2
    array-length v3, v2

    const/4 v4, 0x0

    :goto_0
    if-ge v4, v3, :cond_5

    aget-object v5, v2, v4

    invoke-virtual {v1, v5}, Landroid/hardware/camera2/CameraManager;->getCameraCharacteristics(Ljava/lang/String;)Landroid/hardware/camera2/CameraCharacteristics;

    move-result-object v5

    sget-object v6, Landroid/hardware/camera2/CameraCharacteristics;->LENS_FACING:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {v5, v6}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Integer;

    if-eqz v6, :cond_4

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6

    if-nez v6, :cond_4

    sget-object v6, Landroid/hardware/camera2/CameraCharacteristics;->REQUEST_AVAILABLE_CAPABILITIES:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {v5, v6}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [I

    if-eqz v5, :cond_4

    const/4 v6, 0x0

    array-length v7, v5

    :goto_1
    if-ge v6, v7, :cond_4

    aget v8, v5, v6

    const/16 v9, 0x12

    if-ne v8, v9, :cond_3

    const/4 v0, 0x1

    return v0

    :cond_3
    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    :cond_4
    add-int/lit8 v4, v4, 0x1

    goto :goto_0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_5
    return v0
.end method

.method public static isHdrTenBitSupportedForFacing(Llmb;Lvky;)Z
    .locals 6

    const/4 v0, 0x0

    if-eqz p0, :cond_5

    if-nez p1, :cond_0

    goto :goto_1

    :cond_0
    :try_start_0
    sget-object v1, Lvky;->a:Lvky;

    if-ne p1, v1, :cond_1

    invoke-static {}, LGCamAux;->isFrontTenBitHdrSupported()Z

    move-result p0

    return p0

    :cond_1
    invoke-virtual {p0}, Llmb;->d()Lvkq;

    move-result-object p1

    if-nez p1, :cond_2

    return v0

    :cond_2
    iget-object p0, p0, Llmb;->b:Ljava/lang/Object;

    check-cast p0, Lvko;

    invoke-interface {p0, p1}, Lvko;->a(Lvkq;)Lvkn;

    move-result-object p0

    if-nez p0, :cond_3

    return v0

    :cond_3
    sget-object p1, Landroid/hardware/camera2/CameraCharacteristics;->REQUEST_AVAILABLE_CAPABILITIES:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-interface {p0, p1}, Lvkn;->n(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [I

    if-eqz p0, :cond_5

    array-length p1, p0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, p1, :cond_5

    aget v2, p0, v1

    const/16 v3, 0x12

    if-ne v2, v3, :cond_4

    const/4 p0, 0x1

    return p0

    :cond_4
    add-int/lit8 v1, v1, 0x1

    goto :goto_0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_5
    :goto_1
    return v0
.end method

.method public static openLegacyCameraWithRetry(I)Landroid/hardware/Camera;
    .locals 5

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_0
    const/4 v2, 0x6

    if-ge v1, v2, :cond_1

    :try_start_0
    invoke-static {p0}, Landroid/hardware/Camera;->open(I)Landroid/hardware/Camera;

    move-result-object v2
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz v2, :cond_0

    return-object v2

    :catch_0
    move-exception v0

    :cond_0
    const-wide/16 v2, 0x96

    :try_start_1
    invoke-static {v2, v3}, Ljava/lang/Thread;->sleep(J)V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_1

    :catch_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    if-eqz v0, :cond_2

    throw v0

    :cond_2
    invoke-static {p0}, Landroid/hardware/Camera;->open(I)Landroid/hardware/Camera;

    move-result-object v0

    return-object v0
.end method
