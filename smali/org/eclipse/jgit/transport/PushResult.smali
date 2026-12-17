###### Class org.eclipse.jgit.transport.PushResult (org.eclipse.jgit.transport.PushResult)
.class public Lorg/eclipse/jgit/transport/PushResult;
.super Lorg/eclipse/jgit/transport/OperationResult;
.source "PushResult.java"


# instance fields
.field private remoteUpdates:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/eclipse/jgit/transport/RemoteRefUpdate;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 26
    invoke-direct {p0}, Lorg/eclipse/jgit/transport/OperationResult;-><init>()V

    .line 27
    invoke-static {}, Ljava/util/Collections;->emptyMap()Ljava/util/Map;

    move-result-object v0

    iput-object v0, p0, Lorg/eclipse/jgit/transport/PushResult;->remoteUpdates:Ljava/util/Map;

    return-void
.end method


# virtual methods
.method public getRemoteUpdate(Ljava/lang/String;)Lorg/eclipse/jgit/transport/RemoteRefUpdate;
    .registers 3

    .line 53
    iget-object v0, p0, Lorg/eclipse/jgit/transport/PushResult;->remoteUpdates:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/eclipse/jgit/transport/RemoteRefUpdate;

    return-object p1
.end method

.method public getRemoteUpdates()Ljava/util/Collection;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Collection<",
            "Lorg/eclipse/jgit/transport/RemoteRefUpdate;",
            ">;"
        }
    .end annotation

    .line 40
    iget-object v0, p0, Lorg/eclipse/jgit/transport/PushResult;->remoteUpdates:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Collections;->unmodifiableCollection(Ljava/util/Collection;)Ljava/util/Collection;

    move-result-object v0

    return-object v0
.end method

.method setRemoteUpdates(Ljava/util/Map;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/eclipse/jgit/transport/RemoteRefUpdate;",
            ">;)V"
        }
    .end annotation

    .line 58
    iput-object p1, p0, Lorg/eclipse/jgit/transport/PushResult;->remoteUpdates:Ljava/util/Map;

    return-void
.end method
