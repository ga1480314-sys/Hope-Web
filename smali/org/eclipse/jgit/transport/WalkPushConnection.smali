###### Class org.eclipse.jgit.transport.WalkPushConnection (org.eclipse.jgit.transport.WalkPushConnection)
.class Lorg/eclipse/jgit/transport/WalkPushConnection;
.super Lorg/eclipse/jgit/transport/BaseConnection;
.source "WalkPushConnection.java"

# interfaces
.implements Lorg/eclipse/jgit/transport/PushConnection;


# instance fields
.field final dest:Lorg/eclipse/jgit/transport/WalkRemoteObjectDatabase;

.field private final local:Lorg/eclipse/jgit/lib/Repository;

.field private newRefs:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/eclipse/jgit/lib/Ref;",
            ">;"
        }
    .end annotation
.end field

.field private packNames:Ljava/util/LinkedHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedHashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private packedRefUpdates:Ljava/util/Collection;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Collection<",
            "Lorg/eclipse/jgit/transport/RemoteRefUpdate;",
            ">;"
        }
    .end annotation
.end field

.field private final transport:Lorg/eclipse/jgit/transport/Transport;

.field private final uri:Lorg/eclipse/jgit/transport/URIish;


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/transport/WalkTransport;Lorg/eclipse/jgit/transport/WalkRemoteObjectDatabase;)V
    .registers 4

    .line 99
    invoke-direct {p0}, Lorg/eclipse/jgit/transport/BaseConnection;-><init>()V

    .line 101
    check-cast p1, Lorg/eclipse/jgit/transport/Transport;

    iput-object p1, p0, Lorg/eclipse/jgit/transport/WalkPushConnection;->transport:Lorg/eclipse/jgit/transport/Transport;

    .line 102
    iget-object v0, p1, Lorg/eclipse/jgit/transport/Transport;->local:Lorg/eclipse/jgit/lib/Repository;

    iput-object v0, p0, Lorg/eclipse/jgit/transport/WalkPushConnection;->local:Lorg/eclipse/jgit/lib/Repository;

    .line 103
    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/Transport;->getURI()Lorg/eclipse/jgit/transport/URIish;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/transport/WalkPushConnection;->uri:Lorg/eclipse/jgit/transport/URIish;

    .line 104
    iput-object p2, p0, Lorg/eclipse/jgit/transport/WalkPushConnection;->dest:Lorg/eclipse/jgit/transport/WalkRemoteObjectDatabase;

    return-void
.end method

.method private createNewRepository(Ljava/util/List;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/transport/RemoteRefUpdate;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/TransportException;
        }
    .end annotation

    .line 331
    :try_start_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "ref: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Lorg/eclipse/jgit/transport/WalkPushConnection;->pickHEAD(Ljava/util/List;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "\n"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 332
    invoke-static {p1}, Lorg/eclipse/jgit/lib/Constants;->encode(Ljava/lang/String;)[B

    move-result-object p1

    .line 333
    iget-object v0, p0, Lorg/eclipse/jgit/transport/WalkPushConnection;->dest:Lorg/eclipse/jgit/transport/WalkRemoteObjectDatabase;

    const-string v1, "../HEAD"

    invoke-virtual {v0, v1, p1}, Lorg/eclipse/jgit/transport/WalkRemoteObjectDatabase;->writeFile(Ljava/lang/String;[B)V
    :try_end_24
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_24} :catch_41

    :try_start_24
    const-string p1, "[core]\n\trepositoryformatversion = 0\n"

    .line 341
    invoke-static {p1}, Lorg/eclipse/jgit/lib/Constants;->encode(Ljava/lang/String;)[B

    move-result-object p1

    .line 342
    iget-object v0, p0, Lorg/eclipse/jgit/transport/WalkPushConnection;->dest:Lorg/eclipse/jgit/transport/WalkRemoteObjectDatabase;

    const-string v1, "../config"

    invoke-virtual {v0, v1, p1}, Lorg/eclipse/jgit/transport/WalkRemoteObjectDatabase;->writeFile(Ljava/lang/String;[B)V
    :try_end_31
    .catch Ljava/io/IOException; {:try_start_24 .. :try_end_31} :catch_32

    return-void

    :catch_32
    move-exception p1

    .line 344
    new-instance v0, Lorg/eclipse/jgit/errors/TransportException;

    iget-object v1, p0, Lorg/eclipse/jgit/transport/WalkPushConnection;->uri:Lorg/eclipse/jgit/transport/URIish;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v2

    iget-object v2, v2, Lorg/eclipse/jgit/internal/JGitText;->cannotCreateConfig:Ljava/lang/String;

    invoke-direct {v0, v1, v2, p1}, Lorg/eclipse/jgit/errors/TransportException;-><init>(Lorg/eclipse/jgit/transport/URIish;Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0

    :catch_41
    move-exception p1

    .line 335
    new-instance v0, Lorg/eclipse/jgit/errors/TransportException;

    iget-object v1, p0, Lorg/eclipse/jgit/transport/WalkPushConnection;->uri:Lorg/eclipse/jgit/transport/URIish;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v2

    iget-object v2, v2, Lorg/eclipse/jgit/internal/JGitText;->cannotCreateHEAD:Ljava/lang/String;

    invoke-direct {v0, v1, v2, p1}, Lorg/eclipse/jgit/errors/TransportException;-><init>(Lorg/eclipse/jgit/transport/URIish;Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0
.end method

.method private deleteCommand(Lorg/eclipse/jgit/transport/RemoteRefUpdate;)V
    .registers 4

    .line 282
    iget-object v0, p0, Lorg/eclipse/jgit/transport/WalkPushConnection;->newRefs:Ljava/util/Map;

    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/RemoteRefUpdate;->getRemoteName()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/lib/Ref;

    if-nez v0, :cond_14

    .line 286
    sget-object v0, Lorg/eclipse/jgit/transport/RemoteRefUpdate$Status;->OK:Lorg/eclipse/jgit/transport/RemoteRefUpdate$Status;

    invoke-virtual {p1, v0}, Lorg/eclipse/jgit/transport/RemoteRefUpdate;->setStatus(Lorg/eclipse/jgit/transport/RemoteRefUpdate$Status;)V

    return-void

    .line 290
    :cond_14
    invoke-interface {v0}, Lorg/eclipse/jgit/lib/Ref;->getStorage()Lorg/eclipse/jgit/lib/Ref$Storage;

    move-result-object v1

    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/Ref$Storage;->isPacked()Z

    move-result v1

    if-eqz v1, :cond_23

    .line 291
    iget-object v1, p0, Lorg/eclipse/jgit/transport/WalkPushConnection;->packedRefUpdates:Ljava/util/Collection;

    invoke-interface {v1, p1}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 293
    :cond_23
    invoke-interface {v0}, Lorg/eclipse/jgit/lib/Ref;->getStorage()Lorg/eclipse/jgit/lib/Ref$Storage;

    move-result-object v0

    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/Ref$Storage;->isLoose()Z

    move-result v0

    if-eqz v0, :cond_49

    .line 295
    :try_start_2d
    iget-object v0, p0, Lorg/eclipse/jgit/transport/WalkPushConnection;->dest:Lorg/eclipse/jgit/transport/WalkRemoteObjectDatabase;

    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/RemoteRefUpdate;->getRemoteName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/transport/WalkRemoteObjectDatabase;->deleteRef(Ljava/lang/String;)V

    .line 296
    sget-object v0, Lorg/eclipse/jgit/transport/RemoteRefUpdate$Status;->OK:Lorg/eclipse/jgit/transport/RemoteRefUpdate$Status;

    invoke-virtual {p1, v0}, Lorg/eclipse/jgit/transport/RemoteRefUpdate;->setStatus(Lorg/eclipse/jgit/transport/RemoteRefUpdate$Status;)V
    :try_end_3b
    .catch Ljava/io/IOException; {:try_start_2d .. :try_end_3b} :catch_3c

    goto :goto_49

    :catch_3c
    move-exception v0

    .line 298
    sget-object v1, Lorg/eclipse/jgit/transport/RemoteRefUpdate$Status;->REJECTED_OTHER_REASON:Lorg/eclipse/jgit/transport/RemoteRefUpdate$Status;

    invoke-virtual {p1, v1}, Lorg/eclipse/jgit/transport/RemoteRefUpdate;->setStatus(Lorg/eclipse/jgit/transport/RemoteRefUpdate$Status;)V

    .line 299
    invoke-virtual {v0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lorg/eclipse/jgit/transport/RemoteRefUpdate;->setMessage(Ljava/lang/String;)V

    .line 304
    :cond_49
    :goto_49
    :try_start_49
    iget-object v0, p0, Lorg/eclipse/jgit/transport/WalkPushConnection;->dest:Lorg/eclipse/jgit/transport/WalkRemoteObjectDatabase;

    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/RemoteRefUpdate;->getRemoteName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/transport/WalkRemoteObjectDatabase;->deleteRefLog(Ljava/lang/String;)V
    :try_end_52
    .catch Ljava/io/IOException; {:try_start_49 .. :try_end_52} :catch_53

    goto :goto_60

    :catch_53
    move-exception v0

    .line 306
    sget-object v1, Lorg/eclipse/jgit/transport/RemoteRefUpdate$Status;->REJECTED_OTHER_REASON:Lorg/eclipse/jgit/transport/RemoteRefUpdate$Status;

    invoke-virtual {p1, v1}, Lorg/eclipse/jgit/transport/RemoteRefUpdate;->setStatus(Lorg/eclipse/jgit/transport/RemoteRefUpdate$Status;)V

    .line 307
    invoke-virtual {v0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lorg/eclipse/jgit/transport/RemoteRefUpdate;->setMessage(Ljava/lang/String;)V

    :goto_60
    return-void
.end method

.method private isNewRepository()Z
    .registers 2

    .line 324
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/WalkPushConnection;->getRefsMap()Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_16

    iget-object v0, p0, Lorg/eclipse/jgit/transport/WalkPushConnection;->packNames:Ljava/util/LinkedHashMap;

    if-eqz v0, :cond_16

    .line 325
    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_16

    const/4 v0, 0x1

    return v0

    :cond_16
    const/4 v0, 0x0

    return v0
.end method

.method private static pickHEAD(Ljava/util/List;)Ljava/lang/String;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/transport/RemoteRefUpdate;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 353
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_4
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_33

    .line 362
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_e
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_20

    const/4 v0, 0x0

    .line 367
    invoke-interface {p0, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lorg/eclipse/jgit/transport/RemoteRefUpdate;

    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/RemoteRefUpdate;->getRemoteName()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 362
    :cond_20
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/transport/RemoteRefUpdate;

    .line 363
    invoke-virtual {v0}, Lorg/eclipse/jgit/transport/RemoteRefUpdate;->getRemoteName()Ljava/lang/String;

    move-result-object v0

    const-string v2, "refs/heads/"

    .line 364
    invoke-virtual {v0, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_e

    return-object v0

    .line 353
    :cond_33
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/eclipse/jgit/transport/RemoteRefUpdate;

    .line 354
    invoke-virtual {v1}, Lorg/eclipse/jgit/transport/RemoteRefUpdate;->getRemoteName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "refs/heads/master"

    .line 355
    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    return-object v1
.end method

.method private safeDelete(Ljava/io/File;)V
    .registers 3

    if-eqz p1, :cond_b

    .line 272
    :try_start_2
    iget-object v0, p0, Lorg/eclipse/jgit/transport/WalkPushConnection;->dest:Lorg/eclipse/jgit/transport/WalkRemoteObjectDatabase;

    invoke-virtual {p1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/transport/WalkRemoteObjectDatabase;->deleteFile(Ljava/lang/String;)V
    :try_end_b
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_b} :catch_b

    :catch_b
    :cond_b
    return-void
.end method

.method private sendpack(Ljava/util/List;Lorg/eclipse/jgit/lib/ProgressMonitor;)V
    .registers 14
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/transport/RemoteRefUpdate;",
            ">;",
            "Lorg/eclipse/jgit/lib/ProgressMonitor;",
            ")V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/TransportException;
        }
    .end annotation

    const-string v0, "."

    const/4 v1, 0x0

    .line 197
    :try_start_3
    new-instance v2, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;

    iget-object v3, p0, Lorg/eclipse/jgit/transport/WalkPushConnection;->transport:Lorg/eclipse/jgit/transport/Transport;

    invoke-virtual {v3}, Lorg/eclipse/jgit/transport/Transport;->getPackConfig()Lorg/eclipse/jgit/storage/pack/PackConfig;

    move-result-object v3

    .line 198
    iget-object v4, p0, Lorg/eclipse/jgit/transport/WalkPushConnection;->local:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v4}, Lorg/eclipse/jgit/lib/Repository;->newObjectReader()Lorg/eclipse/jgit/lib/ObjectReader;

    move-result-object v4

    .line 197
    invoke-direct {v2, v3, v4}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;-><init>(Lorg/eclipse/jgit/storage/pack/PackConfig;Lorg/eclipse/jgit/lib/ObjectReader;)V
    :try_end_14
    .catchall {:try_start_3 .. :try_end_14} :catchall_19d

    .line 200
    :try_start_14
    new-instance v3, Ljava/util/HashSet;

    invoke-direct {v3}, Ljava/util/HashSet;-><init>()V

    .line 201
    new-instance v4, Ljava/util/HashSet;

    invoke-direct {v4}, Ljava/util/HashSet;-><init>()V

    .line 202
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_22
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-nez v5, :cond_181

    .line 204
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/WalkPushConnection;->getRefs()Ljava/util/Collection;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_30
    :goto_30
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-nez v5, :cond_165

    .line 209
    invoke-virtual {v2, p2, v3, v4}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->preparePack(Lorg/eclipse/jgit/lib/ProgressMonitor;Ljava/util/Set;Ljava/util/Set;)V

    .line 215
    invoke-virtual {v2}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->getObjectCount()J

    move-result-wide v3
    :try_end_3d
    .catchall {:try_start_14 .. :try_end_3d} :catchall_190

    const-wide/16 v5, 0x0

    cmp-long p1, v3, v5

    if-nez p1, :cond_47

    .line 261
    :try_start_43
    invoke-virtual {v2}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->close()V
    :try_end_46
    .catchall {:try_start_43 .. :try_end_46} :catchall_19d

    return-void

    .line 218
    :cond_47
    :try_start_47
    new-instance p1, Ljava/util/LinkedHashMap;

    invoke-direct {p1}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object p1, p0, Lorg/eclipse/jgit/transport/WalkPushConnection;->packNames:Ljava/util/LinkedHashMap;

    .line 219
    iget-object p1, p0, Lorg/eclipse/jgit/transport/WalkPushConnection;->dest:Lorg/eclipse/jgit/transport/WalkRemoteObjectDatabase;

    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/WalkRemoteObjectDatabase;->getPackNames()Ljava/util/Collection;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_58
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-nez v3, :cond_158

    .line 222
    new-instance p1, Ljava/io/File;

    const-string v3, "pack"

    invoke-direct {p1, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 223
    new-instance v3, Lorg/eclipse/jgit/internal/storage/file/PackFile;

    invoke-virtual {v2}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->computeName()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v4

    .line 224
    sget-object v5, Lorg/eclipse/jgit/internal/storage/pack/PackExt;->PACK:Lorg/eclipse/jgit/internal/storage/pack/PackExt;

    .line 223
    invoke-direct {v3, p1, v4, v5}, Lorg/eclipse/jgit/internal/storage/file/PackFile;-><init>(Ljava/io/File;Lorg/eclipse/jgit/lib/ObjectId;Lorg/eclipse/jgit/internal/storage/pack/PackExt;)V
    :try_end_70
    .catchall {:try_start_47 .. :try_end_70} :catchall_190

    .line 225
    :try_start_70
    sget-object p1, Lorg/eclipse/jgit/internal/storage/pack/PackExt;->INDEX:Lorg/eclipse/jgit/internal/storage/pack/PackExt;

    invoke-virtual {v3, p1}, Lorg/eclipse/jgit/internal/storage/file/PackFile;->create(Lorg/eclipse/jgit/internal/storage/pack/PackExt;)Lorg/eclipse/jgit/internal/storage/file/PackFile;

    move-result-object p1
    :try_end_76
    .catchall {:try_start_70 .. :try_end_76} :catchall_153

    .line 227
    :try_start_76
    iget-object v4, p0, Lorg/eclipse/jgit/transport/WalkPushConnection;->packNames:Ljava/util/LinkedHashMap;

    invoke-virtual {v3}, Lorg/eclipse/jgit/internal/storage/file/PackFile;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/util/LinkedHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    if-eqz v4, :cond_96

    .line 232
    iget-object v4, p0, Lorg/eclipse/jgit/transport/WalkPushConnection;->dest:Lorg/eclipse/jgit/transport/WalkRemoteObjectDatabase;

    iget-object v5, p0, Lorg/eclipse/jgit/transport/WalkPushConnection;->packNames:Ljava/util/LinkedHashMap;

    invoke-virtual {v5}, Ljava/util/LinkedHashMap;->keySet()Ljava/util/Set;

    move-result-object v5

    invoke-virtual {v4, v5}, Lorg/eclipse/jgit/transport/WalkRemoteObjectDatabase;->writeInfoPacks(Ljava/util/Collection;)V

    .line 233
    iget-object v4, p0, Lorg/eclipse/jgit/transport/WalkPushConnection;->dest:Lorg/eclipse/jgit/transport/WalkRemoteObjectDatabase;

    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/file/PackFile;->getPath()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Lorg/eclipse/jgit/transport/WalkRemoteObjectDatabase;->deleteFile(Ljava/lang/String;)V

    .line 239
    :cond_96
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "Put "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3}, Lorg/eclipse/jgit/internal/storage/file/PackFile;->getName()Ljava/lang/String;

    move-result-object v5

    const/4 v6, 0x0

    const/16 v7, 0xc

    invoke-virtual {v5, v6, v7}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4
    :try_end_b0
    .catchall {:try_start_76 .. :try_end_b0} :catchall_150

    .line 240
    :try_start_b0
    new-instance v5, Ljava/io/BufferedOutputStream;

    .line 241
    iget-object v6, p0, Lorg/eclipse/jgit/transport/WalkPushConnection;->dest:Lorg/eclipse/jgit/transport/WalkRemoteObjectDatabase;

    invoke-virtual {v3}, Lorg/eclipse/jgit/internal/storage/file/PackFile;->getPath()Ljava/lang/String;

    move-result-object v7

    .line 242
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-static {v4}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v9

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v3}, Lorg/eclipse/jgit/internal/storage/file/PackFile;->getPackExt()Lorg/eclipse/jgit/internal/storage/pack/PackExt;

    move-result-object v9

    invoke-virtual {v9}, Lorg/eclipse/jgit/internal/storage/pack/PackExt;->getExtension()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    .line 241
    invoke-virtual {v6, v7, p2, v8}, Lorg/eclipse/jgit/transport/WalkRemoteObjectDatabase;->writeFile(Ljava/lang/String;Lorg/eclipse/jgit/lib/ProgressMonitor;Ljava/lang/String;)Ljava/io/OutputStream;

    move-result-object v6

    .line 240
    invoke-direct {v5, v6}, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;)V
    :try_end_dc
    .catchall {:try_start_b0 .. :try_end_dc} :catchall_146

    .line 243
    :try_start_dc
    invoke-virtual {v2, p2, p2, v5}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->writePack(Lorg/eclipse/jgit/lib/ProgressMonitor;Lorg/eclipse/jgit/lib/ProgressMonitor;Ljava/io/OutputStream;)V
    :try_end_df
    .catchall {:try_start_dc .. :try_end_df} :catchall_141

    .line 244
    :try_start_df
    invoke-virtual {v5}, Ljava/io/OutputStream;->close()V
    :try_end_e2
    .catchall {:try_start_df .. :try_end_e2} :catchall_146

    .line 246
    :try_start_e2
    new-instance v5, Ljava/io/BufferedOutputStream;

    .line 247
    iget-object v6, p0, Lorg/eclipse/jgit/transport/WalkPushConnection;->dest:Lorg/eclipse/jgit/transport/WalkRemoteObjectDatabase;

    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/file/PackFile;->getPath()Ljava/lang/String;

    move-result-object v7

    .line 248
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-static {v4}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v8, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/file/PackFile;->getPackExt()Lorg/eclipse/jgit/internal/storage/pack/PackExt;

    move-result-object v4

    invoke-virtual {v4}, Lorg/eclipse/jgit/internal/storage/pack/PackExt;->getExtension()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 247
    invoke-virtual {v6, v7, p2, v0}, Lorg/eclipse/jgit/transport/WalkRemoteObjectDatabase;->writeFile(Ljava/lang/String;Lorg/eclipse/jgit/lib/ProgressMonitor;Ljava/lang/String;)Ljava/io/OutputStream;

    move-result-object p2

    .line 246
    invoke-direct {v5, p2}, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;)V
    :try_end_10e
    .catchall {:try_start_e2 .. :try_end_10e} :catchall_137

    .line 249
    :try_start_10e
    invoke-virtual {v2, v5}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->writeIndex(Ljava/io/OutputStream;)V
    :try_end_111
    .catchall {:try_start_10e .. :try_end_111} :catchall_132

    .line 250
    :try_start_111
    invoke-virtual {v5}, Ljava/io/OutputStream;->close()V
    :try_end_114
    .catchall {:try_start_111 .. :try_end_114} :catchall_137

    .line 256
    :try_start_114
    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    .line 257
    invoke-virtual {v3}, Lorg/eclipse/jgit/internal/storage/file/PackFile;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 258
    iget-object v0, p0, Lorg/eclipse/jgit/transport/WalkPushConnection;->packNames:Ljava/util/LinkedHashMap;

    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 259
    iget-object v0, p0, Lorg/eclipse/jgit/transport/WalkPushConnection;->dest:Lorg/eclipse/jgit/transport/WalkRemoteObjectDatabase;

    invoke-virtual {v0, p2}, Lorg/eclipse/jgit/transport/WalkRemoteObjectDatabase;->writeInfoPacks(Ljava/util/Collection;)V
    :try_end_12e
    .catchall {:try_start_114 .. :try_end_12e} :catchall_150

    .line 261
    :try_start_12e
    invoke-virtual {v2}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->close()V
    :try_end_131
    .catchall {:try_start_12e .. :try_end_131} :catchall_198

    return-void

    :catchall_132
    move-exception v1

    .line 250
    :try_start_133
    invoke-virtual {v5}, Ljava/io/OutputStream;->close()V

    throw v1
    :try_end_137
    .catchall {:try_start_133 .. :try_end_137} :catchall_137

    :catchall_137
    move-exception p2

    if-eqz v1, :cond_140

    if-eq v1, p2, :cond_13f

    :try_start_13c
    invoke-virtual {v1, p2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_13f
    move-object p2, v1

    :cond_140
    throw p2
    :try_end_141
    .catchall {:try_start_13c .. :try_end_141} :catchall_150

    :catchall_141
    move-exception v1

    .line 244
    :try_start_142
    invoke-virtual {v5}, Ljava/io/OutputStream;->close()V

    throw v1
    :try_end_146
    .catchall {:try_start_142 .. :try_end_146} :catchall_146

    :catchall_146
    move-exception p2

    if-eqz v1, :cond_14f

    if-eq v1, p2, :cond_14e

    :try_start_14b
    invoke-virtual {v1, p2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_14e
    move-object p2, v1

    :cond_14f
    throw p2
    :try_end_150
    .catchall {:try_start_14b .. :try_end_150} :catchall_150

    :catchall_150
    move-exception p2

    move-object v1, p2

    goto :goto_194

    :catchall_153
    move-exception p1

    move-object v10, v1

    move-object v1, p1

    move-object p1, v10

    goto :goto_194

    .line 219
    :cond_158
    :try_start_158
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 220
    iget-object v4, p0, Lorg/eclipse/jgit/transport/WalkPushConnection;->packNames:Ljava/util/LinkedHashMap;

    invoke-virtual {v4, v3, v3}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_58

    .line 204
    :cond_165
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lorg/eclipse/jgit/lib/Ref;

    .line 205
    invoke-interface {v5}, Lorg/eclipse/jgit/lib/Ref;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v6

    invoke-interface {v4, v6}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 206
    invoke-interface {v5}, Lorg/eclipse/jgit/lib/Ref;->getPeeledObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v6

    if-eqz v6, :cond_30

    .line 207
    invoke-interface {v5}, Lorg/eclipse/jgit/lib/Ref;->getPeeledObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v5

    invoke-interface {v4, v5}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto/16 :goto_30

    .line 202
    :cond_181
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lorg/eclipse/jgit/transport/RemoteRefUpdate;

    .line 203
    invoke-virtual {v5}, Lorg/eclipse/jgit/transport/RemoteRefUpdate;->getNewObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v5

    invoke-interface {v3, v5}, Ljava/util/Set;->add(Ljava/lang/Object;)Z
    :try_end_18e
    .catchall {:try_start_158 .. :try_end_18e} :catchall_190

    goto/16 :goto_22

    :catchall_190
    move-exception p1

    move-object v3, v1

    move-object v1, p1

    move-object p1, v3

    .line 261
    :goto_194
    :try_start_194
    invoke-virtual {v2}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->close()V

    throw v1
    :try_end_198
    .catchall {:try_start_194 .. :try_end_198} :catchall_198

    :catchall_198
    move-exception p2

    move-object v10, p2

    move-object p2, p1

    move-object p1, v10

    goto :goto_1a0

    :catchall_19d
    move-exception p1

    move-object p2, v1

    move-object v3, p2

    :goto_1a0
    if-eqz v1, :cond_1a8

    if-eq v1, p1, :cond_1a7

    :try_start_1a4
    invoke-virtual {v1, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_1a7
    move-object p1, v1

    :cond_1a8
    throw p1
    :try_end_1a9
    .catch Ljava/io/IOException; {:try_start_1a4 .. :try_end_1a9} :catch_1a9

    :catch_1a9
    move-exception p1

    .line 262
    invoke-direct {p0, p2}, Lorg/eclipse/jgit/transport/WalkPushConnection;->safeDelete(Ljava/io/File;)V

    .line 263
    invoke-direct {p0, v3}, Lorg/eclipse/jgit/transport/WalkPushConnection;->safeDelete(Ljava/io/File;)V

    .line 265
    new-instance p2, Lorg/eclipse/jgit/errors/TransportException;

    iget-object v0, p0, Lorg/eclipse/jgit/transport/WalkPushConnection;->uri:Lorg/eclipse/jgit/transport/URIish;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->cannotStoreObjects:Ljava/lang/String;

    invoke-direct {p2, v0, v1, p1}, Lorg/eclipse/jgit/errors/TransportException;-><init>(Lorg/eclipse/jgit/transport/URIish;Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p2
.end method

.method private updateCommand(Lorg/eclipse/jgit/transport/RemoteRefUpdate;)V
    .registers 8

    .line 313
    :try_start_0
    iget-object v0, p0, Lorg/eclipse/jgit/transport/WalkPushConnection;->dest:Lorg/eclipse/jgit/transport/WalkRemoteObjectDatabase;

    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/RemoteRefUpdate;->getRemoteName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/RemoteRefUpdate;->getNewObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/eclipse/jgit/transport/WalkRemoteObjectDatabase;->writeRef(Ljava/lang/String;Lorg/eclipse/jgit/lib/ObjectId;)V

    .line 314
    iget-object v0, p0, Lorg/eclipse/jgit/transport/WalkPushConnection;->newRefs:Ljava/util/Map;

    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/RemoteRefUpdate;->getRemoteName()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lorg/eclipse/jgit/lib/ObjectIdRef$Unpeeled;

    .line 315
    sget-object v3, Lorg/eclipse/jgit/lib/Ref$Storage;->LOOSE:Lorg/eclipse/jgit/lib/Ref$Storage;

    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/RemoteRefUpdate;->getRemoteName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/RemoteRefUpdate;->getNewObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v5

    invoke-direct {v2, v3, v4, v5}, Lorg/eclipse/jgit/lib/ObjectIdRef$Unpeeled;-><init>(Lorg/eclipse/jgit/lib/Ref$Storage;Ljava/lang/String;Lorg/eclipse/jgit/lib/ObjectId;)V

    .line 314
    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 316
    sget-object v0, Lorg/eclipse/jgit/transport/RemoteRefUpdate$Status;->OK:Lorg/eclipse/jgit/transport/RemoteRefUpdate$Status;

    invoke-virtual {p1, v0}, Lorg/eclipse/jgit/transport/RemoteRefUpdate;->setStatus(Lorg/eclipse/jgit/transport/RemoteRefUpdate$Status;)V
    :try_end_2a
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_2a} :catch_2b

    goto :goto_38

    :catch_2b
    move-exception v0

    .line 318
    sget-object v1, Lorg/eclipse/jgit/transport/RemoteRefUpdate$Status;->REJECTED_OTHER_REASON:Lorg/eclipse/jgit/transport/RemoteRefUpdate$Status;

    invoke-virtual {p1, v1}, Lorg/eclipse/jgit/transport/RemoteRefUpdate;->setStatus(Lorg/eclipse/jgit/transport/RemoteRefUpdate$Status;)V

    .line 319
    invoke-virtual {v0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lorg/eclipse/jgit/transport/RemoteRefUpdate;->setMessage(Ljava/lang/String;)V

    :goto_38
    return-void
.end method


# virtual methods
.method public close()V
    .registers 2

    .line 190
    iget-object v0, p0, Lorg/eclipse/jgit/transport/WalkPushConnection;->dest:Lorg/eclipse/jgit/transport/WalkRemoteObjectDatabase;

    invoke-virtual {v0}, Lorg/eclipse/jgit/transport/WalkRemoteObjectDatabase;->close()V

    return-void
.end method

.method public push(Lorg/eclipse/jgit/lib/ProgressMonitor;Ljava/util/Map;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/lib/ProgressMonitor;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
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

    .line 112
    invoke-virtual {p0, p1, p2, v0}, Lorg/eclipse/jgit/transport/WalkPushConnection;->push(Lorg/eclipse/jgit/lib/ProgressMonitor;Ljava/util/Map;Ljava/io/OutputStream;)V

    return-void
.end method

.method public push(Lorg/eclipse/jgit/lib/ProgressMonitor;Ljava/util/Map;Ljava/io/OutputStream;)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/lib/ProgressMonitor;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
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

    .line 120
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/WalkPushConnection;->markStartedOperation()V

    const/4 p3, 0x0

    .line 121
    iput-object p3, p0, Lorg/eclipse/jgit/transport/WalkPushConnection;->packNames:Ljava/util/LinkedHashMap;

    .line 122
    new-instance p3, Ljava/util/TreeMap;

    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/WalkPushConnection;->getRefsMap()Ljava/util/Map;

    move-result-object v0

    invoke-direct {p3, v0}, Ljava/util/TreeMap;-><init>(Ljava/util/Map;)V

    iput-object p3, p0, Lorg/eclipse/jgit/transport/WalkPushConnection;->newRefs:Ljava/util/Map;

    .line 123
    new-instance p3, Ljava/util/ArrayList;

    invoke-interface {p2}, Ljava/util/Map;->size()I

    move-result v0

    invoke-direct {p3, v0}, Ljava/util/ArrayList;-><init>(I)V

    iput-object p3, p0, Lorg/eclipse/jgit/transport/WalkPushConnection;->packedRefUpdates:Ljava/util/Collection;

    .line 129
    new-instance p3, Ljava/util/ArrayList;

    invoke-direct {p3}, Ljava/util/ArrayList;-><init>()V

    .line 130
    invoke-interface {p2}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_29
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_cc

    .line 148
    invoke-interface {p3}, Ljava/util/List;->isEmpty()Z

    move-result p2

    if-nez p2, :cond_38

    .line 149
    invoke-direct {p0, p3, p1}, Lorg/eclipse/jgit/transport/WalkPushConnection;->sendpack(Ljava/util/List;Lorg/eclipse/jgit/lib/ProgressMonitor;)V

    .line 150
    :cond_38
    invoke-interface {p3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_3c
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-nez p1, :cond_c1

    .line 156
    invoke-interface {p3}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_51

    invoke-direct {p0}, Lorg/eclipse/jgit/transport/WalkPushConnection;->isNewRepository()Z

    move-result p1

    if-eqz p1, :cond_51

    .line 157
    invoke-direct {p0, p3}, Lorg/eclipse/jgit/transport/WalkPushConnection;->createNewRepository(Ljava/util/List;)V

    .line 159
    :cond_51
    new-instance p1, Lorg/eclipse/jgit/transport/WalkPushConnection$1;

    iget-object p2, p0, Lorg/eclipse/jgit/transport/WalkPushConnection;->newRefs:Ljava/util/Map;

    invoke-interface {p2}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object p2

    invoke-direct {p1, p0, p2}, Lorg/eclipse/jgit/transport/WalkPushConnection$1;-><init>(Lorg/eclipse/jgit/transport/WalkPushConnection;Ljava/util/Collection;)V

    .line 166
    iget-object p2, p0, Lorg/eclipse/jgit/transport/WalkPushConnection;->packedRefUpdates:Ljava/util/Collection;

    invoke-interface {p2}, Ljava/util/Collection;->isEmpty()Z

    move-result p2

    if-nez p2, :cond_ae

    .line 168
    :try_start_64
    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/RefWriter;->writePackedRefs()V

    .line 169
    iget-object p2, p0, Lorg/eclipse/jgit/transport/WalkPushConnection;->packedRefUpdates:Ljava/util/Collection;

    invoke-interface {p2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_6d
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    if-nez p3, :cond_74

    goto :goto_ae

    :cond_74
    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lorg/eclipse/jgit/transport/RemoteRefUpdate;

    .line 170
    sget-object v0, Lorg/eclipse/jgit/transport/RemoteRefUpdate$Status;->OK:Lorg/eclipse/jgit/transport/RemoteRefUpdate$Status;

    invoke-virtual {p3, v0}, Lorg/eclipse/jgit/transport/RemoteRefUpdate;->setStatus(Lorg/eclipse/jgit/transport/RemoteRefUpdate$Status;)V
    :try_end_7f
    .catch Ljava/io/IOException; {:try_start_64 .. :try_end_7f} :catch_80

    goto :goto_6d

    :catch_80
    move-exception p1

    .line 172
    iget-object p2, p0, Lorg/eclipse/jgit/transport/WalkPushConnection;->packedRefUpdates:Ljava/util/Collection;

    invoke-interface {p2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_87
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    if-eqz p3, :cond_a0

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lorg/eclipse/jgit/transport/RemoteRefUpdate;

    .line 173
    sget-object v0, Lorg/eclipse/jgit/transport/RemoteRefUpdate$Status;->REJECTED_OTHER_REASON:Lorg/eclipse/jgit/transport/RemoteRefUpdate$Status;

    invoke-virtual {p3, v0}, Lorg/eclipse/jgit/transport/RemoteRefUpdate;->setStatus(Lorg/eclipse/jgit/transport/RemoteRefUpdate$Status;)V

    .line 174
    invoke-virtual {p1}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p3, v0}, Lorg/eclipse/jgit/transport/RemoteRefUpdate;->setMessage(Ljava/lang/String;)V

    goto :goto_87

    .line 176
    :cond_a0
    new-instance p2, Lorg/eclipse/jgit/errors/TransportException;

    iget-object p3, p0, Lorg/eclipse/jgit/transport/WalkPushConnection;->uri:Lorg/eclipse/jgit/transport/URIish;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->failedUpdatingRefs:Ljava/lang/String;

    invoke-direct {p2, p3, v0, p1}, Lorg/eclipse/jgit/errors/TransportException;-><init>(Lorg/eclipse/jgit/transport/URIish;Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p2

    .line 181
    :cond_ae
    :goto_ae
    :try_start_ae
    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/RefWriter;->writeInfoRefs()V
    :try_end_b1
    .catch Ljava/io/IOException; {:try_start_ae .. :try_end_b1} :catch_b2

    return-void

    :catch_b2
    move-exception p1

    .line 183
    new-instance p2, Lorg/eclipse/jgit/errors/TransportException;

    iget-object p3, p0, Lorg/eclipse/jgit/transport/WalkPushConnection;->uri:Lorg/eclipse/jgit/transport/URIish;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->failedUpdatingRefs:Ljava/lang/String;

    invoke-direct {p2, p3, v0, p1}, Lorg/eclipse/jgit/errors/TransportException;-><init>(Lorg/eclipse/jgit/transport/URIish;Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p2

    .line 150
    :cond_c1
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/eclipse/jgit/transport/RemoteRefUpdate;

    .line 151
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/transport/WalkPushConnection;->updateCommand(Lorg/eclipse/jgit/transport/RemoteRefUpdate;)V

    goto/16 :goto_3c

    .line 130
    :cond_cc
    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/transport/RemoteRefUpdate;

    .line 131
    invoke-virtual {v0}, Lorg/eclipse/jgit/transport/RemoteRefUpdate;->getRemoteName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "refs/"

    .line 132
    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_fd

    invoke-static {v1}, Lorg/eclipse/jgit/lib/Repository;->isValidRefName(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_e5

    goto :goto_fd

    .line 138
    :cond_e5
    invoke-static {}, Lorg/eclipse/jgit/lib/ObjectId;->zeroId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v1

    invoke-virtual {v0}, Lorg/eclipse/jgit/transport/RemoteRefUpdate;->getNewObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v2

    invoke-static {v1, v2}, Lorg/eclipse/jgit/lib/AnyObjectId;->isEqual(Lorg/eclipse/jgit/lib/AnyObjectId;Lorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result v1

    if-eqz v1, :cond_f8

    .line 139
    invoke-direct {p0, v0}, Lorg/eclipse/jgit/transport/WalkPushConnection;->deleteCommand(Lorg/eclipse/jgit/transport/RemoteRefUpdate;)V

    goto/16 :goto_29

    .line 141
    :cond_f8
    invoke-interface {p3, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto/16 :goto_29

    .line 133
    :cond_fd
    :goto_fd
    sget-object v1, Lorg/eclipse/jgit/transport/RemoteRefUpdate$Status;->REJECTED_OTHER_REASON:Lorg/eclipse/jgit/transport/RemoteRefUpdate$Status;

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/transport/RemoteRefUpdate;->setStatus(Lorg/eclipse/jgit/transport/RemoteRefUpdate$Status;)V

    .line 134
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->funnyRefname:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/transport/RemoteRefUpdate;->setMessage(Ljava/lang/String;)V

    goto/16 :goto_29
.end method

###### Class org.eclipse.jgit.transport.WalkPushConnection.AnonymousClass1 (org.eclipse.jgit.transport.WalkPushConnection$1)
.class Lorg/eclipse/jgit/transport/WalkPushConnection$1;
.super Lorg/eclipse/jgit/lib/RefWriter;
.source "WalkPushConnection.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/eclipse/jgit/transport/WalkPushConnection;->push(Lorg/eclipse/jgit/lib/ProgressMonitor;Ljava/util/Map;Ljava/io/OutputStream;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lorg/eclipse/jgit/transport/WalkPushConnection;


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/transport/WalkPushConnection;Ljava/util/Collection;)V
    .registers 3

    .line 159
    iput-object p1, p0, Lorg/eclipse/jgit/transport/WalkPushConnection$1;->this$0:Lorg/eclipse/jgit/transport/WalkPushConnection;

    invoke-direct {p0, p2}, Lorg/eclipse/jgit/lib/RefWriter;-><init>(Ljava/util/Collection;)V

    return-void
.end method


# virtual methods
.method protected writeFile(Ljava/lang/String;[B)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 163
    iget-object v0, p0, Lorg/eclipse/jgit/transport/WalkPushConnection$1;->this$0:Lorg/eclipse/jgit/transport/WalkPushConnection;

    iget-object v0, v0, Lorg/eclipse/jgit/transport/WalkPushConnection;->dest:Lorg/eclipse/jgit/transport/WalkRemoteObjectDatabase;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "../"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1, p2}, Lorg/eclipse/jgit/transport/WalkRemoteObjectDatabase;->writeFile(Ljava/lang/String;[B)V

    return-void
.end method
