.class public final LGCamAuxBokeh;
.super Ljava/lang/Object;
.source "GCamAuxBokeh.java"


# static fields
.field public static final FORCE_BOKEH:Ljava/lang/ThreadLocal;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ThreadLocal<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private static final TAG:Ljava/lang/String; = "GCamAux"


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 16
    new-instance v0, Ljava/lang/ThreadLocal;

    invoke-direct {v0}, Ljava/lang/ThreadLocal;-><init>()V

    sput-object v0, LGCamAuxBokeh;->FORCE_BOKEH:Ljava/lang/ThreadLocal;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static applyPortraitBokeh(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;
    .locals 26

    .line 23
    move-object/from16 v1, p0

    const-string v2, "GCamAux"

    if-eqz v1, :cond_d

    invoke-virtual/range {p0 .. p0}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_b

    .line 24
    :cond_0
    invoke-virtual/range {p0 .. p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    .line 25
    invoke-virtual/range {p0 .. p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    .line 26
    const/16 v0, 0x40

    if-lt v3, v0, :cond_c

    if-ge v4, v0, :cond_1

    goto/16 :goto_a

    .line 28
    :cond_1
    :try_start_0
    invoke-static {v3, v4}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 29
    nop

    .line 30
    mul-int/lit16 v5, v3, 0x180

    div-int/2addr v5, v0

    const/16 v6, 0x30

    invoke-static {v6, v5}, Ljava/lang/Math;->max(II)I

    move-result v5

    .line 31
    mul-int/lit16 v7, v4, 0x180

    div-int/2addr v7, v0

    invoke-static {v6, v7}, Ljava/lang/Math;->max(II)I

    move-result v6

    .line 33
    const/4 v7, 0x1

    invoke-static {v1, v5, v6, v7}, Landroid/graphics/Bitmap;->createScaledBitmap(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;

    move-result-object v8

    .line 34
    sget-object v0, Landroid/graphics/Bitmap$Config;->RGB_565:Landroid/graphics/Bitmap$Config;

    const/4 v9, 0x0

    invoke-virtual {v8, v0, v9}, Landroid/graphics/Bitmap;->copy(Landroid/graphics/Bitmap$Config;Z)Landroid/graphics/Bitmap;

    move-result-object v10

    .line 37
    const/4 v11, 0x4

    new-array v12, v11, [Landroid/media/FaceDetector$Face;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_4

    .line 38
    nop

    .line 40
    :try_start_1
    invoke-virtual {v10}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    and-int/lit8 v0, v0, -0x2

    .line 41
    invoke-virtual {v10}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v13

    if-ne v0, v13, :cond_2

    move-object v0, v10

    goto :goto_0

    .line 42
    :cond_2
    invoke-virtual {v10}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v13

    invoke-static {v10, v9, v9, v0, v13}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIII)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 43
    :goto_0
    new-instance v13, Landroid/media/FaceDetector;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v14

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v15

    invoke-direct {v13, v14, v15, v11}, Landroid/media/FaceDetector;-><init>(III)V

    .line 44
    invoke-virtual {v13, v0, v12}, Landroid/media/FaceDetector;->findFaces(Landroid/graphics/Bitmap;[Landroid/media/FaceDetector$Face;)I

    move-result v13
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 45
    if-eq v0, v10, :cond_3

    :try_start_2
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_1

    .line 46
    :catchall_0
    move-exception v0

    goto :goto_1

    :catchall_1
    move-exception v0

    move v13, v9

    :cond_3
    :goto_1
    nop

    .line 47
    :try_start_3
    invoke-virtual {v10}, Landroid/graphics/Bitmap;->recycle()V

    .line 50
    div-int/lit8 v0, v5, 0x3

    const/16 v10, 0x20

    invoke-static {v10, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 51
    div-int/lit8 v14, v6, 0x3

    invoke-static {v10, v14}, Ljava/lang/Math;->max(II)I

    move-result v10

    .line 52
    invoke-static {v8, v0, v10, v7}, Landroid/graphics/Bitmap;->createScaledBitmap(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;

    move-result-object v22

    .line 53
    invoke-virtual {v8}, Landroid/graphics/Bitmap;->recycle()V

    .line 55
    mul-int v8, v0, v10

    new-array v8, v8, [I

    .line 56
    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v16, 0x0

    move-object/from16 v14, v22

    move-object v15, v8

    move/from16 v17, v0

    move/from16 v20, v0

    move/from16 v21, v10

    invoke-virtual/range {v14 .. v21}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    .line 57
    invoke-static {v8, v0, v10, v11}, LGCamAuxBokeh;->boxBlur([IIII)V

    .line 58
    invoke-static {v8, v0, v10, v11}, LGCamAuxBokeh;->boxBlur([IIII)V

    .line 59
    const/4 v14, 0x3

    invoke-static {v8, v0, v10, v14}, LGCamAuxBokeh;->boxBlur([IIII)V

    .line 60
    sget-object v14, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v8, v0, v10, v14}, Landroid/graphics/Bitmap;->createBitmap([IIILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 61
    invoke-virtual/range {v22 .. v22}, Landroid/graphics/Bitmap;->recycle()V

    .line 64
    mul-int v8, v5, v6

    new-array v8, v8, [I
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_4

    .line 65
    const/4 v10, 0x2

    if-lez v13, :cond_b

    .line 66
    :try_start_4
    new-array v14, v10, [I

    aput v11, v14, v7

    aput v13, v14, v9

    sget-object v11, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    invoke-static {v11, v14}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, [[F

    .line 67
    nop

    .line 68
    new-instance v14, Landroid/graphics/PointF;

    invoke-direct {v14}, Landroid/graphics/PointF;-><init>()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 69
    move v10, v9

    move v15, v10

    :goto_2
    if-ge v15, v13, :cond_5

    .line 70
    :try_start_5
    aget-object v17, v12, v15

    if-eqz v17, :cond_4

    aget-object v17, v12, v15

    invoke-virtual/range {v17 .. v17}, Landroid/media/FaceDetector$Face;->confidence()F

    move-result v17

    const v18, 0x3eb33333    # 0.35f

    cmpl-float v17, v17, v18

    if-ltz v17, :cond_4

    .line 71
    aget-object v7, v12, v15

    invoke-virtual {v7, v14}, Landroid/media/FaceDetector$Face;->getMidPoint(Landroid/graphics/PointF;)V

    .line 72
    aget-object v7, v12, v15

    invoke-virtual {v7}, Landroid/media/FaceDetector$Face;->eyesDistance()F

    move-result v7

    int-to-float v9, v5

    const v19, 0x3d75c28f    # 0.06f

    mul-float v9, v9, v19

    invoke-static {v7, v9}, Ljava/lang/Math;->max(FF)F

    move-result v7

    .line 73
    aget-object v9, v11, v10

    move-object/from16 v19, v12

    iget v12, v14, Landroid/graphics/PointF;->x:F

    const/16 v18, 0x0

    aput v12, v9, v18

    .line 74
    aget-object v9, v11, v10

    iget v12, v14, Landroid/graphics/PointF;->y:F

    const/16 v17, 0x1

    aput v12, v9, v17

    .line 75
    aget-object v9, v11, v10

    const/4 v12, 0x2

    aput v7, v9, v12
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_4

    .line 76
    add-int/lit8 v10, v10, 0x1

    goto :goto_3

    .line 70
    :cond_4
    move-object/from16 v19, v12

    .line 69
    :goto_3
    add-int/lit8 v15, v15, 0x1

    move-object/from16 v12, v19

    const/4 v7, 0x1

    const/4 v9, 0x0

    goto :goto_2

    .line 79
    :cond_5
    if-lez v10, :cond_a

    .line 80
    const/4 v7, 0x0

    :goto_4
    if-ge v7, v6, :cond_9

    .line 81
    mul-int v9, v7, v5

    .line 82
    const/4 v12, 0x0

    :goto_5
    if-ge v12, v5, :cond_8

    .line 83
    nop

    .line 84
    const/4 v14, 0x0

    const/4 v15, 0x0

    :goto_6
    if-ge v15, v10, :cond_7

    .line 85
    :try_start_6
    aget-object v19, v11, v15

    const/16 v18, 0x0

    aget v19, v19, v18

    .line 86
    aget-object v20, v11, v15

    const/16 v17, 0x1

    aget v20, v20, v17

    .line 87
    aget-object v21, v11, v15

    const/16 v16, 0x2

    aget v21, v21, v16
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    .line 89
    move/from16 v22, v10

    int-to-float v10, v12

    sub-float v10, v10, v19

    const v19, 0x3fb9999a    # 1.45f

    mul-float v19, v19, v21

    div-float v19, v10, v19

    .line 90
    move-object/from16 v23, v11

    int-to-float v11, v7

    const v24, 0x3dcccccd    # 0.1f

    mul-float v24, v24, v21

    sub-float v24, v20, v24

    sub-float v24, v11, v24

    const v25, 0x3feccccd    # 1.85f

    mul-float v25, v25, v21

    div-float v24, v24, v25

    .line 91
    mul-float v19, v19, v19

    mul-float v24, v24, v24

    move-object/from16 v25, v2

    add-float v2, v19, v24

    .line 93
    const v19, 0x40333333    # 2.8f

    mul-float v19, v19, v21

    div-float v10, v10, v19

    .line 94
    const v19, 0x4059999a    # 3.4f

    mul-float v19, v19, v21

    add-float v20, v20, v19

    sub-float v11, v11, v20

    const v19, 0x40666666    # 3.6f

    mul-float v21, v21, v19

    div-float v11, v11, v21

    .line 95
    mul-float/2addr v10, v10

    mul-float/2addr v11, v11

    add-float/2addr v10, v11

    .line 96
    :try_start_7
    invoke-static {v2, v10}, Ljava/lang/Math;->min(FF)F

    move-result v2

    .line 97
    const v10, 0x3f0ccccd    # 0.55f

    const v11, 0x3faccccd    # 1.35f

    invoke-static {v2, v10, v11}, LGCamAuxBokeh;->smoothMask(FFF)F

    move-result v2

    .line 98
    cmpl-float v10, v2, v14

    if-lez v10, :cond_6

    move v14, v2

    .line 84
    :cond_6
    add-int/lit8 v15, v15, 0x1

    move/from16 v10, v22

    move-object/from16 v11, v23

    move-object/from16 v2, v25

    goto :goto_6

    .line 100
    :cond_7
    move-object/from16 v25, v2

    move/from16 v22, v10

    move-object/from16 v23, v11

    const/16 v17, 0x1

    const/high16 v2, 0x437f0000    # 255.0f

    mul-float/2addr v14, v2

    float-to-int v2, v14

    const/16 v10, 0xff

    invoke-static {v10, v2}, Ljava/lang/Math;->min(II)I

    move-result v2

    const/4 v11, 0x0

    invoke-static {v11, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    .line 101
    add-int v11, v9, v12

    invoke-static {v2, v10, v10, v10}, Landroid/graphics/Color;->argb(IIII)I

    move-result v2

    aput v2, v8, v11

    .line 82
    add-int/lit8 v12, v12, 0x1

    move/from16 v10, v22

    move-object/from16 v11, v23

    move-object/from16 v2, v25

    goto/16 :goto_5

    .line 80
    :cond_8
    move-object/from16 v25, v2

    move/from16 v22, v10

    move-object/from16 v23, v11

    const/16 v17, 0x1

    add-int/lit8 v7, v7, 0x1

    goto/16 :goto_4

    :cond_9
    move-object/from16 v25, v2

    goto :goto_7

    .line 105
    :cond_a
    move-object/from16 v25, v2

    invoke-static {v8, v5, v6}, LGCamAuxBokeh;->fillCenterOvalMask([III)V

    .line 107
    :goto_7
    goto :goto_8

    .line 133
    :catchall_2
    move-exception v0

    move-object/from16 v25, v2

    goto/16 :goto_9

    .line 108
    :cond_b
    move-object/from16 v25, v2

    invoke-static {v8, v5, v6}, LGCamAuxBokeh;->fillCenterOvalMask([III)V

    .line 110
    :goto_8
    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v8, v5, v6, v2}, Landroid/graphics/Bitmap;->createBitmap([IIILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v2

    .line 113
    sget-object v7, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v3, v4, v7}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v7

    .line 114
    new-instance v8, Landroid/graphics/Canvas;

    invoke-direct {v8, v7}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 115
    new-instance v9, Landroid/graphics/Paint;

    const/4 v10, 0x2

    invoke-direct {v9, v10}, Landroid/graphics/Paint;-><init>(I)V

    .line 116
    new-instance v10, Landroid/graphics/Rect;

    const/4 v11, 0x0

    invoke-direct {v10, v11, v11, v3, v4}, Landroid/graphics/Rect;-><init>(IIII)V

    const/4 v11, 0x0

    invoke-virtual {v8, v0, v11, v10, v9}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    .line 118
    new-instance v9, Landroid/graphics/BitmapShader;

    sget-object v10, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    sget-object v11, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-direct {v9, v1, v10, v11}, Landroid/graphics/BitmapShader;-><init>(Landroid/graphics/Bitmap;Landroid/graphics/Shader$TileMode;Landroid/graphics/Shader$TileMode;)V

    .line 119
    new-instance v10, Landroid/graphics/BitmapShader;

    sget-object v11, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    sget-object v12, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-direct {v10, v2, v11, v12}, Landroid/graphics/BitmapShader;-><init>(Landroid/graphics/Bitmap;Landroid/graphics/Shader$TileMode;Landroid/graphics/Shader$TileMode;)V

    .line 120
    new-instance v11, Landroid/graphics/Matrix;

    invoke-direct {v11}, Landroid/graphics/Matrix;-><init>()V

    .line 121
    int-to-float v12, v3

    int-to-float v5, v5

    div-float v5, v12, v5

    int-to-float v14, v4

    int-to-float v6, v6

    div-float v6, v14, v6

    invoke-virtual {v11, v5, v6}, Landroid/graphics/Matrix;->setScale(FF)V

    .line 122
    invoke-virtual {v10, v11}, Landroid/graphics/BitmapShader;->setLocalMatrix(Landroid/graphics/Matrix;)V

    .line 124
    new-instance v5, Landroid/graphics/ComposeShader;

    sget-object v6, Landroid/graphics/PorterDuff$Mode;->DST_IN:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v5, v9, v10, v6}, Landroid/graphics/ComposeShader;-><init>(Landroid/graphics/Shader;Landroid/graphics/Shader;Landroid/graphics/PorterDuff$Mode;)V

    .line 125
    new-instance v6, Landroid/graphics/Paint;

    const/4 v9, 0x2

    invoke-direct {v6, v9}, Landroid/graphics/Paint;-><init>(I)V

    .line 126
    invoke-virtual {v6, v5}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 127
    const/16 v20, 0x0

    const/16 v21, 0x0

    move-object/from16 v19, v8

    move/from16 v22, v12

    move/from16 v23, v14

    move-object/from16 v24, v6

    invoke-virtual/range {v19 .. v24}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 129
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    .line 130
    invoke-virtual {v2}, Landroid/graphics/Bitmap;->recycle()V

    .line 131
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "PortraitBokeh applied w="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " h="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " faces="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_3

    move-object/from16 v2, v25

    :try_start_8
    invoke-static {v2, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_4

    .line 132
    return-object v7

    .line 133
    :catchall_3
    move-exception v0

    move-object/from16 v2, v25

    goto :goto_9

    :catchall_4
    move-exception v0

    .line 134
    :goto_9
    const-string v3, "PortraitBokeh err"

    invoke-static {v2, v3, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 135
    return-object v1

    .line 26
    :cond_c
    :goto_a
    return-object v1

    .line 23
    :cond_d
    :goto_b
    return-object v1
.end method

.method private static boxBlur([IIII)V
    .locals 17

    .line 166
    move-object/from16 v0, p0

    move/from16 v1, p1

    move/from16 v2, p2

    move/from16 v3, p3

    array-length v4, v0

    new-array v4, v4, [I

    .line 167
    mul-int/lit8 v5, v3, 0x2

    add-int/lit8 v5, v5, 0x1

    .line 168
    const/4 v6, 0x0

    move v7, v6

    :goto_0
    const/high16 v8, -0x1000000

    if-ge v7, v2, :cond_2

    .line 169
    mul-int v9, v7, v1

    .line 170
    nop

    .line 171
    neg-int v10, v3

    move v11, v6

    move v12, v11

    move v13, v12

    :goto_1
    if-gt v10, v3, :cond_0

    .line 172
    add-int/lit8 v14, v1, -0x1

    invoke-static {v14, v10}, Ljava/lang/Math;->min(II)I

    move-result v14

    invoke-static {v6, v14}, Ljava/lang/Math;->max(II)I

    move-result v14

    .line 173
    add-int/2addr v14, v9

    aget v14, v0, v14

    .line 174
    shr-int/lit8 v15, v14, 0x10

    and-int/lit16 v15, v15, 0xff

    add-int/2addr v11, v15

    .line 175
    shr-int/lit8 v15, v14, 0x8

    and-int/lit16 v15, v15, 0xff

    add-int/2addr v12, v15

    .line 176
    and-int/lit16 v14, v14, 0xff

    add-int/2addr v13, v14

    .line 171
    add-int/lit8 v10, v10, 0x1

    goto :goto_1

    .line 178
    :cond_0
    move v10, v6

    :goto_2
    if-ge v10, v1, :cond_1

    .line 179
    add-int v14, v9, v10

    div-int v15, v11, v5

    shl-int/lit8 v15, v15, 0x10

    or-int/2addr v15, v8

    div-int v16, v12, v5

    shl-int/lit8 v16, v16, 0x8

    or-int v15, v15, v16

    div-int v16, v13, v5

    or-int v15, v15, v16

    aput v15, v4, v14

    .line 180
    add-int/lit8 v14, v1, -0x1

    add-int v15, v10, v3

    add-int/lit8 v15, v15, 0x1

    invoke-static {v14, v15}, Ljava/lang/Math;->min(II)I

    move-result v14

    .line 181
    sub-int v15, v10, v3

    invoke-static {v6, v15}, Ljava/lang/Math;->max(II)I

    move-result v15

    .line 182
    add-int/2addr v14, v9

    aget v14, v0, v14

    .line 183
    add-int/2addr v15, v9

    aget v15, v0, v15

    .line 184
    shr-int/lit8 v8, v14, 0x10

    and-int/lit16 v8, v8, 0xff

    shr-int/lit8 v6, v15, 0x10

    and-int/lit16 v6, v6, 0xff

    sub-int/2addr v8, v6

    add-int/2addr v11, v8

    .line 185
    shr-int/lit8 v6, v14, 0x8

    and-int/lit16 v6, v6, 0xff

    shr-int/lit8 v8, v15, 0x8

    and-int/lit16 v8, v8, 0xff

    sub-int/2addr v6, v8

    add-int/2addr v12, v6

    .line 186
    and-int/lit16 v6, v14, 0xff

    and-int/lit16 v8, v15, 0xff

    sub-int/2addr v6, v8

    add-int/2addr v13, v6

    .line 178
    add-int/lit8 v10, v10, 0x1

    const/4 v6, 0x0

    const/high16 v8, -0x1000000

    goto :goto_2

    .line 168
    :cond_1
    add-int/lit8 v7, v7, 0x1

    const/4 v6, 0x0

    goto :goto_0

    .line 189
    :cond_2
    const/4 v6, 0x0

    :goto_3
    if-ge v6, v1, :cond_5

    .line 190
    nop

    .line 191
    neg-int v7, v3

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    :goto_4
    if-gt v7, v3, :cond_3

    .line 192
    add-int/lit8 v11, v2, -0x1

    invoke-static {v11, v7}, Ljava/lang/Math;->min(II)I

    move-result v11

    const/4 v12, 0x0

    invoke-static {v12, v11}, Ljava/lang/Math;->max(II)I

    move-result v11

    .line 193
    mul-int/2addr v11, v1

    add-int/2addr v11, v6

    aget v11, v4, v11

    .line 194
    shr-int/lit8 v12, v11, 0x10

    and-int/lit16 v12, v12, 0xff

    add-int/2addr v8, v12

    .line 195
    shr-int/lit8 v12, v11, 0x8

    and-int/lit16 v12, v12, 0xff

    add-int/2addr v9, v12

    .line 196
    and-int/lit16 v11, v11, 0xff

    add-int/2addr v10, v11

    .line 191
    add-int/lit8 v7, v7, 0x1

    goto :goto_4

    .line 198
    :cond_3
    const/4 v12, 0x0

    :goto_5
    if-ge v12, v2, :cond_4

    .line 199
    mul-int v7, v12, v1

    add-int/2addr v7, v6

    div-int v11, v8, v5

    shl-int/lit8 v11, v11, 0x10

    const/high16 v13, -0x1000000

    or-int/2addr v11, v13

    div-int v14, v9, v5

    shl-int/lit8 v14, v14, 0x8

    or-int/2addr v11, v14

    div-int v14, v10, v5

    or-int/2addr v11, v14

    aput v11, v0, v7

    .line 200
    add-int/lit8 v7, v2, -0x1

    add-int v11, v12, v3

    add-int/lit8 v11, v11, 0x1

    invoke-static {v7, v11}, Ljava/lang/Math;->min(II)I

    move-result v7

    .line 201
    sub-int v11, v12, v3

    const/4 v14, 0x0

    invoke-static {v14, v11}, Ljava/lang/Math;->max(II)I

    move-result v11

    .line 202
    mul-int/2addr v7, v1

    add-int/2addr v7, v6

    aget v7, v4, v7

    .line 203
    mul-int/2addr v11, v1

    add-int/2addr v11, v6

    aget v11, v4, v11

    .line 204
    shr-int/lit8 v15, v7, 0x10

    and-int/lit16 v15, v15, 0xff

    shr-int/lit8 v13, v11, 0x10

    and-int/lit16 v13, v13, 0xff

    sub-int/2addr v15, v13

    add-int/2addr v8, v15

    .line 205
    shr-int/lit8 v13, v7, 0x8

    and-int/lit16 v13, v13, 0xff

    shr-int/lit8 v15, v11, 0x8

    and-int/lit16 v15, v15, 0xff

    sub-int/2addr v13, v15

    add-int/2addr v9, v13

    .line 206
    and-int/lit16 v7, v7, 0xff

    and-int/lit16 v11, v11, 0xff

    sub-int/2addr v7, v11

    add-int/2addr v10, v7

    .line 198
    add-int/lit8 v12, v12, 0x1

    goto :goto_5

    .line 189
    :cond_4
    const/4 v14, 0x0

    add-int/lit8 v6, v6, 0x1

    goto :goto_3

    .line 209
    :cond_5
    return-void
.end method

.method private static fillCenterOvalMask([III)V
    .locals 13

    .line 140
    int-to-float v0, p1

    const/high16 v1, 0x3f000000    # 0.5f

    mul-float v2, v0, v1

    .line 141
    int-to-float v3, p2

    const v4, 0x3ef5c28f    # 0.48f

    mul-float/2addr v4, v3

    .line 142
    const v5, 0x3e8f5c29    # 0.28f

    mul-float/2addr v0, v5

    .line 143
    const v5, 0x3eae147b    # 0.34f

    mul-float/2addr v3, v5

    .line 144
    const/4 v5, 0x0

    move v6, v5

    :goto_0
    if-ge v6, p2, :cond_1

    .line 145
    mul-int v7, v6, p1

    .line 146
    int-to-float v8, v6

    sub-float/2addr v8, v4

    div-float/2addr v8, v3

    .line 147
    mul-float/2addr v8, v8

    .line 148
    move v9, v5

    :goto_1
    if-ge v9, p1, :cond_0

    .line 149
    int-to-float v10, v9

    sub-float/2addr v10, v2

    div-float/2addr v10, v0

    .line 150
    mul-float/2addr v10, v10

    add-float/2addr v10, v8

    .line 151
    const v11, 0x3fb33333    # 1.4f

    invoke-static {v10, v1, v11}, LGCamAuxBokeh;->smoothMask(FFF)F

    move-result v10

    .line 152
    const/high16 v11, 0x437f0000    # 255.0f

    mul-float/2addr v10, v11

    float-to-int v10, v10

    const/16 v11, 0xff

    invoke-static {v11, v10}, Ljava/lang/Math;->min(II)I

    move-result v10

    invoke-static {v5, v10}, Ljava/lang/Math;->max(II)I

    move-result v10

    .line 153
    add-int v12, v7, v9

    invoke-static {v10, v11, v11, v11}, Landroid/graphics/Color;->argb(IIII)I

    move-result v10

    aput v10, p0, v12

    .line 148
    add-int/lit8 v9, v9, 0x1

    goto :goto_1

    .line 144
    :cond_0
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    .line 156
    :cond_1
    return-void
.end method

.method public static isPortraitBokehActive()Z
    .locals 2

    .line 19
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    sget-object v1, LGCamAuxBokeh;->FORCE_BOKEH:Ljava/lang/ThreadLocal;

    invoke-virtual {v1}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    sget-boolean v0, LGCamAuxVideoRelay;->portraitModeActive:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    return v0
.end method

.method private static smoothMask(FFF)F
    .locals 2

    .line 159
    cmpg-float v0, p0, p1

    const/high16 v1, 0x3f800000    # 1.0f

    if-gtz v0, :cond_0

    return v1

    .line 160
    :cond_0
    cmpl-float v0, p0, p2

    if-ltz v0, :cond_1

    const/4 p0, 0x0

    return p0

    .line 161
    :cond_1
    sub-float/2addr p0, p1

    sub-float/2addr p2, p1

    div-float/2addr p0, p2

    .line 162
    mul-float p1, p0, p0

    const/high16 p2, 0x40000000    # 2.0f

    mul-float/2addr p0, p2

    const/high16 p2, 0x40400000    # 3.0f

    sub-float/2addr p2, p0

    mul-float/2addr p1, p2

    sub-float/2addr v1, p1

    return v1
.end method
