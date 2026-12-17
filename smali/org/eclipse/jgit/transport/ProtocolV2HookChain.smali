###### Class org.eclipse.jgit.transport.ProtocolV2HookChain (org.eclipse.jgit.transport.ProtocolV2HookChain)
.class public Lorg/eclipse/jgit/transport/ProtocolV2HookChain;
.super Ljava/lang/Object;
.source "ProtocolV2HookChain.java"

# interfaces
.implements Lorg/eclipse/jgit/transport/ProtocolV2Hook;


# instance fields
.field private final hooks:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "+",
            "Lorg/eclipse/jgit/transport/ProtocolV2Hook;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method private constructor <init>(Ljava/util/List;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "+",
            "Lorg/eclipse/jgit/transport/ProtocolV2Hook;",
            ">;)V"
        }
    .end annotation

    .line 82
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 83
    invoke-static {p1}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/transport/ProtocolV2HookChain;->hooks:Ljava/util/List;

    return-void
.end method

.method static synthetic lambda$0(Lorg/eclipse/jgit/transport/ProtocolV2Hook;)Z
    .registers 2

    .line 38
    sget-object v0, Lorg/eclipse/jgit/transport/ProtocolV2Hook;->DEFAULT:Lorg/eclipse/jgit/transport/ProtocolV2Hook;

    invoke-virtual {p0, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method public static newChain(Ljava/util/List;)Lorg/eclipse/jgit/transport/ProtocolV2Hook;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "+",
            "Lorg/eclipse/jgit/transport/ProtocolV2Hook;",
            ">;)",
            "Lorg/eclipse/jgit/transport/ProtocolV2Hook;"
        }
    .end annotation

    .line 37
    invoke-interface {p0}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object p0

    .line 38
    new-instance v0, Lorg/eclipse/jgit/transport/ProtocolV2HookChain$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lorg/eclipse/jgit/transport/ProtocolV2HookChain$$ExternalSyntheticLambda0;-><init>()V

    invoke-interface {p0, v0}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object p0

    .line 39
    invoke-static {}, Ljava/util/stream/Collectors;->toList()Ljava/util/stream/Collector;

    move-result-object v0

    invoke-interface {p0, v0}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    .line 41
    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_20

    .line 42
    sget-object p0, Lorg/eclipse/jgit/transport/ProtocolV2Hook;->DEFAULT:Lorg/eclipse/jgit/transport/ProtocolV2Hook;

    return-object p0

    .line 43
    :cond_20
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_2f

    const/4 v0, 0x0

    .line 44
    invoke-interface {p0, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lorg/eclipse/jgit/transport/ProtocolV2Hook;

    return-object p0

    .line 46
    :cond_2f
    new-instance v0, Lorg/eclipse/jgit/transport/ProtocolV2HookChain;

    invoke-direct {v0, p0}, Lorg/eclipse/jgit/transport/ProtocolV2HookChain;-><init>(Ljava/util/List;)V

    return-object v0
.end method


# virtual methods
.method public onCapabilities(Lorg/eclipse/jgit/transport/CapabilitiesV2Request;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/transport/ServiceMayNotContinueException;
        }
    .end annotation

    .line 53
    iget-object v0, p0, Lorg/eclipse/jgit/transport/ProtocolV2HookChain;->hooks:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_d

    return-void

    :cond_d
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/eclipse/jgit/transport/ProtocolV2Hook;

    .line 54
    invoke-interface {v1, p1}, Lorg/eclipse/jgit/transport/ProtocolV2Hook;->onCapabilities(Lorg/eclipse/jgit/transport/CapabilitiesV2Request;)V

    goto :goto_6
.end method

.method public onFetch(Lorg/eclipse/jgit/transport/FetchV2Request;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/transport/ServiceMayNotContinueException;
        }
    .end annotation

    .line 69
    iget-object v0, p0, Lorg/eclipse/jgit/transport/ProtocolV2HookChain;->hooks:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_d

    return-void

    :cond_d
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/eclipse/jgit/transport/ProtocolV2Hook;

    .line 70
    invoke-interface {v1, p1}, Lorg/eclipse/jgit/transport/ProtocolV2Hook;->onFetch(Lorg/eclipse/jgit/transport/FetchV2Request;)V

    goto :goto_6
.end method

.method public onLsRefs(Lorg/eclipse/jgit/transport/LsRefsV2Request;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/transport/ServiceMayNotContinueException;
        }
    .end annotation

    .line 61
    iget-object v0, p0, Lorg/eclipse/jgit/transport/ProtocolV2HookChain;->hooks:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_d

    return-void

    :cond_d
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/eclipse/jgit/transport/ProtocolV2Hook;

    .line 62
    invoke-interface {v1, p1}, Lorg/eclipse/jgit/transport/ProtocolV2Hook;->onLsRefs(Lorg/eclipse/jgit/transport/LsRefsV2Request;)V

    goto :goto_6
.end method

.method public onObjectInfo(Lorg/eclipse/jgit/transport/ObjectInfoRequest;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/transport/ServiceMayNotContinueException;
        }
    .end annotation

    .line 77
    iget-object v0, p0, Lorg/eclipse/jgit/transport/ProtocolV2HookChain;->hooks:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_d

    return-void

    :cond_d
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/eclipse/jgit/transport/ProtocolV2Hook;

    .line 78
    invoke-interface {v1, p1}, Lorg/eclipse/jgit/transport/ProtocolV2Hook;->onObjectInfo(Lorg/eclipse/jgit/transport/ObjectInfoRequest;)V

    goto :goto_6
.end method

###### Class org.eclipse.jgit.transport.ProtocolV2HookChain$$ExternalSyntheticLambda0 (org.eclipse.jgit.transport.ProtocolV2HookChain$$ExternalSyntheticLambda0)
.class public final synthetic Lorg/eclipse/jgit/transport/ProtocolV2HookChain$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Predicate;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .registers 2

    check-cast p1, Lorg/eclipse/jgit/transport/ProtocolV2Hook;

    invoke-static {p1}, Lorg/eclipse/jgit/transport/ProtocolV2HookChain;->lambda$0(Lorg/eclipse/jgit/transport/ProtocolV2Hook;)Z

    move-result p1

    return p1
.end method
