###### Class org.eclipse.jgit.internal.storage.file.LocalCachedPack (org.eclipse.jgit.internal.storage.file.LocalCachedPack)
.class Lorg/eclipse/jgit/internal/storage/file/LocalCachedPack;
.super Lorg/eclipse/jgit/internal/storage/pack/CachedPack;
.source "LocalCachedPack.java"


# instance fields
.field private final odb:Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;

.field private final packNames:[Ljava/lang/String;

.field private packs:[Lorg/eclipse/jgit/internal/storage/file/Pack;


# direct methods
.method constructor <init>(Ljava/util/List;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/internal/storage/file/Pack;",
            ">;)V"
        }
    .end annotation

    .line 36
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/pack/CachedPack;-><init>()V

    const/4 v0, 0x0

    .line 37
    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/LocalCachedPack;->odb:Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;

    .line 38
    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/LocalCachedPack;->packNames:[Ljava/lang/String;

    const/4 v0, 0x0

    new-array v0, v0, [Lorg/eclipse/jgit/internal/storage/file/Pack;

    .line 39
    invoke-interface {p1, v0}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Lorg/eclipse/jgit/internal/storage/file/Pack;

    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/LocalCachedPack;->packs:[Lorg/eclipse/jgit/internal/storage/file/Pack;

    return-void
.end method

.method constructor <init>(Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;Ljava/util/List;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 31
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/pack/CachedPack;-><init>()V

    .line 32
    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/LocalCachedPack;->odb:Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;

    const/4 p1, 0x0

    new-array p1, p1, [Ljava/lang/String;

    .line 33
    invoke-interface {p2, p1}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Ljava/lang/String;

    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/LocalCachedPack;->packNames:[Ljava/lang/String;

    return-void
.end method

.method private getPackFile(Ljava/lang/String;)Lorg/eclipse/jgit/internal/storage/file/Pack;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/FileNotFoundException;
        }
    .end annotation

    .line 83
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/LocalCachedPack;->odb:Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;->getPacks()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_21

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/eclipse/jgit/internal/storage/file/Pack;

    .line 84
    invoke-virtual {v1}, Lorg/eclipse/jgit/internal/storage/file/Pack;->getPackName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_a

    return-object v1

    .line 87
    :cond_21
    new-instance v0, Ljava/io/FileNotFoundException;

    invoke-direct {p0, p1}, Lorg/eclipse/jgit/internal/storage/file/LocalCachedPack;->getPackFilePath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/io/FileNotFoundException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private getPackFilePath(Ljava/lang/String;)Ljava/lang/String;
    .registers 5

    .line 91
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/LocalCachedPack;->odb:Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;->getPackDirectory()Ljava/io/File;

    move-result-object v0

    .line 92
    new-instance v1, Lorg/eclipse/jgit/internal/storage/file/PackFile;

    sget-object v2, Lorg/eclipse/jgit/internal/storage/pack/PackExt;->PACK:Lorg/eclipse/jgit/internal/storage/pack/PackExt;

    invoke-direct {v1, v0, p1, v2}, Lorg/eclipse/jgit/internal/storage/file/PackFile;-><init>(Ljava/io/File;Ljava/lang/String;Lorg/eclipse/jgit/internal/storage/pack/PackExt;)V

    invoke-virtual {v1}, Lorg/eclipse/jgit/internal/storage/file/PackFile;->getPath()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private getPacks()[Lorg/eclipse/jgit/internal/storage/file/Pack;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/FileNotFoundException;
        }
    .end annotation

    .line 73
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/LocalCachedPack;->packs:[Lorg/eclipse/jgit/internal/storage/file/Pack;

    if-nez v0, :cond_1d

    .line 74
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/LocalCachedPack;->packNames:[Ljava/lang/String;

    array-length v0, v0

    new-array v0, v0, [Lorg/eclipse/jgit/internal/storage/file/Pack;

    const/4 v1, 0x0

    .line 75
    :goto_a
    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/file/LocalCachedPack;->packNames:[Ljava/lang/String;

    array-length v3, v2

    if-lt v1, v3, :cond_12

    .line 77
    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/LocalCachedPack;->packs:[Lorg/eclipse/jgit/internal/storage/file/Pack;

    goto :goto_1d

    .line 76
    :cond_12
    aget-object v2, v2, v1

    invoke-direct {p0, v2}, Lorg/eclipse/jgit/internal/storage/file/LocalCachedPack;->getPackFile(Ljava/lang/String;)Lorg/eclipse/jgit/internal/storage/file/Pack;

    move-result-object v2

    aput-object v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_a

    .line 79
    :cond_1d
    :goto_1d
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/LocalCachedPack;->packs:[Lorg/eclipse/jgit/internal/storage/file/Pack;

    return-object v0
.end method


# virtual methods
.method copyAsIs(Lorg/eclipse/jgit/internal/storage/pack/PackOutputStream;Lorg/eclipse/jgit/internal/storage/file/WindowCursor;)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 53
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/file/LocalCachedPack;->getPacks()[Lorg/eclipse/jgit/internal/storage/file/Pack;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_6
    if-lt v2, v1, :cond_9

    return-void

    :cond_9
    aget-object v3, v0, v2

    .line 54
    invoke-virtual {v3, p1, p2}, Lorg/eclipse/jgit/internal/storage/file/Pack;->copyPackAsIs(Lorg/eclipse/jgit/internal/storage/pack/PackOutputStream;Lorg/eclipse/jgit/internal/storage/file/WindowCursor;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_6
.end method

.method public getObjectCount()J
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 46
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/file/LocalCachedPack;->getPacks()[Lorg/eclipse/jgit/internal/storage/file/Pack;

    move-result-object v0

    array-length v1, v0

    const-wide/16 v2, 0x0

    const/4 v4, 0x0

    :goto_8
    if-lt v4, v1, :cond_b

    return-wide v2

    :cond_b
    aget-object v5, v0, v4

    .line 47
    invoke-virtual {v5}, Lorg/eclipse/jgit/internal/storage/file/Pack;->getObjectCount()J

    move-result-wide v5

    add-long/2addr v2, v5

    add-int/lit8 v4, v4, 0x1

    goto :goto_8
.end method

.method public hasObject(Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;Lorg/eclipse/jgit/internal/storage/pack/StoredObjectRepresentation;)Z
    .registers 8

    const/4 p1, 0x0

    .line 61
    :try_start_1
    check-cast p2, Lorg/eclipse/jgit/internal/storage/file/LocalObjectRepresentation;

    .line 62
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/file/LocalCachedPack;->getPacks()[Lorg/eclipse/jgit/internal/storage/file/Pack;

    move-result-object v0

    array-length v1, v0

    move v2, p1

    :goto_9
    if-lt v2, v1, :cond_c

    return p1

    :cond_c
    aget-object v3, v0, v2

    .line 63
    iget-object v4, p2, Lorg/eclipse/jgit/internal/storage/file/LocalObjectRepresentation;->pack:Lorg/eclipse/jgit/internal/storage/file/Pack;
    :try_end_10
    .catch Ljava/io/FileNotFoundException; {:try_start_1 .. :try_end_10} :catch_17

    if-ne v4, v3, :cond_14

    const/4 p1, 0x1

    return p1

    :cond_14
    add-int/lit8 v2, v2, 0x1

    goto :goto_9

    :catch_17
    return p1
.end method
