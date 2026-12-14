import android.graphics.SurfaceTexture;
import android.opengl.EGL14;
import android.opengl.EGLConfig;
import android.opengl.EGLContext;
import android.opengl.EGLDisplay;
import android.opengl.EGLExt;
import android.opengl.EGLSurface;
import android.opengl.GLES11Ext;
import android.opengl.GLES20;
import android.opengl.Matrix;
import android.os.Handler;
import android.os.HandlerThread;
import android.os.SystemClock;
import android.util.Log;
import android.view.Surface;

import java.nio.ByteBuffer;
import java.nio.ByteOrder;
import java.nio.FloatBuffer;
import java.util.concurrent.CountDownLatch;
import java.util.concurrent.TimeUnit;

public final class GCamAuxVideoRelay implements SurfaceTexture.OnFrameAvailableListener {
    private static final String TAG = "GCamAux";
    private static final int EGL_RECORDABLE_ANDROID = 0x3142;

    public static volatile boolean amberModeActive = false;
    public static volatile boolean portraitModeActive = false;
    public static volatile boolean hwVideoBokehSupported = false;

    private static final Object LOCK = new Object();
    private static GCamAuxVideoRelay activeRelay = null;

    private final Surface codecSurface;
    private final int width;
    private final int height;

    private HandlerThread glThread;
    private Handler glHandler;
    private EGLDisplay eglDisplay = EGL14.EGL_NO_DISPLAY;
    private EGLContext eglContext = EGL14.EGL_NO_CONTEXT;
    private EGLSurface eglSurface = EGL14.EGL_NO_SURFACE;
    private int oesTexId = 0;
    private int program = 0;
    private int aPosLoc = -1;
    private int aUvLoc = -1;
    private int uTexMatrixLoc = -1;
    private int uExtraZoomLoc = -1;
    private int uBokehLoc = -1;
    private int uTexelStepLoc = -1;
    private int uTexLoc = -1;

    private SurfaceTexture surfaceTexture;
    private Surface camSurface;
    private final float[] stMatrix = new float[16];
    private final FloatBuffer quadBuf;
    private volatile boolean released = false;
    private long frameCount = 0;
    private long lastPtsNs = 0;

    private static final float[] QUAD_VERTS = new float[] {
        -1f, -1f, 0f, 0f,
         1f, -1f, 1f, 0f,
        -1f,  1f, 0f, 1f,
         1f,  1f, 1f, 1f
    };

    private static final String VERT_SRC =
        "attribute vec2 aPos;\n" +
        "attribute vec2 aUv;\n" +
        "varying vec2 vQuadUv;\n" +
        "void main() {\n" +
        "  vQuadUv = aUv;\n" +
        "  gl_Position = vec4(aPos, 0.0, 1.0);\n" +
        "}\n";

    private static final String FRAG_SRC =
        "#extension GL_OES_EGL_image_external : require\n" +
        "precision mediump float;\n" +
        "uniform samplerExternalOES uTex;\n" +
        "uniform mat4 uTexMatrix;\n" +
        "uniform float uExtraZoom;\n" +
        "uniform float uBokeh;\n" +
        "uniform vec2 uTexelStep;\n" +
        "varying vec2 vQuadUv;\n" +
        "vec2 mapUv(vec2 qUv) {\n" +
        "  vec2 zUv = (qUv - 0.5) / uExtraZoom + 0.5;\n" +
        "  return (uTexMatrix * vec4(clamp(zUv, 0.0, 1.0), 0.0, 1.0)).xy;\n" +
        "}\n" +
        "void main() {\n" +
        "  vec2 uv = mapUv(vQuadUv);\n" +
        "  vec4 baseCol = texture2D(uTex, uv);\n" +
        "  if (uBokeh < 0.01) {\n" +
        "    gl_FragColor = baseCol;\n" +
        "    return;\n" +
        "  }\n" +
        "  vec2 d = (vQuadUv - vec2(0.5, 0.46)) / vec2(0.27, 0.39);\n" +
        "  float mask = smoothstep(0.65, 1.35, dot(d, d));\n" +
        "  float blurAmt = mask * uBokeh;\n" +
        "  if (blurAmt < 0.02) {\n" +
        "    gl_FragColor = baseCol;\n" +
        "    return;\n" +
        "  }\n" +
        "  vec2 stepUv = uTexelStep * (2.5 + 11.5 * blurAmt);\n" +
        "  vec4 sum = baseCol * 0.12;\n" +
        "  sum += texture2D(uTex, mapUv(vQuadUv + vec2( stepUv.x, 0.0))) * 0.08;\n" +
        "  sum += texture2D(uTex, mapUv(vQuadUv + vec2(-stepUv.x, 0.0))) * 0.08;\n" +
        "  sum += texture2D(uTex, mapUv(vQuadUv + vec2(0.0,  stepUv.y))) * 0.08;\n" +
        "  sum += texture2D(uTex, mapUv(vQuadUv + vec2(0.0, -stepUv.y))) * 0.08;\n" +
        "  sum += texture2D(uTex, mapUv(vQuadUv + vec2( 0.707*stepUv.x,  0.707*stepUv.y))) * 0.07;\n" +
        "  sum += texture2D(uTex, mapUv(vQuadUv + vec2(-0.707*stepUv.x,  0.707*stepUv.y))) * 0.07;\n" +
        "  sum += texture2D(uTex, mapUv(vQuadUv + vec2( 0.707*stepUv.x, -0.707*stepUv.y))) * 0.07;\n" +
        "  sum += texture2D(uTex, mapUv(vQuadUv + vec2(-0.707*stepUv.x, -0.707*stepUv.y))) * 0.07;\n" +
        "  vec2 step2 = stepUv * 2.1;\n" +
        "  sum += texture2D(uTex, mapUv(vQuadUv + vec2( step2.x,  0.38*step2.y))) * 0.035;\n" +
        "  sum += texture2D(uTex, mapUv(vQuadUv + vec2(-step2.x, -0.38*step2.y))) * 0.035;\n" +
        "  sum += texture2D(uTex, mapUv(vQuadUv + vec2( 0.38*step2.x, -step2.y))) * 0.035;\n" +
        "  sum += texture2D(uTex, mapUv(vQuadUv + vec2(-0.38*step2.x,  step2.y))) * 0.035;\n" +
        "  sum += texture2D(uTex, mapUv(vQuadUv + vec2( step2.x, -0.38*step2.y))) * 0.035;\n" +
        "  sum += texture2D(uTex, mapUv(vQuadUv + vec2(-step2.x,  0.38*step2.y))) * 0.035;\n" +
        "  sum += texture2D(uTex, mapUv(vQuadUv + vec2(-0.38*step2.x, -step2.y))) * 0.035;\n" +
        "  sum += texture2D(uTex, mapUv(vQuadUv + vec2( 0.38*step2.x,  step2.y))) * 0.035;\n" +
        "  gl_FragColor = mix(baseCol, sum, clamp(blurAmt, 0.0, 1.0));\n" +
        "}\n";

    private GCamAuxVideoRelay(Surface codecSurface, int width, int height) {
        this.codecSurface = codecSurface;
        this.width = width > 0 ? width : 1920;
        this.height = height > 0 ? height : 1080;
        ByteBuffer bb = ByteBuffer.allocateDirect(QUAD_VERTS.length * 4);
        bb.order(ByteOrder.nativeOrder());
        quadBuf = bb.asFloatBuffer();
        quadBuf.put(QUAD_VERTS);
        quadBuf.position(0);
        Matrix.setIdentityM(stMatrix, 0);
    }

    public static void setModeName(String name) {
        if (name == null) return;
        amberModeActive = "AMBER".equals(name);
        portraitModeActive = "PORTRAIT".equals(name);
    }

    public static Surface wrapCameraSurface(Surface codecSurface, int width, int height, boolean isHighSpeed, boolean is10BitHdr) {
        if (codecSurface == null || !codecSurface.isValid() || isHighSpeed || is10BitHdr) {
            return codecSurface;
        }
        synchronized (LOCK) {
            try {
                if (activeRelay != null && !activeRelay.released
                        && activeRelay.codecSurface == codecSurface
                        && activeRelay.width == width
                        && activeRelay.height == height
                        && activeRelay.camSurface != null
                        && activeRelay.camSurface.isValid()) {
                    return activeRelay.camSurface;
                }
                if (activeRelay != null) {
                    activeRelay.release();
                    activeRelay = null;
                }
                GCamAuxVideoRelay relay = new GCamAuxVideoRelay(codecSurface, width, height);
                if (relay.init()) {
                    activeRelay = relay;
                    Log.i(TAG, "VideoRelay active " + width + "x" + height + " amber=" + amberModeActive);
                    return relay.camSurface;
                }
                relay.release();
            } catch (Throwable t) {
                Log.w(TAG, "VideoRelay wrapCameraSurface fallback", t);
            }
            return codecSurface;
        }
    }

    public static void releaseActiveRelay() {
        synchronized (LOCK) {
            if (activeRelay != null) {
                try {
                    activeRelay.release();
                } catch (Throwable t) {
                    Log.w(TAG, "VideoRelay release err", t);
                }
                activeRelay = null;
            }
        }
    }

    private boolean init() {
        glThread = new HandlerThread("GCamAuxVideoGL");
        glThread.start();
        glHandler = new Handler(glThread.getLooper());
        final boolean[] ok = new boolean[1];
        final CountDownLatch latch = new CountDownLatch(1);
        glHandler.post(new Runnable() {
            @Override
            public void run() {
                try {
                    initGl();
                    ok[0] = (camSurface != null && camSurface.isValid());
                } catch (Throwable t) {
                    Log.w(TAG, "VideoRelay initGl err", t);
                    ok[0] = false;
                } finally {
                    latch.countDown();
                }
            }
        });
        try {
            latch.await(1500, TimeUnit.MILLISECONDS);
        } catch (InterruptedException ignored) {
            Thread.currentThread().interrupt();
        }
        return ok[0];
    }

    private void initGl() {
        eglDisplay = EGL14.eglGetDisplay(EGL14.EGL_DEFAULT_DISPLAY);
        if (eglDisplay == EGL14.EGL_NO_DISPLAY) throw new RuntimeException("no egl display");
        int[] vers = new int[2];
        if (!EGL14.eglInitialize(eglDisplay, vers, 0, vers, 1)) throw new RuntimeException("eglInitialize failed");
        int[] attribList = new int[] {
            EGL14.EGL_RED_SIZE, 8,
            EGL14.EGL_GREEN_SIZE, 8,
            EGL14.EGL_BLUE_SIZE, 8,
            EGL14.EGL_ALPHA_SIZE, 8,
            EGL14.EGL_RENDERABLE_TYPE, EGL14.EGL_OPENGL_ES2_BIT,
            EGL_RECORDABLE_ANDROID, 1,
            EGL14.EGL_NONE
        };
        EGLConfig[] configs = new EGLConfig[1];
        int[] numConfigs = new int[1];
        if (!EGL14.eglChooseConfig(eglDisplay, attribList, 0, configs, 0, 1, numConfigs, 0) || numConfigs[0] <= 0) {
            throw new RuntimeException("eglChooseConfig failed");
        }
        int[] ctxAttribs = new int[] { EGL14.EGL_CONTEXT_CLIENT_VERSION, 2, EGL14.EGL_NONE };
        eglContext = EGL14.eglCreateContext(eglDisplay, configs[0], EGL14.EGL_NO_CONTEXT, ctxAttribs, 0);
        if (eglContext == EGL14.EGL_NO_CONTEXT) throw new RuntimeException("eglCreateContext failed");
        int[] surfAttribs = new int[] { EGL14.EGL_NONE };
        eglSurface = EGL14.eglCreateWindowSurface(eglDisplay, configs[0], codecSurface, surfAttribs, 0);
        if (eglSurface == EGL14.EGL_NO_SURFACE) throw new RuntimeException("eglCreateWindowSurface failed");
        if (!EGL14.eglMakeCurrent(eglDisplay, eglSurface, eglSurface, eglContext)) {
            throw new RuntimeException("eglMakeCurrent failed");
        }

        int[] tex = new int[1];
        GLES20.glGenTextures(1, tex, 0);
        oesTexId = tex[0];
        GLES20.glBindTexture(GLES11Ext.GL_TEXTURE_EXTERNAL_OES, oesTexId);
        GLES20.glTexParameteri(GLES11Ext.GL_TEXTURE_EXTERNAL_OES, GLES20.GL_TEXTURE_MIN_FILTER, GLES20.GL_LINEAR);
        GLES20.glTexParameteri(GLES11Ext.GL_TEXTURE_EXTERNAL_OES, GLES20.GL_TEXTURE_MAG_FILTER, GLES20.GL_LINEAR);
        GLES20.glTexParameteri(GLES11Ext.GL_TEXTURE_EXTERNAL_OES, GLES20.GL_TEXTURE_WRAP_S, GLES20.GL_CLAMP_TO_EDGE);
        GLES20.glTexParameteri(GLES11Ext.GL_TEXTURE_EXTERNAL_OES, GLES20.GL_TEXTURE_WRAP_T, GLES20.GL_CLAMP_TO_EDGE);

        program = buildProgram(VERT_SRC, FRAG_SRC);
        aPosLoc = GLES20.glGetAttribLocation(program, "aPos");
        aUvLoc = GLES20.glGetAttribLocation(program, "aUv");
        uTexMatrixLoc = GLES20.glGetUniformLocation(program, "uTexMatrix");
        uExtraZoomLoc = GLES20.glGetUniformLocation(program, "uExtraZoom");
        uBokehLoc = GLES20.glGetUniformLocation(program, "uBokeh");
        uTexelStepLoc = GLES20.glGetUniformLocation(program, "uTexelStep");
        uTexLoc = GLES20.glGetUniformLocation(program, "uTex");

        surfaceTexture = new SurfaceTexture(oesTexId);
        surfaceTexture.setDefaultBufferSize(width, height);
        surfaceTexture.setOnFrameAvailableListener(this, glHandler);
        camSurface = new Surface(surfaceTexture);
    }

    @Override
    public void onFrameAvailable(SurfaceTexture st) {
        if (released) return;
        try {
            if (!EGL14.eglMakeCurrent(eglDisplay, eglSurface, eglSurface, eglContext)) return;
            st.updateTexImage();
            st.getTransformMatrix(stMatrix);
            long stTs = st.getTimestamp();
            long monoNow = System.nanoTime();
            long bootNow = SystemClock.elapsedRealtimeNanos();
            long ts = (stTs > 0 && Math.abs(stTs - bootNow) < Math.abs(stTs - monoNow))
                    ? (stTs - (bootNow - monoNow))
                    : stTs;
            if (ts <= 0) ts = monoNow;
            if (ts <= lastPtsNs) ts = lastPtsNs + 1000L;
            lastPtsNs = ts;
            EGLExt.eglPresentationTimeANDROID(eglDisplay, eglSurface, ts);

            float extraZoom = 1.0f;
            try {
                float z = GCamAux.getExtraZoomFactor();
                if (z > 1.0f && z <= 10.0f) extraZoom = z;
            } catch (Throwable ignored) {}

            float bokeh = (amberModeActive && !hwVideoBokehSupported) ? 1.0f : 0.0f;

            GLES20.glViewport(0, 0, width, height);
            GLES20.glUseProgram(program);

            GLES20.glActiveTexture(GLES20.GL_TEXTURE0);
            GLES20.glBindTexture(GLES11Ext.GL_TEXTURE_EXTERNAL_OES, oesTexId);
            GLES20.glUniform1i(uTexLoc, 0);
            GLES20.glUniformMatrix4fv(uTexMatrixLoc, 1, false, stMatrix, 0);
            GLES20.glUniform1f(uExtraZoomLoc, extraZoom);
            GLES20.glUniform1f(uBokehLoc, bokeh);
            GLES20.glUniform2f(uTexelStepLoc, 1.0f / (float) width, 1.0f / (float) height);

            quadBuf.position(0);
            GLES20.glEnableVertexAttribArray(aPosLoc);
            GLES20.glVertexAttribPointer(aPosLoc, 2, GLES20.GL_FLOAT, false, 16, quadBuf);
            quadBuf.position(2);
            GLES20.glEnableVertexAttribArray(aUvLoc);
            GLES20.glVertexAttribPointer(aUvLoc, 2, GLES20.GL_FLOAT, false, 16, quadBuf);

            GLES20.glDrawArrays(GLES20.GL_TRIANGLE_STRIP, 0, 4);
            GLES20.glDisableVertexAttribArray(aPosLoc);
            GLES20.glDisableVertexAttribArray(aUvLoc);

            EGL14.eglSwapBuffers(eglDisplay, eglSurface);
            frameCount++;
            if (frameCount == 1 || (frameCount % 120 == 0 && (extraZoom > 1.01f || bokeh > 0.01f))) {
                Log.i(TAG, "VideoRelay frame#" + frameCount + " extraZoom=" + extraZoom + " bokeh=" + bokeh);
            }
        } catch (Throwable t) {
            if (frameCount == 0) Log.w(TAG, "VideoRelay draw err", t);
        }
    }

    private void release() {
        released = true;
        final CountDownLatch latch = new CountDownLatch(1);
        Handler h = glHandler;
        if (h != null) {
            h.post(new Runnable() {
                @Override
                public void run() {
                    try {
                        releaseGl();
                    } catch (Throwable ignored) {}
                    latch.countDown();
                }
            });
            try {
                latch.await(600, TimeUnit.MILLISECONDS);
            } catch (InterruptedException ignored) {
                Thread.currentThread().interrupt();
            }
        } else {
            releaseGl();
        }
        if (glThread != null) {
            glThread.quitSafely();
            glThread = null;
        }
        glHandler = null;
    }

    private void releaseGl() {
        if (surfaceTexture != null) {
            try { surfaceTexture.setOnFrameAvailableListener(null); } catch (Throwable ignored) {}
            try { surfaceTexture.release(); } catch (Throwable ignored) {}
            surfaceTexture = null;
        }
        if (camSurface != null) {
            try { camSurface.release(); } catch (Throwable ignored) {}
            camSurface = null;
        }
        if (oesTexId != 0) {
            int[] t = new int[] { oesTexId };
            try { GLES20.glDeleteTextures(1, t, 0); } catch (Throwable ignored) {}
            oesTexId = 0;
        }
        if (program != 0) {
            try { GLES20.glDeleteProgram(program); } catch (Throwable ignored) {}
            program = 0;
        }
        if (eglDisplay != EGL14.EGL_NO_DISPLAY) {
            try { EGL14.eglMakeCurrent(eglDisplay, EGL14.EGL_NO_SURFACE, EGL14.EGL_NO_SURFACE, EGL14.EGL_NO_CONTEXT); } catch (Throwable ignored) {}
            if (eglSurface != EGL14.EGL_NO_SURFACE) {
                try { EGL14.eglDestroySurface(eglDisplay, eglSurface); } catch (Throwable ignored) {}
                eglSurface = EGL14.EGL_NO_SURFACE;
            }
            if (eglContext != EGL14.EGL_NO_CONTEXT) {
                try { EGL14.eglDestroyContext(eglDisplay, eglContext); } catch (Throwable ignored) {}
                eglContext = EGL14.EGL_NO_CONTEXT;
            }
            try { EGL14.eglTerminate(eglDisplay); } catch (Throwable ignored) {}
            eglDisplay = EGL14.EGL_NO_DISPLAY;
        }
    }

    private static int buildProgram(String vs, String fs) {
        int v = compileShader(GLES20.GL_VERTEX_SHADER, vs);
        int f = compileShader(GLES20.GL_FRAGMENT_SHADER, fs);
        int p = GLES20.glCreateProgram();
        GLES20.glAttachShader(p, v);
        GLES20.glAttachShader(p, f);
        GLES20.glLinkProgram(p);
        GLES20.glDeleteShader(v);
        GLES20.glDeleteShader(f);
        return p;
    }

    private static int compileShader(int type, String src) {
        int s = GLES20.glCreateShader(type);
        GLES20.glShaderSource(s, src);
        GLES20.glCompileShader(s);
        return s;
    }
}
