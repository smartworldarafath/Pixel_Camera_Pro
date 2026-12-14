.class public final LGCamAuxVideoRelay;
.super Ljava/lang/Object;
.source "GCamAuxVideoRelay.java"

# interfaces
.implements Landroid/graphics/SurfaceTexture$OnFrameAvailableListener;


# static fields
.field private static final EGL_RECORDABLE_ANDROID:I = 0x3142

.field private static final FRAG_SRC:Ljava/lang/String; = "#extension GL_OES_EGL_image_external : require\nprecision mediump float;\nuniform samplerExternalOES uTex;\nuniform mat4 uTexMatrix;\nuniform float uExtraZoom;\nuniform float uBokeh;\nuniform vec2 uTexelStep;\nvarying vec2 vQuadUv;\nvec2 mapUv(vec2 qUv) {\n  vec2 zUv = (qUv - 0.5) / uExtraZoom + 0.5;\n  return (uTexMatrix * vec4(clamp(zUv, 0.0, 1.0), 0.0, 1.0)).xy;\n}\nvoid main() {\n  vec2 uv = mapUv(vQuadUv);\n  vec4 baseCol = texture2D(uTex, uv);\n  if (uBokeh < 0.01) {\n    gl_FragColor = baseCol;\n    return;\n  }\n  vec2 d = (vQuadUv - vec2(0.5, 0.46)) / vec2(0.27, 0.39);\n  float mask = smoothstep(0.65, 1.35, dot(d, d));\n  float blurAmt = mask * uBokeh;\n  if (blurAmt < 0.02) {\n    gl_FragColor = baseCol;\n    return;\n  }\n  vec2 stepUv = uTexelStep * (2.5 + 11.5 * blurAmt);\n  vec4 sum = baseCol * 0.12;\n  sum += texture2D(uTex, mapUv(vQuadUv + vec2( stepUv.x, 0.0))) * 0.08;\n  sum += texture2D(uTex, mapUv(vQuadUv + vec2(-stepUv.x, 0.0))) * 0.08;\n  sum += texture2D(uTex, mapUv(vQuadUv + vec2(0.0,  stepUv.y))) * 0.08;\n  sum += texture2D(uTex, mapUv(vQuadUv + vec2(0.0, -stepUv.y))) * 0.08;\n  sum += texture2D(uTex, mapUv(vQuadUv + vec2( 0.707*stepUv.x,  0.707*stepUv.y))) * 0.07;\n  sum += texture2D(uTex, mapUv(vQuadUv + vec2(-0.707*stepUv.x,  0.707*stepUv.y))) * 0.07;\n  sum += texture2D(uTex, mapUv(vQuadUv + vec2( 0.707*stepUv.x, -0.707*stepUv.y))) * 0.07;\n  sum += texture2D(uTex, mapUv(vQuadUv + vec2(-0.707*stepUv.x, -0.707*stepUv.y))) * 0.07;\n  vec2 step2 = stepUv * 2.1;\n  sum += texture2D(uTex, mapUv(vQuadUv + vec2( step2.x,  0.38*step2.y))) * 0.035;\n  sum += texture2D(uTex, mapUv(vQuadUv + vec2(-step2.x, -0.38*step2.y))) * 0.035;\n  sum += texture2D(uTex, mapUv(vQuadUv + vec2( 0.38*step2.x, -step2.y))) * 0.035;\n  sum += texture2D(uTex, mapUv(vQuadUv + vec2(-0.38*step2.x,  step2.y))) * 0.035;\n  sum += texture2D(uTex, mapUv(vQuadUv + vec2( step2.x, -0.38*step2.y))) * 0.035;\n  sum += texture2D(uTex, mapUv(vQuadUv + vec2(-step2.x,  0.38*step2.y))) * 0.035;\n  sum += texture2D(uTex, mapUv(vQuadUv + vec2(-0.38*step2.x, -step2.y))) * 0.035;\n  sum += texture2D(uTex, mapUv(vQuadUv + vec2( 0.38*step2.x,  step2.y))) * 0.035;\n  gl_FragColor = mix(baseCol, sum, clamp(blurAmt, 0.0, 1.0));\n}\n"

.field private static final LOCK:Ljava/lang/Object;

.field private static final QUAD_VERTS:[F

.field private static final TAG:Ljava/lang/String; = "GCamAux"

.field private static final VERT_SRC:Ljava/lang/String; = "attribute vec2 aPos;\nattribute vec2 aUv;\nvarying vec2 vQuadUv;\nvoid main() {\n  vQuadUv = aUv;\n  gl_Position = vec4(aPos, 0.0, 1.0);\n}\n"

.field private static activeRelay:LGCamAuxVideoRelay;

.field public static volatile amberModeActive:Z

.field public static volatile hwVideoBokehSupported:Z

.field public static volatile portraitModeActive:Z


# instance fields
.field private aPosLoc:I

.field private aUvLoc:I

.field private camSurface:Landroid/view/Surface;

.field private final codecSurface:Landroid/view/Surface;

.field private eglContext:Landroid/opengl/EGLContext;

.field private eglDisplay:Landroid/opengl/EGLDisplay;

.field private eglSurface:Landroid/opengl/EGLSurface;

.field private frameCount:J

.field private glHandler:Landroid/os/Handler;

.field private glThread:Landroid/os/HandlerThread;

.field private final height:I

.field private lastPtsNs:J

.field private oesTexId:I

.field private program:I

.field private final quadBuf:Ljava/nio/FloatBuffer;

.field private volatile released:Z

.field private final stMatrix:[F

.field private surfaceTexture:Landroid/graphics/SurfaceTexture;

.field private uBokehLoc:I

.field private uExtraZoomLoc:I

.field private uTexLoc:I

.field private uTexMatrixLoc:I

.field private uTexelStepLoc:I

.field private final width:I


# direct methods
.method static bridge synthetic -$$Nest$fgetcamSurface(LGCamAuxVideoRelay;)Landroid/view/Surface;
    .locals 0

    iget-object p0, p0, LGCamAuxVideoRelay;->camSurface:Landroid/view/Surface;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$minitGl(LGCamAuxVideoRelay;)V
    .locals 0

    invoke-direct {p0}, LGCamAuxVideoRelay;->initGl()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mreleaseGl(LGCamAuxVideoRelay;)V
    .locals 0

    invoke-direct {p0}, LGCamAuxVideoRelay;->releaseGl()V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 1

    .line 27
    const/4 v0, 0x0

    sput-boolean v0, LGCamAuxVideoRelay;->amberModeActive:Z

    .line 28
    sput-boolean v0, LGCamAuxVideoRelay;->portraitModeActive:Z

    .line 29
    sput-boolean v0, LGCamAuxVideoRelay;->hwVideoBokehSupported:Z

    .line 31
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, LGCamAuxVideoRelay;->LOCK:Ljava/lang/Object;

    .line 32
    const/4 v0, 0x0

    sput-object v0, LGCamAuxVideoRelay;->activeRelay:LGCamAuxVideoRelay;

    .line 61
    const/16 v0, 0x10

    new-array v0, v0, [F

    fill-array-data v0, :array_0

    sput-object v0, LGCamAuxVideoRelay;->QUAD_VERTS:[F

    return-void

    nop

    :array_0
    .array-data 4
        -0x40800000    # -1.0f
        -0x40800000    # -1.0f
        0x0
        0x0
        0x3f800000    # 1.0f
        -0x40800000    # -1.0f
        0x3f800000    # 1.0f
        0x0
        -0x40800000    # -1.0f
        0x3f800000    # 1.0f
        0x0
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
    .end array-data
.end method

.method private constructor <init>(Landroid/view/Surface;II)V
    .locals 3

    .line 126
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 40
    sget-object v0, Landroid/opengl/EGL14;->EGL_NO_DISPLAY:Landroid/opengl/EGLDisplay;

    iput-object v0, p0, LGCamAuxVideoRelay;->eglDisplay:Landroid/opengl/EGLDisplay;

    .line 41
    sget-object v0, Landroid/opengl/EGL14;->EGL_NO_CONTEXT:Landroid/opengl/EGLContext;

    iput-object v0, p0, LGCamAuxVideoRelay;->eglContext:Landroid/opengl/EGLContext;

    .line 42
    sget-object v0, Landroid/opengl/EGL14;->EGL_NO_SURFACE:Landroid/opengl/EGLSurface;

    iput-object v0, p0, LGCamAuxVideoRelay;->eglSurface:Landroid/opengl/EGLSurface;

    .line 43
    const/4 v0, 0x0

    iput v0, p0, LGCamAuxVideoRelay;->oesTexId:I

    .line 44
    iput v0, p0, LGCamAuxVideoRelay;->program:I

    .line 45
    const/4 v1, -0x1

    iput v1, p0, LGCamAuxVideoRelay;->aPosLoc:I

    .line 46
    iput v1, p0, LGCamAuxVideoRelay;->aUvLoc:I

    .line 47
    iput v1, p0, LGCamAuxVideoRelay;->uTexMatrixLoc:I

    .line 48
    iput v1, p0, LGCamAuxVideoRelay;->uExtraZoomLoc:I

    .line 49
    iput v1, p0, LGCamAuxVideoRelay;->uBokehLoc:I

    .line 50
    iput v1, p0, LGCamAuxVideoRelay;->uTexelStepLoc:I

    .line 51
    iput v1, p0, LGCamAuxVideoRelay;->uTexLoc:I

    .line 55
    const/16 v1, 0x10

    new-array v1, v1, [F

    iput-object v1, p0, LGCamAuxVideoRelay;->stMatrix:[F

    .line 57
    iput-boolean v0, p0, LGCamAuxVideoRelay;->released:Z

    .line 58
    const-wide/16 v1, 0x0

    iput-wide v1, p0, LGCamAuxVideoRelay;->frameCount:J

    .line 59
    iput-wide v1, p0, LGCamAuxVideoRelay;->lastPtsNs:J

    .line 127
    iput-object p1, p0, LGCamAuxVideoRelay;->codecSurface:Landroid/view/Surface;

    .line 128
    if-lez p2, :cond_0

    goto :goto_0

    :cond_0
    const/16 p2, 0x780

    :goto_0
    iput p2, p0, LGCamAuxVideoRelay;->width:I

    .line 129
    if-lez p3, :cond_1

    goto :goto_1

    :cond_1
    const/16 p3, 0x438

    :goto_1
    iput p3, p0, LGCamAuxVideoRelay;->height:I

    .line 130
    sget-object p1, LGCamAuxVideoRelay;->QUAD_VERTS:[F

    array-length p1, p1

    mul-int/lit8 p1, p1, 0x4

    invoke-static {p1}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object p1

    .line 131
    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    .line 132
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->asFloatBuffer()Ljava/nio/FloatBuffer;

    move-result-object p1

    iput-object p1, p0, LGCamAuxVideoRelay;->quadBuf:Ljava/nio/FloatBuffer;

    .line 133
    iget-object p1, p0, LGCamAuxVideoRelay;->quadBuf:Ljava/nio/FloatBuffer;

    sget-object p2, LGCamAuxVideoRelay;->QUAD_VERTS:[F

    invoke-virtual {p1, p2}, Ljava/nio/FloatBuffer;->put([F)Ljava/nio/FloatBuffer;

    .line 134
    iget-object p1, p0, LGCamAuxVideoRelay;->quadBuf:Ljava/nio/FloatBuffer;

    invoke-virtual {p1, v0}, Ljava/nio/FloatBuffer;->position(I)Ljava/nio/FloatBuffer;

    .line 135
    iget-object p1, p0, LGCamAuxVideoRelay;->stMatrix:[F

    invoke-static {p1, v0}, Landroid/opengl/Matrix;->setIdentityM([FI)V

    .line 136
    return-void
.end method

.method private static buildProgram(Ljava/lang/String;Ljava/lang/String;)I
    .locals 1

    .line 392
    const v0, 0x8b31

    invoke-static {v0, p0}, LGCamAuxVideoRelay;->compileShader(ILjava/lang/String;)I

    move-result p0

    .line 393
    const v0, 0x8b30

    invoke-static {v0, p1}, LGCamAuxVideoRelay;->compileShader(ILjava/lang/String;)I

    move-result p1

    .line 394
    invoke-static {}, Landroid/opengl/GLES20;->glCreateProgram()I

    move-result v0

    .line 395
    invoke-static {v0, p0}, Landroid/opengl/GLES20;->glAttachShader(II)V

    .line 396
    invoke-static {v0, p1}, Landroid/opengl/GLES20;->glAttachShader(II)V

    .line 397
    invoke-static {v0}, Landroid/opengl/GLES20;->glLinkProgram(I)V

    .line 398
    invoke-static {p0}, Landroid/opengl/GLES20;->glDeleteShader(I)V

    .line 399
    invoke-static {p1}, Landroid/opengl/GLES20;->glDeleteShader(I)V

    .line 400
    return v0
.end method

.method private static compileShader(ILjava/lang/String;)I
    .locals 0

    .line 404
    invoke-static {p0}, Landroid/opengl/GLES20;->glCreateShader(I)I

    move-result p0

    .line 405
    invoke-static {p0, p1}, Landroid/opengl/GLES20;->glShaderSource(ILjava/lang/String;)V

    .line 406
    invoke-static {p0}, Landroid/opengl/GLES20;->glCompileShader(I)V

    .line 407
    return p0
.end method

.method private init()Z
    .locals 5

    .line 190
    new-instance v0, Landroid/os/HandlerThread;

    const-string v1, "GCamAuxVideoGL"

    invoke-direct {v0, v1}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, LGCamAuxVideoRelay;->glThread:Landroid/os/HandlerThread;

    .line 191
    iget-object v0, p0, LGCamAuxVideoRelay;->glThread:Landroid/os/HandlerThread;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->start()V

    .line 192
    new-instance v0, Landroid/os/Handler;

    iget-object v1, p0, LGCamAuxVideoRelay;->glThread:Landroid/os/HandlerThread;

    invoke-virtual {v1}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, LGCamAuxVideoRelay;->glHandler:Landroid/os/Handler;

    .line 193
    const/4 v0, 0x1

    new-array v1, v0, [Z

    .line 194
    new-instance v2, Ljava/util/concurrent/CountDownLatch;

    invoke-direct {v2, v0}, Ljava/util/concurrent/CountDownLatch;-><init>(I)V

    .line 195
    iget-object v0, p0, LGCamAuxVideoRelay;->glHandler:Landroid/os/Handler;

    new-instance v3, LGCamAuxVideoRelay$1;

    invoke-direct {v3, p0, v1, v2}, LGCamAuxVideoRelay$1;-><init>(LGCamAuxVideoRelay;[ZLjava/util/concurrent/CountDownLatch;)V

    invoke-virtual {v0, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 210
    :try_start_0
    sget-object v0, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v3, 0x5dc

    invoke-virtual {v2, v3, v4, v0}, Ljava/util/concurrent/CountDownLatch;->await(JLjava/util/concurrent/TimeUnit;)Z
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    .line 213
    goto :goto_0

    .line 211
    :catch_0
    move-exception v0

    .line 212
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V

    .line 214
    :goto_0
    const/4 v0, 0x0

    aget-boolean v0, v1, v0

    return v0
.end method

.method private initGl()V
    .locals 13

    .line 218
    const/4 v0, 0x0

    invoke-static {v0}, Landroid/opengl/EGL14;->eglGetDisplay(I)Landroid/opengl/EGLDisplay;

    move-result-object v1

    iput-object v1, p0, LGCamAuxVideoRelay;->eglDisplay:Landroid/opengl/EGLDisplay;

    .line 219
    iget-object v1, p0, LGCamAuxVideoRelay;->eglDisplay:Landroid/opengl/EGLDisplay;

    sget-object v2, Landroid/opengl/EGL14;->EGL_NO_DISPLAY:Landroid/opengl/EGLDisplay;

    if-eq v1, v2, :cond_5

    .line 220
    const/4 v1, 0x2

    new-array v2, v1, [I

    .line 221
    iget-object v3, p0, LGCamAuxVideoRelay;->eglDisplay:Landroid/opengl/EGLDisplay;

    const/4 v4, 0x1

    invoke-static {v3, v2, v0, v2, v4}, Landroid/opengl/EGL14;->eglInitialize(Landroid/opengl/EGLDisplay;[II[II)Z

    move-result v2

    if-eqz v2, :cond_4

    .line 222
    const/16 v2, 0xd

    new-array v6, v2, [I

    fill-array-data v6, :array_0

    .line 231
    new-array v2, v4, [Landroid/opengl/EGLConfig;

    .line 232
    new-array v3, v4, [I

    .line 233
    iget-object v5, p0, LGCamAuxVideoRelay;->eglDisplay:Landroid/opengl/EGLDisplay;

    const/4 v10, 0x1

    const/4 v12, 0x0

    const/4 v7, 0x0

    const/4 v9, 0x0

    move-object v8, v2

    move-object v11, v3

    invoke-static/range {v5 .. v12}, Landroid/opengl/EGL14;->eglChooseConfig(Landroid/opengl/EGLDisplay;[II[Landroid/opengl/EGLConfig;II[II)Z

    move-result v5

    if-eqz v5, :cond_3

    aget v3, v3, v0

    if-lez v3, :cond_3

    .line 236
    const/16 v3, 0x3098

    const/16 v5, 0x3038

    filled-new-array {v3, v1, v5}, [I

    move-result-object v1

    .line 237
    iget-object v3, p0, LGCamAuxVideoRelay;->eglDisplay:Landroid/opengl/EGLDisplay;

    aget-object v6, v2, v0

    sget-object v7, Landroid/opengl/EGL14;->EGL_NO_CONTEXT:Landroid/opengl/EGLContext;

    invoke-static {v3, v6, v7, v1, v0}, Landroid/opengl/EGL14;->eglCreateContext(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLConfig;Landroid/opengl/EGLContext;[II)Landroid/opengl/EGLContext;

    move-result-object v1

    iput-object v1, p0, LGCamAuxVideoRelay;->eglContext:Landroid/opengl/EGLContext;

    .line 238
    iget-object v1, p0, LGCamAuxVideoRelay;->eglContext:Landroid/opengl/EGLContext;

    sget-object v3, Landroid/opengl/EGL14;->EGL_NO_CONTEXT:Landroid/opengl/EGLContext;

    if-eq v1, v3, :cond_2

    .line 239
    filled-new-array {v5}, [I

    move-result-object v1

    .line 240
    iget-object v3, p0, LGCamAuxVideoRelay;->eglDisplay:Landroid/opengl/EGLDisplay;

    aget-object v2, v2, v0

    iget-object v5, p0, LGCamAuxVideoRelay;->codecSurface:Landroid/view/Surface;

    invoke-static {v3, v2, v5, v1, v0}, Landroid/opengl/EGL14;->eglCreateWindowSurface(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLConfig;Ljava/lang/Object;[II)Landroid/opengl/EGLSurface;

    move-result-object v1

    iput-object v1, p0, LGCamAuxVideoRelay;->eglSurface:Landroid/opengl/EGLSurface;

    .line 241
    iget-object v1, p0, LGCamAuxVideoRelay;->eglSurface:Landroid/opengl/EGLSurface;

    sget-object v2, Landroid/opengl/EGL14;->EGL_NO_SURFACE:Landroid/opengl/EGLSurface;

    if-eq v1, v2, :cond_1

    .line 242
    iget-object v1, p0, LGCamAuxVideoRelay;->eglDisplay:Landroid/opengl/EGLDisplay;

    iget-object v2, p0, LGCamAuxVideoRelay;->eglSurface:Landroid/opengl/EGLSurface;

    iget-object v3, p0, LGCamAuxVideoRelay;->eglSurface:Landroid/opengl/EGLSurface;

    iget-object v5, p0, LGCamAuxVideoRelay;->eglContext:Landroid/opengl/EGLContext;

    invoke-static {v1, v2, v3, v5}, Landroid/opengl/EGL14;->eglMakeCurrent(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLSurface;Landroid/opengl/EGLSurface;Landroid/opengl/EGLContext;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 246
    new-array v1, v4, [I

    .line 247
    invoke-static {v4, v1, v0}, Landroid/opengl/GLES20;->glGenTextures(I[II)V

    .line 248
    aget v0, v1, v0

    iput v0, p0, LGCamAuxVideoRelay;->oesTexId:I

    .line 249
    iget v0, p0, LGCamAuxVideoRelay;->oesTexId:I

    const v1, 0x8d65

    invoke-static {v1, v0}, Landroid/opengl/GLES20;->glBindTexture(II)V

    .line 250
    const/16 v0, 0x2801

    const/16 v2, 0x2601

    invoke-static {v1, v0, v2}, Landroid/opengl/GLES20;->glTexParameteri(III)V

    .line 251
    const/16 v0, 0x2800

    invoke-static {v1, v0, v2}, Landroid/opengl/GLES20;->glTexParameteri(III)V

    .line 252
    const/16 v0, 0x2802

    const v2, 0x812f

    invoke-static {v1, v0, v2}, Landroid/opengl/GLES20;->glTexParameteri(III)V

    .line 253
    const/16 v0, 0x2803

    invoke-static {v1, v0, v2}, Landroid/opengl/GLES20;->glTexParameteri(III)V

    .line 255
    const-string v0, "attribute vec2 aPos;\nattribute vec2 aUv;\nvarying vec2 vQuadUv;\nvoid main() {\n  vQuadUv = aUv;\n  gl_Position = vec4(aPos, 0.0, 1.0);\n}\n"

    const-string v1, "#extension GL_OES_EGL_image_external : require\nprecision mediump float;\nuniform samplerExternalOES uTex;\nuniform mat4 uTexMatrix;\nuniform float uExtraZoom;\nuniform float uBokeh;\nuniform vec2 uTexelStep;\nvarying vec2 vQuadUv;\nvec2 mapUv(vec2 qUv) {\n  vec2 zUv = (qUv - 0.5) / uExtraZoom + 0.5;\n  return (uTexMatrix * vec4(clamp(zUv, 0.0, 1.0), 0.0, 1.0)).xy;\n}\nvoid main() {\n  vec2 uv = mapUv(vQuadUv);\n  vec4 baseCol = texture2D(uTex, uv);\n  if (uBokeh < 0.01) {\n    gl_FragColor = baseCol;\n    return;\n  }\n  vec2 d = (vQuadUv - vec2(0.5, 0.46)) / vec2(0.27, 0.39);\n  float mask = smoothstep(0.65, 1.35, dot(d, d));\n  float blurAmt = mask * uBokeh;\n  if (blurAmt < 0.02) {\n    gl_FragColor = baseCol;\n    return;\n  }\n  vec2 stepUv = uTexelStep * (2.5 + 11.5 * blurAmt);\n  vec4 sum = baseCol * 0.12;\n  sum += texture2D(uTex, mapUv(vQuadUv + vec2( stepUv.x, 0.0))) * 0.08;\n  sum += texture2D(uTex, mapUv(vQuadUv + vec2(-stepUv.x, 0.0))) * 0.08;\n  sum += texture2D(uTex, mapUv(vQuadUv + vec2(0.0,  stepUv.y))) * 0.08;\n  sum += texture2D(uTex, mapUv(vQuadUv + vec2(0.0, -stepUv.y))) * 0.08;\n  sum += texture2D(uTex, mapUv(vQuadUv + vec2( 0.707*stepUv.x,  0.707*stepUv.y))) * 0.07;\n  sum += texture2D(uTex, mapUv(vQuadUv + vec2(-0.707*stepUv.x,  0.707*stepUv.y))) * 0.07;\n  sum += texture2D(uTex, mapUv(vQuadUv + vec2( 0.707*stepUv.x, -0.707*stepUv.y))) * 0.07;\n  sum += texture2D(uTex, mapUv(vQuadUv + vec2(-0.707*stepUv.x, -0.707*stepUv.y))) * 0.07;\n  vec2 step2 = stepUv * 2.1;\n  sum += texture2D(uTex, mapUv(vQuadUv + vec2( step2.x,  0.38*step2.y))) * 0.035;\n  sum += texture2D(uTex, mapUv(vQuadUv + vec2(-step2.x, -0.38*step2.y))) * 0.035;\n  sum += texture2D(uTex, mapUv(vQuadUv + vec2( 0.38*step2.x, -step2.y))) * 0.035;\n  sum += texture2D(uTex, mapUv(vQuadUv + vec2(-0.38*step2.x,  step2.y))) * 0.035;\n  sum += texture2D(uTex, mapUv(vQuadUv + vec2( step2.x, -0.38*step2.y))) * 0.035;\n  sum += texture2D(uTex, mapUv(vQuadUv + vec2(-step2.x,  0.38*step2.y))) * 0.035;\n  sum += texture2D(uTex, mapUv(vQuadUv + vec2(-0.38*step2.x, -step2.y))) * 0.035;\n  sum += texture2D(uTex, mapUv(vQuadUv + vec2( 0.38*step2.x,  step2.y))) * 0.035;\n  gl_FragColor = mix(baseCol, sum, clamp(blurAmt, 0.0, 1.0));\n}\n"

    invoke-static {v0, v1}, LGCamAuxVideoRelay;->buildProgram(Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    iput v0, p0, LGCamAuxVideoRelay;->program:I

    .line 256
    iget v0, p0, LGCamAuxVideoRelay;->program:I

    const-string v1, "aPos"

    invoke-static {v0, v1}, Landroid/opengl/GLES20;->glGetAttribLocation(ILjava/lang/String;)I

    move-result v0

    iput v0, p0, LGCamAuxVideoRelay;->aPosLoc:I

    .line 257
    iget v0, p0, LGCamAuxVideoRelay;->program:I

    const-string v1, "aUv"

    invoke-static {v0, v1}, Landroid/opengl/GLES20;->glGetAttribLocation(ILjava/lang/String;)I

    move-result v0

    iput v0, p0, LGCamAuxVideoRelay;->aUvLoc:I

    .line 258
    iget v0, p0, LGCamAuxVideoRelay;->program:I

    const-string v1, "uTexMatrix"

    invoke-static {v0, v1}, Landroid/opengl/GLES20;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v0

    iput v0, p0, LGCamAuxVideoRelay;->uTexMatrixLoc:I

    .line 259
    iget v0, p0, LGCamAuxVideoRelay;->program:I

    const-string v1, "uExtraZoom"

    invoke-static {v0, v1}, Landroid/opengl/GLES20;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v0

    iput v0, p0, LGCamAuxVideoRelay;->uExtraZoomLoc:I

    .line 260
    iget v0, p0, LGCamAuxVideoRelay;->program:I

    const-string v1, "uBokeh"

    invoke-static {v0, v1}, Landroid/opengl/GLES20;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v0

    iput v0, p0, LGCamAuxVideoRelay;->uBokehLoc:I

    .line 261
    iget v0, p0, LGCamAuxVideoRelay;->program:I

    const-string v1, "uTexelStep"

    invoke-static {v0, v1}, Landroid/opengl/GLES20;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v0

    iput v0, p0, LGCamAuxVideoRelay;->uTexelStepLoc:I

    .line 262
    iget v0, p0, LGCamAuxVideoRelay;->program:I

    const-string v1, "uTex"

    invoke-static {v0, v1}, Landroid/opengl/GLES20;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v0

    iput v0, p0, LGCamAuxVideoRelay;->uTexLoc:I

    .line 264
    new-instance v0, Landroid/graphics/SurfaceTexture;

    iget v1, p0, LGCamAuxVideoRelay;->oesTexId:I

    invoke-direct {v0, v1}, Landroid/graphics/SurfaceTexture;-><init>(I)V

    iput-object v0, p0, LGCamAuxVideoRelay;->surfaceTexture:Landroid/graphics/SurfaceTexture;

    .line 265
    iget-object v0, p0, LGCamAuxVideoRelay;->surfaceTexture:Landroid/graphics/SurfaceTexture;

    iget v1, p0, LGCamAuxVideoRelay;->width:I

    iget v2, p0, LGCamAuxVideoRelay;->height:I

    invoke-virtual {v0, v1, v2}, Landroid/graphics/SurfaceTexture;->setDefaultBufferSize(II)V

    .line 266
    iget-object v0, p0, LGCamAuxVideoRelay;->surfaceTexture:Landroid/graphics/SurfaceTexture;

    iget-object v1, p0, LGCamAuxVideoRelay;->glHandler:Landroid/os/Handler;

    invoke-virtual {v0, p0, v1}, Landroid/graphics/SurfaceTexture;->setOnFrameAvailableListener(Landroid/graphics/SurfaceTexture$OnFrameAvailableListener;Landroid/os/Handler;)V

    .line 267
    new-instance v0, Landroid/view/Surface;

    iget-object v1, p0, LGCamAuxVideoRelay;->surfaceTexture:Landroid/graphics/SurfaceTexture;

    invoke-direct {v0, v1}, Landroid/view/Surface;-><init>(Landroid/graphics/SurfaceTexture;)V

    iput-object v0, p0, LGCamAuxVideoRelay;->camSurface:Landroid/view/Surface;

    .line 268
    return-void

    .line 243
    :cond_0
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "eglMakeCurrent failed"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 241
    :cond_1
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "eglCreateWindowSurface failed"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 238
    :cond_2
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "eglCreateContext failed"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 234
    :cond_3
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "eglChooseConfig failed"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 221
    :cond_4
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "eglInitialize failed"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 219
    :cond_5
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "no egl display"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0

    nop

    :array_0
    .array-data 4
        0x3024
        0x8
        0x3023
        0x8
        0x3022
        0x8
        0x3021
        0x8
        0x3040
        0x4
        0x3142
        0x1
        0x3038
    .end array-data
.end method

.method private release()V
    .locals 4

    .line 329
    const/4 v0, 0x1

    iput-boolean v0, p0, LGCamAuxVideoRelay;->released:Z

    .line 330
    new-instance v1, Ljava/util/concurrent/CountDownLatch;

    invoke-direct {v1, v0}, Ljava/util/concurrent/CountDownLatch;-><init>(I)V

    .line 331
    iget-object v0, p0, LGCamAuxVideoRelay;->glHandler:Landroid/os/Handler;

    .line 332
    if-eqz v0, :cond_0

    .line 333
    new-instance v2, LGCamAuxVideoRelay$2;

    invoke-direct {v2, p0, v1}, LGCamAuxVideoRelay$2;-><init>(LGCamAuxVideoRelay;Ljava/util/concurrent/CountDownLatch;)V

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 343
    :try_start_0
    sget-object v0, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v2, 0x258

    invoke-virtual {v1, v2, v3, v0}, Ljava/util/concurrent/CountDownLatch;->await(JLjava/util/concurrent/TimeUnit;)Z
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 344
    :catch_0
    move-exception v0

    .line 345
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V

    .line 346
    :goto_0
    goto :goto_1

    .line 348
    :cond_0
    invoke-direct {p0}, LGCamAuxVideoRelay;->releaseGl()V

    .line 350
    :goto_1
    iget-object v0, p0, LGCamAuxVideoRelay;->glThread:Landroid/os/HandlerThread;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 351
    iget-object v0, p0, LGCamAuxVideoRelay;->glThread:Landroid/os/HandlerThread;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->quitSafely()Z

    .line 352
    iput-object v1, p0, LGCamAuxVideoRelay;->glThread:Landroid/os/HandlerThread;

    .line 354
    :cond_1
    iput-object v1, p0, LGCamAuxVideoRelay;->glHandler:Landroid/os/Handler;

    .line 355
    return-void
.end method

.method public static releaseActiveRelay()V
    .locals 4

    .line 177
    sget-object v0, LGCamAuxVideoRelay;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 178
    :try_start_0
    sget-object v1, LGCamAuxVideoRelay;->activeRelay:LGCamAuxVideoRelay;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-eqz v1, :cond_0

    .line 180
    :try_start_1
    sget-object v1, LGCamAuxVideoRelay;->activeRelay:LGCamAuxVideoRelay;

    invoke-direct {v1}, LGCamAuxVideoRelay;->release()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 183
    goto :goto_0

    .line 181
    :catchall_0
    move-exception v1

    .line 182
    :try_start_2
    const-string v2, "GCamAux"

    const-string v3, "VideoRelay release err"

    invoke-static {v2, v3, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 184
    :goto_0
    const/4 v1, 0x0

    sput-object v1, LGCamAuxVideoRelay;->activeRelay:LGCamAuxVideoRelay;

    .line 186
    :cond_0
    monitor-exit v0

    .line 187
    return-void

    .line 186
    :catchall_1
    move-exception v1

    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    throw v1
.end method

.method private releaseGl()V
    .locals 4

    .line 358
    iget-object v0, p0, LGCamAuxVideoRelay;->surfaceTexture:Landroid/graphics/SurfaceTexture;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 359
    :try_start_0
    iget-object v0, p0, LGCamAuxVideoRelay;->surfaceTexture:Landroid/graphics/SurfaceTexture;

    invoke-virtual {v0, v1}, Landroid/graphics/SurfaceTexture;->setOnFrameAvailableListener(Landroid/graphics/SurfaceTexture$OnFrameAvailableListener;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    .line 360
    :goto_0
    :try_start_1
    iget-object v0, p0, LGCamAuxVideoRelay;->surfaceTexture:Landroid/graphics/SurfaceTexture;

    invoke-virtual {v0}, Landroid/graphics/SurfaceTexture;->release()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v0

    .line 361
    :goto_1
    iput-object v1, p0, LGCamAuxVideoRelay;->surfaceTexture:Landroid/graphics/SurfaceTexture;

    .line 363
    :cond_0
    iget-object v0, p0, LGCamAuxVideoRelay;->camSurface:Landroid/view/Surface;

    if-eqz v0, :cond_1

    .line 364
    :try_start_2
    iget-object v0, p0, LGCamAuxVideoRelay;->camSurface:Landroid/view/Surface;

    invoke-virtual {v0}, Landroid/view/Surface;->release()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_2

    :catchall_2
    move-exception v0

    .line 365
    :goto_2
    iput-object v1, p0, LGCamAuxVideoRelay;->camSurface:Landroid/view/Surface;

    .line 367
    :cond_1
    iget v0, p0, LGCamAuxVideoRelay;->oesTexId:I

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    .line 368
    iget v0, p0, LGCamAuxVideoRelay;->oesTexId:I

    filled-new-array {v0}, [I

    move-result-object v0

    .line 369
    const/4 v2, 0x1

    :try_start_3
    invoke-static {v2, v0, v1}, Landroid/opengl/GLES20;->glDeleteTextures(I[II)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    goto :goto_3

    :catchall_3
    move-exception v0

    .line 370
    :goto_3
    iput v1, p0, LGCamAuxVideoRelay;->oesTexId:I

    .line 372
    :cond_2
    iget v0, p0, LGCamAuxVideoRelay;->program:I

    if-eqz v0, :cond_3

    .line 373
    :try_start_4
    iget v0, p0, LGCamAuxVideoRelay;->program:I

    invoke-static {v0}, Landroid/opengl/GLES20;->glDeleteProgram(I)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_4

    goto :goto_4

    :catchall_4
    move-exception v0

    .line 374
    :goto_4
    iput v1, p0, LGCamAuxVideoRelay;->program:I

    .line 376
    :cond_3
    iget-object v0, p0, LGCamAuxVideoRelay;->eglDisplay:Landroid/opengl/EGLDisplay;

    sget-object v1, Landroid/opengl/EGL14;->EGL_NO_DISPLAY:Landroid/opengl/EGLDisplay;

    if-eq v0, v1, :cond_6

    .line 377
    :try_start_5
    iget-object v0, p0, LGCamAuxVideoRelay;->eglDisplay:Landroid/opengl/EGLDisplay;

    sget-object v1, Landroid/opengl/EGL14;->EGL_NO_SURFACE:Landroid/opengl/EGLSurface;

    sget-object v2, Landroid/opengl/EGL14;->EGL_NO_SURFACE:Landroid/opengl/EGLSurface;

    sget-object v3, Landroid/opengl/EGL14;->EGL_NO_CONTEXT:Landroid/opengl/EGLContext;

    invoke-static {v0, v1, v2, v3}, Landroid/opengl/EGL14;->eglMakeCurrent(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLSurface;Landroid/opengl/EGLSurface;Landroid/opengl/EGLContext;)Z
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_5

    goto :goto_5

    :catchall_5
    move-exception v0

    .line 378
    :goto_5
    iget-object v0, p0, LGCamAuxVideoRelay;->eglSurface:Landroid/opengl/EGLSurface;

    sget-object v1, Landroid/opengl/EGL14;->EGL_NO_SURFACE:Landroid/opengl/EGLSurface;

    if-eq v0, v1, :cond_4

    .line 379
    :try_start_6
    iget-object v0, p0, LGCamAuxVideoRelay;->eglDisplay:Landroid/opengl/EGLDisplay;

    iget-object v1, p0, LGCamAuxVideoRelay;->eglSurface:Landroid/opengl/EGLSurface;

    invoke-static {v0, v1}, Landroid/opengl/EGL14;->eglDestroySurface(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLSurface;)Z
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_6

    goto :goto_6

    :catchall_6
    move-exception v0

    .line 380
    :goto_6
    sget-object v0, Landroid/opengl/EGL14;->EGL_NO_SURFACE:Landroid/opengl/EGLSurface;

    iput-object v0, p0, LGCamAuxVideoRelay;->eglSurface:Landroid/opengl/EGLSurface;

    .line 382
    :cond_4
    iget-object v0, p0, LGCamAuxVideoRelay;->eglContext:Landroid/opengl/EGLContext;

    sget-object v1, Landroid/opengl/EGL14;->EGL_NO_CONTEXT:Landroid/opengl/EGLContext;

    if-eq v0, v1, :cond_5

    .line 383
    :try_start_7
    iget-object v0, p0, LGCamAuxVideoRelay;->eglDisplay:Landroid/opengl/EGLDisplay;

    iget-object v1, p0, LGCamAuxVideoRelay;->eglContext:Landroid/opengl/EGLContext;

    invoke-static {v0, v1}, Landroid/opengl/EGL14;->eglDestroyContext(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLContext;)Z
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_7

    goto :goto_7

    :catchall_7
    move-exception v0

    .line 384
    :goto_7
    sget-object v0, Landroid/opengl/EGL14;->EGL_NO_CONTEXT:Landroid/opengl/EGLContext;

    iput-object v0, p0, LGCamAuxVideoRelay;->eglContext:Landroid/opengl/EGLContext;

    .line 386
    :cond_5
    :try_start_8
    iget-object v0, p0, LGCamAuxVideoRelay;->eglDisplay:Landroid/opengl/EGLDisplay;

    invoke-static {v0}, Landroid/opengl/EGL14;->eglTerminate(Landroid/opengl/EGLDisplay;)Z
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_8

    goto :goto_8

    :catchall_8
    move-exception v0

    .line 387
    :goto_8
    sget-object v0, Landroid/opengl/EGL14;->EGL_NO_DISPLAY:Landroid/opengl/EGLDisplay;

    iput-object v0, p0, LGCamAuxVideoRelay;->eglDisplay:Landroid/opengl/EGLDisplay;

    .line 389
    :cond_6
    return-void
.end method

.method public static setModeName(Ljava/lang/String;)V
    .locals 1

    .line 139
    if-nez p0, :cond_0

    return-void

    .line 140
    :cond_0
    const-string v0, "AMBER"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    sput-boolean v0, LGCamAuxVideoRelay;->amberModeActive:Z

    .line 141
    const-string v0, "PORTRAIT"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    sput-boolean p0, LGCamAuxVideoRelay;->portraitModeActive:Z

    .line 142
    return-void
.end method

.method public static wrapCameraSurface(Landroid/view/Surface;IIZZ)Landroid/view/Surface;
    .locals 4

    .line 145
    if-eqz p0, :cond_4

    invoke-virtual {p0}, Landroid/view/Surface;->isValid()Z

    move-result v0

    if-eqz v0, :cond_4

    if-nez p3, :cond_4

    if-eqz p4, :cond_0

    goto/16 :goto_1

    .line 148
    :cond_0
    sget-object p3, LGCamAuxVideoRelay;->LOCK:Ljava/lang/Object;

    monitor-enter p3

    .line 150
    :try_start_0
    sget-object p4, LGCamAuxVideoRelay;->activeRelay:LGCamAuxVideoRelay;

    if-eqz p4, :cond_1

    sget-object p4, LGCamAuxVideoRelay;->activeRelay:LGCamAuxVideoRelay;

    iget-boolean p4, p4, LGCamAuxVideoRelay;->released:Z

    if-nez p4, :cond_1

    sget-object p4, LGCamAuxVideoRelay;->activeRelay:LGCamAuxVideoRelay;

    iget-object p4, p4, LGCamAuxVideoRelay;->codecSurface:Landroid/view/Surface;

    if-ne p4, p0, :cond_1

    sget-object p4, LGCamAuxVideoRelay;->activeRelay:LGCamAuxVideoRelay;

    iget p4, p4, LGCamAuxVideoRelay;->width:I

    if-ne p4, p1, :cond_1

    sget-object p4, LGCamAuxVideoRelay;->activeRelay:LGCamAuxVideoRelay;

    iget p4, p4, LGCamAuxVideoRelay;->height:I

    if-ne p4, p2, :cond_1

    sget-object p4, LGCamAuxVideoRelay;->activeRelay:LGCamAuxVideoRelay;

    iget-object p4, p4, LGCamAuxVideoRelay;->camSurface:Landroid/view/Surface;

    if-eqz p4, :cond_1

    sget-object p4, LGCamAuxVideoRelay;->activeRelay:LGCamAuxVideoRelay;

    iget-object p4, p4, LGCamAuxVideoRelay;->camSurface:Landroid/view/Surface;

    .line 155
    invoke-virtual {p4}, Landroid/view/Surface;->isValid()Z

    move-result p4

    if-eqz p4, :cond_1

    .line 156
    sget-object p1, LGCamAuxVideoRelay;->activeRelay:LGCamAuxVideoRelay;

    iget-object p0, p1, LGCamAuxVideoRelay;->camSurface:Landroid/view/Surface;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :try_start_1
    monitor-exit p3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    return-object p0

    .line 158
    :cond_1
    :try_start_2
    sget-object p4, LGCamAuxVideoRelay;->activeRelay:LGCamAuxVideoRelay;

    if-eqz p4, :cond_2

    .line 159
    sget-object p4, LGCamAuxVideoRelay;->activeRelay:LGCamAuxVideoRelay;

    invoke-direct {p4}, LGCamAuxVideoRelay;->release()V

    .line 160
    const/4 p4, 0x0

    sput-object p4, LGCamAuxVideoRelay;->activeRelay:LGCamAuxVideoRelay;

    .line 162
    :cond_2
    new-instance p4, LGCamAuxVideoRelay;

    invoke-direct {p4, p0, p1, p2}, LGCamAuxVideoRelay;-><init>(Landroid/view/Surface;II)V

    .line 163
    invoke-direct {p4}, LGCamAuxVideoRelay;->init()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 164
    sput-object p4, LGCamAuxVideoRelay;->activeRelay:LGCamAuxVideoRelay;

    .line 165
    const-string v0, "GCamAux"

    sget-boolean v1, LGCamAuxVideoRelay;->amberModeActive:Z

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "VideoRelay active "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v2, "x"

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " amber="

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 166
    iget-object p0, p4, LGCamAuxVideoRelay;->camSurface:Landroid/view/Surface;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :try_start_3
    monitor-exit p3
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    return-object p0

    .line 168
    :cond_3
    :try_start_4
    invoke-direct {p4}, LGCamAuxVideoRelay;->release()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 171
    goto :goto_0

    .line 169
    :catchall_0
    move-exception p1

    .line 170
    :try_start_5
    const-string p2, "GCamAux"

    const-string p4, "VideoRelay wrapCameraSurface fallback"

    invoke-static {p2, p4, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 172
    :goto_0
    monitor-exit p3

    return-object p0

    .line 173
    :catchall_1
    move-exception p0

    monitor-exit p3
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    throw p0

    .line 146
    :cond_4
    :goto_1
    return-object p0
.end method


# virtual methods
.method public onFrameAvailable(Landroid/graphics/SurfaceTexture;)V
    .locals 14

    .line 272
    const-string v0, "GCamAux"

    iget-boolean v1, p0, LGCamAuxVideoRelay;->released:Z

    if-eqz v1, :cond_0

    return-void

    .line 274
    :cond_0
    const-wide/16 v1, 0x0

    :try_start_0
    iget-object v3, p0, LGCamAuxVideoRelay;->eglDisplay:Landroid/opengl/EGLDisplay;

    iget-object v4, p0, LGCamAuxVideoRelay;->eglSurface:Landroid/opengl/EGLSurface;

    iget-object v5, p0, LGCamAuxVideoRelay;->eglSurface:Landroid/opengl/EGLSurface;

    iget-object v6, p0, LGCamAuxVideoRelay;->eglContext:Landroid/opengl/EGLContext;

    invoke-static {v3, v4, v5, v6}, Landroid/opengl/EGL14;->eglMakeCurrent(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLSurface;Landroid/opengl/EGLSurface;Landroid/opengl/EGLContext;)Z

    move-result v3

    if-nez v3, :cond_1

    return-void

    .line 275
    :cond_1
    invoke-virtual {p1}, Landroid/graphics/SurfaceTexture;->updateTexImage()V

    .line 276
    iget-object v3, p0, LGCamAuxVideoRelay;->stMatrix:[F

    invoke-virtual {p1, v3}, Landroid/graphics/SurfaceTexture;->getTransformMatrix([F)V

    .line 277
    invoke-virtual {p1}, Landroid/graphics/SurfaceTexture;->getTimestamp()J

    move-result-wide v3

    .line 278
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v5

    .line 279
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtimeNanos()J

    move-result-wide v7

    .line 280
    cmp-long p1, v3, v1

    if-lez p1, :cond_2

    sub-long v9, v3, v7

    invoke-static {v9, v10}, Ljava/lang/Math;->abs(J)J

    move-result-wide v9

    sub-long v11, v3, v5

    invoke-static {v11, v12}, Ljava/lang/Math;->abs(J)J

    move-result-wide v11

    cmp-long p1, v9, v11

    if-gez p1, :cond_2

    .line 281
    sub-long/2addr v7, v5

    sub-long/2addr v3, v7

    goto :goto_0

    .line 282
    :cond_2
    nop

    .line 283
    :goto_0
    cmp-long p1, v3, v1

    if-gtz p1, :cond_3

    goto :goto_1

    :cond_3
    move-wide v5, v3

    .line 284
    :goto_1
    iget-wide v3, p0, LGCamAuxVideoRelay;->lastPtsNs:J

    cmp-long p1, v5, v3

    if-gtz p1, :cond_4

    iget-wide v3, p0, LGCamAuxVideoRelay;->lastPtsNs:J

    const-wide/16 v5, 0x3e8

    add-long/2addr v5, v3

    .line 285
    :cond_4
    iput-wide v5, p0, LGCamAuxVideoRelay;->lastPtsNs:J

    .line 286
    iget-object p1, p0, LGCamAuxVideoRelay;->eglDisplay:Landroid/opengl/EGLDisplay;

    iget-object v3, p0, LGCamAuxVideoRelay;->eglSurface:Landroid/opengl/EGLSurface;

    invoke-static {p1, v3, v5, v6}, Landroid/opengl/EGLExt;->eglPresentationTimeANDROID(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLSurface;J)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 288
    nop

    .line 290
    const/high16 p1, 0x3f800000    # 1.0f

    :try_start_1
    invoke-static {}, LGCamAux;->getExtraZoomFactor()F

    move-result v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 291
    cmpl-float v4, v3, p1

    if-lez v4, :cond_5

    const/high16 v4, 0x41200000    # 10.0f

    cmpg-float v4, v3, v4

    if-gtz v4, :cond_5

    goto :goto_2

    .line 292
    :cond_5
    move v3, p1

    :goto_2
    goto :goto_3

    :catchall_0
    move-exception v3

    move v3, p1

    .line 294
    :goto_3
    :try_start_2
    sget-boolean v4, LGCamAuxVideoRelay;->amberModeActive:Z

    if-eqz v4, :cond_6

    sget-boolean v4, LGCamAuxVideoRelay;->hwVideoBokehSupported:Z

    if-nez v4, :cond_6

    move v4, p1

    goto :goto_4

    :cond_6
    const/4 v4, 0x0

    .line 296
    :goto_4
    iget v5, p0, LGCamAuxVideoRelay;->width:I

    iget v6, p0, LGCamAuxVideoRelay;->height:I

    const/4 v7, 0x0

    invoke-static {v7, v7, v5, v6}, Landroid/opengl/GLES20;->glViewport(IIII)V

    .line 297
    iget v5, p0, LGCamAuxVideoRelay;->program:I

    invoke-static {v5}, Landroid/opengl/GLES20;->glUseProgram(I)V

    .line 299
    const v5, 0x84c0

    invoke-static {v5}, Landroid/opengl/GLES20;->glActiveTexture(I)V

    .line 300
    iget v5, p0, LGCamAuxVideoRelay;->oesTexId:I

    const v6, 0x8d65

    invoke-static {v6, v5}, Landroid/opengl/GLES20;->glBindTexture(II)V

    .line 301
    iget v5, p0, LGCamAuxVideoRelay;->uTexLoc:I

    invoke-static {v5, v7}, Landroid/opengl/GLES20;->glUniform1i(II)V

    .line 302
    iget v5, p0, LGCamAuxVideoRelay;->uTexMatrixLoc:I

    iget-object v6, p0, LGCamAuxVideoRelay;->stMatrix:[F

    const/4 v8, 0x1

    invoke-static {v5, v8, v7, v6, v7}, Landroid/opengl/GLES20;->glUniformMatrix4fv(IIZ[FI)V

    .line 303
    iget v5, p0, LGCamAuxVideoRelay;->uExtraZoomLoc:I

    invoke-static {v5, v3}, Landroid/opengl/GLES20;->glUniform1f(IF)V

    .line 304
    iget v5, p0, LGCamAuxVideoRelay;->uBokehLoc:I

    invoke-static {v5, v4}, Landroid/opengl/GLES20;->glUniform1f(IF)V

    .line 305
    iget v5, p0, LGCamAuxVideoRelay;->uTexelStepLoc:I

    iget v6, p0, LGCamAuxVideoRelay;->width:I

    int-to-float v6, v6

    div-float v6, p1, v6

    iget v8, p0, LGCamAuxVideoRelay;->height:I

    int-to-float v8, v8

    div-float/2addr p1, v8

    invoke-static {v5, v6, p1}, Landroid/opengl/GLES20;->glUniform2f(IFF)V

    .line 307
    iget-object p1, p0, LGCamAuxVideoRelay;->quadBuf:Ljava/nio/FloatBuffer;

    invoke-virtual {p1, v7}, Ljava/nio/FloatBuffer;->position(I)Ljava/nio/FloatBuffer;

    .line 308
    iget p1, p0, LGCamAuxVideoRelay;->aPosLoc:I

    invoke-static {p1}, Landroid/opengl/GLES20;->glEnableVertexAttribArray(I)V

    .line 309
    iget v8, p0, LGCamAuxVideoRelay;->aPosLoc:I

    iget-object v13, p0, LGCamAuxVideoRelay;->quadBuf:Ljava/nio/FloatBuffer;

    const/4 v9, 0x2

    const/16 v10, 0x1406

    const/4 v11, 0x0

    const/16 v12, 0x10

    invoke-static/range {v8 .. v13}, Landroid/opengl/GLES20;->glVertexAttribPointer(IIIZILjava/nio/Buffer;)V

    .line 310
    iget-object p1, p0, LGCamAuxVideoRelay;->quadBuf:Ljava/nio/FloatBuffer;

    const/4 v5, 0x2

    invoke-virtual {p1, v5}, Ljava/nio/FloatBuffer;->position(I)Ljava/nio/FloatBuffer;

    .line 311
    iget p1, p0, LGCamAuxVideoRelay;->aUvLoc:I

    invoke-static {p1}, Landroid/opengl/GLES20;->glEnableVertexAttribArray(I)V

    .line 312
    iget v8, p0, LGCamAuxVideoRelay;->aUvLoc:I

    iget-object v13, p0, LGCamAuxVideoRelay;->quadBuf:Ljava/nio/FloatBuffer;

    const/4 v9, 0x2

    const/16 v10, 0x1406

    const/4 v11, 0x0

    const/16 v12, 0x10

    invoke-static/range {v8 .. v13}, Landroid/opengl/GLES20;->glVertexAttribPointer(IIIZILjava/nio/Buffer;)V

    .line 314
    const/4 p1, 0x5

    const/4 v5, 0x4

    invoke-static {p1, v7, v5}, Landroid/opengl/GLES20;->glDrawArrays(III)V

    .line 315
    iget p1, p0, LGCamAuxVideoRelay;->aPosLoc:I

    invoke-static {p1}, Landroid/opengl/GLES20;->glDisableVertexAttribArray(I)V

    .line 316
    iget p1, p0, LGCamAuxVideoRelay;->aUvLoc:I

    invoke-static {p1}, Landroid/opengl/GLES20;->glDisableVertexAttribArray(I)V

    .line 318
    iget-object p1, p0, LGCamAuxVideoRelay;->eglDisplay:Landroid/opengl/EGLDisplay;

    iget-object v5, p0, LGCamAuxVideoRelay;->eglSurface:Landroid/opengl/EGLSurface;

    invoke-static {p1, v5}, Landroid/opengl/EGL14;->eglSwapBuffers(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLSurface;)Z

    .line 319
    iget-wide v5, p0, LGCamAuxVideoRelay;->frameCount:J

    const-wide/16 v7, 0x1

    add-long/2addr v5, v7

    iput-wide v5, p0, LGCamAuxVideoRelay;->frameCount:J

    .line 320
    iget-wide v5, p0, LGCamAuxVideoRelay;->frameCount:J

    cmp-long p1, v5, v7

    if-eqz p1, :cond_7

    iget-wide v5, p0, LGCamAuxVideoRelay;->frameCount:J

    const-wide/16 v7, 0x78

    rem-long/2addr v5, v7

    cmp-long p1, v5, v1

    if-nez p1, :cond_8

    const p1, 0x3f8147ae    # 1.01f

    cmpl-float p1, v3, p1

    if-gtz p1, :cond_7

    const p1, 0x3c23d70a    # 0.01f

    cmpl-float p1, v4, p1

    if-lez p1, :cond_8

    .line 321
    :cond_7
    iget-wide v5, p0, LGCamAuxVideoRelay;->frameCount:J

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "VideoRelay frame#"

    invoke-virtual {p1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v5, " extraZoom="

    invoke-virtual {p1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v3, " bokeh="

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 325
    :cond_8
    goto :goto_5

    .line 323
    :catchall_1
    move-exception p1

    .line 324
    iget-wide v3, p0, LGCamAuxVideoRelay;->frameCount:J

    cmp-long v1, v3, v1

    if-nez v1, :cond_9

    const-string v1, "VideoRelay draw err"

    invoke-static {v0, v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 326
    :cond_9
    :goto_5
    return-void
.end method
