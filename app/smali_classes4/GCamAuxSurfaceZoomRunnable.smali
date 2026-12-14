.class public final LGCamAuxSurfaceZoomRunnable;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;


# instance fields
.field private final a:Landroid/view/SurfaceView;

.field private final b:F


# direct methods
.method public constructor <init>(Landroid/view/SurfaceView;F)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LGCamAuxSurfaceZoomRunnable;->a:Landroid/view/SurfaceView;

    iput p2, p0, LGCamAuxSurfaceZoomRunnable;->b:F

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 8

    iget-object v0, p0, LGCamAuxSurfaceZoomRunnable;->a:Landroid/view/SurfaceView;

    if-nez v0, :cond_0

    return-void

    :cond_0
    :try_start_0
    invoke-virtual {v0}, Landroid/view/SurfaceView;->getWidth()I

    move-result v1

    invoke-virtual {v0}, Landroid/view/SurfaceView;->getHeight()I

    move-result v2

    if-lez v1, :cond_3

    if-gtz v2, :cond_1

    goto :goto_0

    :cond_1
    int-to-float v3, v1

    const/high16 v4, 0x3f000000    # 0.5f

    mul-float v5, v3, v4

    invoke-virtual {v0, v5}, Landroid/view/SurfaceView;->setPivotX(F)V

    int-to-float v5, v2

    mul-float v6, v5, v4

    invoke-virtual {v0, v6}, Landroid/view/SurfaceView;->setPivotY(F)V

    iget p0, p0, LGCamAuxSurfaceZoomRunnable;->b:F

    invoke-virtual {v0, p0}, Landroid/view/SurfaceView;->setScaleX(F)V

    invoke-virtual {v0, p0}, Landroid/view/SurfaceView;->setScaleY(F)V

    const v6, 0x3f8147ae    # 1.01f

    cmpg-float v6, p0, v6

    if-gtz v6, :cond_2

    const/4 p0, 0x0

    invoke-virtual {v0, p0}, Landroid/view/SurfaceView;->setClipBounds(Landroid/graphics/Rect;)V

    return-void

    :cond_2
    div-float v6, v3, p0

    sub-float/2addr v3, v6

    mul-float/2addr v3, v4

    float-to-int v3, v3

    div-float p0, v5, p0

    sub-float/2addr v5, p0

    mul-float/2addr v5, v4

    float-to-int p0, v5

    new-instance v4, Landroid/graphics/Rect;

    sub-int/2addr v1, v3

    sub-int/2addr v2, p0

    invoke-direct {v4, v3, p0, v1, v2}, Landroid/graphics/Rect;-><init>(IIII)V

    invoke-virtual {v0, v4}, Landroid/view/SurfaceView;->setClipBounds(Landroid/graphics/Rect;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_3
    :goto_0
    return-void
.end method
