###### Class org.eclipse.jgit.transport.PushProcess (org.eclipse.jgit.transport.PushProcess)
.class Lorg/eclipse/jgit/transport/PushProcess;
.super Ljava/lang/Object;
.source "PushProcess.java"


# static fields
.field static final PROGRESS_OPENING_CONNECTION:Ljava/lang/String;


# instance fields
.field private connection:Lorg/eclipse/jgit/transport/PushConnection;

.field private final out:Ljava/io/OutputStream;

.field private pushOptions:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final toPush:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/eclipse/jgit/transport/RemoteRefUpdate;",
            ">;"
        }
    .end annotation
.end field

.field private final transport:Lorg/eclipse/jgit/transport/Transport;

.field private final walker:Lorg/eclipse/jgit/revwalk/RevWalk;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 41
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->openingConnection:Ljava/lang/String;

    sput-object v0, Lorg/eclipse/jgit/transport/PushProcess;->PROGRESS_OPENING_CONNECTION:Ljava/lang/String;

    return-void
.end method

.method constructor <init>(Lorg/eclipse/jgit/transport/Transport;Ljava/util/Collection;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/transport/Transport;",
            "Ljava/util/Collection<",
            "Lorg/eclipse/jgit/transport/RemoteRefUpdate;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/TransportException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 74
    invoke-direct {p0, p1, p2, v0}, Lorg/eclipse/jgit/transport/PushProcess;-><init>(Lorg/eclipse/jgit/transport/Transport;Ljava/util/Collection;Ljava/io/OutputStream;)V

    return-void
.end method

.method constructor <init>(Lorg/eclipse/jgit/transport/Transport;Ljava/util/Collection;Ljava/io/OutputStream;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/transport/Transport;",
            "Ljava/util/Collection<",
            "Lorg/eclipse/jgit/transport/RemoteRefUpdate;",
            ">;",
            "Ljava/io/OutputStream;",
            ")V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/TransportException;
        }
    .end annotation

    .line 89
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 92
    new-instance v0, Lorg/eclipse/jgit/revwalk/RevWalk;

    iget-object v1, p1, Lorg/eclipse/jgit/transport/Transport;->local:Lorg/eclipse/jgit/lib/Repository;

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/revwalk/RevWalk;-><init>(Lorg/eclipse/jgit/lib/Repository;)V

    iput-object v0, p0, Lorg/eclipse/jgit/transport/PushProcess;->walker:Lorg/eclipse/jgit/revwalk/RevWalk;

    .line 93
    iput-object p1, p0, Lorg/eclipse/jgit/transport/PushProcess;->transport:Lorg/eclipse/jgit/transport/Transport;

    .line 94
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v0, p0, Lorg/eclipse/jgit/transport/PushProcess;->toPush:Ljava/util/Map;

    .line 95
    iput-object p3, p0, Lorg/eclipse/jgit/transport/PushProcess;->out:Ljava/io/OutputStream;

    .line 96
    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/Transport;->getPushOptions()Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/transport/PushProcess;->pushOptions:Ljava/util/List;

    .line 97
    invoke-interface {p2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_21
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-nez p2, :cond_28

    return-void

    :cond_28
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lorg/eclipse/jgit/transport/RemoteRefUpdate;

    .line 98
    iget-object p3, p0, Lorg/eclipse/jgit/transport/PushProcess;->toPush:Ljava/util/Map;

    invoke-virtual {p2}, Lorg/eclipse/jgit/transport/RemoteRefUpdate;->getRemoteName()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p3, v0, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p3

    if-nez p3, :cond_3b

    goto :goto_21

    .line 99
    :cond_3b
    new-instance p1, Lorg/eclipse/jgit/errors/TransportException;

    .line 100
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p3

    iget-object p3, p3, Lorg/eclipse/jgit/internal/JGitText;->duplicateRemoteRefUpdateIsIllegal:Ljava/lang/String;

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    invoke-virtual {p2}, Lorg/eclipse/jgit/transport/RemoteRefUpdate;->getRemoteName()Ljava/lang/String;

    move-result-object p2

    aput-object p2, v0, v1

    .line 99
    invoke-static {p3, v0}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Lorg/eclipse/jgit/errors/TransportException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private modifyUpdatesForDryRun()V
    .registers 5

    .line 247
    iget-object v0, p0, Lorg/eclipse/jgit/transport/PushProcess;->toPush:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_a
    :goto_a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_11

    return-void

    :cond_11
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/eclipse/jgit/transport/RemoteRefUpdate;

    .line 248
    invoke-virtual {v1}, Lorg/eclipse/jgit/transport/RemoteRefUpdate;->getStatus()Lorg/eclipse/jgit/transport/RemoteRefUpdate$Status;

    move-result-object v2

    sget-object v3, Lorg/eclipse/jgit/transport/RemoteRefUpdate$Status;->NOT_ATTEMPTED:Lorg/eclipse/jgit/transport/RemoteRefUpdate$Status;

    if-ne v2, v3, :cond_a

    .line 249
    sget-object v2, Lorg/eclipse/jgit/transport/RemoteRefUpdate$Status;->OK:Lorg/eclipse/jgit/transport/RemoteRefUpdate$Status;

    invoke-virtual {v1, v2}, Lorg/eclipse/jgit/transport/RemoteRefUpdate;->setStatus(Lorg/eclipse/jgit/transport/RemoteRefUpdate$Status;)V

    goto :goto_a
.end method

.method private prepareRemoteUpdates()Ljava/util/Map;
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/eclipse/jgit/transport/RemoteRefUpdate;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/TransportException;
        }
    .end annotation

    .line 159
    iget-object v0, p0, Lorg/eclipse/jgit/transport/PushProcess;->transport:Lorg/eclipse/jgit/transport/Transport;

    invoke-virtual {v0}, Lorg/eclipse/jgit/transport/Transport;->isPushAtomic()Z

    move-result v0

    .line 160
    new-instance v1, Ljava/util/LinkedHashMap;

    invoke-direct {v1}, Ljava/util/LinkedHashMap;-><init>()V

    .line 161
    iget-object v2, p0, Lorg/eclipse/jgit/transport/PushProcess;->toPush:Ljava/util/Map;

    invoke-interface {v2}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_15
    :goto_15
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-nez v3, :cond_1c

    return-object v1

    :cond_1c
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/eclipse/jgit/transport/RemoteRefUpdate;

    .line 162
    iget-object v4, p0, Lorg/eclipse/jgit/transport/PushProcess;->connection:Lorg/eclipse/jgit/transport/PushConnection;

    invoke-virtual {v3}, Lorg/eclipse/jgit/transport/RemoteRefUpdate;->getRemoteName()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v4, v5}, Lorg/eclipse/jgit/transport/PushConnection;->getRef(Ljava/lang/String;)Lorg/eclipse/jgit/lib/Ref;

    move-result-object v4

    if-eqz v4, :cond_33

    .line 165
    invoke-interface {v4}, Lorg/eclipse/jgit/lib/Ref;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v4

    goto :goto_34

    :cond_33
    const/4 v4, 0x0

    :goto_34
    if-nez v4, :cond_3a

    .line 168
    invoke-static {}, Lorg/eclipse/jgit/lib/ObjectId;->zeroId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v4

    .line 171
    :cond_3a
    invoke-virtual {v3}, Lorg/eclipse/jgit/transport/RemoteRefUpdate;->getNewObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v5

    invoke-virtual {v5, v4}, Lorg/eclipse/jgit/lib/ObjectId;->equals(Lorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result v5

    if-eqz v5, :cond_56

    .line 172
    invoke-virtual {v3}, Lorg/eclipse/jgit/transport/RemoteRefUpdate;->isDelete()Z

    move-result v4

    if-eqz v4, :cond_50

    .line 174
    sget-object v4, Lorg/eclipse/jgit/transport/RemoteRefUpdate$Status;->NON_EXISTING:Lorg/eclipse/jgit/transport/RemoteRefUpdate$Status;

    invoke-virtual {v3, v4}, Lorg/eclipse/jgit/transport/RemoteRefUpdate;->setStatus(Lorg/eclipse/jgit/transport/RemoteRefUpdate$Status;)V

    goto :goto_15

    .line 177
    :cond_50
    sget-object v4, Lorg/eclipse/jgit/transport/RemoteRefUpdate$Status;->UP_TO_DATE:Lorg/eclipse/jgit/transport/RemoteRefUpdate$Status;

    invoke-virtual {v3, v4}, Lorg/eclipse/jgit/transport/RemoteRefUpdate;->setStatus(Lorg/eclipse/jgit/transport/RemoteRefUpdate$Status;)V

    goto :goto_15

    .line 184
    :cond_56
    invoke-virtual {v3}, Lorg/eclipse/jgit/transport/RemoteRefUpdate;->isExpectingOldObjectId()Z

    move-result v5

    if-eqz v5, :cond_72

    .line 185
    invoke-virtual {v3}, Lorg/eclipse/jgit/transport/RemoteRefUpdate;->getExpectedOldObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v5

    invoke-virtual {v5, v4}, Lorg/eclipse/jgit/lib/ObjectId;->equals(Lorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result v5

    if-nez v5, :cond_72

    .line 186
    sget-object v4, Lorg/eclipse/jgit/transport/RemoteRefUpdate$Status;->REJECTED_REMOTE_CHANGED:Lorg/eclipse/jgit/transport/RemoteRefUpdate$Status;

    invoke-virtual {v3, v4}, Lorg/eclipse/jgit/transport/RemoteRefUpdate;->setStatus(Lorg/eclipse/jgit/transport/RemoteRefUpdate$Status;)V

    if-eqz v0, :cond_15

    .line 188
    invoke-direct {p0}, Lorg/eclipse/jgit/transport/PushProcess;->rejectAll()Ljava/util/Map;

    move-result-object v0

    return-object v0

    .line 192
    :cond_72
    invoke-virtual {v3}, Lorg/eclipse/jgit/transport/RemoteRefUpdate;->isExpectingOldObjectId()Z

    move-result v5

    if-nez v5, :cond_7b

    .line 193
    invoke-virtual {v3, v4}, Lorg/eclipse/jgit/transport/RemoteRefUpdate;->setExpectedOldObjectId(Lorg/eclipse/jgit/lib/ObjectId;)V

    .line 198
    :cond_7b
    invoke-static {}, Lorg/eclipse/jgit/lib/ObjectId;->zeroId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v5

    invoke-virtual {v4, v5}, Lorg/eclipse/jgit/lib/ObjectId;->equals(Lorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result v5

    const/4 v6, 0x1

    if-nez v5, :cond_f3

    invoke-virtual {v3}, Lorg/eclipse/jgit/transport/RemoteRefUpdate;->isDelete()Z

    move-result v5

    if-eqz v5, :cond_8d

    goto :goto_f3

    :cond_8d
    const/4 v5, 0x0

    .line 210
    :try_start_8e
    iget-object v7, p0, Lorg/eclipse/jgit/transport/PushProcess;->walker:Lorg/eclipse/jgit/revwalk/RevWalk;

    invoke-virtual {v7, v4}, Lorg/eclipse/jgit/revwalk/RevWalk;->parseAny(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/revwalk/RevObject;

    move-result-object v4

    .line 211
    iget-object v7, p0, Lorg/eclipse/jgit/transport/PushProcess;->walker:Lorg/eclipse/jgit/revwalk/RevWalk;

    invoke-virtual {v3}, Lorg/eclipse/jgit/transport/RemoteRefUpdate;->getNewObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v8

    invoke-virtual {v7, v8}, Lorg/eclipse/jgit/revwalk/RevWalk;->parseAny(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/revwalk/RevObject;

    move-result-object v7

    .line 212
    instance-of v8, v4, Lorg/eclipse/jgit/revwalk/RevCommit;

    if-eqz v8, :cond_d2

    .line 213
    instance-of v8, v7, Lorg/eclipse/jgit/revwalk/RevCommit;

    if-eqz v8, :cond_d2

    .line 214
    iget-object v8, p0, Lorg/eclipse/jgit/transport/PushProcess;->walker:Lorg/eclipse/jgit/revwalk/RevWalk;

    check-cast v4, Lorg/eclipse/jgit/revwalk/RevCommit;

    .line 215
    check-cast v7, Lorg/eclipse/jgit/revwalk/RevCommit;

    .line 214
    invoke-virtual {v8, v4, v7}, Lorg/eclipse/jgit/revwalk/RevWalk;->isMergedInto(Lorg/eclipse/jgit/revwalk/RevCommit;Lorg/eclipse/jgit/revwalk/RevCommit;)Z

    move-result v4
    :try_end_b0
    .catch Lorg/eclipse/jgit/errors/MissingObjectException; {:try_start_8e .. :try_end_b0} :catch_d2
    .catch Ljava/lang/Exception; {:try_start_8e .. :try_end_b0} :catch_b3

    if-nez v4, :cond_d3

    goto :goto_d2

    :catch_b3
    move-exception v0

    .line 220
    new-instance v1, Lorg/eclipse/jgit/errors/TransportException;

    iget-object v2, p0, Lorg/eclipse/jgit/transport/PushProcess;->transport:Lorg/eclipse/jgit/transport/Transport;

    invoke-virtual {v2}, Lorg/eclipse/jgit/transport/Transport;->getURI()Lorg/eclipse/jgit/transport/URIish;

    move-result-object v2

    .line 221
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v3

    iget-object v3, v3, Lorg/eclipse/jgit/internal/JGitText;->readingObjectsFromLocalRepositoryFailed:Ljava/lang/String;

    new-array v4, v6, [Ljava/lang/Object;

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v6

    aput-object v6, v4, v5

    .line 220
    invoke-static {v3, v4}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v2, v3, v0}, Lorg/eclipse/jgit/errors/TransportException;-><init>(Lorg/eclipse/jgit/transport/URIish;Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1

    :catch_d2
    :cond_d2
    :goto_d2
    move v6, v5

    .line 223
    :cond_d3
    invoke-virtual {v3, v6}, Lorg/eclipse/jgit/transport/RemoteRefUpdate;->setFastForward(Z)V

    if-nez v6, :cond_ea

    .line 224
    invoke-virtual {v3}, Lorg/eclipse/jgit/transport/RemoteRefUpdate;->isForceUpdate()Z

    move-result v4

    if-nez v4, :cond_ea

    .line 225
    sget-object v4, Lorg/eclipse/jgit/transport/RemoteRefUpdate$Status;->REJECTED_NONFASTFORWARD:Lorg/eclipse/jgit/transport/RemoteRefUpdate$Status;

    invoke-virtual {v3, v4}, Lorg/eclipse/jgit/transport/RemoteRefUpdate;->setStatus(Lorg/eclipse/jgit/transport/RemoteRefUpdate$Status;)V

    if-eqz v0, :cond_15

    .line 227
    invoke-direct {p0}, Lorg/eclipse/jgit/transport/PushProcess;->rejectAll()Ljava/util/Map;

    move-result-object v0

    return-object v0

    .line 230
    :cond_ea
    invoke-virtual {v3}, Lorg/eclipse/jgit/transport/RemoteRefUpdate;->getRemoteName()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v1, v4, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_15

    .line 199
    :cond_f3
    :goto_f3
    invoke-virtual {v3, v6}, Lorg/eclipse/jgit/transport/RemoteRefUpdate;->setFastForward(Z)V

    .line 200
    invoke-virtual {v3}, Lorg/eclipse/jgit/transport/RemoteRefUpdate;->getRemoteName()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v1, v4, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_15
.end method

.method private rejectAll()Ljava/util/Map;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/eclipse/jgit/transport/RemoteRefUpdate;",
            ">;"
        }
    .end annotation

    .line 237
    iget-object v0, p0, Lorg/eclipse/jgit/transport/PushProcess;->toPush:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_a
    :goto_a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_15

    .line 243
    invoke-static {}, Ljava/util/Collections;->emptyMap()Ljava/util/Map;

    move-result-object v0

    return-object v0

    .line 237
    :cond_15
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/eclipse/jgit/transport/RemoteRefUpdate;

    .line 238
    invoke-virtual {v1}, Lorg/eclipse/jgit/transport/RemoteRefUpdate;->getStatus()Lorg/eclipse/jgit/transport/RemoteRefUpdate$Status;

    move-result-object v2

    sget-object v3, Lorg/eclipse/jgit/transport/RemoteRefUpdate$Status;->NOT_ATTEMPTED:Lorg/eclipse/jgit/transport/RemoteRefUpdate$Status;

    if-ne v2, v3, :cond_a

    .line 239
    sget-object v2, Lorg/eclipse/jgit/transport/RemoteRefUpdate$Status;->REJECTED_OTHER_REASON:Lorg/eclipse/jgit/transport/RemoteRefUpdate$Status;

    invoke-virtual {v1, v2}, Lorg/eclipse/jgit/transport/RemoteRefUpdate;->setStatus(Lorg/eclipse/jgit/transport/RemoteRefUpdate$Status;)V

    .line 240
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v2

    iget-object v2, v2, Lorg/eclipse/jgit/internal/JGitText;->transactionAborted:Ljava/lang/String;

    invoke-virtual {v1, v2}, Lorg/eclipse/jgit/transport/RemoteRefUpdate;->setMessage(Ljava/lang/String;)V

    goto :goto_a
.end method

.method private updateTrackingRefs()V
    .registers 5

    .line 253
    iget-object v0, p0, Lorg/eclipse/jgit/transport/PushProcess;->toPush:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :catch_a
    :cond_a
    :goto_a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_11

    return-void

    :cond_11
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/eclipse/jgit/transport/RemoteRefUpdate;

    .line 254
    invoke-virtual {v1}, Lorg/eclipse/jgit/transport/RemoteRefUpdate;->getStatus()Lorg/eclipse/jgit/transport/RemoteRefUpdate$Status;

    move-result-object v2

    .line 255
    invoke-virtual {v1}, Lorg/eclipse/jgit/transport/RemoteRefUpdate;->hasTrackingRefUpdate()Z

    move-result v3

    if-eqz v3, :cond_a

    .line 256
    sget-object v3, Lorg/eclipse/jgit/transport/RemoteRefUpdate$Status;->UP_TO_DATE:Lorg/eclipse/jgit/transport/RemoteRefUpdate$Status;

    if-eq v2, v3, :cond_29

    sget-object v3, Lorg/eclipse/jgit/transport/RemoteRefUpdate$Status;->OK:Lorg/eclipse/jgit/transport/RemoteRefUpdate$Status;

    if-ne v2, v3, :cond_a

    .line 262
    :cond_29
    :try_start_29
    iget-object v2, p0, Lorg/eclipse/jgit/transport/PushProcess;->walker:Lorg/eclipse/jgit/revwalk/RevWalk;

    invoke-virtual {v1, v2}, Lorg/eclipse/jgit/transport/RemoteRefUpdate;->updateTrackingRef(Lorg/eclipse/jgit/revwalk/RevWalk;)V
    :try_end_2e
    .catch Ljava/io/IOException; {:try_start_29 .. :try_end_2e} :catch_a

    goto :goto_a
.end method


# virtual methods
.method execute(Lorg/eclipse/jgit/lib/ProgressMonitor;)Lorg/eclipse/jgit/transport/PushResult;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/NotSupportedException;,
            Lorg/eclipse/jgit/errors/TransportException;
        }
    .end annotation

    .line 123
    :try_start_0
    sget-object v0, Lorg/eclipse/jgit/transport/PushProcess;->PROGRESS_OPENING_CONNECTION:Ljava/lang/String;

    const/4 v1, 0x0

    invoke-interface {p1, v0, v1}, Lorg/eclipse/jgit/lib/ProgressMonitor;->beginTask(Ljava/lang/String;I)V

    .line 126
    new-instance v0, Lorg/eclipse/jgit/transport/PushResult;

    invoke-direct {v0}, Lorg/eclipse/jgit/transport/PushResult;-><init>()V

    .line 127
    iget-object v1, p0, Lorg/eclipse/jgit/transport/PushProcess;->transport:Lorg/eclipse/jgit/transport/Transport;

    invoke-virtual {v1}, Lorg/eclipse/jgit/transport/Transport;->openPush()Lorg/eclipse/jgit/transport/PushConnection;

    move-result-object v1

    iput-object v1, p0, Lorg/eclipse/jgit/transport/PushProcess;->connection:Lorg/eclipse/jgit/transport/PushConnection;
    :try_end_13
    .catchall {:try_start_0 .. :try_end_13} :catchall_9e

    .line 129
    :try_start_13
    iget-object v1, p0, Lorg/eclipse/jgit/transport/PushProcess;->transport:Lorg/eclipse/jgit/transport/Transport;

    invoke-virtual {v1}, Lorg/eclipse/jgit/transport/Transport;->getURI()Lorg/eclipse/jgit/transport/URIish;

    move-result-object v1

    iget-object v2, p0, Lorg/eclipse/jgit/transport/PushProcess;->connection:Lorg/eclipse/jgit/transport/PushConnection;

    .line 130
    invoke-interface {v2}, Lorg/eclipse/jgit/transport/PushConnection;->getRefsMap()Ljava/util/Map;

    move-result-object v2

    .line 129
    invoke-virtual {v0, v1, v2}, Lorg/eclipse/jgit/transport/PushResult;->setAdvertisedRefs(Lorg/eclipse/jgit/transport/URIish;Ljava/util/Map;)V

    .line 131
    iget-object v1, p0, Lorg/eclipse/jgit/transport/PushProcess;->connection:Lorg/eclipse/jgit/transport/PushConnection;

    invoke-interface {v1}, Lorg/eclipse/jgit/transport/PushConnection;->getPeerUserAgent()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lorg/eclipse/jgit/transport/PushResult;->peerUserAgent:Ljava/lang/String;

    .line 132
    iget-object v1, p0, Lorg/eclipse/jgit/transport/PushProcess;->toPush:Ljava/util/Map;

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/transport/PushResult;->setRemoteUpdates(Ljava/util/Map;)V

    .line 133
    invoke-interface {p1}, Lorg/eclipse/jgit/lib/ProgressMonitor;->endTask()V

    .line 135
    invoke-direct {p0}, Lorg/eclipse/jgit/transport/PushProcess;->prepareRemoteUpdates()Ljava/util/Map;

    move-result-object v1

    .line 136
    iget-object v2, p0, Lorg/eclipse/jgit/transport/PushProcess;->transport:Lorg/eclipse/jgit/transport/Transport;

    invoke-virtual {v2}, Lorg/eclipse/jgit/transport/Transport;->isDryRun()Z

    move-result v2

    if-eqz v2, :cond_42

    .line 137
    invoke-direct {p0}, Lorg/eclipse/jgit/transport/PushProcess;->modifyUpdatesForDryRun()V

    goto :goto_4f

    .line 138
    :cond_42
    invoke-interface {v1}, Ljava/util/Map;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_4f

    .line 139
    iget-object v2, p0, Lorg/eclipse/jgit/transport/PushProcess;->connection:Lorg/eclipse/jgit/transport/PushConnection;

    iget-object v3, p0, Lorg/eclipse/jgit/transport/PushProcess;->out:Ljava/io/OutputStream;

    invoke-interface {v2, p1, v1, v3}, Lorg/eclipse/jgit/transport/PushConnection;->push(Lorg/eclipse/jgit/lib/ProgressMonitor;Ljava/util/Map;Ljava/io/OutputStream;)V
    :try_end_4f
    .catchall {:try_start_13 .. :try_end_4f} :catchall_8e

    .line 141
    :cond_4f
    :goto_4f
    :try_start_4f
    iget-object p1, p0, Lorg/eclipse/jgit/transport/PushProcess;->connection:Lorg/eclipse/jgit/transport/PushConnection;

    invoke-interface {p1}, Lorg/eclipse/jgit/transport/PushConnection;->close()V

    .line 142
    iget-object p1, p0, Lorg/eclipse/jgit/transport/PushProcess;->connection:Lorg/eclipse/jgit/transport/PushConnection;

    invoke-interface {p1}, Lorg/eclipse/jgit/transport/PushConnection;->getMessages()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/transport/PushResult;->addMessages(Ljava/lang/String;)V

    .line 144
    iget-object p1, p0, Lorg/eclipse/jgit/transport/PushProcess;->transport:Lorg/eclipse/jgit/transport/Transport;

    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/Transport;->isDryRun()Z

    move-result p1

    if-nez p1, :cond_68

    .line 145
    invoke-direct {p0}, Lorg/eclipse/jgit/transport/PushProcess;->updateTrackingRefs()V

    .line 146
    :cond_68
    iget-object p1, p0, Lorg/eclipse/jgit/transport/PushProcess;->toPush:Ljava/util/Map;

    invoke-interface {p1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_72
    :goto_72
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1
    :try_end_76
    .catchall {:try_start_4f .. :try_end_76} :catchall_9e

    if-nez v1, :cond_7e

    .line 153
    iget-object p1, p0, Lorg/eclipse/jgit/transport/PushProcess;->walker:Lorg/eclipse/jgit/revwalk/RevWalk;

    invoke-virtual {p1}, Lorg/eclipse/jgit/revwalk/RevWalk;->close()V

    return-object v0

    .line 146
    :cond_7e
    :try_start_7e
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/eclipse/jgit/transport/RemoteRefUpdate;

    .line 147
    invoke-virtual {v1}, Lorg/eclipse/jgit/transport/RemoteRefUpdate;->getTrackingRefUpdate()Lorg/eclipse/jgit/transport/TrackingRefUpdate;

    move-result-object v1

    if-eqz v1, :cond_72

    .line 149
    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/transport/PushResult;->add(Lorg/eclipse/jgit/transport/TrackingRefUpdate;)V

    goto :goto_72

    :catchall_8e
    move-exception p1

    .line 141
    iget-object v1, p0, Lorg/eclipse/jgit/transport/PushProcess;->connection:Lorg/eclipse/jgit/transport/PushConnection;

    invoke-interface {v1}, Lorg/eclipse/jgit/transport/PushConnection;->close()V

    .line 142
    iget-object v1, p0, Lorg/eclipse/jgit/transport/PushProcess;->connection:Lorg/eclipse/jgit/transport/PushConnection;

    invoke-interface {v1}, Lorg/eclipse/jgit/transport/PushConnection;->getMessages()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/transport/PushResult;->addMessages(Ljava/lang/String;)V

    .line 143
    throw p1
    :try_end_9e
    .catchall {:try_start_7e .. :try_end_9e} :catchall_9e

    :catchall_9e
    move-exception p1

    .line 153
    iget-object v0, p0, Lorg/eclipse/jgit/transport/PushProcess;->walker:Lorg/eclipse/jgit/revwalk/RevWalk;

    invoke-virtual {v0}, Lorg/eclipse/jgit/revwalk/RevWalk;->close()V

    .line 154
    throw p1
.end method

.method public getPushOptions()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 277
    iget-object v0, p0, Lorg/eclipse/jgit/transport/PushProcess;->pushOptions:Ljava/util/List;

    return-object v0
.end method
