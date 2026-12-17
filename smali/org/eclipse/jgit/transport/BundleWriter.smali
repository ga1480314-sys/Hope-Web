###### Class org.eclipse.jgit.transport.BundleWriter (org.eclipse.jgit.transport.BundleWriter)
.class public Lorg/eclipse/jgit/transport/BundleWriter;
.super Ljava/lang/Object;
.source "BundleWriter.java"


# instance fields
.field private final assume:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lorg/eclipse/jgit/revwalk/RevCommit;",
            ">;"
        }
    .end annotation
.end field

.field private final cachedPacks:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/internal/storage/pack/CachedPack;",
            ">;"
        }
    .end annotation
.end field

.field private callback:Lorg/eclipse/jgit/transport/ObjectCountCallback;

.field private final db:Lorg/eclipse/jgit/lib/Repository;

.field private final include:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/eclipse/jgit/lib/ObjectId;",
            ">;"
        }
    .end annotation
.end field

.field private packConfig:Lorg/eclipse/jgit/storage/pack/PackConfig;

.field private final reader:Lorg/eclipse/jgit/lib/ObjectReader;

.field private final tagTargets:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lorg/eclipse/jgit/lib/ObjectId;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lorg/eclipse/jgit/lib/ObjectReader;)V
    .registers 3

    .line 98
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 69
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lorg/eclipse/jgit/transport/BundleWriter;->cachedPacks:Ljava/util/List;

    const/4 v0, 0x0

    .line 99
    iput-object v0, p0, Lorg/eclipse/jgit/transport/BundleWriter;->db:Lorg/eclipse/jgit/lib/Repository;

    .line 100
    iput-object p1, p0, Lorg/eclipse/jgit/transport/BundleWriter;->reader:Lorg/eclipse/jgit/lib/ObjectReader;

    .line 101
    new-instance p1, Ljava/util/TreeMap;

    invoke-direct {p1}, Ljava/util/TreeMap;-><init>()V

    iput-object p1, p0, Lorg/eclipse/jgit/transport/BundleWriter;->include:Ljava/util/Map;

    .line 102
    new-instance p1, Ljava/util/HashSet;

    invoke-direct {p1}, Ljava/util/HashSet;-><init>()V

    iput-object p1, p0, Lorg/eclipse/jgit/transport/BundleWriter;->assume:Ljava/util/Set;

    .line 103
    new-instance p1, Ljava/util/HashSet;

    invoke-direct {p1}, Ljava/util/HashSet;-><init>()V

    iput-object p1, p0, Lorg/eclipse/jgit/transport/BundleWriter;->tagTargets:Ljava/util/Set;

    return-void
.end method

.method public constructor <init>(Lorg/eclipse/jgit/lib/Repository;)V
    .registers 3

    .line 81
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 69
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lorg/eclipse/jgit/transport/BundleWriter;->cachedPacks:Ljava/util/List;

    .line 82
    iput-object p1, p0, Lorg/eclipse/jgit/transport/BundleWriter;->db:Lorg/eclipse/jgit/lib/Repository;

    const/4 p1, 0x0

    .line 83
    iput-object p1, p0, Lorg/eclipse/jgit/transport/BundleWriter;->reader:Lorg/eclipse/jgit/lib/ObjectReader;

    .line 84
    new-instance p1, Ljava/util/TreeMap;

    invoke-direct {p1}, Ljava/util/TreeMap;-><init>()V

    iput-object p1, p0, Lorg/eclipse/jgit/transport/BundleWriter;->include:Ljava/util/Map;

    .line 85
    new-instance p1, Ljava/util/HashSet;

    invoke-direct {p1}, Ljava/util/HashSet;-><init>()V

    iput-object p1, p0, Lorg/eclipse/jgit/transport/BundleWriter;->assume:Ljava/util/Set;

    .line 86
    new-instance p1, Ljava/util/HashSet;

    invoke-direct {p1}, Ljava/util/HashSet;-><init>()V

    iput-object p1, p0, Lorg/eclipse/jgit/transport/BundleWriter;->tagTargets:Ljava/util/Set;

    return-void
.end method

.method private newPackWriter()Lorg/eclipse/jgit/internal/storage/pack/PackWriter;
    .registers 4

    .line 263
    iget-object v0, p0, Lorg/eclipse/jgit/transport/BundleWriter;->packConfig:Lorg/eclipse/jgit/storage/pack/PackConfig;

    if-nez v0, :cond_15

    .line 265
    iget-object v0, p0, Lorg/eclipse/jgit/transport/BundleWriter;->db:Lorg/eclipse/jgit/lib/Repository;

    if-eqz v0, :cond_10

    new-instance v0, Lorg/eclipse/jgit/storage/pack/PackConfig;

    iget-object v1, p0, Lorg/eclipse/jgit/transport/BundleWriter;->db:Lorg/eclipse/jgit/lib/Repository;

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/storage/pack/PackConfig;-><init>(Lorg/eclipse/jgit/lib/Repository;)V

    goto :goto_15

    :cond_10
    new-instance v0, Lorg/eclipse/jgit/storage/pack/PackConfig;

    invoke-direct {v0}, Lorg/eclipse/jgit/storage/pack/PackConfig;-><init>()V

    .line 267
    :cond_15
    :goto_15
    new-instance v1, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;

    iget-object v2, p0, Lorg/eclipse/jgit/transport/BundleWriter;->reader:Lorg/eclipse/jgit/lib/ObjectReader;

    if-eqz v2, :cond_1c

    goto :goto_22

    :cond_1c
    iget-object v2, p0, Lorg/eclipse/jgit/transport/BundleWriter;->db:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v2}, Lorg/eclipse/jgit/lib/Repository;->newObjectReader()Lorg/eclipse/jgit/lib/ObjectReader;

    move-result-object v2

    :goto_22
    invoke-direct {v1, v0, v2}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;-><init>(Lorg/eclipse/jgit/storage/pack/PackConfig;Lorg/eclipse/jgit/lib/ObjectReader;)V

    return-object v1
.end method


# virtual methods
.method public addObjectsAsIs(Ljava/util/Collection;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "+",
            "Lorg/eclipse/jgit/internal/storage/pack/CachedPack;",
            ">;)V"
        }
    .end annotation

    .line 175
    iget-object v0, p0, Lorg/eclipse/jgit/transport/BundleWriter;->cachedPacks:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    return-void
.end method

.method public assume(Lorg/eclipse/jgit/revwalk/RevCommit;)V
    .registers 3

    if-eqz p1, :cond_7

    .line 192
    iget-object v0, p0, Lorg/eclipse/jgit/transport/BundleWriter;->assume:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :cond_7
    return-void
.end method

.method public include(Ljava/lang/String;Lorg/eclipse/jgit/lib/AnyObjectId;)V
    .registers 6

    .line 130
    invoke-static {p1}, Lorg/eclipse/jgit/lib/Repository;->isValidRefName(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-nez v0, :cond_12

    const-string v0, "HEAD"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_12

    move v0, v1

    goto :goto_13

    :cond_12
    move v0, v2

    :goto_13
    if-eqz v0, :cond_44

    .line 133
    iget-object v0, p0, Lorg/eclipse/jgit/transport/BundleWriter;->include:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_27

    .line 135
    iget-object v0, p0, Lorg/eclipse/jgit/transport/BundleWriter;->include:Ljava/util/Map;

    invoke-virtual {p2}, Lorg/eclipse/jgit/lib/AnyObjectId;->toObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p2

    invoke-interface {v0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    .line 134
    :cond_27
    new-instance p2, Ljava/lang/IllegalStateException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->duplicateRef:Ljava/lang/String;

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p2

    .line 132
    :cond_44
    new-instance p2, Ljava/lang/IllegalArgumentException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->invalidRefName:Ljava/lang/String;

    new-array v2, v2, [Ljava/lang/Object;

    aput-object p1, v2, v1

    invoke-static {v0, v2}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p2
.end method

.method public include(Lorg/eclipse/jgit/lib/Ref;)V
    .registers 4

    .line 148
    invoke-interface {p1}, Lorg/eclipse/jgit/lib/Ref;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1}, Lorg/eclipse/jgit/lib/Ref;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lorg/eclipse/jgit/transport/BundleWriter;->include(Ljava/lang/String;Lorg/eclipse/jgit/lib/AnyObjectId;)V

    .line 150
    invoke-interface {p1}, Lorg/eclipse/jgit/lib/Ref;->getPeeledObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v0

    if-eqz v0, :cond_1b

    .line 151
    iget-object v0, p0, Lorg/eclipse/jgit/transport/BundleWriter;->tagTargets:Ljava/util/Set;

    invoke-interface {p1}, Lorg/eclipse/jgit/lib/Ref;->getPeeledObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_36

    .line 153
    :cond_1b
    invoke-interface {p1}, Lorg/eclipse/jgit/lib/Ref;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v0

    if-eqz v0, :cond_36

    .line 154
    invoke-interface {p1}, Lorg/eclipse/jgit/lib/Ref;->getName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "refs/heads/"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_36

    .line 155
    iget-object v0, p0, Lorg/eclipse/jgit/transport/BundleWriter;->tagTargets:Ljava/util/Set;

    invoke-interface {p1}, Lorg/eclipse/jgit/lib/Ref;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :cond_36
    :goto_36
    return-void
.end method

.method public setObjectCountCallback(Lorg/eclipse/jgit/transport/ObjectCountCallback;)Lorg/eclipse/jgit/transport/BundleWriter;
    .registers 2

    .line 285
    iput-object p1, p0, Lorg/eclipse/jgit/transport/BundleWriter;->callback:Lorg/eclipse/jgit/transport/ObjectCountCallback;

    return-object p0
.end method

.method public setPackConfig(Lorg/eclipse/jgit/storage/pack/PackConfig;)V
    .registers 2

    .line 115
    iput-object p1, p0, Lorg/eclipse/jgit/transport/BundleWriter;->packConfig:Lorg/eclipse/jgit/storage/pack/PackConfig;

    return-void
.end method

.method public writeBundle(Lorg/eclipse/jgit/lib/ProgressMonitor;Ljava/io/OutputStream;)V
    .registers 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 213
    :try_start_1
    invoke-direct {p0}, Lorg/eclipse/jgit/transport/BundleWriter;->newPackWriter()Lorg/eclipse/jgit/internal/storage/pack/PackWriter;

    move-result-object v1
    :try_end_5
    .catchall {:try_start_1 .. :try_end_5} :catchall_f3

    .line 214
    :try_start_5
    iget-object v2, p0, Lorg/eclipse/jgit/transport/BundleWriter;->callback:Lorg/eclipse/jgit/transport/ObjectCountCallback;

    invoke-virtual {v1, v2}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->setObjectCountCallback(Lorg/eclipse/jgit/transport/ObjectCountCallback;)Lorg/eclipse/jgit/internal/storage/pack/PackWriter;

    const/4 v2, 0x1

    .line 216
    invoke-virtual {v1, v2}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->setIndexDisabled(Z)V

    .line 217
    invoke-virtual {v1, v2}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->setDeltaBaseAsOffset(Z)V

    const/4 v3, 0x0

    .line 218
    invoke-virtual {v1, v3}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->setReuseValidatingObjects(Z)V

    .line 219
    iget-object v4, p0, Lorg/eclipse/jgit/transport/BundleWriter;->cachedPacks:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_63

    .line 220
    new-instance v4, Ljava/util/HashSet;

    invoke-direct {v4}, Ljava/util/HashSet;-><init>()V

    .line 221
    new-instance v5, Ljava/util/HashSet;

    invoke-direct {v5}, Ljava/util/HashSet;-><init>()V

    .line 222
    iget-object v6, p0, Lorg/eclipse/jgit/transport/BundleWriter;->include:Ljava/util/Map;

    invoke-interface {v6}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v6

    invoke-virtual {v4, v6}, Ljava/util/HashSet;->addAll(Ljava/util/Collection;)Z

    .line 223
    iget-object v6, p0, Lorg/eclipse/jgit/transport/BundleWriter;->assume:Ljava/util/Set;

    invoke-interface {v6}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_36
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-nez v7, :cond_55

    .line 226
    invoke-virtual {v5}, Ljava/util/HashSet;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_47

    .line 227
    iget-object v6, p0, Lorg/eclipse/jgit/transport/BundleWriter;->tagTargets:Ljava/util/Set;

    invoke-virtual {v1, v6}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->setTagTargets(Ljava/util/Set;)V

    .line 229
    :cond_47
    invoke-virtual {v5}, Ljava/util/HashSet;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_4e

    move v2, v3

    :cond_4e
    invoke-virtual {v1, v2}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->setThin(Z)V

    .line 230
    invoke-virtual {v1, p1, v4, v5}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->preparePack(Lorg/eclipse/jgit/lib/ProgressMonitor;Ljava/util/Set;Ljava/util/Set;)V

    goto :goto_68

    .line 223
    :cond_55
    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lorg/eclipse/jgit/revwalk/RevCommit;

    .line 224
    invoke-virtual {v7}, Lorg/eclipse/jgit/revwalk/RevCommit;->getId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v7

    invoke-virtual {v5, v7}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    goto :goto_36

    .line 232
    :cond_63
    iget-object v2, p0, Lorg/eclipse/jgit/transport/BundleWriter;->cachedPacks:Ljava/util/List;

    invoke-virtual {v1, v2}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->preparePack(Ljava/util/Collection;)V

    .line 235
    :goto_68
    new-instance v2, Ljava/io/OutputStreamWriter;

    sget-object v3, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v2, p2, v3}, Ljava/io/OutputStreamWriter;-><init>(Ljava/io/OutputStream;Ljava/nio/charset/Charset;)V

    const-string v3, "# v2 git bundle"

    .line 236
    invoke-virtual {v2, v3}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    const/16 v3, 0xa

    .line 237
    invoke-virtual {v2, v3}, Ljava/io/Writer;->write(I)V

    const/16 v4, 0x28

    new-array v4, v4, [C

    .line 240
    iget-object v5, p0, Lorg/eclipse/jgit/transport/BundleWriter;->assume:Ljava/util/Set;

    invoke-interface {v5}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_83
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    const/16 v7, 0x20

    if-nez v6, :cond_c9

    .line 249
    iget-object v5, p0, Lorg/eclipse/jgit/transport/BundleWriter;->include:Ljava/util/Map;

    invoke-interface {v5}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_95
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-nez v6, :cond_aa

    .line 256
    invoke-virtual {v2, v3}, Ljava/io/Writer;->write(I)V

    .line 257
    invoke-virtual {v2}, Ljava/io/Writer;->flush()V

    .line 258
    invoke-virtual {v1, p1, p1, p2}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->writePack(Lorg/eclipse/jgit/lib/ProgressMonitor;Lorg/eclipse/jgit/lib/ProgressMonitor;Ljava/io/OutputStream;)V
    :try_end_a4
    .catchall {:try_start_5 .. :try_end_a4} :catchall_eb

    if-eqz v1, :cond_a9

    .line 259
    :try_start_a6
    invoke-virtual {v1}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->close()V
    :try_end_a9
    .catchall {:try_start_a6 .. :try_end_a9} :catchall_f3

    :cond_a9
    return-void

    .line 249
    :cond_aa
    :try_start_aa
    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/util/Map$Entry;

    .line 250
    invoke-interface {v6}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lorg/eclipse/jgit/lib/ObjectId;

    invoke-virtual {v8, v4, v2}, Lorg/eclipse/jgit/lib/ObjectId;->copyTo([CLjava/io/Writer;)V

    .line 251
    invoke-virtual {v2, v7}, Ljava/io/Writer;->write(I)V

    .line 252
    invoke-interface {v6}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    invoke-virtual {v2, v6}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 253
    invoke-virtual {v2, v3}, Ljava/io/Writer;->write(I)V

    goto :goto_95

    .line 240
    :cond_c9
    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lorg/eclipse/jgit/revwalk/RevCommit;

    const/16 v8, 0x2d

    .line 241
    invoke-virtual {v2, v8}, Ljava/io/Writer;->write(I)V

    .line 242
    invoke-virtual {v6, v4, v2}, Lorg/eclipse/jgit/revwalk/RevCommit;->copyTo([CLjava/io/Writer;)V

    .line 243
    invoke-virtual {v6}, Lorg/eclipse/jgit/revwalk/RevCommit;->getRawBuffer()[B

    move-result-object v8

    if-eqz v8, :cond_e7

    .line 244
    invoke-virtual {v2, v7}, Ljava/io/Writer;->write(I)V

    .line 245
    invoke-virtual {v6}, Lorg/eclipse/jgit/revwalk/RevCommit;->getShortMessage()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v2, v6}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 247
    :cond_e7
    invoke-virtual {v2, v3}, Ljava/io/Writer;->write(I)V
    :try_end_ea
    .catchall {:try_start_aa .. :try_end_ea} :catchall_eb

    goto :goto_83

    :catchall_eb
    move-exception p1

    move-object v0, p1

    if-eqz v1, :cond_f2

    .line 259
    :try_start_ef
    invoke-virtual {v1}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->close()V

    :cond_f2
    throw v0
    :try_end_f3
    .catchall {:try_start_ef .. :try_end_f3} :catchall_f3

    :catchall_f3
    move-exception p1

    if-eqz v0, :cond_fc

    if-eq v0, p1, :cond_fb

    invoke-virtual {v0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_fb
    move-object p1, v0

    :cond_fc
    throw p1
.end method
