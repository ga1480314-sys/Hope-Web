###### Class org.eclipse.jgit.transport.BundleFetchConnection (org.eclipse.jgit.transport.BundleFetchConnection)
.class Lorg/eclipse/jgit/transport/BundleFetchConnection;
.super Lorg/eclipse/jgit/transport/BaseFetchConnection;
.source "BundleFetchConnection.java"


# instance fields
.field bin:Ljava/io/InputStream;

.field private lockMessage:Ljava/lang/String;

.field private packLock:Lorg/eclipse/jgit/internal/storage/file/PackLock;

.field final prereqs:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Lorg/eclipse/jgit/lib/ObjectId;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final transport:Lorg/eclipse/jgit/transport/Transport;


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/transport/Transport;Ljava/io/InputStream;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/TransportException;
        }
    .end annotation

    .line 68
    invoke-direct {p0}, Lorg/eclipse/jgit/transport/BaseFetchConnection;-><init>()V

    .line 62
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lorg/eclipse/jgit/transport/BundleFetchConnection;->prereqs:Ljava/util/Map;

    .line 69
    iput-object p1, p0, Lorg/eclipse/jgit/transport/BundleFetchConnection;->transport:Lorg/eclipse/jgit/transport/Transport;

    .line 70
    new-instance v0, Ljava/io/BufferedInputStream;

    invoke-direct {v0, p2}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V

    iput-object v0, p0, Lorg/eclipse/jgit/transport/BundleFetchConnection;->bin:Ljava/io/InputStream;

    .line 72
    :try_start_13
    invoke-direct {p0}, Lorg/eclipse/jgit/transport/BundleFetchConnection;->readSignature()I

    move-result p2

    const/4 v0, 0x2

    if-ne p2, v0, :cond_1e

    .line 74
    invoke-direct {p0}, Lorg/eclipse/jgit/transport/BundleFetchConnection;->readBundleV2()V

    return-void

    .line 77
    :cond_1e
    new-instance p2, Lorg/eclipse/jgit/errors/TransportException;

    iget-object p1, p1, Lorg/eclipse/jgit/transport/Transport;->uri:Lorg/eclipse/jgit/transport/URIish;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->notABundle:Ljava/lang/String;

    invoke-direct {p2, p1, v0}, Lorg/eclipse/jgit/errors/TransportException;-><init>(Lorg/eclipse/jgit/transport/URIish;Ljava/lang/String;)V

    throw p2
    :try_end_2c
    .catch Lorg/eclipse/jgit/errors/TransportException; {:try_start_13 .. :try_end_2c} :catch_40
    .catch Ljava/io/IOException; {:try_start_13 .. :try_end_2c} :catch_2e
    .catch Ljava/lang/RuntimeException; {:try_start_13 .. :try_end_2c} :catch_2c

    :catch_2c
    move-exception p1

    goto :goto_2f

    :catch_2e
    move-exception p1

    .line 83
    :goto_2f
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/BundleFetchConnection;->close()V

    .line 84
    new-instance p2, Lorg/eclipse/jgit/errors/TransportException;

    iget-object v0, p0, Lorg/eclipse/jgit/transport/BundleFetchConnection;->transport:Lorg/eclipse/jgit/transport/Transport;

    iget-object v0, v0, Lorg/eclipse/jgit/transport/Transport;->uri:Lorg/eclipse/jgit/transport/URIish;

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p2, v0, v1, p1}, Lorg/eclipse/jgit/errors/TransportException;-><init>(Lorg/eclipse/jgit/transport/URIish;Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p2

    :catch_40
    move-exception p1

    .line 80
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/BundleFetchConnection;->close()V

    .line 81
    throw p1
.end method

.method private duplicateAdvertisement(Ljava/lang/String;)Lorg/eclipse/jgit/errors/PackProtocolException;
    .registers 7

    .line 123
    new-instance v0, Lorg/eclipse/jgit/errors/PackProtocolException;

    iget-object v1, p0, Lorg/eclipse/jgit/transport/BundleFetchConnection;->transport:Lorg/eclipse/jgit/transport/Transport;

    iget-object v1, v1, Lorg/eclipse/jgit/transport/Transport;->uri:Lorg/eclipse/jgit/transport/URIish;

    .line 124
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v2

    iget-object v2, v2, Lorg/eclipse/jgit/internal/JGitText;->duplicateAdvertisementsOf:Ljava/lang/String;

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object p1, v3, v4

    invoke-static {v2, v3}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 123
    invoke-direct {v0, v1, p1}, Lorg/eclipse/jgit/errors/PackProtocolException;-><init>(Lorg/eclipse/jgit/transport/URIish;Ljava/lang/String;)V

    return-object v0
.end method

.method private readBundleV2()V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/16 v0, 0x400

    new-array v0, v0, [B

    .line 97
    new-instance v1, Ljava/util/LinkedHashMap;

    invoke-direct {v1}, Ljava/util/LinkedHashMap;-><init>()V

    .line 99
    :goto_9
    invoke-direct {p0, v0}, Lorg/eclipse/jgit/transport/BundleFetchConnection;->readLine([B)Ljava/lang/String;

    move-result-object v2

    .line 100
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    if-nez v3, :cond_17

    .line 119
    invoke-virtual {p0, v1}, Lorg/eclipse/jgit/transport/BundleFetchConnection;->available(Ljava/util/Map;)V

    return-void

    :cond_17
    const/4 v3, 0x0

    .line 103
    invoke-virtual {v2, v3}, Ljava/lang/String;->charAt(I)C

    move-result v4

    const/16 v5, 0x2d

    const/16 v6, 0x29

    if-ne v4, v5, :cond_3f

    const/4 v3, 0x1

    .line 104
    invoke-virtual {v2, v3, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lorg/eclipse/jgit/lib/ObjectId;->fromString(Ljava/lang/String;)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v3

    .line 106
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v4

    const/16 v5, 0x2a

    if-le v4, v5, :cond_38

    .line 107
    invoke-virtual {v2, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    goto :goto_39

    :cond_38
    const/4 v2, 0x0

    .line 108
    :goto_39
    iget-object v4, p0, Lorg/eclipse/jgit/transport/BundleFetchConnection;->prereqs:Ljava/util/Map;

    invoke-interface {v4, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_9

    .line 112
    :cond_3f
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v4

    invoke-virtual {v2, v6, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    const/16 v5, 0x28

    .line 113
    invoke-virtual {v2, v3, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lorg/eclipse/jgit/lib/ObjectId;->fromString(Ljava/lang/String;)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v2

    .line 114
    new-instance v3, Lorg/eclipse/jgit/lib/ObjectIdRef$Unpeeled;

    .line 115
    sget-object v5, Lorg/eclipse/jgit/lib/Ref$Storage;->NETWORK:Lorg/eclipse/jgit/lib/Ref$Storage;

    invoke-direct {v3, v5, v4, v2}, Lorg/eclipse/jgit/lib/ObjectIdRef$Unpeeled;-><init>(Lorg/eclipse/jgit/lib/Ref$Storage;Ljava/lang/String;Lorg/eclipse/jgit/lib/ObjectId;)V

    .line 114
    invoke-virtual {v1, v4, v3}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/eclipse/jgit/lib/Ref;

    if-nez v2, :cond_61

    goto :goto_9

    .line 117
    :cond_61
    invoke-direct {p0, v4}, Lorg/eclipse/jgit/transport/BundleFetchConnection;->duplicateAdvertisement(Ljava/lang/String;)Lorg/eclipse/jgit/errors/PackProtocolException;

    move-result-object v0

    throw v0
.end method

.method private readLine([B)Ljava/lang/String;
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 128
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v1, 0x0

    move v2, v1

    :goto_7
    if-eqz v2, :cond_e

    .line 148
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 131
    :cond_e
    iget-object v3, p0, Lorg/eclipse/jgit/transport/BundleFetchConnection;->bin:Ljava/io/InputStream;

    array-length v4, p1

    invoke-virtual {v3, v4}, Ljava/io/InputStream;->mark(I)V

    .line 132
    iget-object v3, p0, Lorg/eclipse/jgit/transport/BundleFetchConnection;->bin:Ljava/io/InputStream;

    invoke-virtual {v3, p1}, Ljava/io/InputStream;->read([B)I

    move-result v3

    if-ltz v3, :cond_4c

    move v4, v1

    :goto_1d
    const/16 v5, 0xa

    if-ge v4, v3, :cond_29

    .line 137
    aget-byte v6, p1, v4

    if-ne v6, v5, :cond_26

    goto :goto_29

    :cond_26
    add-int/lit8 v4, v4, 0x1

    goto :goto_1d

    .line 140
    :cond_29
    :goto_29
    iget-object v6, p0, Lorg/eclipse/jgit/transport/BundleFetchConnection;->bin:Ljava/io/InputStream;

    invoke-virtual {v6}, Ljava/io/InputStream;->reset()V

    .line 141
    iget-object v6, p0, Lorg/eclipse/jgit/transport/BundleFetchConnection;->bin:Ljava/io/InputStream;

    int-to-long v7, v4

    invoke-static {v6, v7, v8}, Lorg/eclipse/jgit/util/IO;->skipFully(Ljava/io/InputStream;J)V

    if-ge v4, v3, :cond_42

    .line 142
    aget-byte v3, p1, v4

    if-ne v3, v5, :cond_42

    .line 143
    iget-object v2, p0, Lorg/eclipse/jgit/transport/BundleFetchConnection;->bin:Ljava/io/InputStream;

    const-wide/16 v5, 0x1

    invoke-static {v2, v5, v6}, Lorg/eclipse/jgit/util/IO;->skipFully(Ljava/io/InputStream;J)V

    const/4 v2, 0x1

    .line 146
    :cond_42
    sget-object v3, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-static {v3, p1, v1, v4}, Lorg/eclipse/jgit/util/RawParseUtils;->decode(Ljava/nio/charset/Charset;[BII)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_7

    .line 134
    :cond_4c
    new-instance p1, Ljava/io/EOFException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->shortReadOfBlock:Ljava/lang/String;

    invoke-direct {p1, v0}, Ljava/io/EOFException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private readSignature()I
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/16 v0, 0x400

    new-array v0, v0, [B

    .line 89
    invoke-direct {p0, v0}, Lorg/eclipse/jgit/transport/BundleFetchConnection;->readLine([B)Ljava/lang/String;

    move-result-object v0

    const-string v1, "# v2 git bundle"

    .line 90
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_12

    const/4 v0, 0x2

    return v0

    .line 92
    :cond_12
    new-instance v0, Lorg/eclipse/jgit/errors/TransportException;

    iget-object v1, p0, Lorg/eclipse/jgit/transport/BundleFetchConnection;->transport:Lorg/eclipse/jgit/transport/Transport;

    iget-object v1, v1, Lorg/eclipse/jgit/transport/Transport;->uri:Lorg/eclipse/jgit/transport/URIish;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v2

    iget-object v2, v2, Lorg/eclipse/jgit/internal/JGitText;->notABundle:Ljava/lang/String;

    invoke-direct {v0, v1, v2}, Lorg/eclipse/jgit/errors/TransportException;-><init>(Lorg/eclipse/jgit/transport/URIish;Ljava/lang/String;)V

    throw v0
.end method

.method private verifyPrerequisites()V
    .registers 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/TransportException;
        }
    .end annotation

    .line 193
    iget-object v0, p0, Lorg/eclipse/jgit/transport/BundleFetchConnection;->prereqs:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_9

    return-void

    :cond_9
    const/4 v0, 0x0

    .line 196
    :try_start_a
    new-instance v1, Lorg/eclipse/jgit/revwalk/RevWalk;

    iget-object v2, p0, Lorg/eclipse/jgit/transport/BundleFetchConnection;->transport:Lorg/eclipse/jgit/transport/Transport;

    iget-object v2, v2, Lorg/eclipse/jgit/transport/Transport;->local:Lorg/eclipse/jgit/lib/Repository;

    invoke-direct {v1, v2}, Lorg/eclipse/jgit/revwalk/RevWalk;-><init>(Lorg/eclipse/jgit/lib/Repository;)V
    :try_end_13
    .catchall {:try_start_a .. :try_end_13} :catchall_128

    :try_start_13
    const-string v2, "PREREQ"

    .line 197
    invoke-virtual {v1, v2}, Lorg/eclipse/jgit/revwalk/RevWalk;->newFlag(Ljava/lang/String;)Lorg/eclipse/jgit/revwalk/RevFlag;

    move-result-object v2

    const-string v3, "SEEN"

    .line 198
    invoke-virtual {v1, v3}, Lorg/eclipse/jgit/revwalk/RevWalk;->newFlag(Ljava/lang/String;)Lorg/eclipse/jgit/revwalk/RevFlag;

    move-result-object v3

    .line 200
    new-instance v4, Ljava/util/HashMap;

    invoke-direct {v4}, Ljava/util/HashMap;-><init>()V

    .line 201
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 202
    iget-object v6, p0, Lorg/eclipse/jgit/transport/BundleFetchConnection;->prereqs:Ljava/util/Map;

    invoke-interface {v6}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v6

    invoke-interface {v6}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :cond_33
    :goto_33
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-nez v7, :cond_db

    .line 218
    invoke-interface {v4}, Ljava/util/Map;->isEmpty()Z

    move-result v6
    :try_end_3d
    .catchall {:try_start_13 .. :try_end_3d} :catchall_123

    if-eqz v6, :cond_d1

    .line 224
    :try_start_3f
    iget-object v6, p0, Lorg/eclipse/jgit/transport/BundleFetchConnection;->transport:Lorg/eclipse/jgit/transport/Transport;

    iget-object v6, v6, Lorg/eclipse/jgit/transport/Transport;->local:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v6}, Lorg/eclipse/jgit/lib/Repository;->getRefDatabase()Lorg/eclipse/jgit/lib/RefDatabase;

    move-result-object v6

    invoke-virtual {v6}, Lorg/eclipse/jgit/lib/RefDatabase;->getRefs()Ljava/util/List;

    move-result-object v6
    :try_end_4b
    .catch Ljava/io/IOException; {:try_start_3f .. :try_end_4b} :catch_c2
    .catchall {:try_start_3f .. :try_end_4b} :catchall_123

    .line 228
    :try_start_4b
    invoke-interface {v6}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :catch_4f
    :goto_4f
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-nez v7, :cond_b0

    .line 236
    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v6
    :try_end_59
    .catchall {:try_start_4b .. :try_end_59} :catchall_123

    .line 239
    :cond_59
    :try_start_59
    invoke-virtual {v1}, Lorg/eclipse/jgit/revwalk/RevWalk;->next()Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object v7

    if-nez v7, :cond_60

    goto :goto_6d

    .line 240
    :cond_60
    invoke-virtual {v7, v2}, Lorg/eclipse/jgit/revwalk/RevCommit;->has(Lorg/eclipse/jgit/revwalk/RevFlag;)Z

    move-result v8

    if-eqz v8, :cond_59

    .line 241
    invoke-virtual {v7, v3}, Lorg/eclipse/jgit/revwalk/RevCommit;->add(Lorg/eclipse/jgit/revwalk/RevFlag;)V
    :try_end_69
    .catch Ljava/io/IOException; {:try_start_59 .. :try_end_69} :catch_9f
    .catchall {:try_start_59 .. :try_end_69} :catchall_123

    add-int/lit8 v6, v6, -0x1

    if-nez v6, :cond_59

    :goto_6d
    if-lez v6, :cond_9b

    .line 252
    :try_start_6f
    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_73
    :goto_73
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_91

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/eclipse/jgit/revwalk/RevObject;

    .line 253
    invoke-virtual {v2, v3}, Lorg/eclipse/jgit/revwalk/RevObject;->has(Lorg/eclipse/jgit/revwalk/RevFlag;)Z

    move-result v5

    if-nez v5, :cond_73

    .line 254
    iget-object v5, p0, Lorg/eclipse/jgit/transport/BundleFetchConnection;->prereqs:Ljava/util/Map;

    invoke-interface {v5, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-interface {v4, v2, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_73

    .line 256
    :cond_91
    new-instance v0, Lorg/eclipse/jgit/errors/MissingBundlePrerequisiteException;

    iget-object v2, p0, Lorg/eclipse/jgit/transport/BundleFetchConnection;->transport:Lorg/eclipse/jgit/transport/Transport;

    iget-object v2, v2, Lorg/eclipse/jgit/transport/Transport;->uri:Lorg/eclipse/jgit/transport/URIish;

    invoke-direct {v0, v2, v4}, Lorg/eclipse/jgit/errors/MissingBundlePrerequisiteException;-><init>(Lorg/eclipse/jgit/transport/URIish;Ljava/util/Map;)V

    throw v0
    :try_end_9b
    .catchall {:try_start_6f .. :try_end_9b} :catchall_123

    .line 259
    :cond_9b
    :try_start_9b
    invoke-virtual {v1}, Lorg/eclipse/jgit/revwalk/RevWalk;->close()V
    :try_end_9e
    .catchall {:try_start_9b .. :try_end_9e} :catchall_128

    return-void

    :catch_9f
    move-exception v0

    .line 247
    :try_start_a0
    new-instance v2, Lorg/eclipse/jgit/errors/TransportException;

    iget-object v3, p0, Lorg/eclipse/jgit/transport/BundleFetchConnection;->transport:Lorg/eclipse/jgit/transport/Transport;

    iget-object v3, v3, Lorg/eclipse/jgit/transport/Transport;->uri:Lorg/eclipse/jgit/transport/URIish;

    .line 248
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v4

    iget-object v4, v4, Lorg/eclipse/jgit/internal/JGitText;->cannotReadObject:Ljava/lang/String;

    .line 247
    invoke-direct {v2, v3, v4, v0}, Lorg/eclipse/jgit/errors/TransportException;-><init>(Lorg/eclipse/jgit/transport/URIish;Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v2

    .line 228
    :cond_b0
    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lorg/eclipse/jgit/lib/Ref;
    :try_end_b6
    .catchall {:try_start_a0 .. :try_end_b6} :catchall_123

    .line 230
    :try_start_b6
    invoke-interface {v7}, Lorg/eclipse/jgit/lib/Ref;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v7

    invoke-virtual {v1, v7}, Lorg/eclipse/jgit/revwalk/RevWalk;->parseCommit(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object v7

    invoke-virtual {v1, v7}, Lorg/eclipse/jgit/revwalk/RevWalk;->markStart(Lorg/eclipse/jgit/revwalk/RevCommit;)V
    :try_end_c1
    .catch Ljava/io/IOException; {:try_start_b6 .. :try_end_c1} :catch_4f
    .catchall {:try_start_b6 .. :try_end_c1} :catchall_123

    goto :goto_4f

    :catch_c2
    move-exception v0

    .line 226
    :try_start_c3
    new-instance v2, Lorg/eclipse/jgit/errors/TransportException;

    iget-object v3, p0, Lorg/eclipse/jgit/transport/BundleFetchConnection;->transport:Lorg/eclipse/jgit/transport/Transport;

    iget-object v3, v3, Lorg/eclipse/jgit/transport/Transport;->uri:Lorg/eclipse/jgit/transport/URIish;

    invoke-virtual {v0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v2, v3, v4, v0}, Lorg/eclipse/jgit/errors/TransportException;-><init>(Lorg/eclipse/jgit/transport/URIish;Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v2

    .line 219
    :cond_d1
    new-instance v0, Lorg/eclipse/jgit/errors/MissingBundlePrerequisiteException;

    iget-object v2, p0, Lorg/eclipse/jgit/transport/BundleFetchConnection;->transport:Lorg/eclipse/jgit/transport/Transport;

    iget-object v2, v2, Lorg/eclipse/jgit/transport/Transport;->uri:Lorg/eclipse/jgit/transport/URIish;

    invoke-direct {v0, v2, v4}, Lorg/eclipse/jgit/errors/MissingBundlePrerequisiteException;-><init>(Lorg/eclipse/jgit/transport/URIish;Ljava/util/Map;)V

    throw v0

    .line 202
    :cond_db
    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/util/Map$Entry;

    .line 203
    invoke-interface {v7}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lorg/eclipse/jgit/lib/ObjectId;
    :try_end_e7
    .catchall {:try_start_c3 .. :try_end_e7} :catchall_123

    .line 205
    :try_start_e7
    invoke-virtual {v1, v8}, Lorg/eclipse/jgit/revwalk/RevWalk;->parseCommit(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object v9

    .line 206
    invoke-virtual {v9, v2}, Lorg/eclipse/jgit/revwalk/RevCommit;->has(Lorg/eclipse/jgit/revwalk/RevFlag;)Z

    move-result v10

    if-nez v10, :cond_33

    .line 207
    invoke-virtual {v9, v2}, Lorg/eclipse/jgit/revwalk/RevCommit;->add(Lorg/eclipse/jgit/revwalk/RevFlag;)V

    .line 208
    invoke-interface {v5, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_f7
    .catch Lorg/eclipse/jgit/errors/MissingObjectException; {:try_start_e7 .. :try_end_f7} :catch_118
    .catch Ljava/io/IOException; {:try_start_e7 .. :try_end_f7} :catch_f9
    .catchall {:try_start_e7 .. :try_end_f7} :catchall_123

    goto/16 :goto_33

    :catch_f9
    move-exception v0

    .line 213
    :try_start_fa
    new-instance v2, Lorg/eclipse/jgit/errors/TransportException;

    iget-object v3, p0, Lorg/eclipse/jgit/transport/BundleFetchConnection;->transport:Lorg/eclipse/jgit/transport/Transport;

    iget-object v3, v3, Lorg/eclipse/jgit/transport/Transport;->uri:Lorg/eclipse/jgit/transport/URIish;

    .line 214
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v4

    iget-object v4, v4, Lorg/eclipse/jgit/internal/JGitText;->cannotReadCommit:Ljava/lang/String;

    const/4 v5, 0x1

    new-array v5, v5, [Ljava/lang/Object;

    invoke-virtual {v8}, Lorg/eclipse/jgit/lib/ObjectId;->name()Ljava/lang/String;

    move-result-object v6

    const/4 v7, 0x0

    aput-object v6, v5, v7

    invoke-static {v4, v5}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    .line 213
    invoke-direct {v2, v3, v4, v0}, Lorg/eclipse/jgit/errors/TransportException;-><init>(Lorg/eclipse/jgit/transport/URIish;Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v2

    .line 211
    :catch_118
    invoke-interface {v7}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    invoke-interface {v4, v8, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_121
    .catchall {:try_start_fa .. :try_end_121} :catchall_123

    goto/16 :goto_33

    :catchall_123
    move-exception v0

    .line 259
    :try_start_124
    invoke-virtual {v1}, Lorg/eclipse/jgit/revwalk/RevWalk;->close()V

    throw v0
    :try_end_128
    .catchall {:try_start_124 .. :try_end_128} :catchall_128

    :catchall_128
    move-exception v1

    if-eqz v0, :cond_131

    if-eq v0, v1, :cond_132

    invoke-virtual {v0, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_132

    :cond_131
    move-object v0, v1

    :cond_132
    :goto_132
    throw v0
.end method


# virtual methods
.method public close()V
    .registers 3

    .line 265
    iget-object v0, p0, Lorg/eclipse/jgit/transport/BundleFetchConnection;->bin:Ljava/io/InputStream;

    if-eqz v0, :cond_f

    const/4 v1, 0x0

    .line 267
    :try_start_5
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_8
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_8} :catch_d
    .catchall {:try_start_5 .. :try_end_8} :catchall_9

    goto :goto_d

    :catchall_9
    move-exception v0

    .line 271
    iput-object v1, p0, Lorg/eclipse/jgit/transport/BundleFetchConnection;->bin:Ljava/io/InputStream;

    .line 272
    throw v0

    .line 271
    :catch_d
    :goto_d
    iput-object v1, p0, Lorg/eclipse/jgit/transport/BundleFetchConnection;->bin:Ljava/io/InputStream;

    :cond_f
    return-void
.end method

.method public didFetchTestConnectivity()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method protected doFetch(Lorg/eclipse/jgit/lib/ProgressMonitor;Ljava/util/Collection;Ljava/util/Set;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/lib/ProgressMonitor;",
            "Ljava/util/Collection<",
            "Lorg/eclipse/jgit/lib/Ref;",
            ">;",
            "Ljava/util/Set<",
            "Lorg/eclipse/jgit/lib/ObjectId;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/TransportException;
        }
    .end annotation

    .line 162
    invoke-direct {p0}, Lorg/eclipse/jgit/transport/BundleFetchConnection;->verifyPrerequisites()V

    const/4 p1, 0x0

    .line 164
    :try_start_4
    iget-object p2, p0, Lorg/eclipse/jgit/transport/BundleFetchConnection;->transport:Lorg/eclipse/jgit/transport/Transport;

    iget-object p2, p2, Lorg/eclipse/jgit/transport/Transport;->local:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {p2}, Lorg/eclipse/jgit/lib/Repository;->newObjectInserter()Lorg/eclipse/jgit/lib/ObjectInserter;

    move-result-object p2
    :try_end_c
    .catchall {:try_start_4 .. :try_end_c} :catchall_3c

    .line 165
    :try_start_c
    iget-object p3, p0, Lorg/eclipse/jgit/transport/BundleFetchConnection;->bin:Ljava/io/InputStream;

    invoke-virtual {p2, p3}, Lorg/eclipse/jgit/lib/ObjectInserter;->newPackParser(Ljava/io/InputStream;)Lorg/eclipse/jgit/transport/PackParser;

    move-result-object p3

    const/4 v0, 0x1

    .line 166
    invoke-virtual {p3, v0}, Lorg/eclipse/jgit/transport/PackParser;->setAllowThin(Z)V

    .line 167
    iget-object v0, p0, Lorg/eclipse/jgit/transport/BundleFetchConnection;->transport:Lorg/eclipse/jgit/transport/Transport;

    invoke-virtual {v0}, Lorg/eclipse/jgit/transport/Transport;->getObjectChecker()Lorg/eclipse/jgit/lib/ObjectChecker;

    move-result-object v0

    invoke-virtual {p3, v0}, Lorg/eclipse/jgit/transport/PackParser;->setObjectChecker(Lorg/eclipse/jgit/lib/ObjectChecker;)V

    .line 168
    iget-object v0, p0, Lorg/eclipse/jgit/transport/BundleFetchConnection;->lockMessage:Ljava/lang/String;

    invoke-virtual {p3, v0}, Lorg/eclipse/jgit/transport/PackParser;->setLockMessage(Ljava/lang/String;)V

    .line 169
    sget-object v0, Lorg/eclipse/jgit/lib/NullProgressMonitor;->INSTANCE:Lorg/eclipse/jgit/lib/NullProgressMonitor;

    invoke-virtual {p3, v0}, Lorg/eclipse/jgit/transport/PackParser;->parse(Lorg/eclipse/jgit/lib/ProgressMonitor;)Lorg/eclipse/jgit/internal/storage/file/PackLock;

    move-result-object p3

    iput-object p3, p0, Lorg/eclipse/jgit/transport/BundleFetchConnection;->packLock:Lorg/eclipse/jgit/internal/storage/file/PackLock;

    .line 170
    invoke-virtual {p2}, Lorg/eclipse/jgit/lib/ObjectInserter;->flush()V
    :try_end_2f
    .catchall {:try_start_c .. :try_end_2f} :catchall_35

    if-eqz p2, :cond_34

    .line 171
    :try_start_31
    invoke-virtual {p2}, Lorg/eclipse/jgit/lib/ObjectInserter;->close()V

    :cond_34
    return-void

    :catchall_35
    move-exception p1

    if-eqz p2, :cond_3b

    invoke-virtual {p2}, Lorg/eclipse/jgit/lib/ObjectInserter;->close()V

    :cond_3b
    throw p1
    :try_end_3c
    .catchall {:try_start_31 .. :try_end_3c} :catchall_3c

    :catchall_3c
    move-exception p2

    if-eqz p1, :cond_45

    if-eq p1, p2, :cond_46

    :try_start_41
    invoke-virtual {p1, p2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_46

    :cond_45
    move-object p1, p2

    :cond_46
    :goto_46
    throw p1
    :try_end_47
    .catch Ljava/io/IOException; {:try_start_41 .. :try_end_47} :catch_49
    .catch Ljava/lang/RuntimeException; {:try_start_41 .. :try_end_47} :catch_47

    :catch_47
    move-exception p1

    goto :goto_4a

    :catch_49
    move-exception p1

    .line 173
    :goto_4a
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/BundleFetchConnection;->close()V

    .line 174
    new-instance p2, Lorg/eclipse/jgit/errors/TransportException;

    iget-object p3, p0, Lorg/eclipse/jgit/transport/BundleFetchConnection;->transport:Lorg/eclipse/jgit/transport/Transport;

    iget-object p3, p3, Lorg/eclipse/jgit/transport/Transport;->uri:Lorg/eclipse/jgit/transport/URIish;

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p2, p3, v0, p1}, Lorg/eclipse/jgit/errors/TransportException;-><init>(Lorg/eclipse/jgit/transport/URIish;Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p2
.end method

.method public getPackLocks()Ljava/util/Collection;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Collection<",
            "Lorg/eclipse/jgit/internal/storage/file/PackLock;",
            ">;"
        }
    .end annotation

    .line 187
    iget-object v0, p0, Lorg/eclipse/jgit/transport/BundleFetchConnection;->packLock:Lorg/eclipse/jgit/internal/storage/file/PackLock;

    if-eqz v0, :cond_9

    .line 188
    invoke-static {v0}, Ljava/util/Collections;->singleton(Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v0

    return-object v0

    .line 189
    :cond_9
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public setPackLockMessage(Ljava/lang/String;)V
    .registers 2

    .line 181
    iput-object p1, p0, Lorg/eclipse/jgit/transport/BundleFetchConnection;->lockMessage:Ljava/lang/String;

    return-void
.end method
