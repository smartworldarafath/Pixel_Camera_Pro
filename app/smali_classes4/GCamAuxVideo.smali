.class public final LGCamAuxVideo;
.super Ljava/lang/Object;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static filterHighSpeedStreams(Lvew;Ljava/util/Set;)Ljava/util/Set;
    .locals 7

    if-eqz p1, :cond_8

    sget-object v0, Lvew;->b:Lvew;

    if-eq p0, v0, :cond_0

    goto/16 :goto_5

    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_1
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lvfe;

    if-eqz v2, :cond_1

    const-string v3, "GCamAux"

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "HighSpeed stream: type="

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v5, v2, Lvfe;->a:Lvfh;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v5, " size="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, v2, Lvfe;->d:Landroid/util/Size;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v5, " fmt="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v5, v2, Lvfe;->e:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v3, v2, Lvfe;->a:Lvfh;

    sget-object v4, Lvfh;->a:Lvfh;

    if-ne v3, v4, :cond_2

    goto :goto_0

    :cond_2
    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_3
    new-instance v1, Ljava/util/LinkedHashSet;

    invoke-direct {v1}, Ljava/util/LinkedHashSet;-><init>()V

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_4
    :goto_1
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_7

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lvfe;

    iget-object v6, v5, Lvfe;->a:Lvfh;

    sget-object p0, Lvfh;->c:Lvfh;

    if-eq v6, p0, :cond_6

    sget-object p0, Lvfh;->b:Lvfh;

    if-ne v6, p0, :cond_5

    goto :goto_2

    :cond_5
    if-nez v3, :cond_4

    const/4 v3, 0x1

    invoke-virtual {v1, v5}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_6
    :goto_2
    if-nez v2, :cond_4

    const/4 v2, 0x1

    invoke-virtual {v1, v5}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_7
    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_3
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_7_done

    invoke-virtual {v1}, Ljava/util/LinkedHashSet;->size()I

    move-result v5

    const/4 v6, 0x2

    if-ge v5, v6, :cond_7_done

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lvfe;

    invoke-virtual {v1, v5}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    goto :goto_3

    :cond_7_done
    const-string v3, "GCamAux"

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "HighSpeed streams filtered: "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-interface {p1}, Ljava/util/Set;->size()I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, " -> "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/util/LinkedHashSet;->size()I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-object v1

    :cond_8
    :goto_5
    return-object p1
.end method

.method public static coerceResolutionIfUnsupported(Lljy;Lvkq;Luwu;Luws;Z)Luwu;
    .locals 2

    if-eqz p0, :cond_done

    if-eqz p1, :cond_done

    if-eqz p2, :cond_done

    if-eqz p3, :cond_done

    sget-object v0, Luwu;->k:Luwu;

    if-eq p2, v0, :cond_check

    sget-object v0, Luwu;->o:Luwu;

    if-eq p2, v0, :cond_check

    return-object p2

    :cond_check
    :try_start_0
    iget-object v0, p0, Lljy;->a:Ljava/lang/Object;

    instance-of v1, v0, Lljy;

    if-eqz v1, :cond_use_p0

    check-cast v0, Lljy;

    move-object p0, v0

    :cond_use_p0
    invoke-virtual {p0, p1, p2, p3, p4}, Lljy;->n(Lvkq;Luwu;Luws;Z)Luxk;

    move-result-object v0

    if-eqz v0, :cond_done

    sget-object v1, Luwu;->k:Luwu;

    if-ne p2, v1, :cond_8k

    iget v1, v0, Luxk;->f:I

    const/16 p0, 0x8

    if-eq v1, p0, :cond_done

    const/16 p0, 0x7d5

    if-eq v1, p0, :cond_done

    iget p0, v0, Luxk;->m:I

    const/16 p1, 0xf00

    if-lt p0, p1, :cond_fallback_1080

    return-object p2

    :cond_8k
    iget v1, v0, Luxk;->f:I

    const/16 p0, 0xd

    if-eq v1, p0, :cond_done

    iget p0, v0, Luxk;->m:I

    const/16 p1, 0x1e00

    if-lt p0, p1, :cond_try_4k

    return-object p2

    :cond_try_4k
    const/16 p0, 0x8

    if-eq v1, p0, :cond_ret_4k

    iget p0, v0, Luxk;->m:I

    const/16 p1, 0xf00

    if-lt p0, p1, :cond_fallback_1080

    :cond_ret_4k
    sget-object v1, Luwu;->k:Luwu;

    const-string p0, "GCamAux"

    const-string p1, "coerceResolutionIfUnsupported: 8K -> 4K"

    invoke-static {p0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-object v1

    :cond_fallback_1080
    iget v1, v0, Luxk;->f:I

    const/4 p0, 0x6

    if-eq v1, p0, :cond_ret_1080

    const/16 p0, 0x7d4

    if-eq v1, p0, :cond_ret_1080

    iget p0, v0, Luxk;->m:I

    const/16 p1, 0x780

    if-lt p0, p1, :cond_fallback_720

    :cond_ret_1080
    sget-object v1, Luwu;->i:Luwu;

    const-string p0, "GCamAux"

    const-string p1, "coerceResolutionIfUnsupported: -> 1080p"

    invoke-static {p0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-object v1

    :cond_fallback_720
    sget-object v1, Luwu;->g:Luwu;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v1

    :catchall_0
    move-exception v0

    const-string v1, "GCamAux"

    const-string p0, "coerceResolutionIfUnsupported err"

    invoke-static {v1, p0, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_done
    return-object p2
.end method

.method public static wrapVideoCameraSurface(Landroid/view/Surface;Ljid;)Landroid/view/Surface;
    .locals 5

    if-eqz p0, :cond_ret

    if-eqz p1, :cond_ret

    :try_start_0
    iget-object v0, p1, Ljid;->X:Ltfc;

    if-eqz v0, :cond_mode_done

    invoke-virtual {v0}, Ltfc;->name()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, LGCamAuxVideoRelay;->setModeName(Ljava/lang/String;)V

    :cond_mode_done
    sget-object v0, Ltse;->b:Landroid/hardware/camera2/CaptureRequest$Key;

    if-eqz v0, :cond_no_hw_bokeh

    const/4 v0, 0x1

    goto :goto_hw_bokeh

    :cond_no_hw_bokeh
    const/4 v0, 0x0

    :goto_hw_bokeh
    sput-boolean v0, LGCamAuxVideoRelay;->hwVideoBokehSupported:Z

    iget-object v0, p1, Ljid;->d:Luwu;

    invoke-virtual {v0}, Luwu;->b()Landroid/util/Size;

    move-result-object v0

    invoke-virtual {v0}, Landroid/util/Size;->getWidth()I

    move-result v1

    invoke-virtual {v0}, Landroid/util/Size;->getHeight()I

    move-result v2

    const/4 v3, 0x0

    iget-object v4, p1, Ljid;->c:Luws;

    if-eqz v4, :cond_hs_done

    invoke-virtual {v4}, Luws;->h()Z

    move-result v4

    if-nez v4, :cond_hs_done

    const/4 v3, 0x1

    :cond_hs_done
    iget-boolean v4, p1, Ljid;->L:Z

    invoke-static {p0, v1, v2, v3, v4}, LGCamAuxVideoRelay;->wrapCameraSurface(Landroid/view/Surface;IIZZ)Landroid/view/Surface;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    :catchall_0
    move-exception v0

    const-string v1, "GCamAux"

    const-string v2, "wrapVideoCameraSurface err"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_ret
    return-object p0
.end method
