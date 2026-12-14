.class public final Lqxw;
.super Ljava/lang/Object;
.source "PG"

# interfaces
.implements Lacsp;


# instance fields
.field private final a:Lacst;

.field private final b:Lacst;

.field private final c:Lacst;

.field private final d:Lacst;

.field private final e:Lacst;

.field private final f:Lacst;

.field private final g:Lacst;

.field private final h:Lacst;

.field private final i:Lacst;

.field private final j:Lacst;

.field private final k:Lacst;

.field private final l:Lacst;


# direct methods
.method public constructor <init>(Lacst;Lacst;Lacst;Lacst;Lacst;Lacst;Lacst;Lacst;Lacst;Lacst;Lacst;Lacst;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lqxw;->a:Lacst;

    iput-object p2, p0, Lqxw;->b:Lacst;

    iput-object p3, p0, Lqxw;->c:Lacst;

    iput-object p4, p0, Lqxw;->d:Lacst;

    iput-object p5, p0, Lqxw;->e:Lacst;

    iput-object p6, p0, Lqxw;->f:Lacst;

    iput-object p7, p0, Lqxw;->g:Lacst;

    iput-object p8, p0, Lqxw;->h:Lacst;

    iput-object p9, p0, Lqxw;->i:Lacst;

    iput-object p10, p0, Lqxw;->j:Lacst;

    iput-object p11, p0, Lqxw;->k:Lacst;

    iput-object p12, p0, Lqxw;->l:Lacst;

    return-void
.end method


# virtual methods
.method public final bridge synthetic a()Ljava/lang/Object;
    .locals 22

    move-object/from16 v0, p0

    iget-object v1, v0, Lqxw;->a:Lacst;

    invoke-interface {v1}, Lacst;->a()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lksv;

    iget-object v2, v0, Lqxw;->b:Lacst;

    invoke-interface {v2}, Lacst;->a()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lqzq;

    iget-object v3, v0, Lqxw;->c:Lacst;

    invoke-interface {v3}, Lacst;->a()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lqzs;

    iget-object v4, v0, Lqxw;->d:Lacst;

    invoke-interface {v4}, Lacst;->a()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lqzw;

    iget-object v5, v0, Lqxw;->e:Lacst;

    invoke-interface {v5}, Lacst;->a()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lqzy;

    iget-object v6, v0, Lqxw;->f:Lacst;

    invoke-interface {v6}, Lacst;->a()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lqzo;

    iget-object v7, v0, Lqxw;->g:Lacst;

    invoke-interface {v7}, Lacst;->a()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lqzp;

    iget-object v8, v0, Lqxw;->h:Lacst;

    invoke-interface {v8}, Lacst;->a()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lqzt;

    iget-object v9, v0, Lqxw;->i:Lacst;

    invoke-interface {v9}, Lacst;->a()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lqzx;

    iget-object v10, v0, Lqxw;->j:Lacst;

    invoke-interface {v10}, Lacst;->a()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lqzr;

    iget-object v11, v0, Lqxw;->k:Lacst;

    invoke-interface {v11}, Lacst;->a()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lqzv;

    iget-object v0, v0, Lqxw;->l:Lacst;

    invoke-interface {v0}, Lacst;->a()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v9}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v10}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v11}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    if-nez v0, :cond_0

    sget-object v0, Lyyw;->a:Lyuu;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    return-object v0

    :cond_0
    invoke-static {}, Locy;->a()Locv;

    move-result-object v0

    sget-object v1, Locx;->r:Locx;

    invoke-virtual {v0, v1}, Locv;->h(Locx;)V

    sget-object v1, Locw;->j:Locw;

    invoke-virtual {v0, v1}, Locv;->g(Locw;)V

    const v12, 0x7f0802d6

    invoke-virtual {v0, v12}, Locv;->i(I)V

    const v12, 0x7f1301b3

    invoke-virtual {v0, v12}, Locv;->f(I)V

    const v12, 0x7f0a015d

    invoke-virtual {v0, v12}, Locv;->c(I)V

    invoke-virtual {v0, v2}, Locv;->d(Locz;)V

    invoke-virtual {v0}, Locv;->a()Locy;

    move-result-object v12

    invoke-static {}, Locy;->a()Locv;

    move-result-object v0

    sget-object v2, Locx;->s:Locx;

    invoke-virtual {v0, v2}, Locv;->h(Locx;)V

    invoke-virtual {v0, v1}, Locv;->g(Locw;)V

    const v2, 0x7f08037a

    invoke-virtual {v0, v2}, Locv;->i(I)V

    const v2, 0x7f13034b

    invoke-virtual {v0, v2}, Locv;->f(I)V

    const v2, 0x7f0a027e

    invoke-virtual {v0, v2}, Locv;->c(I)V

    invoke-virtual {v0, v3}, Locv;->d(Locz;)V

    invoke-virtual {v0}, Locv;->a()Locy;

    move-result-object v13

    invoke-static {}, Locy;->a()Locv;

    move-result-object v0

    sget-object v2, Locx;->t:Locx;

    invoke-virtual {v0, v2}, Locv;->h(Locx;)V

    invoke-virtual {v0, v1}, Locv;->g(Locw;)V

    const v1, 0x7f0802ed

    invoke-virtual {v0, v1}, Locv;->i(I)V

    const v1, 0x7f1308b5

    invoke-virtual {v0, v1}, Locv;->f(I)V

    const v1, 0x7f0a04ae

    invoke-virtual {v0, v1}, Locv;->c(I)V

    invoke-virtual {v0, v4}, Locv;->d(Locz;)V

    invoke-virtual {v0}, Locv;->a()Locy;

    move-result-object v14

    invoke-static {}, Locy;->a()Locv;

    move-result-object v0

    sget-object v1, Locx;->u:Locx;

    invoke-virtual {v0, v1}, Locv;->h(Locx;)V

    sget-object v1, Locw;->k:Locw;

    invoke-virtual {v0, v1}, Locv;->g(Locw;)V

    const v2, 0x7f0802e2

    invoke-virtual {v0, v2}, Locv;->i(I)V

    const v2, 0x7f130a9c

    invoke-virtual {v0, v2}, Locv;->f(I)V

    const v2, 0x7f0a0615

    invoke-virtual {v0, v2}, Locv;->c(I)V

    invoke-virtual {v0, v5}, Locv;->d(Locz;)V

    invoke-virtual {v0}, Locv;->a()Locy;

    move-result-object v15

    invoke-static {}, Locy;->a()Locv;

    move-result-object v0

    sget-object v2, Locx;->v:Locx;

    invoke-virtual {v0, v2}, Locv;->h(Locx;)V

    invoke-virtual {v0, v1}, Locv;->g(Locw;)V

    const v2, 0x7f0802d3

    invoke-virtual {v0, v2}, Locv;->i(I)V

    const v2, 0x7f13017e

    invoke-virtual {v0, v2}, Locv;->f(I)V

    const v2, 0x7f0a0142

    invoke-virtual {v0, v2}, Locv;->c(I)V

    invoke-virtual {v0, v6}, Locv;->d(Locz;)V

    invoke-virtual {v0}, Locv;->a()Locy;

    move-result-object v16

    invoke-static {}, Locy;->a()Locv;

    move-result-object v0

    sget-object v2, Locx;->w:Locx;

    invoke-virtual {v0, v2}, Locv;->h(Locx;)V

    invoke-virtual {v0, v1}, Locv;->g(Locw;)V

    const v1, 0x7f0802e1

    invoke-virtual {v0, v1}, Locv;->i(I)V

    const v1, 0x7f130180

    invoke-virtual {v0, v1}, Locv;->f(I)V

    const v1, 0x7f0a0144

    invoke-virtual {v0, v1}, Locv;->c(I)V

    invoke-virtual {v0, v7}, Locv;->d(Locz;)V

    invoke-virtual {v0}, Locv;->a()Locy;

    move-result-object v17

    invoke-static {}, Locy;->a()Locv;

    move-result-object v0

    sget-object v1, Locx;->x:Locx;

    invoke-virtual {v0, v1}, Locv;->h(Locx;)V

    sget-object v1, Locw;->l:Locw;

    invoke-virtual {v0, v1}, Locv;->g(Locw;)V

    const v1, 0x7f0802f6

    invoke-virtual {v0, v1}, Locv;->i(I)V

    const v1, 0x7f130580

    invoke-virtual {v0, v1}, Locv;->f(I)V

    const v1, 0x7f0a0354

    invoke-virtual {v0, v1}, Locv;->c(I)V

    invoke-virtual {v0, v8}, Locv;->d(Locz;)V

    invoke-virtual {v0}, Locv;->a()Locy;

    move-result-object v18

    invoke-static {}, Locy;->a()Locv;

    move-result-object v0

    sget-object v1, Locx;->y:Locx;

    invoke-virtual {v0, v1}, Locv;->h(Locx;)V

    sget-object v1, Locw;->m:Locw;

    invoke-virtual {v0, v1}, Locv;->g(Locw;)V

    const v2, 0x7f0802df

    invoke-virtual {v0, v2}, Locv;->i(I)V

    const v2, 0x7f1308bd

    invoke-virtual {v0, v2}, Locv;->f(I)V

    const v2, 0x7f0a04b2

    invoke-virtual {v0, v2}, Locv;->c(I)V

    invoke-virtual {v0, v9}, Locv;->d(Locz;)V

    invoke-virtual {v0}, Locv;->a()Locy;

    move-result-object v19

    invoke-static {}, Locy;->a()Locv;

    move-result-object v0

    sget-object v2, Locx;->z:Locx;

    invoke-virtual {v0, v2}, Locv;->h(Locx;)V

    invoke-virtual {v0, v1}, Locv;->g(Locw;)V

    const v1, 0x7f0802ff

    invoke-virtual {v0, v1}, Locv;->i(I)V

    const v1, 0x7f130315

    invoke-virtual {v0, v1}, Locv;->f(I)V

    const v2, 0x7f0a025b

    invoke-virtual {v0, v2}, Locv;->c(I)V

    invoke-virtual {v0, v10}, Locv;->d(Locz;)V

    invoke-virtual {v0}, Locv;->a()Locy;

    move-result-object v20

    invoke-static {}, Locy;->a()Locv;

    move-result-object v0

    sget-object v3, Locx;->A:Locx;

    invoke-virtual {v0, v3}, Locv;->h(Locx;)V

    sget-object v3, Locw;->n:Locw;

    invoke-virtual {v0, v3}, Locv;->g(Locw;)V

    const/4 v3, 0x0

    invoke-virtual {v0, v3}, Locv;->b(Z)V

    const v3, 0x7f0802d5

    invoke-virtual {v0, v3}, Locv;->i(I)V

    invoke-virtual {v0, v1}, Locv;->f(I)V

    invoke-virtual {v0, v2}, Locv;->c(I)V

    invoke-virtual {v0, v11}, Locv;->d(Locz;)V

    invoke-virtual {v0}, Locv;->a()Locy;

    move-result-object v21

    invoke-static {}, Locy;->a()Locv;

    move-result-object v0

    sget-object v3, Locx;->D:Locx;

    invoke-virtual {v0, v3}, Locv;->h(Locx;)V

    sget-object v3, Locw;->p:Locw;

    invoke-virtual {v0, v3}, Locv;->g(Locw;)V

    const/4 v3, 0x1

    invoke-virtual {v0, v3}, Locv;->b(Z)V

    const v3, 0x7f08037f

    invoke-virtual {v0, v3}, Locv;->i(I)V

    const v1, 0x7f130b20

    invoke-virtual {v0, v1}, Locv;->f(I)V

    const v2, 0x7f0a0670

    invoke-virtual {v0, v2}, Locv;->c(I)V

    new-instance v3, Lcom/google/android/patch/cameralooks/TomteLutIntensityControl;

    iget-object v4, v10, Lqzm;->j:Luun;

    iget-object v5, v10, Lqzm;->h:Lrtd;

    iget-object v6, v10, Lqzm;->i:Lrrw;

    iget-object v7, v10, Lqzm;->k:Lqzh;

    iget-object v8, v10, Lqzm;->l:Lqzd;

    invoke-direct/range {v3 .. v8}, Lcom/google/android/patch/cameralooks/TomteLutIntensityControl;-><init>(Luun;Lrtd;Lrrw;Lqzh;Lqzd;)V

    invoke-virtual {v0, v3}, Locv;->d(Locz;)V

    invoke-virtual {v0}, Locv;->a()Locy;

    move-result-object v0

    const/16 v1, 0xe

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object v0, v1, v2

    const/4 v2, 0x4

    aput-object v12, v1, v2

    const/4 v2, 0x5

    aput-object v13, v1, v2

    const/4 v2, 0x6

    aput-object v14, v1, v2

    const/4 v2, 0x7

    aput-object v15, v1, v2

    const/16 v2, 0x8

    aput-object v16, v1, v2

    const/16 v2, 0x9

    aput-object v17, v1, v2

    const/16 v2, 0xa

    aput-object v18, v1, v2

    const/16 v2, 0xb

    aput-object v19, v1, v2

    const/16 v2, 0xc

    aput-object v20, v1, v2

    const/16 v2, 0xd

    aput-object v21, v1, v2

    move-object v11, v1

    invoke-static {}, Locy;->a()Locv;

    move-result-object v0

    sget-object v1, Locx;->E:Locx;

    invoke-virtual {v0, v1}, Locv;->h(Locx;)V

    sget-object v1, Locw;->q:Locw;

    invoke-virtual {v0, v1}, Locv;->g(Locw;)V

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Locv;->b(Z)V

    const v1, 0x7f0802bc

    invoke-virtual {v0, v1}, Locv;->i(I)V

    const v1, 0x7f130b20

    invoke-virtual {v0, v1}, Locv;->f(I)V

    const v1, 0x7f0a0672

    invoke-virtual {v0, v1}, Locv;->c(I)V

    new-instance v2, Lcom/google/android/patch/cameralooks/TomteLutPolishControl;

    iget-object v3, v10, Lqzm;->j:Luun;

    iget-object v4, v10, Lqzm;->h:Lrtd;

    iget-object v5, v10, Lqzm;->i:Lrrw;

    iget-object v6, v10, Lqzm;->k:Lqzh;

    iget-object v7, v10, Lqzm;->l:Lqzd;

    const/4 v8, 0x0

    invoke-direct/range {v2 .. v8}, Lcom/google/android/patch/cameralooks/TomteLutPolishControl;-><init>(Luun;Lrtd;Lrrw;Lqzh;Lqzd;I)V

    invoke-virtual {v0, v2}, Locv;->d(Locz;)V

    invoke-virtual {v0}, Locv;->a()Locy;

    move-result-object v0

    const/4 v1, 0x1

    aput-object v0, v11, v1

    invoke-static {}, Locy;->a()Locv;

    move-result-object v0

    sget-object v1, Locx;->F:Locx;

    invoke-virtual {v0, v1}, Locv;->h(Locx;)V

    sget-object v1, Locw;->r:Locw;

    invoke-virtual {v0, v1}, Locv;->g(Locw;)V

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Locv;->b(Z)V

    const v1, 0x7f0802ba

    invoke-virtual {v0, v1}, Locv;->i(I)V

    const v1, 0x7f130b20

    invoke-virtual {v0, v1}, Locv;->f(I)V

    const v1, 0x7f0a0674

    invoke-virtual {v0, v1}, Locv;->c(I)V

    new-instance v2, Lcom/google/android/patch/cameralooks/TomteLutPolishControl;

    iget-object v3, v10, Lqzm;->j:Luun;

    iget-object v4, v10, Lqzm;->h:Lrtd;

    iget-object v5, v10, Lqzm;->i:Lrrw;

    iget-object v6, v10, Lqzm;->k:Lqzh;

    iget-object v7, v10, Lqzm;->l:Lqzd;

    const/4 v8, 0x1

    invoke-direct/range {v2 .. v8}, Lcom/google/android/patch/cameralooks/TomteLutPolishControl;-><init>(Luun;Lrtd;Lrrw;Lqzh;Lqzd;I)V

    invoke-virtual {v0, v2}, Locv;->d(Locz;)V

    invoke-virtual {v0}, Locv;->a()Locy;

    move-result-object v0

    const/4 v1, 0x2

    aput-object v0, v11, v1

    invoke-static {}, Locy;->a()Locv;

    move-result-object v0

    sget-object v1, Locx;->G:Locx;

    invoke-virtual {v0, v1}, Locv;->h(Locx;)V

    sget-object v1, Locw;->s:Locw;

    invoke-virtual {v0, v1}, Locv;->g(Locw;)V

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Locv;->b(Z)V

    const v1, 0x7f0802b6

    invoke-virtual {v0, v1}, Locv;->i(I)V

    const v1, 0x7f130b20

    invoke-virtual {v0, v1}, Locv;->f(I)V

    const v1, 0x7f0a0676

    invoke-virtual {v0, v1}, Locv;->c(I)V

    new-instance v2, Lcom/google/android/patch/cameralooks/TomteLutPolishControl;

    iget-object v3, v10, Lqzm;->j:Luun;

    iget-object v4, v10, Lqzm;->h:Lrtd;

    iget-object v5, v10, Lqzm;->i:Lrrw;

    iget-object v6, v10, Lqzm;->k:Lqzh;

    iget-object v7, v10, Lqzm;->l:Lqzd;

    const/4 v8, 0x2

    invoke-direct/range {v2 .. v8}, Lcom/google/android/patch/cameralooks/TomteLutPolishControl;-><init>(Luun;Lrtd;Lrrw;Lqzh;Lqzd;I)V

    invoke-virtual {v0, v2}, Locv;->d(Locz;)V

    invoke-virtual {v0}, Locv;->a()Locy;

    move-result-object v0

    const/4 v1, 0x3

    aput-object v0, v11, v1

    invoke-static {v11}, Lyuu;->k([Ljava/lang/Object;)Lyuu;

    move-result-object v0

    return-object v0
.end method
