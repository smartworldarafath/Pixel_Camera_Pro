.class public final Lcom/google/android/patch/cameralooks/TomteTimestampVisibility;
.super Ljava/lang/Object;

# interfaces
.implements Lgdx;


# instance fields
.field private final children:[Landroidx/preference/Preference;


# direct methods
.method public constructor <init>([Landroidx/preference/Preference;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/google/android/patch/cameralooks/TomteTimestampVisibility;->children:[Landroidx/preference/Preference;

    return-void
.end method


# virtual methods
.method public b(Landroidx/preference/Preference;Ljava/lang/Object;)Z
    .locals 0

    check-cast p2, Ljava/lang/Boolean;

    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p2

    invoke-virtual {p0, p2}, Lcom/google/android/patch/cameralooks/TomteTimestampVisibility;->show(Z)V

    const/4 p2, 0x1

    return p2
.end method

.method public show(Z)V
    .locals 4

    iget-object v0, p0, Lcom/google/android/patch/cameralooks/TomteTimestampVisibility;->children:[Landroidx/preference/Preference;

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    aget-object v3, v0, v2

    invoke-virtual {v3, p1}, Landroidx/preference/Preference;->Q(Z)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method
