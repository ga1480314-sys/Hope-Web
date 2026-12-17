###### Class org.eclipse.jgit.transport.AbstractAdvertiseRefsHook (org.eclipse.jgit.transport.AbstractAdvertiseRefsHook)
.class public abstract Lorg/eclipse/jgit/transport/AbstractAdvertiseRefsHook;
.super Ljava/lang/Object;
.source "AbstractAdvertiseRefsHook.java"

# interfaces
.implements Lorg/eclipse/jgit/transport/AdvertiseRefsHook;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 59
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public advertiseRefs(Lorg/eclipse/jgit/transport/ReceivePack;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/transport/ServiceMayNotContinueException;
        }
    .end annotation

    .line 72
    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/ReceivePack;->getRepository()Lorg/eclipse/jgit/lib/Repository;

    move-result-object v0

    .line 73
    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/ReceivePack;->getRevWalk()Lorg/eclipse/jgit/revwalk/RevWalk;

    move-result-object v1

    .line 72
    invoke-virtual {p0, v0, v1}, Lorg/eclipse/jgit/transport/AbstractAdvertiseRefsHook;->getAdvertisedRefs(Lorg/eclipse/jgit/lib/Repository;Lorg/eclipse/jgit/revwalk/RevWalk;)Ljava/util/Map;

    move-result-object v0

    .line 74
    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/ReceivePack;->getRepository()Lorg/eclipse/jgit/lib/Repository;

    move-result-object v1

    .line 75
    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/ReceivePack;->getRevWalk()Lorg/eclipse/jgit/revwalk/RevWalk;

    move-result-object v2

    .line 74
    invoke-virtual {p0, v1, v2}, Lorg/eclipse/jgit/transport/AbstractAdvertiseRefsHook;->getAdvertisedHaves(Lorg/eclipse/jgit/lib/Repository;Lorg/eclipse/jgit/revwalk/RevWalk;)Ljava/util/Set;

    move-result-object v1

    .line 76
    invoke-virtual {p1, v0, v1}, Lorg/eclipse/jgit/transport/ReceivePack;->setAdvertisedRefs(Ljava/util/Map;Ljava/util/Set;)V

    return-void
.end method

.method public advertiseRefs(Lorg/eclipse/jgit/transport/UploadPack;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/transport/ServiceMayNotContinueException;
        }
    .end annotation

    .line 65
    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/UploadPack;->getRepository()Lorg/eclipse/jgit/lib/Repository;

    move-result-object v0

    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/UploadPack;->getRevWalk()Lorg/eclipse/jgit/revwalk/RevWalk;

    move-result-object v1

    .line 64
    invoke-virtual {p0, v0, v1}, Lorg/eclipse/jgit/transport/AbstractAdvertiseRefsHook;->getAdvertisedRefs(Lorg/eclipse/jgit/lib/Repository;Lorg/eclipse/jgit/revwalk/RevWalk;)Ljava/util/Map;

    move-result-object v0

    invoke-virtual {p1, v0}, Lorg/eclipse/jgit/transport/UploadPack;->setAdvertisedRefs(Ljava/util/Map;)V

    return-void
.end method

.method protected getAdvertisedHaves(Lorg/eclipse/jgit/lib/Repository;Lorg/eclipse/jgit/revwalk/RevWalk;)Ljava/util/Set;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/lib/Repository;",
            "Lorg/eclipse/jgit/revwalk/RevWalk;",
            ")",
            "Ljava/util/Set<",
            "Lorg/eclipse/jgit/lib/ObjectId;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/transport/ServiceMayNotContinueException;
        }
    .end annotation

    const/4 p1, 0x0

    return-object p1
.end method

.method protected abstract getAdvertisedRefs(Lorg/eclipse/jgit/lib/Repository;Lorg/eclipse/jgit/revwalk/RevWalk;)Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/lib/Repository;",
            "Lorg/eclipse/jgit/revwalk/RevWalk;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/eclipse/jgit/lib/Ref;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/transport/ServiceMayNotContinueException;
        }
    .end annotation
.end method
