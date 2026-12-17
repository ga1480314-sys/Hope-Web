###### Class org.eclipse.jgit.transport.AdvertiseRefsHookChain (org.eclipse.jgit.transport.AdvertiseRefsHookChain)
.class public Lorg/eclipse/jgit/transport/AdvertiseRefsHookChain;
.super Ljava/lang/Object;
.source "AdvertiseRefsHookChain.java"

# interfaces
.implements Lorg/eclipse/jgit/transport/AdvertiseRefsHook;


# instance fields
.field private final count:I

.field private final hooks:[Lorg/eclipse/jgit/transport/AdvertiseRefsHook;


# direct methods
.method private constructor <init>([Lorg/eclipse/jgit/transport/AdvertiseRefsHook;I)V
    .registers 3

    .line 68
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 69
    iput-object p1, p0, Lorg/eclipse/jgit/transport/AdvertiseRefsHookChain;->hooks:[Lorg/eclipse/jgit/transport/AdvertiseRefsHook;

    .line 70
    iput p2, p0, Lorg/eclipse/jgit/transport/AdvertiseRefsHookChain;->count:I

    return-void
.end method

.method public static newChain(Ljava/util/List;)Lorg/eclipse/jgit/transport/AdvertiseRefsHook;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "+",
            "Lorg/eclipse/jgit/transport/AdvertiseRefsHook;",
            ">;)",
            "Lorg/eclipse/jgit/transport/AdvertiseRefsHook;"
        }
    .end annotation

    .line 37
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    new-array v0, v0, [Lorg/eclipse/jgit/transport/AdvertiseRefsHook;

    .line 39
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 v1, 0x0

    move v2, v1

    :cond_c
    :goto_c
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-nez v3, :cond_23

    if-eqz v2, :cond_20

    const/4 p0, 0x1

    if-eq v2, p0, :cond_1d

    .line 48
    new-instance p0, Lorg/eclipse/jgit/transport/AdvertiseRefsHookChain;

    invoke-direct {p0, v0, v2}, Lorg/eclipse/jgit/transport/AdvertiseRefsHookChain;-><init>([Lorg/eclipse/jgit/transport/AdvertiseRefsHook;I)V

    return-object p0

    .line 46
    :cond_1d
    aget-object p0, v0, v1

    return-object p0

    .line 44
    :cond_20
    sget-object p0, Lorg/eclipse/jgit/transport/AdvertiseRefsHook;->DEFAULT:Lorg/eclipse/jgit/transport/AdvertiseRefsHook;

    return-object p0

    .line 39
    :cond_23
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/eclipse/jgit/transport/AdvertiseRefsHook;

    .line 40
    sget-object v4, Lorg/eclipse/jgit/transport/AdvertiseRefsHook;->DEFAULT:Lorg/eclipse/jgit/transport/AdvertiseRefsHook;

    if-eq v3, v4, :cond_c

    add-int/lit8 v4, v2, 0x1

    .line 41
    aput-object v3, v0, v2

    move v2, v4

    goto :goto_c
.end method


# virtual methods
.method public advertiseRefs(Lorg/eclipse/jgit/transport/ReceivePack;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/transport/ServiceMayNotContinueException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 56
    :goto_1
    iget v1, p0, Lorg/eclipse/jgit/transport/AdvertiseRefsHookChain;->count:I

    if-lt v0, v1, :cond_6

    return-void

    .line 57
    :cond_6
    iget-object v1, p0, Lorg/eclipse/jgit/transport/AdvertiseRefsHookChain;->hooks:[Lorg/eclipse/jgit/transport/AdvertiseRefsHook;

    aget-object v1, v1, v0

    invoke-interface {v1, p1}, Lorg/eclipse/jgit/transport/AdvertiseRefsHook;->advertiseRefs(Lorg/eclipse/jgit/transport/ReceivePack;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_1
.end method

.method public advertiseRefs(Lorg/eclipse/jgit/transport/UploadPack;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/transport/ServiceMayNotContinueException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 64
    :goto_1
    iget v1, p0, Lorg/eclipse/jgit/transport/AdvertiseRefsHookChain;->count:I

    if-lt v0, v1, :cond_6

    return-void

    .line 65
    :cond_6
    iget-object v1, p0, Lorg/eclipse/jgit/transport/AdvertiseRefsHookChain;->hooks:[Lorg/eclipse/jgit/transport/AdvertiseRefsHook;

    aget-object v1, v1, v0

    invoke-interface {v1, p1}, Lorg/eclipse/jgit/transport/AdvertiseRefsHook;->advertiseRefs(Lorg/eclipse/jgit/transport/UploadPack;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_1
.end method
