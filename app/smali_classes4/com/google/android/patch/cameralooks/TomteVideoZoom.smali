.class public final Lcom/google/android/patch/cameralooks/TomteVideoZoom;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/animation/Interpolator;


# static fields
.field private static volatile sTelephotoController:Ljava/lang/ref/WeakReference;


# instance fields
.field private final logRatio:D

.field private final span:D


# direct methods
.method private constructor <init>(D)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p1, p0, Lcom/google/android/patch/cameralooks/TomteVideoZoom;->logRatio:D

    invoke-static {p1, p2}, Ljava/lang/Math;->expm1(D)D

    move-result-wide v0

    iput-wide v0, p0, Lcom/google/android/patch/cameralooks/TomteVideoZoom;->span:D

    return-void
.end method

.method public static configure(Lknd;FFI)I
    .locals 6

    sget v0, Lcom/google/android/patch/cameralooks/TomteInitHelper;->sCurrentModeOrdinal:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    invoke-static {p1}, Ljava/lang/Float;->isFinite(F)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p2}, Ljava/lang/Float;->isFinite(F)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    cmpg-float v1, p1, v0

    if-lez v1, :cond_0

    cmpg-float v1, p2, v0

    if-lez v1, :cond_0

    cmpl-float v1, p1, p2

    if-eqz v1, :cond_0

    float-to-double v0, p2

    float-to-double v2, p1

    div-double/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->log(D)D

    move-result-wide v0

    new-instance v2, Lcom/google/android/patch/cameralooks/TomteVideoZoom;

    invoke-direct {v2, v0, v1}, Lcom/google/android/patch/cameralooks/TomteVideoZoom;-><init>(D)V

    iput-object v2, p0, Lknd;->z:Landroid/view/animation/Interpolator;

    invoke-static {v0, v1}, Ljava/lang/Math;->abs(D)D

    move-result-wide v0

    const-wide v2, 0x3fe62e42fefa39efL    # 0.6931471805599453

    div-double/2addr v0, v2

    const-wide/high16 v2, 0x4059000000000000L    # 100.0

    mul-double/2addr v0, v2

    const-wide v2, 0x4073600000000000L    # 310.0

    add-double/2addr v0, v2

    double-to-int v0, v0

    const/16 v1, 0x28a

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-static {p0, p1, p2, v0}, Lcom/google/android/patch/cameralooks/TomteVideoZoom;->firstTelephotoDuration(Lknd;FFI)I

    move-result v0

    return v0

    :cond_0
    return p3
.end method

.method private static firstTelephotoDuration(Lknd;FFI)I
    .locals 3

    invoke-static {}, Lcom/google/android/patch/cameralooks/TomteInitHelper;->isFrontCameraActive()Z

    move-result v0

    if-nez v0, :cond_2

    const/high16 v0, 0x40800000    # 4.0f

    cmpl-float v1, p1, v0

    if-ltz v1, :cond_0

    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lcom/google/android/patch/cameralooks/TomteVideoZoom;->sTelephotoController:Ljava/lang/ref/WeakReference;

    return p3

    :cond_0
    cmpl-float v1, p2, v0

    if-ltz v1, :cond_2

    const/high16 v0, 0x3fc00000    # 1.5f

    cmpl-float v1, p1, v0

    if-gtz v1, :cond_2

    const/high16 v0, 0x3f400000    # 0.75f

    cmpg-float v1, p1, v0

    if-ltz v1, :cond_2

    sget-object v2, Lcom/google/android/patch/cameralooks/TomteVideoZoom;->sTelephotoController:Ljava/lang/ref/WeakReference;

    if-eqz v2, :cond_1

    invoke-virtual {v2}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v2

    if-eq p0, v2, :cond_2

    :cond_1
    add-int/lit16 p3, p3, 0xb4

    :cond_2
    return p3
.end method

.method public static resetTelephotoRamp()V
    .locals 1

    const/4 v0, 0x0

    sput-object v0, Lcom/google/android/patch/cameralooks/TomteVideoZoom;->sTelephotoController:Ljava/lang/ref/WeakReference;

    return-void
.end method


# virtual methods
.method public getInterpolation(F)F
    .locals 5

    const v0, 0x3e4ccccd    # 0.2f

    cmpg-float v1, p1, v0

    if-gez v1, :cond_0

    mul-float/2addr p1, p1

    const/high16 v0, 0x40480000    # 3.125f

    mul-float/2addr p1, v0

    goto :goto_0

    :cond_0
    const v0, 0x3f4ccccd    # 0.8f

    cmpl-float v1, p1, v0

    if-gtz v1, :cond_1

    const/high16 v0, 0x3fa00000    # 1.25f

    mul-float/2addr p1, v0

    const/high16 v0, 0x3e000000    # 0.125f

    sub-float/2addr p1, v0

    goto :goto_0

    :cond_1
    const/high16 v0, 0x3f800000    # 1.0f

    sub-float p1, v0, p1

    mul-float/2addr p1, p1

    const/high16 v1, 0x40480000    # 3.125f

    mul-float/2addr p1, v1

    sub-float p1, v0, p1

    :goto_0
    float-to-double v0, p1

    iget-wide v2, p0, Lcom/google/android/patch/cameralooks/TomteVideoZoom;->logRatio:D

    mul-double/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->expm1(D)D

    move-result-wide v0

    iget-wide v2, p0, Lcom/google/android/patch/cameralooks/TomteVideoZoom;->span:D

    div-double/2addr v0, v2

    double-to-float v0, v0

    return v0
.end method
