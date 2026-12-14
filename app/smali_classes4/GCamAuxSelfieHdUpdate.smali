.class public final LGCamAuxSelfieHdUpdate;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;


# instance fields
.field private final a:Landroid/widget/TextView;

.field private final b:Z

.field private final c:Z


# direct methods
.method public constructor <init>(Landroid/widget/TextView;ZZ)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LGCamAuxSelfieHdUpdate;->a:Landroid/widget/TextView;

    iput-boolean p2, p0, LGCamAuxSelfieHdUpdate;->b:Z

    iput-boolean p3, p0, LGCamAuxSelfieHdUpdate;->c:Z

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 5

    iget-object v0, p0, LGCamAuxSelfieHdUpdate;->a:Landroid/widget/TextView;

    if-nez v0, :cond_0

    return-void

    :cond_0
    :try_start_0
    iget-boolean v1, p0, LGCamAuxSelfieHdUpdate;->b:Z

    if-eqz v1, :cond_1

    const/4 v1, 0x0

    goto :goto_0

    :cond_1
    const/16 v1, 0x8

    :goto_0
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    new-instance v1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const/high16 v2, 0x42480000    # 50.0f

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    iget-boolean p0, p0, LGCamAuxSelfieHdUpdate;->c:Z

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setSelected(Z)V

    if-eqz p0, :cond_2

    const p0, -0x33e09f00    # -4.1780224E7f

    invoke-virtual {v1, p0}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/4 p0, 0x2

    const v2, -0x2a50b1

    invoke-virtual {v1, p0, v2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_1

    :cond_2
    const/high16 p0, -0x67000000

    invoke-virtual {v1, p0}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/4 p0, 0x2

    const v2, 0x55ffffff

    invoke-virtual {v1, p0, v2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    const p0, -0x11000001

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setTextColor(I)V

    :goto_1
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method
