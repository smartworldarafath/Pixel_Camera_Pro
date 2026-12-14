.class public final Ljht;
.super Ljava/lang/Object;
.source "PG"

# interfaces
.implements Ljhs;


# instance fields
.field private final a:Luxb;


# direct methods
.method public constructor <init>(Luxb;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ljht;->a:Luxb;

    return-void
.end method


# virtual methods
.method public final a()Landroid/util/Range;
    .locals 3

    iget-object v0, p0, Ljht;->a:Luxb;

    iget-object v1, v0, Luxb;->d:Luws;

    sget-object v2, Luws;->k:Luws;

    if-ne v1, v2, :cond_var_hs

    invoke-virtual {p0}, Ljht;->b()Landroid/util/Range;

    move-result-object p0

    return-object p0

    :cond_var_hs
    invoke-virtual {v0}, Luxb;->a()I

    move-result p0

    const/16 v0, 0x1e

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Range;->create(Ljava/lang/Comparable;Ljava/lang/Comparable;)Landroid/util/Range;

    move-result-object p0

    return-object p0
.end method

.method public final b()Landroid/util/Range;
    .locals 0

    iget-object p0, p0, Ljht;->a:Luxb;

    invoke-virtual {p0}, Luxb;->a()I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-static {p0, p0}, Landroid/util/Range;->create(Ljava/lang/Comparable;Ljava/lang/Comparable;)Landroid/util/Range;

    move-result-object p0

    return-object p0
.end method
