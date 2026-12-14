.class LGCamAuxVideoRelay$1;
.super Ljava/lang/Object;
.source "GCamAuxVideoRelay.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = LGCamAuxVideoRelay;->init()Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:LGCamAuxVideoRelay;

.field final synthetic val$latch:Ljava/util/concurrent/CountDownLatch;

.field final synthetic val$ok:[Z


# direct methods
.method constructor <init>(LGCamAuxVideoRelay;[ZLjava/util/concurrent/CountDownLatch;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 195
    iput-object p1, p0, LGCamAuxVideoRelay$1;->this$0:LGCamAuxVideoRelay;

    iput-object p2, p0, LGCamAuxVideoRelay$1;->val$ok:[Z

    iput-object p3, p0, LGCamAuxVideoRelay$1;->val$latch:Ljava/util/concurrent/CountDownLatch;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 199
    const/4 v0, 0x0

    :try_start_0
    iget-object v1, p0, LGCamAuxVideoRelay$1;->this$0:LGCamAuxVideoRelay;

    invoke-static {v1}, LGCamAuxVideoRelay;->-$$Nest$minitGl(LGCamAuxVideoRelay;)V

    .line 200
    iget-object v1, p0, LGCamAuxVideoRelay$1;->val$ok:[Z

    iget-object v2, p0, LGCamAuxVideoRelay$1;->this$0:LGCamAuxVideoRelay;

    invoke-static {v2}, LGCamAuxVideoRelay;->-$$Nest$fgetcamSurface(LGCamAuxVideoRelay;)Landroid/view/Surface;

    move-result-object v2

    if-eqz v2, :cond_0

    iget-object v2, p0, LGCamAuxVideoRelay$1;->this$0:LGCamAuxVideoRelay;

    invoke-static {v2}, LGCamAuxVideoRelay;->-$$Nest$fgetcamSurface(LGCamAuxVideoRelay;)Landroid/view/Surface;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/Surface;->isValid()Z

    move-result v2

    if-eqz v2, :cond_0

    const/4 v2, 0x1

    goto :goto_0

    :cond_0
    move v2, v0

    :goto_0
    aput-boolean v2, v1, v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    .line 201
    :catchall_0
    move-exception v1

    .line 202
    :try_start_1
    const-string v2, "GCamAux"

    const-string v3, "VideoRelay initGl err"

    invoke-static {v2, v3, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 203
    iget-object v1, p0, LGCamAuxVideoRelay$1;->val$ok:[Z

    aput-boolean v0, v1, v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 205
    :goto_1
    iget-object v0, p0, LGCamAuxVideoRelay$1;->val$latch:Ljava/util/concurrent/CountDownLatch;

    invoke-virtual {v0}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    .line 206
    nop

    .line 207
    return-void

    .line 205
    :catchall_1
    move-exception v0

    iget-object v1, p0, LGCamAuxVideoRelay$1;->val$latch:Ljava/util/concurrent/CountDownLatch;

    invoke-virtual {v1}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    .line 206
    throw v0
.end method
