###### Class org.eclipse.jgit.transport.OperationResult (org.eclipse.jgit.transport.OperationResult)
.class public abstract Lorg/eclipse/jgit/transport/OperationResult;
.super Ljava/lang/Object;
.source "OperationResult.java"


# instance fields
.field advertisedRefs:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/eclipse/jgit/lib/Ref;",
            ">;"
        }
    .end annotation
.end field

.field messageBuffer:Ljava/lang/StringBuilder;

.field peerUserAgent:Ljava/lang/String;

.field final updates:Ljava/util/SortedMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/SortedMap<",
            "Ljava/lang/String;",
            "Lorg/eclipse/jgit/transport/TrackingRefUpdate;",
            ">;"
        }
    .end annotation
.end field

.field uri:Lorg/eclipse/jgit/transport/URIish;


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 30
    invoke-static {}, Ljava/util/Collections;->emptyMap()Ljava/util/Map;

    move-result-object v0

    iput-object v0, p0, Lorg/eclipse/jgit/transport/OperationResult;->advertisedRefs:Ljava/util/Map;

    .line 34
    new-instance v0, Ljava/util/TreeMap;

    invoke-direct {v0}, Ljava/util/TreeMap;-><init>()V

    iput-object v0, p0, Lorg/eclipse/jgit/transport/OperationResult;->updates:Ljava/util/SortedMap;

    return-void
.end method


# virtual methods
.method add(Lorg/eclipse/jgit/transport/TrackingRefUpdate;)V
    .registers 4

    .line 109
    iget-object v0, p0, Lorg/eclipse/jgit/transport/OperationResult;->updates:Ljava/util/SortedMap;

    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/TrackingRefUpdate;->getLocalName()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1, p1}, Ljava/util/SortedMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method addMessages(Ljava/lang/String;)V
    .registers 3

    if-eqz p1, :cond_27

    .line 129
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_27

    .line 130
    iget-object v0, p0, Lorg/eclipse/jgit/transport/OperationResult;->messageBuffer:Ljava/lang/StringBuilder;

    if-nez v0, :cond_13

    .line 131
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iput-object v0, p0, Lorg/eclipse/jgit/transport/OperationResult;->messageBuffer:Ljava/lang/StringBuilder;

    .line 132
    :cond_13
    iget-object v0, p0, Lorg/eclipse/jgit/transport/OperationResult;->messageBuffer:Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\n"

    .line 133
    invoke-virtual {p1, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_27

    .line 134
    iget-object p1, p0, Lorg/eclipse/jgit/transport/OperationResult;->messageBuffer:Ljava/lang/StringBuilder;

    const/16 v0, 0xa

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_27
    return-void
.end method

.method public final getAdvertisedRef(Ljava/lang/String;)Lorg/eclipse/jgit/lib/Ref;
    .registers 3

    .line 78
    iget-object v0, p0, Lorg/eclipse/jgit/transport/OperationResult;->advertisedRefs:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/eclipse/jgit/lib/Ref;

    return-object p1
.end method

.method public getAdvertisedRefs()Ljava/util/Collection;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Collection<",
            "Lorg/eclipse/jgit/lib/Ref;",
            ">;"
        }
    .end annotation

    .line 63
    iget-object v0, p0, Lorg/eclipse/jgit/transport/OperationResult;->advertisedRefs:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Collections;->unmodifiableCollection(Ljava/util/Collection;)Ljava/util/Collection;

    move-result-object v0

    return-object v0
.end method

.method public getMessages()Ljava/lang/String;
    .registers 2

    .line 125
    iget-object v0, p0, Lorg/eclipse/jgit/transport/OperationResult;->messageBuffer:Ljava/lang/StringBuilder;

    if-eqz v0, :cond_9

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_b

    :cond_9
    const-string v0, ""

    :goto_b
    return-object v0
.end method

.method public getPeerUserAgent()Ljava/lang/String;
    .registers 2

    .line 146
    iget-object v0, p0, Lorg/eclipse/jgit/transport/OperationResult;->peerUserAgent:Ljava/lang/String;

    return-object v0
.end method

.method public getTrackingRefUpdate(Ljava/lang/String;)Lorg/eclipse/jgit/transport/TrackingRefUpdate;
    .registers 3

    .line 100
    iget-object v0, p0, Lorg/eclipse/jgit/transport/OperationResult;->updates:Ljava/util/SortedMap;

    invoke-interface {v0, p1}, Ljava/util/SortedMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/eclipse/jgit/transport/TrackingRefUpdate;

    return-object p1
.end method

.method public getTrackingRefUpdates()Ljava/util/Collection;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Collection<",
            "Lorg/eclipse/jgit/transport/TrackingRefUpdate;",
            ">;"
        }
    .end annotation

    .line 88
    iget-object v0, p0, Lorg/eclipse/jgit/transport/OperationResult;->updates:Ljava/util/SortedMap;

    invoke-interface {v0}, Ljava/util/SortedMap;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Collections;->unmodifiableCollection(Ljava/util/Collection;)Ljava/util/Collection;

    move-result-object v0

    return-object v0
.end method

.method public getURI()Lorg/eclipse/jgit/transport/URIish;
    .registers 2

    .line 48
    iget-object v0, p0, Lorg/eclipse/jgit/transport/OperationResult;->uri:Lorg/eclipse/jgit/transport/URIish;

    return-object v0
.end method

.method setAdvertisedRefs(Lorg/eclipse/jgit/transport/URIish;Ljava/util/Map;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/transport/URIish;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/eclipse/jgit/lib/Ref;",
            ">;)V"
        }
    .end annotation

    .line 104
    iput-object p1, p0, Lorg/eclipse/jgit/transport/OperationResult;->uri:Lorg/eclipse/jgit/transport/URIish;

    .line 105
    iput-object p2, p0, Lorg/eclipse/jgit/transport/OperationResult;->advertisedRefs:Ljava/util/Map;

    return-void
.end method
