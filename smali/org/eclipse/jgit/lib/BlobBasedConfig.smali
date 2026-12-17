###### Class org.eclipse.jgit.lib.BlobBasedConfig (org.eclipse.jgit.lib.BlobBasedConfig)
.class public Lorg/eclipse/jgit/lib/BlobBasedConfig;
.super Lorg/eclipse/jgit/lib/Config;
.source "BlobBasedConfig.java"


# direct methods
.method public constructor <init>(Lorg/eclipse/jgit/lib/Config;Lorg/eclipse/jgit/lib/Repository;Lorg/eclipse/jgit/lib/AnyObjectId;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/eclipse/jgit/errors/ConfigInvalidException;
        }
    .end annotation

    .line 76
    invoke-static {p2, p3}, Lorg/eclipse/jgit/lib/BlobBasedConfig;->read(Lorg/eclipse/jgit/lib/Repository;Lorg/eclipse/jgit/lib/AnyObjectId;)[B

    move-result-object p2

    invoke-direct {p0, p1, p2}, Lorg/eclipse/jgit/lib/BlobBasedConfig;-><init>(Lorg/eclipse/jgit/lib/Config;[B)V

    return-void
.end method

.method public constructor <init>(Lorg/eclipse/jgit/lib/Config;Lorg/eclipse/jgit/lib/Repository;Lorg/eclipse/jgit/lib/AnyObjectId;Ljava/lang/String;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/FileNotFoundException;,
            Ljava/io/IOException;,
            Lorg/eclipse/jgit/errors/ConfigInvalidException;
        }
    .end annotation

    .line 115
    invoke-static {p2, p3, p4}, Lorg/eclipse/jgit/lib/BlobBasedConfig;->read(Lorg/eclipse/jgit/lib/Repository;Lorg/eclipse/jgit/lib/AnyObjectId;Ljava/lang/String;)[B

    move-result-object p2

    invoke-direct {p0, p1, p2}, Lorg/eclipse/jgit/lib/BlobBasedConfig;-><init>(Lorg/eclipse/jgit/lib/Config;[B)V

    return-void
.end method

.method public constructor <init>(Lorg/eclipse/jgit/lib/Config;[B)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/ConfigInvalidException;
        }
    .end annotation

    .line 50
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/lib/Config;-><init>(Lorg/eclipse/jgit/lib/Config;)V

    .line 52
    invoke-virtual {p0, p2}, Lorg/eclipse/jgit/lib/BlobBasedConfig;->isUtf8([B)Z

    move-result p1

    if-eqz p1, :cond_12

    .line 53
    sget-object p1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    const/4 v0, 0x3

    array-length v1, p2

    invoke-static {p1, p2, v0, v1}, Lorg/eclipse/jgit/util/RawParseUtils;->decode(Ljava/nio/charset/Charset;[BII)Ljava/lang/String;

    move-result-object p1

    goto :goto_16

    .line 55
    :cond_12
    invoke-static {p2}, Lorg/eclipse/jgit/util/RawParseUtils;->decode([B)Ljava/lang/String;

    move-result-object p1

    .line 57
    :goto_16
    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/lib/BlobBasedConfig;->fromText(Ljava/lang/String;)V

    return-void
.end method

.method private static asTree(Lorg/eclipse/jgit/lib/ObjectReader;Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/lib/AnyObjectId;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/MissingObjectException;,
            Lorg/eclipse/jgit/errors/IncorrectObjectTypeException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 133
    instance-of v0, p1, Lorg/eclipse/jgit/revwalk/RevTree;

    if-eqz v0, :cond_5

    return-object p1

    .line 136
    :cond_5
    instance-of v0, p1, Lorg/eclipse/jgit/revwalk/RevCommit;

    if-eqz v0, :cond_17

    .line 137
    move-object v0, p1

    check-cast v0, Lorg/eclipse/jgit/revwalk/RevCommit;

    invoke-virtual {v0}, Lorg/eclipse/jgit/revwalk/RevCommit;->getTree()Lorg/eclipse/jgit/revwalk/RevTree;

    move-result-object v1

    if-eqz v1, :cond_17

    .line 138
    invoke-virtual {v0}, Lorg/eclipse/jgit/revwalk/RevCommit;->getTree()Lorg/eclipse/jgit/revwalk/RevTree;

    move-result-object p0

    return-object p0

    :cond_17
    const/4 v0, 0x0

    .line 140
    :try_start_18
    new-instance v1, Lorg/eclipse/jgit/revwalk/RevWalk;

    invoke-direct {v1, p0}, Lorg/eclipse/jgit/revwalk/RevWalk;-><init>(Lorg/eclipse/jgit/lib/ObjectReader;)V
    :try_end_1d
    .catchall {:try_start_18 .. :try_end_1d} :catchall_2f

    .line 141
    :try_start_1d
    invoke-virtual {v1, p1}, Lorg/eclipse/jgit/revwalk/RevWalk;->parseTree(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/revwalk/RevTree;

    move-result-object p0

    invoke-virtual {p0}, Lorg/eclipse/jgit/revwalk/RevTree;->getId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p0
    :try_end_25
    .catchall {:try_start_1d .. :try_end_25} :catchall_29

    .line 142
    :try_start_25
    invoke-virtual {v1}, Lorg/eclipse/jgit/revwalk/RevWalk;->close()V

    return-object p0

    :catchall_29
    move-exception p0

    move-object v0, p0

    invoke-virtual {v1}, Lorg/eclipse/jgit/revwalk/RevWalk;->close()V

    throw v0
    :try_end_2f
    .catchall {:try_start_25 .. :try_end_2f} :catchall_2f

    :catchall_2f
    move-exception p0

    if-eqz v0, :cond_38

    if-eq v0, p0, :cond_37

    invoke-virtual {v0, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_37
    move-object p0, v0

    :cond_38
    throw p0
.end method

.method private static read(Lorg/eclipse/jgit/lib/ObjectReader;Lorg/eclipse/jgit/lib/AnyObjectId;)[B
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/MissingObjectException;,
            Lorg/eclipse/jgit/errors/IncorrectObjectTypeException;,
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x3

    .line 90
    invoke-virtual {p0, p1, v0}, Lorg/eclipse/jgit/lib/ObjectReader;->open(Lorg/eclipse/jgit/lib/AnyObjectId;I)Lorg/eclipse/jgit/lib/ObjectLoader;

    move-result-object p0

    const p1, 0x7fffffff

    .line 91
    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/lib/ObjectLoader;->getCachedBytes(I)[B

    move-result-object p0

    return-object p0
.end method

.method private static read(Lorg/eclipse/jgit/lib/Repository;Lorg/eclipse/jgit/lib/AnyObjectId;)[B
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/MissingObjectException;,
            Lorg/eclipse/jgit/errors/IncorrectObjectTypeException;,
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 82
    :try_start_1
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/Repository;->newObjectReader()Lorg/eclipse/jgit/lib/ObjectReader;

    move-result-object p0
    :try_end_5
    .catchall {:try_start_1 .. :try_end_5} :catchall_16

    .line 83
    :try_start_5
    invoke-static {p0, p1}, Lorg/eclipse/jgit/lib/BlobBasedConfig;->read(Lorg/eclipse/jgit/lib/ObjectReader;Lorg/eclipse/jgit/lib/AnyObjectId;)[B

    move-result-object p1
    :try_end_9
    .catchall {:try_start_5 .. :try_end_9} :catchall_f

    if-eqz p0, :cond_e

    .line 84
    :try_start_b
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/ObjectReader;->close()V

    :cond_e
    return-object p1

    :catchall_f
    move-exception v0

    if-eqz p0, :cond_15

    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/ObjectReader;->close()V

    :cond_15
    throw v0
    :try_end_16
    .catchall {:try_start_b .. :try_end_16} :catchall_16

    :catchall_16
    move-exception p0

    if-eqz v0, :cond_1f

    if-eq v0, p0, :cond_1e

    invoke-virtual {v0, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_1e
    move-object p0, v0

    :cond_1f
    throw p0
.end method

.method private static read(Lorg/eclipse/jgit/lib/Repository;Lorg/eclipse/jgit/lib/AnyObjectId;Ljava/lang/String;)[B
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/MissingObjectException;,
            Lorg/eclipse/jgit/errors/IncorrectObjectTypeException;,
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 121
    :try_start_1
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/Repository;->newObjectReader()Lorg/eclipse/jgit/lib/ObjectReader;

    move-result-object p0
    :try_end_5
    .catchall {:try_start_1 .. :try_end_5} :catchall_3f

    const/4 v1, 0x1

    :try_start_6
    new-array v2, v1, [Lorg/eclipse/jgit/lib/AnyObjectId;

    .line 122
    invoke-static {p0, p1}, Lorg/eclipse/jgit/lib/BlobBasedConfig;->asTree(Lorg/eclipse/jgit/lib/ObjectReader;Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/lib/AnyObjectId;

    move-result-object p1

    const/4 v3, 0x0

    aput-object p1, v2, v3

    invoke-static {p0, p2, v2}, Lorg/eclipse/jgit/treewalk/TreeWalk;->forPath(Lorg/eclipse/jgit/lib/ObjectReader;Ljava/lang/String;[Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/treewalk/TreeWalk;

    move-result-object p1

    if-eqz p1, :cond_23

    .line 126
    invoke-virtual {p1, v3}, Lorg/eclipse/jgit/treewalk/TreeWalk;->getObjectId(I)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p1

    invoke-static {p0, p1}, Lorg/eclipse/jgit/lib/BlobBasedConfig;->read(Lorg/eclipse/jgit/lib/ObjectReader;Lorg/eclipse/jgit/lib/AnyObjectId;)[B

    move-result-object p1
    :try_end_1d
    .catchall {:try_start_6 .. :try_end_1d} :catchall_37

    if-eqz p0, :cond_22

    .line 127
    :try_start_1f
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/ObjectReader;->close()V
    :try_end_22
    .catchall {:try_start_1f .. :try_end_22} :catchall_3f

    :cond_22
    return-object p1

    .line 124
    :cond_23
    :try_start_23
    new-instance p1, Ljava/io/FileNotFoundException;

    .line 125
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->entryNotFoundByPath:Ljava/lang/String;

    new-array v1, v1, [Ljava/lang/Object;

    aput-object p2, v1, v3

    .line 124
    invoke-static {v0, v1}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/io/FileNotFoundException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_37
    .catchall {:try_start_23 .. :try_end_37} :catchall_37

    :catchall_37
    move-exception p1

    move-object v0, p1

    if-eqz p0, :cond_3e

    .line 127
    :try_start_3b
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/ObjectReader;->close()V

    :cond_3e
    throw v0
    :try_end_3f
    .catchall {:try_start_3b .. :try_end_3f} :catchall_3f

    :catchall_3f
    move-exception p0

    if-eqz v0, :cond_48

    if-eq v0, p0, :cond_47

    invoke-virtual {v0, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_47
    move-object p0, v0

    :cond_48
    throw p0
.end method
