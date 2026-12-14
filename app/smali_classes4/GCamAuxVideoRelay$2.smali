.class LGCamAuxVideoRelay$2;
.super Ljava/lang/Object;
.source "GCamAuxVideoRelay.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = LGCamAuxVideoRelay;->release()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:LGCamAuxVideoRelay;

.field final synthetic val$latch:Ljava/util/concurrent/CountDownLatch;


# direct methods
.method constructor <init>(LGCamAuxVideoRelay;Ljava/util/concurrent/CountDownLatch;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 333
    iput-object p1, p0, LGCamAuxVideoRelay$2;->this$0:LGCamAuxVideoRelay;

    iput-object p2, p0, LGCamAuxVideoRelay$2;->val$latch:Ljava/util/concurrent/CountDownLatch;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 337
    :try_start_0
    iget-object v0, p0, LGCamAuxVideoRelay$2;->this$0:LGCamAuxVideoRelay;

    invoke-static {v0}, LGCamAuxVideoRelay;->-$$Nest$mreleaseGl(LGCamAuxVideoRelay;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 338
    :catchall_0
    move-exception v0

    :goto_0
    nop

    .line 339
    iget-object v0, p0, LGCamAuxVideoRelay$2;->val$latch:Ljava/util/concurrent/CountDownLatch;

    invoke-virtual {v0}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    .line 340
    return-void
.end method
