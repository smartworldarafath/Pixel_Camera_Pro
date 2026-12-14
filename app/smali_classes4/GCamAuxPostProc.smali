.class public final LGCamAuxPostProc;
.super Ljava/lang/Object;


# direct methods
.method public static initPortraitCpuModels(Lksv;)V
    .locals 4

    if-nez p0, :cond_0

    return-void

    :cond_0
    :try_start_0
    sget-object v0, LGCamAux;->appContext:Landroid/content/Context;

    if-nez v0, :cond_1

    return-void

    :cond_1
    invoke-virtual {v0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    if-nez v0, :cond_2

    return-void

    :cond_2
    const-string v1, "1c33c30c31a74d99b66f54c22014a27a/1c33c30c31a74d99b66f54c22014a27a.uncompressed"

    invoke-static {v0, v1}, LGCamAuxPostProc;->assetExists(Landroid/content/res/AssetManager;Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_3

    sget-object v2, Lkrv;->e:Lkqi;

    invoke-static {p0, v2, v1}, LGCamAux;->safeSetString(Lksv;Lkqi;Ljava/lang/String;)V

    :cond_3
    const-string v1, "midasnet_mobilenetv2_dptmqn_dec256_sep_082421_384_384_fp16_opt.tflite.uncompressed"

    invoke-static {v0, v1}, LGCamAuxPostProc;->assetExists(Landroid/content/res/AssetManager;Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_4

    sget-object v2, Lkrv;->o:Lkqi;

    invoke-static {p0, v2, v1}, LGCamAux;->safeSetString(Lksv;Lkqi;Ljava/lang/String;)V

    goto :goto_0

    :cond_4
    const-string v1, "efaffa0bfaf74be2ad2e17aeff79f3db/efaffa0bfaf74be2ad2e17aeff79f3db.uncompressed"

    invoke-static {v0, v1}, LGCamAuxPostProc;->assetExists(Landroid/content/res/AssetManager;Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_5

    sget-object v2, Lkrv;->o:Lkqi;

    invoke-static {p0, v2, v1}, LGCamAux;->safeSetString(Lksv;Lkqi;Ljava/lang/String;)V

    :cond_5
    :goto_0
    const-string v1, "portrait_matting_mask_1024_768.tflite.uncompressed"

    invoke-static {v0, v1}, LGCamAuxPostProc;->assetExists(Landroid/content/res/AssetManager;Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_6

    sget-object v2, Lkrv;->q:Lkqi;

    invoke-static {p0, v2, v1}, LGCamAux;->safeSetString(Lksv;Lkqi;Ljava/lang/String;)V

    goto :goto_1

    :cond_6
    const-string v1, "matting_v2_768.f16.tflite.uncompressed"

    invoke-static {v0, v1}, LGCamAuxPostProc;->assetExists(Landroid/content/res/AssetManager;Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_7

    sget-object v2, Lkrv;->q:Lkqi;

    invoke-static {p0, v2, v1}, LGCamAux;->safeSetString(Lksv;Lkqi;Ljava/lang/String;)V

    :cond_7
    :goto_1
    const-string v1, "raid_person_segmenter_from_face_detection_with_occlusions.tflite.uncompressed"

    invoke-static {v0, v1}, LGCamAuxPostProc;->assetExists(Landroid/content/res/AssetManager;Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_8

    sget-object v2, Lkrv;->r:Lkqi;

    invoke-static {p0, v2, v1}, LGCamAux;->safeSetString(Lksv;Lkqi;Ljava/lang/String;)V

    :cond_8
    const-string v1, "foreground_color_estimator_v5680_512_512.tflite.uncompressed"

    invoke-static {v0, v1}, LGCamAuxPostProc;->assetExists(Landroid/content/res/AssetManager;Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_9

    sget-object v2, Lkrv;->v:Lkqi;

    invoke-static {p0, v2, v1}, LGCamAux;->safeSetString(Lksv;Lkqi;Ljava/lang/String;)V

    :cond_9
    const-string v1, "panoptic_segmenter_61586074_fp16_meta.tflite.uncompressed"

    invoke-static {v0, v1}, LGCamAuxPostProc;->assetExists(Landroid/content/res/AssetManager;Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_a

    sget-object v2, Lkrv;->w:Lkqi;

    invoke-static {p0, v2, v1}, LGCamAux;->safeSetString(Lksv;Lkqi;Ljava/lang/String;)V

    sget-object v2, Lkrv;->x:Lkqi;

    invoke-static {p0, v2, v1}, LGCamAux;->safeSetString(Lksv;Lkqi;Ljava/lang/String;)V

    const/4 v2, 0x1

    sget-object v1, Lkrv;->av:Lkqi;

    invoke-static {p0, v1, v2}, LGCamAux;->safeSetBool(Lksv;Lkqi;Z)V

    sget-object v1, Lkrv;->aw:Lkqi;

    invoke-static {p0, v1, v2}, LGCamAux;->safeSetBool(Lksv;Lkqi;Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_a
    return-void
.end method

.method private static assetExists(Landroid/content/res/AssetManager;Ljava/lang/String;)Z
    .locals 1

    const/4 v0, 0x0

    :try_start_0
    invoke-virtual {p0, p1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 p0, 0x1

    return p0

    :catchall_0
    :cond_0
    return v0
.end method

.method public static createCaptureResBiMap(Loaj;)Lpsb;
    .locals 9

    iget-object v1, p0, Loaj;->a:Luwc;

    const/4 p0, 0x0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 p0, 0x2

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    const/4 p0, 0x1

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    sget-object v4, Lpsm;->ax:Lpsm;

    sget-object v6, Lpsm;->aT:Lpsm;

    sget-object v8, Lpsm;->ay:Lpsm;

    new-instance v0, Lpsb;

    move-object v3, v2

    invoke-direct/range {v0 .. v8}, Lpsb;-><init>(Luwc;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    return-object v0
.end method

.method public static attachSelfieHdOverlay(Landroid/app/Activity;)V
    .locals 6

    if-nez p0, :cond_0

    return-void

    :cond_0
    :try_start_0
    invoke-virtual {p0}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, LGCamAux;->loadAuxPrefs(Landroid/content/Context;)V

    const v0, 0x1020002

    invoke-virtual {p0, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    instance-of v1, v0, Landroid/widget/FrameLayout;

    if-nez v1, :cond_1

    return-void

    :cond_1
    check-cast v0, Landroid/widget/FrameLayout;

    const-string v1, "gcam_selfie_hd_pill"

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v2

    instance-of v3, v2, Landroid/widget/TextView;

    if-eqz v3, :cond_2

    check-cast v2, Landroid/widget/TextView;

    invoke-static {v2}, LGCamAux;->setSelfieHdPillView(Landroid/widget/TextView;)V

    invoke-static {}, LGCamAuxPostProc;->updateSelfieHdPillUi()V

    return-void

    :cond_2
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V

    const-string v1, "HD"

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 v1, 0x2

    const/high16 v3, 0x41400000    # 12.0f

    invoke-virtual {v2, v1, v3}, Landroid/widget/TextView;->setTextSize(IF)V

    const/4 v1, 0x1

    invoke-static {v1}, Landroid/graphics/Typeface;->defaultFromStyle(I)Landroid/graphics/Typeface;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/16 v3, 0x11

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setGravity(I)V

    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    const/high16 v3, 0x41400000    # 12.0f

    invoke-static {v1, v3, p0}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result v3

    float-to-int v3, v3

    const/high16 v4, 0x40a00000    # 5.0f

    invoke-static {v1, v4, p0}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result v4

    float-to-int v4, v4

    invoke-virtual {v2, v3, v4, v3, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    new-instance v3, LGCamAuxSelfieHdClick;

    invoke-direct {v3}, LGCamAuxSelfieHdClick;-><init>()V

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v4, -0x2

    const v5, 0x800035

    invoke-direct {v3, v4, v4, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    const/high16 v4, 0x42380000    # 46.0f

    invoke-static {v1, v4, p0}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result v4

    float-to-int v4, v4

    iput v4, v3, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    const/high16 v4, 0x42900000    # 72.0f

    invoke-static {v1, v4, p0}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result p0

    float-to-int p0, p0

    invoke-virtual {v3, p0}, Landroid/widget/FrameLayout$LayoutParams;->setMarginEnd(I)V

    const/high16 p0, 0x41800000    # 16.0f

    invoke-virtual {v2, p0}, Landroid/widget/TextView;->setElevation(F)V

    invoke-virtual {v0, v2, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-static {v2}, LGCamAux;->setSelfieHdPillView(Landroid/widget/TextView;)V

    invoke-static {}, LGCamAuxPostProc;->updateSelfieHdPillUi()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method public static onSelfieHdPillClicked(Landroid/view/View;)V
    .locals 3

    :try_start_0
    sget-boolean v0, LGCamAux;->selfieHdEnabled:Z

    xor-int/lit8 v0, v0, 0x1

    sput-boolean v0, LGCamAux;->selfieHdEnabled:Z

    invoke-static {}, LGCamAux;->saveSelfieHdPref()V

    invoke-static {}, LGCamAuxPostProc;->updateSelfieHdPillUi()V

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    if-eqz p0, :cond_1

    if-eqz v0, :cond_0

    const-string v0, "Selfie HD: ON"

    goto :goto_0

    :cond_0
    const-string v0, "Selfie HD: OFF"

    :goto_0
    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_1
    return-void
.end method

.method public static postProcessPortraitJpeg([BLcom/google/googlex/gcam/ShotMetadata;)[B
    .locals 2

    sget-object v0, LGCamAuxBokeh;->FORCE_BOKEH:Ljava/lang/ThreadLocal;

    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v0, v1}, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V

    :try_start_0
    invoke-static {p0, p1}, LGCamAuxPostProc;->postProcessEncodedJpeg([BLcom/google/googlex/gcam/ShotMetadata;)[B

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->remove()V

    return-object p0

    :catchall_0
    move-exception p0

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->remove()V

    throw p0
.end method

.method public static updateSelfieHdPillUi()V
    .locals 4

    :try_start_0
    invoke-static {}, LGCamAux;->getSelfieHdPillView()Landroid/widget/TextView;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-static {}, LGCamAux;->shouldShowSelfieHdPill()Z

    move-result v1

    sget-boolean v2, LGCamAux;->selfieHdEnabled:Z

    new-instance v3, LGCamAuxSelfieHdUpdate;

    invoke-direct {v3, v0, v1, v2}, LGCamAuxSelfieHdUpdate;-><init>(Landroid/widget/TextView;ZZ)V

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->post(Ljava/lang/Runnable;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method public static postProcessEncodedJpeg([BLcom/google/googlex/gcam/ShotMetadata;)[B
    .locals 14

    if-eqz p0, :cond_11

    array-length v0, p0

    const/16 v1, 0x400

    if-ge v0, v1, :cond_0

    goto/16 :goto_8

    :cond_0
    :try_start_0
    invoke-static {}, LGCamAux;->isLastFacingFront()Z

    move-result v0

    if-eqz p1, :cond_2

    invoke-virtual {p1}, Lcom/google/googlex/gcam/ShotMetadata;->g()Lcom/google/googlex/gcam/StaticMetadata;

    move-result-object p1

    if-eqz p1, :cond_2

    invoke-virtual {p1}, Lcom/google/googlex/gcam/StaticMetadata;->g()Laaew;

    move-result-object p1

    if-eqz p1, :cond_2

    sget-object v0, Laaew;->a:Laaew;

    if-eq p1, v0, :cond_1_chk

    invoke-virtual {p1}, Laaew;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "kFront"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    goto :goto_0

    :cond_1_chk
    invoke-static {}, LGCamAux;->isLastFacingFront()Z

    move-result v0

    goto :goto_0

    :cond_2
    :goto_0
    const/4 p1, 0x0

    if-nez v0, :cond_3

    sget v1, LGCamAux;->rearResTier:I

    goto :goto_1

    :cond_3
    move v1, p1

    :goto_1
    if-eqz v0, :cond_4

    sget-boolean v2, LGCamAux;->selfieHdEnabled:Z

    if-eqz v2, :cond_4

    const/4 v2, 0x1

    goto :goto_2

    :cond_4
    move v2, p1

    :goto_2
    const/high16 v3, 0x3f800000    # 1.0f

    if-nez v0, :cond_5

    invoke-static {}, LGCamAux;->isVideoModeActive()Z

    move-result v0

    if-nez v0, :cond_5

    invoke-static {}, LGCamAux;->getExtraZoomFactor()F

    move-result v0

    goto :goto_3

    :cond_5
    move v0, v3

    :goto_3
    const v4, 0x3f8147ae    # 1.01f

    cmpg-float v5, v0, v4

    if-gtz v5, :cond_6

    if-nez v1, :cond_6

    if-nez v2, :cond_6

    invoke-static {}, LGCamAuxBokeh;->isPortraitBokehActive()Z

    move-result v5

    if-nez v5, :cond_6

    return-object p0

    :cond_6
    new-instance v5, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v5}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    sget-object v6, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    iput-object v6, v5, Landroid/graphics/BitmapFactory$Options;->inPreferredConfig:Landroid/graphics/Bitmap$Config;

    const/4 v6, 0x1

    iput-boolean v6, v5, Landroid/graphics/BitmapFactory$Options;->inMutable:Z

    array-length v7, p0

    invoke-static {p0, p1, v7, v5}, Landroid/graphics/BitmapFactory;->decodeByteArray([BIILandroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object v5

    if-nez v5, :cond_7

    return-object p0

    :cond_7
    invoke-virtual {v5}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v7

    invoke-virtual {v5}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v8

    const/16 v9, 0x40

    if-lt v7, v9, :cond_10

    if-ge v8, v9, :cond_8

    goto/16 :goto_7

    :cond_8
    cmpl-float v4, v0, v4

    if-lez v4, :cond_9

    int-to-float v4, v7

    div-float/2addr v4, v0

    float-to-int v4, v4

    const/16 v9, 0x20

    invoke-static {v9, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    int-to-float v10, v8

    div-float/2addr v10, v0

    float-to-int v10, v10

    invoke-static {v9, v10}, Ljava/lang/Math;->max(II)I

    move-result v9

    sub-int v10, v7, v4

    div-int/lit8 v10, v10, 0x2

    sub-int v11, v8, v9

    div-int/lit8 v11, v11, 0x2

    invoke-static {v5, v10, v11, v4, v9}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIII)Landroid/graphics/Bitmap;

    move-result-object v4

    if-eqz v4, :cond_9

    if-eq v4, v5, :cond_9

    invoke-virtual {v5}, Landroid/graphics/Bitmap;->recycle()V

    move-object v5, v4

    :cond_9
    invoke-virtual {v5}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v4

    invoke-virtual {v5}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v9

    int-to-double v10, v4

    int-to-double v12, v9

    mul-double/2addr v10, v12

    const/4 v12, 0x2

    if-ne v1, v12, :cond_a

    const-wide v12, 0x4188000000000000L    # 5.0331648E7

    div-double/2addr v12, v10

    invoke-static {v12, v13}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v10

    double-to-float v10, v10

    invoke-static {v3, v10}, Ljava/lang/Math;->max(FF)F

    move-result v3

    const/high16 v10, 0x40200000    # 2.5f

    invoke-static {v10, v3}, Ljava/lang/Math;->min(FF)F

    move-result v3

    goto :goto_4

    :cond_a
    if-ne v1, v6, :cond_b

    const-wide v12, 0x4176e36000000000L    # 2.4E7

    div-double/2addr v12, v10

    invoke-static {v12, v13}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v10

    double-to-float v3, v10

    const/high16 v10, 0x3f000000    # 0.5f

    invoke-static {v10, v3}, Ljava/lang/Math;->max(FF)F

    move-result v3

    const v10, 0x3fe66666    # 1.8f

    invoke-static {v10, v3}, Ljava/lang/Math;->min(FF)F

    move-result v3

    goto :goto_4

    :cond_b
    if-nez v2, :cond_b_hd

    if-eq v4, v7, :cond_c

    const-wide v12, 0x4166e36000000000L    # 1.2E7

    div-double/2addr v12, v10

    invoke-static {v12, v13}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v10

    double-to-float v10, v10

    invoke-static {v3, v10}, Ljava/lang/Math;->max(FF)F

    move-result v3

    const/high16 v10, 0x40200000    # 2.5f

    invoke-static {v10, v3}, Ljava/lang/Math;->min(FF)F

    move-result v3

    goto :goto_4

    :cond_b_hd
    const-wide v12, 0x4176e36000000000L    # 2.4E7

    div-double/2addr v12, v10

    invoke-static {v12, v13}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v10

    double-to-float v10, v10

    invoke-static {v3, v10}, Ljava/lang/Math;->max(FF)F

    move-result v3

    const/high16 v10, 0x40000000    # 2.0f

    invoke-static {v10, v3}, Ljava/lang/Math;->min(FF)F

    move-result v3

    :cond_c
    :goto_4
    const/high16 v7, 0x3f800000    # 1.0f

    sub-float v7, v3, v7

    invoke-static {v7}, Ljava/lang/Math;->abs(F)F

    move-result v7

    const v8, 0x3c23d70a    # 0.01f

    cmpl-float v7, v7, v8

    if-lez v7, :cond_e

    int-to-float v4, v4

    mul-float/2addr v4, v3

    float-to-int v4, v4

    and-int/lit8 v4, v4, -0x2

    int-to-float v7, v9

    mul-float/2addr v7, v3

    float-to-int v3, v7

    and-int/lit8 v3, v3, -0x2

    invoke-static {v5, v4, v3, v6}, Landroid/graphics/Bitmap;->createScaledBitmap(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;

    move-result-object v3

    if-eqz v3, :cond_e

    if-eq v3, v5, :cond_e

    invoke-virtual {v5}, Landroid/graphics/Bitmap;->recycle()V

    move-object v5, v3

    :cond_e
    if-eqz v2, :cond_f

    const v2, 0x3e99999a    # 0.30f

    goto :goto_6

    :cond_f
    const v2, 0x3eae147b    # 0.34f

    :goto_6
    invoke-static {}, LGCamAuxBokeh;->isPortraitBokehActive()Z

    move-result v3

    if-eqz v3, :cond_no_bokeh

    invoke-static {v5}, LGCamAuxBokeh;->applyPortraitBokeh(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    move-result-object v3

    if-eqz v3, :cond_no_bokeh

    if-eq v3, v5, :cond_no_bokeh

    invoke-virtual {v5}, Landroid/graphics/Bitmap;->recycle()V

    move-object v5, v3

    :cond_no_bokeh
    invoke-static {v5, v2}, LGCamAuxPostProc;->enhanceBitmapDetail(Landroid/graphics/Bitmap;F)V

    invoke-static {p0, v5}, LGCamAuxPostProc;->encodeWithExif([BLandroid/graphics/Bitmap;)[B

    move-result-object v0

    invoke-virtual {v5}, Landroid/graphics/Bitmap;->recycle()V

    if-eqz v0, :cond_11

    array-length v1, v0

    const/16 v2, 0x400

    if-le v1, v2, :cond_11

    return-object v0

    :cond_10
    :goto_7
    invoke-virtual {v5}, Landroid/graphics/Bitmap;->recycle()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_11
    :goto_8
    return-object p0
.end method

.method private static approxLum(I)I
    .locals 2

    shr-int/lit8 v0, p0, 0x10

    and-int/lit16 v0, v0, 0xff

    shr-int/lit8 v1, p0, 0x8

    and-int/lit16 v1, v1, 0xff

    and-int/lit16 p0, p0, 0xff

    shl-int/lit8 v0, v0, 0x1

    shl-int/lit8 v1, v1, 0x2

    add-int/2addr v0, v1

    add-int/2addr v0, p0

    shr-int/lit8 v0, v0, 0x3

    return v0
.end method

.method private static enhanceBitmapDetail(Landroid/graphics/Bitmap;F)V
    .locals 16

    move-object/from16 v0, p0

    if-nez v0, :cond_0

    return-void

    :cond_0
    :try_start_0
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v8

    const/16 v1, 0x8

    if-lt v3, v1, :cond_9

    if-ge v8, v1, :cond_1

    goto/16 :goto_5

    :cond_1
    new-array v1, v3, [I

    new-array v9, v3, [I

    new-array v10, v3, [I

    new-array v11, v3, [I

    const/4 v2, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v7, 0x1

    move v6, v3

    invoke-virtual/range {v0 .. v7}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    const/4 v5, 0x1

    move-object v12, v1

    move-object v1, v9

    invoke-virtual/range {v0 .. v7}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    move-object v13, v1

    const/4 v0, 0x1

    add-int/lit8 v14, v8, -0x1

    add-int/lit8 v15, v3, -0x1

    move v8, v0

    :goto_0
    if-ge v8, v14, :cond_9

    add-int/lit8 v5, v8, 0x1

    const/4 v2, 0x0

    const/4 v4, 0x0

    const/4 v7, 0x1

    move-object/from16 v0, p0

    move-object v1, v10

    move v6, v3

    invoke-virtual/range {v0 .. v7}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    const/4 v0, 0x0

    aget v1, v13, v0

    aput v1, v11, v0

    aget v0, v13, v15

    aput v0, v11, v15

    const/4 v0, 0x1

    :goto_1
    if-ge v0, v15, :cond_8

    aget v1, v13, v0

    shr-int/lit8 v2, v1, 0x10

    and-int/lit16 v2, v2, 0xff

    shr-int/lit8 v4, v1, 0x8

    and-int/lit16 v4, v4, 0xff

    and-int/lit16 v5, v1, 0xff

    shl-int/lit8 v6, v2, 0x1

    shl-int/lit8 v7, v4, 0x2

    add-int/2addr v6, v7

    add-int/2addr v6, v4

    add-int/2addr v6, v5

    shr-int/lit8 v6, v6, 0x3

    aget v7, v12, v0

    invoke-static {v7}, LGCamAuxPostProc;->approxLum(I)I

    move-result v3

    aget v9, v10, v0

    invoke-static {v9}, LGCamAuxPostProc;->approxLum(I)I

    move-result v7

    add-int/2addr v3, v7

    add-int/lit8 v7, v0, -0x1

    aget v7, v13, v7

    invoke-static {v7}, LGCamAuxPostProc;->approxLum(I)I

    move-result v7

    add-int/2addr v3, v7

    add-int/lit8 v7, v0, 0x1

    aget v7, v13, v7

    invoke-static {v7}, LGCamAuxPostProc;->approxLum(I)I

    move-result v7

    add-int/2addr v3, v7

    shr-int/lit8 v3, v3, 0x2

    sub-int/2addr v6, v3

    const/4 v3, 0x3

    if-gt v6, v3, :cond_3

    const/4 v3, -0x3

    if-ge v6, v3, :cond_2

    goto :goto_2

    :cond_2
    aput v1, v11, v0

    goto :goto_4

    :cond_3
    :goto_2
    int-to-float v3, v6

    mul-float v3, v3, p1

    float-to-int v3, v3

    const/16 v6, 0x1c

    if-le v3, v6, :cond_4

    move v3, v6

    goto :goto_3

    :cond_4
    const/16 v6, -0x1c

    if-ge v3, v6, :cond_5

    move v3, v6

    :cond_5
    :goto_3
    add-int/2addr v2, v3

    const/16 v6, 0xff

    const/4 v7, 0x0

    invoke-static {v7, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    invoke-static {v6, v2}, Ljava/lang/Math;->min(II)I

    move-result v2

    add-int/2addr v4, v3

    invoke-static {v7, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    invoke-static {v6, v4}, Ljava/lang/Math;->min(II)I

    move-result v4

    add-int/2addr v5, v3

    invoke-static {v7, v5}, Ljava/lang/Math;->max(II)I

    move-result v3

    invoke-static {v6, v3}, Ljava/lang/Math;->min(II)I

    move-result v3

    const/high16 v5, -0x1000000

    and-int/2addr v1, v5

    shl-int/lit8 v2, v2, 0x10

    or-int/2addr v1, v2

    shl-int/lit8 v2, v4, 0x8

    or-int/2addr v1, v2

    or-int/2addr v1, v3

    aput v1, v11, v0

    :goto_4
    add-int/lit8 v0, v0, 0x1

    goto/16 :goto_1

    :cond_8
    add-int/lit8 v3, v15, 0x1

    const/4 v2, 0x0

    const/4 v4, 0x0

    const/4 v7, 0x1

    move-object/from16 v0, p0

    move-object v1, v11

    move v5, v8

    move v6, v3

    invoke-virtual/range {v0 .. v7}, Landroid/graphics/Bitmap;->setPixels([IIIIIII)V

    move-object v0, v12

    move-object v12, v13

    move-object v13, v10

    move-object v10, v0

    add-int/lit8 v8, v8, 0x1

    goto/16 :goto_0

    :catchall_0
    :cond_9
    :goto_5
    return-void
.end method

.method private static encodeWithExif([BLandroid/graphics/Bitmap;)[B
    .locals 10

    const/4 v0, 0x0

    :try_start_0
    new-instance v1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    sget-object v2, Landroid/graphics/Bitmap$CompressFormat;->JPEG:Landroid/graphics/Bitmap$CompressFormat;

    const/16 v3, 0x60

    invoke-virtual {p1, v2, v3, v1}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z

    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v1

    sget-object v2, LGCamAux;->appContext:Landroid/content/Context;

    if-nez v2, :cond_0

    return-object v1

    :cond_0
    invoke-virtual {v2}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object v2

    if-nez v2, :cond_1

    return-object v1

    :cond_1
    const-string v3, "gcam_pp_"

    const-string v4, ".jpg"

    invoke-static {v3, v4, v2}, Ljava/io/File;->createTempFile(Ljava/lang/String;Ljava/lang/String;Ljava/io/File;)Ljava/io/File;

    move-result-object v0

    new-instance v2, Ljava/io/FileOutputStream;

    invoke-direct {v2, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    invoke-virtual {v2, v1}, Ljava/io/FileOutputStream;->write([B)V

    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V

    new-instance v2, Landroid/media/ExifInterface;

    new-instance v3, Ljava/io/ByteArrayInputStream;

    invoke-direct {v3, p0}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    invoke-direct {v2, v3}, Landroid/media/ExifInterface;-><init>(Ljava/io/InputStream;)V

    new-instance v3, Landroid/media/ExifInterface;

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Landroid/media/ExifInterface;-><init>(Ljava/lang/String;)V

    const-string v4, "Make"

    const-string v5, "Model"

    const-string v6, "DateTime"

    const-string v7, "DateTimeOriginal"

    const-string v8, "DateTimeDigitized"

    const-string v9, "Orientation"

    filled-new-array/range {v4 .. v9}, [Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v3, v4}, LGCamAuxPostProc;->copyExifGroup(Landroid/media/ExifInterface;Landroid/media/ExifInterface;[Ljava/lang/String;)V

    const-string v4, "FNumber"

    const-string v5, "ExposureTime"

    const-string v6, "PhotographicSensitivity"

    const-string v7, "FocalLength"

    const-string v8, "Flash"

    const-string v9, "WhiteBalance"

    filled-new-array/range {v4 .. v9}, [Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v3, v4}, LGCamAuxPostProc;->copyExifGroup(Landroid/media/ExifInterface;Landroid/media/ExifInterface;[Ljava/lang/String;)V

    const-string v4, "GPSLatitude"

    const-string v5, "GPSLatitudeRef"

    const-string v6, "GPSLongitude"

    const-string v7, "GPSLongitudeRef"

    const-string v8, "GPSAltitude"

    const-string v9, "GPSDateStamp"

    filled-new-array/range {v4 .. v9}, [Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v3, v4}, LGCamAuxPostProc;->copyExifGroup(Landroid/media/ExifInterface;Landroid/media/ExifInterface;[Ljava/lang/String;)V

    const-string v4, "Software"

    const-string v5, "ImageDescription"

    const-string v6, "SubSecTimeOriginal"

    const-string v7, "OffsetTimeOriginal"

    const-string v8, "FocalLengthIn35mmFilm"

    const-string v9, "ExposureBiasValue"

    filled-new-array/range {v4 .. v9}, [Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v3, v4}, LGCamAuxPostProc;->copyExifGroup(Landroid/media/ExifInterface;Landroid/media/ExifInterface;[Ljava/lang/String;)V

    const-string v2, "PixelXDimension"

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v2, v4}, Landroid/media/ExifInterface;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    const-string v2, "PixelYDimension"

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v3, v2, p1}, Landroid/media/ExifInterface;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v3}, Landroid/media/ExifInterface;->saveAttributes()V

    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v2

    long-to-int p1, v2

    new-array p1, p1, [B

    new-instance v2, Ljava/io/FileInputStream;

    invoke-direct {v2, v0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    new-instance v3, Ljava/io/DataInputStream;

    invoke-direct {v3, v2}, Ljava/io/DataInputStream;-><init>(Ljava/io/InputStream;)V

    invoke-virtual {v3, p1}, Ljava/io/DataInputStream;->readFully([B)V

    invoke-virtual {v3}, Ljava/io/DataInputStream;->close()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :try_start_1
    invoke-virtual {v0}, Ljava/io/File;->delete()Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :catchall_1
    return-object p1

    :catchall_0
    if-eqz v0, :cond_2

    :try_start_2
    invoke-virtual {v0}, Ljava/io/File;->delete()Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    :catchall_2
    :cond_2
    return-object p0
.end method

.method private static copyExifGroup(Landroid/media/ExifInterface;Landroid/media/ExifInterface;[Ljava/lang/String;)V
    .locals 4

    array-length v0, p2

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    aget-object v2, p2, v1

    invoke-virtual {p0, v2}, Landroid/media/ExifInterface;->getAttribute(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_0

    invoke-virtual {p1, v2, v3}, Landroid/media/ExifInterface;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method public static postProcessPortraitJpeg([BLcom/google/googlex/gcam/ShotMetadata;)[B
    .locals 2

    sget-object v0, LGCamAuxBokeh;->FORCE_BOKEH:Ljava/lang/ThreadLocal;

    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v0, v1}, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V

    :try_start_0
    invoke-static {p0, p1}, LGCamAuxPostProc;->postProcessEncodedJpeg([BLcom/google/googlex/gcam/ShotMetadata;)[B

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->remove()V

    return-object p0

    :catchall_0
    move-exception p0

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->remove()V

    throw p0
.end method
