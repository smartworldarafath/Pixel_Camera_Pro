import android.graphics.Bitmap;
import android.graphics.BitmapShader;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.ComposeShader;
import android.graphics.Matrix;
import android.graphics.Paint;
import android.graphics.PointF;
import android.graphics.PorterDuff;
import android.graphics.Shader;
import android.media.FaceDetector;
import android.util.Log;

public final class GCamAuxBokeh {
    private static final String TAG = "GCamAux";
    public static final ThreadLocal<Boolean> FORCE_BOKEH = new ThreadLocal<>();

    public static boolean isPortraitBokehActive() {
        return Boolean.TRUE.equals(FORCE_BOKEH.get()) || GCamAuxVideoRelay.portraitModeActive;
    }

    public static Bitmap applyPortraitBokeh(Bitmap src) {
        if (src == null || src.isRecycled()) return src;
        int w = src.getWidth();
        int h = src.getHeight();
        if (w < 64 || h < 64) return src;
        try {
            int maxDim = Math.max(w, h);
            int smallMax = 384;
            int sw = Math.max(48, (w * smallMax) / maxDim);
            int sh = Math.max(48, (h * smallMax) / maxDim);

            Bitmap smallRgb = Bitmap.createScaledBitmap(src, sw, sh, true);
            Bitmap rgb565 = smallRgb.copy(Bitmap.Config.RGB_565, false);

            // 1. Detect faces universally via Android FaceDetector
            FaceDetector.Face[] faces = new FaceDetector.Face[4];
            int numFaces = 0;
            try {
                int fdW = (rgb565.getWidth() & ~1);
                Bitmap fdBmp = (fdW == rgb565.getWidth()) ? rgb565
                    : Bitmap.createBitmap(rgb565, 0, 0, fdW, rgb565.getHeight());
                FaceDetector fd = new FaceDetector(fdBmp.getWidth(), fdBmp.getHeight(), faces.length);
                numFaces = fd.findFaces(fdBmp, faces);
                if (fdBmp != rgb565) fdBmp.recycle();
            } catch (Throwable ignored) {}
            rgb565.recycle();

            // 2. Check if background is already natively blurred vs sharp center
            int bw = Math.max(32, sw / 3);
            int bh = Math.max(32, sh / 3);
            Bitmap tiny = Bitmap.createScaledBitmap(smallRgb, bw, bh, true);
            smallRgb.recycle();

            int[] px = new int[bw * bh];
            tiny.getPixels(px, 0, bw, 0, 0, bw, bh);
            boxBlur(px, bw, bh, 4);
            boxBlur(px, bw, bh, 4);
            boxBlur(px, bw, bh, 3);
            Bitmap blurBmp = Bitmap.createBitmap(px, bw, bh, Bitmap.Config.ARGB_8888);
            tiny.recycle();

            // 3. Build smooth foreground alpha mask at small size (sw x sh)
            int[] maskPx = new int[sw * sh];
            if (numFaces > 0) {
                float[][] fcx = new float[numFaces][4];
                int valid = 0;
                PointF mid = new PointF();
                for (int i = 0; i < numFaces; i++) {
                    if (faces[i] != null && faces[i].confidence() >= 0.35f) {
                        faces[i].getMidPoint(mid);
                        float ed = Math.max(faces[i].eyesDistance(), sw * 0.06f);
                        fcx[valid][0] = mid.x;
                        fcx[valid][1] = mid.y;
                        fcx[valid][2] = ed;
                        valid++;
                    }
                }
                if (valid > 0) {
                    for (int y = 0; y < sh; y++) {
                        int row = y * sw;
                        for (int x = 0; x < sw; x++) {
                            float best = 0f;
                            for (int i = 0; i < valid; i++) {
                                float fx = fcx[i][0];
                                float fy = fcx[i][1];
                                float ed = fcx[i][2];
                                // Head ellipse
                                float dxH = (x - fx) / (ed * 1.45f);
                                float dyH = (y - (fy - ed * 0.1f)) / (ed * 1.85f);
                                float dH = dxH * dxH + dyH * dyH;
                                // Torso/shoulders ellipse below face
                                float dxT = (x - fx) / (ed * 2.8f);
                                float dyT = (y - (fy + ed * 3.4f)) / (ed * 3.6f);
                                float dT = dxT * dxT + dyT * dyT;
                                float d = Math.min(dH, dT);
                                float a = smoothMask(d, 0.55f, 1.35f);
                                if (a > best) best = a;
                            }
                            int alpha = Math.max(0, Math.min(255, (int) (best * 255f)));
                            maskPx[row + x] = Color.argb(alpha, 255, 255, 255);
                        }
                    }
                } else {
                    fillCenterOvalMask(maskPx, sw, sh);
                }
            } else {
                fillCenterOvalMask(maskPx, sw, sh);
            }
            Bitmap maskBmp = Bitmap.createBitmap(maskPx, sw, sh, Bitmap.Config.ARGB_8888);

            // 4. Composite in Skia at full resolution without duplicating extra 50MP buffer
            Bitmap out = Bitmap.createBitmap(w, h, Bitmap.Config.ARGB_8888);
            Canvas c = new Canvas(out);
            Paint bgPaint = new Paint(Paint.FILTER_BITMAP_FLAG);
            c.drawBitmap(blurBmp, null, new android.graphics.Rect(0, 0, w, h), bgPaint);

            BitmapShader srcShader = new BitmapShader(src, Shader.TileMode.CLAMP, Shader.TileMode.CLAMP);
            BitmapShader maskShader = new BitmapShader(maskBmp, Shader.TileMode.CLAMP, Shader.TileMode.CLAMP);
            Matrix m = new Matrix();
            m.setScale((float) w / (float) sw, (float) h / (float) sh);
            maskShader.setLocalMatrix(m);

            ComposeShader comp = new ComposeShader(srcShader, maskShader, PorterDuff.Mode.DST_IN);
            Paint fgPaint = new Paint(Paint.FILTER_BITMAP_FLAG);
            fgPaint.setShader(comp);
            c.drawRect(0f, 0f, (float) w, (float) h, fgPaint);

            blurBmp.recycle();
            maskBmp.recycle();
            Log.i(TAG, "PortraitBokeh applied w=" + w + " h=" + h + " faces=" + numFaces);
            return out;
        } catch (Throwable t) {
            Log.w(TAG, "PortraitBokeh err", t);
            return src;
        }
    }

    private static void fillCenterOvalMask(int[] maskPx, int sw, int sh) {
        float cx = sw * 0.5f;
        float cy = sh * 0.48f;
        float rx = sw * 0.28f;
        float ry = sh * 0.34f;
        for (int y = 0; y < sh; y++) {
            int row = y * sw;
            float dy = (y - cy) / ry;
            float dy2 = dy * dy;
            for (int x = 0; x < sw; x++) {
                float dx = (x - cx) / rx;
                float d = dx * dx + dy2;
                float a = smoothMask(d, 0.50f, 1.40f);
                int alpha = Math.max(0, Math.min(255, (int) (a * 255f)));
                maskPx[row + x] = Color.argb(alpha, 255, 255, 255);
            }
        }
    }

    private static float smoothMask(float d, float edge0, float edge1) {
        if (d <= edge0) return 1.0f;
        if (d >= edge1) return 0.0f;
        float t = (d - edge0) / (edge1 - edge0);
        return 1.0f - (t * t * (3.0f - 2.0f * t));
    }

    private static void boxBlur(int[] px, int w, int h, int radius) {
        int[] tmp = new int[px.length];
        int div = radius * 2 + 1;
        for (int y = 0; y < h; y++) {
            int row = y * w;
            int rSum = 0, gSum = 0, bSum = 0;
            for (int i = -radius; i <= radius; i++) {
                int x = Math.max(0, Math.min(w - 1, i));
                int c = px[row + x];
                rSum += (c >> 16) & 0xFF;
                gSum += (c >> 8) & 0xFF;
                bSum += c & 0xFF;
            }
            for (int x = 0; x < w; x++) {
                tmp[row + x] = 0xFF000000 | ((rSum / div) << 16) | ((gSum / div) << 8) | (bSum / div);
                int addX = Math.min(w - 1, x + radius + 1);
                int subX = Math.max(0, x - radius);
                int cAdd = px[row + addX];
                int cSub = px[row + subX];
                rSum += ((cAdd >> 16) & 0xFF) - ((cSub >> 16) & 0xFF);
                gSum += ((cAdd >> 8) & 0xFF) - ((cSub >> 8) & 0xFF);
                bSum += (cAdd & 0xFF) - (cSub & 0xFF);
            }
        }
        for (int x = 0; x < w; x++) {
            int rSum = 0, gSum = 0, bSum = 0;
            for (int i = -radius; i <= radius; i++) {
                int y = Math.max(0, Math.min(h - 1, i));
                int c = tmp[y * w + x];
                rSum += (c >> 16) & 0xFF;
                gSum += (c >> 8) & 0xFF;
                bSum += c & 0xFF;
            }
            for (int y = 0; y < h; y++) {
                px[y * w + x] = 0xFF000000 | ((rSum / div) << 16) | ((gSum / div) << 8) | (bSum / div);
                int addY = Math.min(h - 1, y + radius + 1);
                int subY = Math.max(0, y - radius);
                int cAdd = tmp[addY * w + x];
                int cSub = tmp[subY * w + x];
                rSum += ((cAdd >> 16) & 0xFF) - ((cSub >> 16) & 0xFF);
                gSum += ((cAdd >> 8) & 0xFF) - ((cSub >> 8) & 0xFF);
                bSum += (cAdd & 0xFF) - (cSub & 0xFF);
            }
        }
    }
}
