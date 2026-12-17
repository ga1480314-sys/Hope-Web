###### Class org.eclipse.jgit.transport.WalkRemoteObjectDatabase (org.eclipse.jgit.transport.WalkRemoteObjectDatabase)
.class abstract Lorg/eclipse/jgit/transport/WalkRemoteObjectDatabase;
.super Ljava/lang/Object;
.source "WalkRemoteObjectDatabase.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/transport/WalkRemoteObjectDatabase$FileStream;
    }
.end annotation


# static fields
.field static final INFO_PACKS:Ljava/lang/String; = "info/packs"

.field static final INFO_REFS:Ljava/lang/String; = "../info/refs"

.field static final ROOT_DIR:Ljava/lang/String; = "../"


# direct methods
.method constructor <init>()V
    .registers 1

    .line 47
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private readPackedRefsImpl(Ljava/util/Map;Ljava/io/BufferedReader;)V
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/eclipse/jgit/lib/Ref;",
            ">;",
            "Ljava/io/BufferedReader;",
            ")V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    const/4 v1, 0x0

    move v2, v1

    .line 400
    :cond_3
    :goto_3
    invoke-virtual {p2}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_a

    return-void

    .line 403
    :cond_a
    invoke-virtual {v3, v1}, Ljava/lang/String;->charAt(I)C

    move-result v4

    const/16 v5, 0x23

    if-ne v4, v5, :cond_27

    const-string v4, "# pack-refs with:"

    .line 404
    invoke-virtual {v3, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_3

    const/16 v2, 0x11

    .line 405
    invoke-virtual {v3, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    const-string v3, " peeled"

    .line 406
    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    goto :goto_3

    .line 410
    :cond_27
    invoke-virtual {v3, v1}, Ljava/lang/String;->charAt(I)C

    move-result v4

    const/16 v5, 0x5e

    const/4 v6, 0x1

    if-ne v4, v5, :cond_5e

    if-eqz v0, :cond_52

    .line 413
    invoke-virtual {v3, v6}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lorg/eclipse/jgit/lib/ObjectId;->fromString(Ljava/lang/String;)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v3

    .line 414
    new-instance v4, Lorg/eclipse/jgit/lib/ObjectIdRef$PeeledTag;

    sget-object v5, Lorg/eclipse/jgit/lib/Ref$Storage;->PACKED:Lorg/eclipse/jgit/lib/Ref$Storage;

    .line 415
    invoke-interface {v0}, Lorg/eclipse/jgit/lib/Ref;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-interface {v0}, Lorg/eclipse/jgit/lib/Ref;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v0

    .line 414
    invoke-direct {v4, v5, v6, v0, v3}, Lorg/eclipse/jgit/lib/ObjectIdRef$PeeledTag;-><init>(Lorg/eclipse/jgit/lib/Ref$Storage;Ljava/lang/String;Lorg/eclipse/jgit/lib/ObjectId;Lorg/eclipse/jgit/lib/ObjectId;)V

    .line 416
    invoke-interface {v4}, Lorg/eclipse/jgit/lib/Ref;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v0, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-object v0, v4

    goto :goto_3

    .line 412
    :cond_52
    new-instance p1, Lorg/eclipse/jgit/errors/TransportException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p2

    iget-object p2, p2, Lorg/eclipse/jgit/internal/JGitText;->peeledLineBeforeRef:Ljava/lang/String;

    invoke-direct {p1, p2}, Lorg/eclipse/jgit/errors/TransportException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_5e
    const/16 v0, 0x20

    .line 420
    invoke-virtual {v3, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    if-ltz v0, :cond_8f

    .line 423
    invoke-virtual {v3, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lorg/eclipse/jgit/lib/ObjectId;->fromString(Ljava/lang/String;)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v4

    add-int/lit8 v0, v0, 0x1

    .line 424
    invoke-virtual {v3, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    if-eqz v2, :cond_7e

    .line 426
    new-instance v3, Lorg/eclipse/jgit/lib/ObjectIdRef$PeeledNonTag;

    sget-object v5, Lorg/eclipse/jgit/lib/Ref$Storage;->PACKED:Lorg/eclipse/jgit/lib/Ref$Storage;

    invoke-direct {v3, v5, v0, v4}, Lorg/eclipse/jgit/lib/ObjectIdRef$PeeledNonTag;-><init>(Lorg/eclipse/jgit/lib/Ref$Storage;Ljava/lang/String;Lorg/eclipse/jgit/lib/ObjectId;)V

    goto :goto_85

    .line 428
    :cond_7e
    new-instance v3, Lorg/eclipse/jgit/lib/ObjectIdRef$Unpeeled;

    sget-object v5, Lorg/eclipse/jgit/lib/Ref$Storage;->PACKED:Lorg/eclipse/jgit/lib/Ref$Storage;

    invoke-direct {v3, v5, v0, v4}, Lorg/eclipse/jgit/lib/ObjectIdRef$Unpeeled;-><init>(Lorg/eclipse/jgit/lib/Ref$Storage;Ljava/lang/String;Lorg/eclipse/jgit/lib/ObjectId;)V

    :goto_85
    move-object v0, v3

    .line 429
    invoke-interface {v0}, Lorg/eclipse/jgit/lib/Ref;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-interface {p1, v3, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_3

    .line 422
    :cond_8f
    new-instance p1, Lorg/eclipse/jgit/errors/TransportException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p2

    iget-object p2, p2, Lorg/eclipse/jgit/internal/JGitText;->unrecognizedRef:Ljava/lang/String;

    new-array v0, v6, [Ljava/lang/Object;

    aput-object v3, v0, v1

    invoke-static {p2, v0}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Lorg/eclipse/jgit/errors/TransportException;-><init>(Ljava/lang/String;)V

    throw p1
.end method


# virtual methods
.method abstract close()V
.end method

.method deleteFile(Ljava/lang/String;)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 173
    new-instance v0, Ljava/io/IOException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->deletingNotSupported:Ljava/lang/String;

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p1, v2, v3

    invoke-static {v1, v2}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method deleteRef(Ljava/lang/String;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 249
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "../"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/transport/WalkRemoteObjectDatabase;->deleteFile(Ljava/lang/String;)V

    return-void
.end method

.method deleteRefLog(Ljava/lang/String;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 262
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "../logs/"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/transport/WalkRemoteObjectDatabase;->deleteFile(Ljava/lang/String;)V

    return-void
.end method

.method abstract getAlternates()Ljava/util/Collection;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Collection<",
            "Lorg/eclipse/jgit/transport/WalkRemoteObjectDatabase;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method abstract getPackNames()Ljava/util/Collection;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Collection<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method abstract getURI()Lorg/eclipse/jgit/transport/URIish;
.end method

.method abstract open(Ljava/lang/String;)Lorg/eclipse/jgit/transport/WalkRemoteObjectDatabase$FileStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/FileNotFoundException;,
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method abstract openAlternate(Ljava/lang/String;)Lorg/eclipse/jgit/transport/WalkRemoteObjectDatabase;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method openReader(Ljava/lang/String;)Ljava/io/BufferedReader;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 332
    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/transport/WalkRemoteObjectDatabase;->open(Ljava/lang/String;)Lorg/eclipse/jgit/transport/WalkRemoteObjectDatabase$FileStream;

    move-result-object p1

    iget-object p1, p1, Lorg/eclipse/jgit/transport/WalkRemoteObjectDatabase$FileStream;->in:Ljava/io/InputStream;

    .line 333
    new-instance v0, Ljava/io/BufferedReader;

    new-instance v1, Ljava/io/InputStreamReader;

    sget-object v2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v1, p1, v2}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/nio/charset/Charset;)V

    invoke-direct {v0, v1}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    return-object v0
.end method

.method readAlternates(Ljava/lang/String;)Ljava/util/Collection;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Collection<",
            "Lorg/eclipse/jgit/transport/WalkRemoteObjectDatabase;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-string v0, "/"

    const/4 v1, 0x0

    .line 361
    :try_start_3
    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/transport/WalkRemoteObjectDatabase;->openReader(Ljava/lang/String;)Ljava/io/BufferedReader;

    move-result-object p1
    :try_end_7
    .catchall {:try_start_3 .. :try_end_7} :catchall_3f

    .line 362
    :try_start_7
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 364
    :goto_c
    invoke-virtual {p1}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v3
    :try_end_10
    .catchall {:try_start_7 .. :try_end_10} :catchall_37

    if-nez v3, :cond_18

    if-eqz p1, :cond_17

    .line 372
    :try_start_14
    invoke-virtual {p1}, Ljava/io/BufferedReader;->close()V
    :try_end_17
    .catchall {:try_start_14 .. :try_end_17} :catchall_3f

    :cond_17
    return-object v2

    .line 367
    :cond_18
    :try_start_18
    invoke-virtual {v3, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_2f

    .line 368
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v4, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 369
    :cond_2f
    invoke-virtual {p0, v3}, Lorg/eclipse/jgit/transport/WalkRemoteObjectDatabase;->openAlternate(Ljava/lang/String;)Lorg/eclipse/jgit/transport/WalkRemoteObjectDatabase;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z
    :try_end_36
    .catchall {:try_start_18 .. :try_end_36} :catchall_37

    goto :goto_c

    :catchall_37
    move-exception v0

    move-object v1, v0

    if-eqz p1, :cond_3e

    .line 372
    :try_start_3b
    invoke-virtual {p1}, Ljava/io/BufferedReader;->close()V

    :cond_3e
    throw v1
    :try_end_3f
    .catchall {:try_start_3b .. :try_end_3f} :catchall_3f

    :catchall_3f
    move-exception p1

    if-eqz v1, :cond_48

    if-eq v1, p1, :cond_47

    invoke-virtual {v1, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_47
    move-object p1, v1

    :cond_48
    throw p1
.end method

.method protected readPackedRefs(Ljava/util/Map;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/eclipse/jgit/lib/Ref;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/TransportException;
        }
    .end annotation

    const/4 v0, 0x0

    :try_start_1
    const-string v1, "../packed-refs"

    .line 386
    invoke-virtual {p0, v1}, Lorg/eclipse/jgit/transport/WalkRemoteObjectDatabase;->openReader(Ljava/lang/String;)Ljava/io/BufferedReader;

    move-result-object v1
    :try_end_7
    .catchall {:try_start_1 .. :try_end_7} :catchall_17

    .line 387
    :try_start_7
    invoke-direct {p0, p1, v1}, Lorg/eclipse/jgit/transport/WalkRemoteObjectDatabase;->readPackedRefsImpl(Ljava/util/Map;Ljava/io/BufferedReader;)V
    :try_end_a
    .catchall {:try_start_7 .. :try_end_a} :catchall_10

    if-eqz v1, :cond_32

    .line 388
    :try_start_c
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V

    goto :goto_32

    :catchall_10
    move-exception v0

    if-eqz v1, :cond_16

    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V

    :cond_16
    throw v0
    :try_end_17
    .catchall {:try_start_c .. :try_end_17} :catchall_17

    :catchall_17
    move-exception p1

    if-eqz v0, :cond_20

    if-eq v0, p1, :cond_1f

    :try_start_1c
    invoke-virtual {v0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_1f
    move-object p1, v0

    :cond_20
    throw p1
    :try_end_21
    .catch Ljava/io/FileNotFoundException; {:try_start_1c .. :try_end_21} :catch_32
    .catch Ljava/io/IOException; {:try_start_1c .. :try_end_21} :catch_21

    :catch_21
    move-exception p1

    .line 391
    new-instance v0, Lorg/eclipse/jgit/errors/TransportException;

    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/WalkRemoteObjectDatabase;->getURI()Lorg/eclipse/jgit/transport/URIish;

    move-result-object v1

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v2

    iget-object v2, v2, Lorg/eclipse/jgit/internal/JGitText;->errorInPackedRefs:Ljava/lang/String;

    invoke-direct {v0, v1, v2, p1}, Lorg/eclipse/jgit/errors/TransportException;-><init>(Lorg/eclipse/jgit/transport/URIish;Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0

    :catch_32
    :cond_32
    :goto_32
    return-void
.end method

.method writeFile(Ljava/lang/String;Lorg/eclipse/jgit/lib/ProgressMonitor;Ljava/lang/String;)Ljava/io/OutputStream;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 205
    new-instance p2, Ljava/io/IOException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p3

    iget-object p3, p3, Lorg/eclipse/jgit/internal/JGitText;->writingNotSupported:Ljava/lang/String;

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p1, v0, v1

    invoke-static {p3, v0}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p2
.end method

.method writeFile(Ljava/lang/String;[B)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 234
    :try_start_1
    invoke-virtual {p0, p1, v0, v0}, Lorg/eclipse/jgit/transport/WalkRemoteObjectDatabase;->writeFile(Ljava/lang/String;Lorg/eclipse/jgit/lib/ProgressMonitor;Ljava/lang/String;)Ljava/io/OutputStream;

    move-result-object p1
    :try_end_5
    .catchall {:try_start_1 .. :try_end_5} :catchall_15

    .line 235
    :try_start_5
    invoke-virtual {p1, p2}, Ljava/io/OutputStream;->write([B)V
    :try_end_8
    .catchall {:try_start_5 .. :try_end_8} :catchall_e

    if-eqz p1, :cond_d

    .line 236
    :try_start_a
    invoke-virtual {p1}, Ljava/io/OutputStream;->close()V

    :cond_d
    return-void

    :catchall_e
    move-exception v0

    if-eqz p1, :cond_14

    invoke-virtual {p1}, Ljava/io/OutputStream;->close()V

    :cond_14
    throw v0
    :try_end_15
    .catchall {:try_start_a .. :try_end_15} :catchall_15

    :catchall_15
    move-exception p1

    if-eqz v0, :cond_1e

    if-eq v0, p1, :cond_1d

    invoke-virtual {v0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_1d
    move-object p1, v0

    :cond_1e
    throw p1
.end method

.method writeInfoPacks(Ljava/util/Collection;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 304
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 305
    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_9
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_1d

    .line 310
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lorg/eclipse/jgit/lib/Constants;->encodeASCII(Ljava/lang/String;)[B

    move-result-object p1

    const-string v0, "info/packs"

    invoke-virtual {p0, v0, p1}, Lorg/eclipse/jgit/transport/WalkRemoteObjectDatabase;->writeFile(Ljava/lang/String;[B)V

    return-void

    .line 305
    :cond_1d
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    const-string v2, "P "

    .line 306
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 307
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v1, 0xa

    .line 308
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_9
.end method

.method writeRef(Ljava/lang/String;Lorg/eclipse/jgit/lib/ObjectId;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 282
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    const/16 v1, 0x29

    invoke-direct {v0, v1}, Ljava/io/ByteArrayOutputStream;-><init>(I)V

    .line 283
    invoke-virtual {p2, v0}, Lorg/eclipse/jgit/lib/ObjectId;->copyTo(Ljava/io/OutputStream;)V

    const/16 p2, 0xa

    .line 284
    invoke-virtual {v0, p2}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 286
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v1, "../"

    invoke-direct {p2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lorg/eclipse/jgit/transport/WalkRemoteObjectDatabase;->writeFile(Ljava/lang/String;[B)V

    return-void
.end method

###### Class org.eclipse.jgit.transport.WalkRemoteObjectDatabase.FileStream (org.eclipse.jgit.transport.WalkRemoteObjectDatabase$FileStream)
.class final Lorg/eclipse/jgit/transport/WalkRemoteObjectDatabase$FileStream;
.super Ljava/lang/Object;
.source "WalkRemoteObjectDatabase.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/transport/WalkRemoteObjectDatabase;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "FileStream"
.end annotation


# instance fields
.field final in:Ljava/io/InputStream;

.field final length:J


# direct methods
.method constructor <init>(Ljava/io/InputStream;)V
    .registers 4

    .line 445
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 446
    iput-object p1, p0, Lorg/eclipse/jgit/transport/WalkRemoteObjectDatabase$FileStream;->in:Ljava/io/InputStream;

    const-wide/16 v0, -0x1

    .line 447
    iput-wide v0, p0, Lorg/eclipse/jgit/transport/WalkRemoteObjectDatabase$FileStream;->length:J

    return-void
.end method

.method constructor <init>(Ljava/io/InputStream;J)V
    .registers 4

    .line 460
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 461
    iput-object p1, p0, Lorg/eclipse/jgit/transport/WalkRemoteObjectDatabase$FileStream;->in:Ljava/io/InputStream;

    .line 462
    iput-wide p2, p0, Lorg/eclipse/jgit/transport/WalkRemoteObjectDatabase$FileStream;->length:J

    return-void
.end method


# virtual methods
.method toArray()[B
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 467
    :try_start_0
    iget-wide v0, p0, Lorg/eclipse/jgit/transport/WalkRemoteObjectDatabase$FileStream;->length:J

    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    const/4 v3, 0x0

    if-ltz v2, :cond_17

    long-to-int v0, v0

    .line 468
    new-array v1, v0, [B

    .line 469
    iget-object v2, p0, Lorg/eclipse/jgit/transport/WalkRemoteObjectDatabase$FileStream;->in:Ljava/io/InputStream;

    invoke-static {v2, v1, v3, v0}, Lorg/eclipse/jgit/util/IO;->readFully(Ljava/io/InputStream;[BII)V
    :try_end_11
    .catchall {:try_start_0 .. :try_end_11} :catchall_36

    .line 480
    iget-object v0, p0, Lorg/eclipse/jgit/transport/WalkRemoteObjectDatabase$FileStream;->in:Ljava/io/InputStream;

    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    return-object v1

    .line 473
    :cond_17
    :try_start_17
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    const/16 v1, 0x800

    new-array v1, v1, [B

    .line 476
    :goto_20
    iget-object v2, p0, Lorg/eclipse/jgit/transport/WalkRemoteObjectDatabase$FileStream;->in:Ljava/io/InputStream;

    invoke-virtual {v2, v1}, Ljava/io/InputStream;->read([B)I

    move-result v2

    if-gez v2, :cond_32

    .line 478
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0
    :try_end_2c
    .catchall {:try_start_17 .. :try_end_2c} :catchall_36

    .line 480
    iget-object v1, p0, Lorg/eclipse/jgit/transport/WalkRemoteObjectDatabase$FileStream;->in:Ljava/io/InputStream;

    invoke-virtual {v1}, Ljava/io/InputStream;->close()V

    return-object v0

    .line 477
    :cond_32
    :try_start_32
    invoke-virtual {v0, v1, v3, v2}, Ljava/io/ByteArrayOutputStream;->write([BII)V
    :try_end_35
    .catchall {:try_start_32 .. :try_end_35} :catchall_36

    goto :goto_20

    :catchall_36
    move-exception v0

    .line 480
    iget-object v1, p0, Lorg/eclipse/jgit/transport/WalkRemoteObjectDatabase$FileStream;->in:Ljava/io/InputStream;

    invoke-virtual {v1}, Ljava/io/InputStream;->close()V

    .line 481
    throw v0
.end method
