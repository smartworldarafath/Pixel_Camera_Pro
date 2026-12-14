.class public final Lcom/google/android/patch/cameralooks/TomteVideoHdrOption;
.super Lpsa;

# interfaces
.implements Lymi;


# instance fields
.field private final state:Luwc;


# direct methods
.method private constructor <init>(Lrgt;)V
    .locals 2

    invoke-direct {p0}, Lpsa;-><init>()V

    sget-object v0, Lrgo;->af:Lrhc;

    invoke-virtual {p1, v0}, Lrgt;->a(Lrgl;)Luwc;

    move-result-object v0

    new-instance v1, Luvz;

    invoke-direct {v1, v0, p0, p0}, Luvz;-><init>(Luwc;Lymi;Lymi;)V

    iput-object v1, p0, Lcom/google/android/patch/cameralooks/TomteVideoHdrOption;->state:Luwc;

    return-void
.end method

.method public static withOption(Ljava/util/Set;Lksv;)Ljava/util/Set;
    .locals 3

    sget-object v0, Lkqy;->b:Lkqi;

    invoke-virtual {p1, v0}, Lksv;->n(Lkqi;)Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    instance-of v2, v1, Ljty;

    if-eqz v2, :cond_0

    check-cast v1, Ljty;

    invoke-virtual {v1}, Ljtt;->cameraPreferences()Lrgt;

    move-result-object v1

    new-instance v2, Lcom/google/android/patch/cameralooks/TomteVideoHdrOption;

    invoke-direct {v2, v1}, Lcom/google/android/patch/cameralooks/TomteVideoHdrOption;-><init>(Lrgt;)V

    new-instance v0, Ljava/util/LinkedHashSet;

    invoke-direct {v0, p0}, Ljava/util/LinkedHashSet;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v0, v2}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    return-object v0

    :cond_1
    return-object p0
.end method


# virtual methods
.method public final a()I
    .locals 0

    const p0, 0x7f1307a4

    return p0
.end method

.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    instance-of v0, p1, Ljava/lang/Boolean;

    if-eqz v0, :cond_1

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_0

    sget-object v0, Lpsm;->K:Lpsm;

    return-object v0

    :cond_0
    sget-object v0, Lpsm;->L:Lpsm;

    return-object v0

    :cond_1
    sget-object v0, Lpsm;->K:Lpsm;

    invoke-virtual {v0, p1}, Lpsm;->equals(Ljava/lang/Object;)Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0
.end method

.method protected final b(Lpsm;)I
    .locals 1

    sget-object v0, Lpsm;->K:Lpsm;

    if-ne p1, v0, :cond_0

    const v0, 0x7f080525

    return v0

    :cond_0
    const v0, 0x7f0802b4

    return v0
.end method

.method public final c()I
    .locals 0

    const p0, 0x7f1307a4

    return p0
.end method

.method public final d()Lpse;
    .locals 0

    sget-object p0, Lpse;->w:Lpse;

    return-object p0
.end method

.method public final g()Luwc;
    .locals 0

    iget-object p0, p0, Lcom/google/android/patch/cameralooks/TomteVideoHdrOption;->state:Luwc;

    return-object p0
.end method

.method protected final gS(Lpsm;)I
    .locals 0

    invoke-virtual {p0, p1}, Lcom/google/android/patch/cameralooks/TomteVideoHdrOption;->gU(Lpsm;)I

    move-result p0

    return p0
.end method

.method protected final gU(Lpsm;)I
    .locals 1

    sget-object v0, Lpsm;->K:Lpsm;

    if-ne p1, v0, :cond_0

    const v0, 0x7f130835

    return v0

    :cond_0
    const v0, 0x7f130833

    return v0
.end method

.method public final h()Lyuu;
    .locals 2

    sget-object v0, Lpsm;->L:Lpsm;

    sget-object v1, Lpsm;->K:Lpsm;

    invoke-static {v0, v1}, Lyuu;->m(Ljava/lang/Object;Ljava/lang/Object;)Lyuu;

    move-result-object v0

    return-object v0
.end method

.method public final k(Lpsh;)V
    .locals 0

    return-void
.end method

.method public final q(Lpsh;)Z
    .locals 1

    invoke-interface {p1}, Lpsh;->e()Ltfc;

    move-result-object p1

    sget-object v0, Ltfc;->c:Ltfc;

    invoke-virtual {v0, p1}, Ltfc;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method
