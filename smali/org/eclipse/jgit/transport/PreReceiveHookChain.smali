###### Class org.eclipse.jgit.transport.PreReceiveHookChain (org.eclipse.jgit.transport.PreReceiveHookChain)
.class public Lorg/eclipse/jgit/transport/PreReceiveHookChain;
.super Ljava/lang/Object;
.source "PreReceiveHookChain.java"

# interfaces
.implements Lorg/eclipse/jgit/transport/PreReceiveHook;


# instance fields
.field private final count:I

.field private final hooks:[Lorg/eclipse/jgit/transport/PreReceiveHook;


# direct methods
.method private constructor <init>([Lorg/eclipse/jgit/transport/PreReceiveHook;I)V
    .registers 3

    .line 57
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 58
    iput-object p1, p0, Lorg/eclipse/jgit/transport/PreReceiveHookChain;->hooks:[Lorg/eclipse/jgit/transport/PreReceiveHook;

    .line 59
    iput p2, p0, Lorg/eclipse/jgit/transport/PreReceiveHookChain;->count:I

    return-void
.end method

.method public static newChain(Ljava/util/List;)Lorg/eclipse/jgit/transport/PreReceiveHook;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "+",
            "Lorg/eclipse/jgit/transport/PreReceiveHook;",
            ">;)",
            "Lorg/eclipse/jgit/transport/PreReceiveHook;"
        }
    .end annotation

    .line 34
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    new-array v0, v0, [Lorg/eclipse/jgit/transport/PreReceiveHook;

    .line 36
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

    .line 45
    new-instance p0, Lorg/eclipse/jgit/transport/PreReceiveHookChain;

    invoke-direct {p0, v0, v2}, Lorg/eclipse/jgit/transport/PreReceiveHookChain;-><init>([Lorg/eclipse/jgit/transport/PreReceiveHook;I)V

    return-object p0

    .line 43
    :cond_1d
    aget-object p0, v0, v1

    return-object p0

    .line 41
    :cond_20
    sget-object p0, Lorg/eclipse/jgit/transport/PreReceiveHook;->NULL:Lorg/eclipse/jgit/transport/PreReceiveHook;

    return-object p0

    .line 36
    :cond_23
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/eclipse/jgit/transport/PreReceiveHook;

    .line 37
    sget-object v4, Lorg/eclipse/jgit/transport/PreReceiveHook;->NULL:Lorg/eclipse/jgit/transport/PreReceiveHook;

    if-eq v3, v4, :cond_c

    add-int/lit8 v4, v2, 0x1

    .line 38
    aput-object v3, v0, v2

    move v2, v4

    goto :goto_c
.end method


# virtual methods
.method public onPreReceive(Lorg/eclipse/jgit/transport/ReceivePack;Ljava/util/Collection;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/transport/ReceivePack;",
            "Ljava/util/Collection<",
            "Lorg/eclipse/jgit/transport/ReceiveCommand;",
            ">;)V"
        }
    .end annotation

    const/4 v0, 0x0

    .line 53
    :goto_1
    iget v1, p0, Lorg/eclipse/jgit/transport/PreReceiveHookChain;->count:I

    if-lt v0, v1, :cond_6

    return-void

    .line 54
    :cond_6
    iget-object v1, p0, Lorg/eclipse/jgit/transport/PreReceiveHookChain;->hooks:[Lorg/eclipse/jgit/transport/PreReceiveHook;

    aget-object v1, v1, v0

    invoke-interface {v1, p1, p2}, Lorg/eclipse/jgit/transport/PreReceiveHook;->onPreReceive(Lorg/eclipse/jgit/transport/ReceivePack;Ljava/util/Collection;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_1
.end method
