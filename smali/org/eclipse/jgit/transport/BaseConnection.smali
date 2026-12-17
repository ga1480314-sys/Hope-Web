###### Class org.eclipse.jgit.transport.BaseConnection (org.eclipse.jgit.transport.BaseConnection)
.class public abstract Lorg/eclipse/jgit/transport/BaseConnection;
.super Ljava/lang/Object;
.source "BaseConnection.java"

# interfaces
.implements Lorg/eclipse/jgit/transport/Connection;


# instance fields
.field private advertisedRefs:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/eclipse/jgit/lib/Ref;",
            ">;"
        }
    .end annotation
.end field

.field private messageWriter:Ljava/io/Writer;

.field private peerUserAgent:Ljava/lang/String;

.field private startedOperation:Z


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 33
    invoke-static {}, Ljava/util/Collections;->emptyMap()Ljava/util/Map;

    move-result-object v0

    iput-object v0, p0, Lorg/eclipse/jgit/transport/BaseConnection;->advertisedRefs:Ljava/util/Map;

    return-void
.end method


# virtual methods
.method protected available(Ljava/util/Map;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/eclipse/jgit/lib/Ref;",
            ">;)V"
        }
    .end annotation

    .line 103
    invoke-static {p1}, Ljava/util/Collections;->unmodifiableMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/transport/BaseConnection;->advertisedRefs:Ljava/util/Map;

    return-void
.end method

.method public abstract close()V
.end method

.method protected getMessageWriter()Ljava/io/Writer;
    .registers 2

    .line 126
    iget-object v0, p0, Lorg/eclipse/jgit/transport/BaseConnection;->messageWriter:Ljava/io/Writer;

    if-nez v0, :cond_c

    .line 127
    new-instance v0, Ljava/io/StringWriter;

    invoke-direct {v0}, Ljava/io/StringWriter;-><init>()V

    invoke-virtual {p0, v0}, Lorg/eclipse/jgit/transport/BaseConnection;->setMessageWriter(Ljava/io/Writer;)V

    .line 128
    :cond_c
    iget-object v0, p0, Lorg/eclipse/jgit/transport/BaseConnection;->messageWriter:Ljava/io/Writer;

    return-object v0
.end method

.method public getMessages()Ljava/lang/String;
    .registers 2

    .line 62
    iget-object v0, p0, Lorg/eclipse/jgit/transport/BaseConnection;->messageWriter:Ljava/io/Writer;

    if-eqz v0, :cond_9

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_b

    :cond_9
    const-string v0, ""

    :goto_b
    return-object v0
.end method

.method public getPeerUserAgent()Ljava/lang/String;
    .registers 2

    .line 73
    iget-object v0, p0, Lorg/eclipse/jgit/transport/BaseConnection;->peerUserAgent:Ljava/lang/String;

    return-object v0
.end method

.method public final getRef(Ljava/lang/String;)Lorg/eclipse/jgit/lib/Ref;
    .registers 3

    .line 56
    iget-object v0, p0, Lorg/eclipse/jgit/transport/BaseConnection;->advertisedRefs:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/eclipse/jgit/lib/Ref;

    return-object p1
.end method

.method public final getRefs()Ljava/util/Collection;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Collection<",
            "Lorg/eclipse/jgit/lib/Ref;",
            ">;"
        }
    .end annotation

    .line 50
    iget-object v0, p0, Lorg/eclipse/jgit/transport/BaseConnection;->advertisedRefs:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    return-object v0
.end method

.method public getRefsMap()Ljava/util/Map;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/eclipse/jgit/lib/Ref;",
            ">;"
        }
    .end annotation

    .line 44
    iget-object v0, p0, Lorg/eclipse/jgit/transport/BaseConnection;->advertisedRefs:Ljava/util/Map;

    return-object v0
.end method

.method protected markStartedOperation()V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/TransportException;
        }
    .end annotation

    .line 114
    iget-boolean v0, p0, Lorg/eclipse/jgit/transport/BaseConnection;->startedOperation:Z

    if-nez v0, :cond_8

    const/4 v0, 0x1

    .line 117
    iput-boolean v0, p0, Lorg/eclipse/jgit/transport/BaseConnection;->startedOperation:Z

    return-void

    .line 115
    :cond_8
    new-instance v0, Lorg/eclipse/jgit/errors/TransportException;

    .line 116
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->onlyOneOperationCallPerConnectionIsSupported:Ljava/lang/String;

    .line 115
    invoke-direct {v0, v1}, Lorg/eclipse/jgit/errors/TransportException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method protected setMessageWriter(Ljava/io/Writer;)V
    .registers 3

    .line 140
    iget-object v0, p0, Lorg/eclipse/jgit/transport/BaseConnection;->messageWriter:Ljava/io/Writer;

    if-nez v0, :cond_7

    .line 142
    iput-object p1, p0, Lorg/eclipse/jgit/transport/BaseConnection;->messageWriter:Ljava/io/Writer;

    return-void

    .line 141
    :cond_7
    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->writerAlreadyInitialized:Ljava/lang/String;

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method protected setPeerUserAgent(Ljava/lang/String;)V
    .registers 2

    .line 84
    iput-object p1, p0, Lorg/eclipse/jgit/transport/BaseConnection;->peerUserAgent:Ljava/lang/String;

    return-void
.end method
