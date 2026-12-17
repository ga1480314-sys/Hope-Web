###### Class org.eclipse.jgit.internal.storage.file.CachedObjectDirectory (org.eclipse.jgit.internal.storage.file.CachedObjectDirectory)
.class Lorg/eclipse/jgit/internal/storage/file/CachedObjectDirectory;
.super Lorg/eclipse/jgit/internal/storage/file/FileObjectDatabase;
.source "CachedObjectDirectory.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/internal/storage/file/CachedObjectDirectory$UnpackedObjectId;
    }
.end annotation


# static fields
.field private static volatile synthetic $SWITCH_TABLE$org$eclipse$jgit$internal$storage$file$FileObjectDatabase$InsertLooseObjectResult:[I


# instance fields
.field private alts:[Lorg/eclipse/jgit/internal/storage/file/CachedObjectDirectory;

.field private unpackedObjects:Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/eclipse/jgit/lib/ObjectIdOwnerMap<",
            "Lorg/eclipse/jgit/internal/storage/file/CachedObjectDirectory$UnpackedObjectId;",
            ">;"
        }
    .end annotation
.end field

.field private final wrapped:Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;


# direct methods
.method static synthetic $SWITCH_TABLE$org$eclipse$jgit$internal$storage$file$FileObjectDatabase$InsertLooseObjectResult()[I
    .registers 3

    .line 39
    sget-object v0, Lorg/eclipse/jgit/internal/storage/file/CachedObjectDirectory;->$SWITCH_TABLE$org$eclipse$jgit$internal$storage$file$FileObjectDatabase$InsertLooseObjectResult:[I

    if-eqz v0, :cond_5

    return-object v0

    :cond_5
    invoke-static {}, Lorg/eclipse/jgit/internal/storage/file/FileObjectDatabase$InsertLooseObjectResult;->values()[Lorg/eclipse/jgit/internal/storage/file/FileObjectDatabase$InsertLooseObjectResult;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    :try_start_c
    sget-object v1, Lorg/eclipse/jgit/internal/storage/file/FileObjectDatabase$InsertLooseObjectResult;->EXISTS_LOOSE:Lorg/eclipse/jgit/internal/storage/file/FileObjectDatabase$InsertLooseObjectResult;

    invoke-virtual {v1}, Lorg/eclipse/jgit/internal/storage/file/FileObjectDatabase$InsertLooseObjectResult;->ordinal()I

    move-result v1

    const/4 v2, 0x3

    aput v2, v0, v1
    :try_end_15
    .catch Ljava/lang/NoSuchFieldError; {:try_start_c .. :try_end_15} :catch_15

    :catch_15
    :try_start_15
    sget-object v1, Lorg/eclipse/jgit/internal/storage/file/FileObjectDatabase$InsertLooseObjectResult;->EXISTS_PACKED:Lorg/eclipse/jgit/internal/storage/file/FileObjectDatabase$InsertLooseObjectResult;

    invoke-virtual {v1}, Lorg/eclipse/jgit/internal/storage/file/FileObjectDatabase$InsertLooseObjectResult;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_1e
    .catch Ljava/lang/NoSuchFieldError; {:try_start_15 .. :try_end_1e} :catch_1e

    :catch_1e
    :try_start_1e
    sget-object v1, Lorg/eclipse/jgit/internal/storage/file/FileObjectDatabase$InsertLooseObjectResult;->FAILURE:Lorg/eclipse/jgit/internal/storage/file/FileObjectDatabase$InsertLooseObjectResult;

    invoke-virtual {v1}, Lorg/eclipse/jgit/internal/storage/file/FileObjectDatabase$InsertLooseObjectResult;->ordinal()I

    move-result v1

    const/4 v2, 0x4

    aput v2, v0, v1
    :try_end_27
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1e .. :try_end_27} :catch_27

    :catch_27
    :try_start_27
    sget-object v1, Lorg/eclipse/jgit/internal/storage/file/FileObjectDatabase$InsertLooseObjectResult;->INSERTED:Lorg/eclipse/jgit/internal/storage/file/FileObjectDatabase$InsertLooseObjectResult;

    invoke-virtual {v1}, Lorg/eclipse/jgit/internal/storage/file/FileObjectDatabase$InsertLooseObjectResult;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_30
    .catch Ljava/lang/NoSuchFieldError; {:try_start_27 .. :try_end_30} :catch_30

    :catch_30
    sput-object v0, Lorg/eclipse/jgit/internal/storage/file/CachedObjectDirectory;->$SWITCH_TABLE$org$eclipse$jgit$internal$storage$file$FileObjectDatabase$InsertLooseObjectResult:[I

    return-object v0
.end method

.method constructor <init>(Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;)V
    .registers 2

    .line 56
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/file/FileObjectDatabase;-><init>()V

    .line 57
    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/CachedObjectDirectory;->wrapped:Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;

    .line 58
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/file/CachedObjectDirectory;->scanLoose()Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/CachedObjectDirectory;->unpackedObjects:Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;

    return-void
.end method

.method private getAlternateId()Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory$AlternateHandle$Id;
    .registers 2

    .line 264
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/CachedObjectDirectory;->wrapped:Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;->getAlternateId()Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory$AlternateHandle$Id;

    move-result-object v0

    return-object v0
.end method

.method private has(Lorg/eclipse/jgit/lib/AnyObjectId;Ljava/util/Set;)Z
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/lib/AnyObjectId;",
            "Ljava/util/Set<",
            "Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory$AlternateHandle$Id;",
            ">;)Z"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 157
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/CachedObjectDirectory;->unpackedObjects:Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;->contains(Lorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_a

    return v1

    .line 160
    :cond_a
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/CachedObjectDirectory;->wrapped:Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;->hasPackedObject(Lorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result v0

    if-eqz v0, :cond_13

    return v1

    .line 163
    :cond_13
    invoke-direct {p0, p2}, Lorg/eclipse/jgit/internal/storage/file/CachedObjectDirectory;->skipMe(Ljava/util/Set;)Ljava/util/Set;

    move-result-object p2

    .line 164
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/file/CachedObjectDirectory;->myAlternates()[Lorg/eclipse/jgit/internal/storage/file/CachedObjectDirectory;

    move-result-object v0

    array-length v2, v0

    const/4 v3, 0x0

    move v4, v3

    :goto_1e
    if-lt v4, v2, :cond_21

    return v3

    :cond_21
    aget-object v5, v0, v4

    .line 165
    invoke-direct {v5}, Lorg/eclipse/jgit/internal/storage/file/CachedObjectDirectory;->getAlternateId()Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory$AlternateHandle$Id;

    move-result-object v6

    invoke-interface {p2, v6}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_34

    .line 166
    invoke-direct {v5, p1, p2}, Lorg/eclipse/jgit/internal/storage/file/CachedObjectDirectory;->has(Lorg/eclipse/jgit/lib/AnyObjectId;Ljava/util/Set;)Z

    move-result v5

    if-eqz v5, :cond_34

    return v1

    :cond_34
    add-int/lit8 v4, v4, 0x1

    goto :goto_1e
.end method

.method private myAlternates()[Lorg/eclipse/jgit/internal/storage/file/CachedObjectDirectory;
    .registers 5

    .line 125
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/CachedObjectDirectory;->alts:[Lorg/eclipse/jgit/internal/storage/file/CachedObjectDirectory;

    if-nez v0, :cond_23

    .line 126
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/CachedObjectDirectory;->wrapped:Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;->myAlternates()[Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory$AlternateHandle;

    move-result-object v0

    .line 127
    array-length v1, v0

    new-array v1, v1, [Lorg/eclipse/jgit/internal/storage/file/CachedObjectDirectory;

    iput-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/CachedObjectDirectory;->alts:[Lorg/eclipse/jgit/internal/storage/file/CachedObjectDirectory;

    const/4 v1, 0x0

    .line 128
    :goto_10
    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/file/CachedObjectDirectory;->alts:[Lorg/eclipse/jgit/internal/storage/file/CachedObjectDirectory;

    array-length v3, v2

    if-lt v1, v3, :cond_16

    goto :goto_23

    .line 129
    :cond_16
    aget-object v3, v0, v1

    iget-object v3, v3, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory$AlternateHandle;->db:Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;

    invoke-virtual {v3}, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;->newCachedFileObjectDatabase()Lorg/eclipse/jgit/internal/storage/file/CachedObjectDirectory;

    move-result-object v3

    aput-object v3, v2, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_10

    .line 131
    :cond_23
    :goto_23
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/CachedObjectDirectory;->alts:[Lorg/eclipse/jgit/internal/storage/file/CachedObjectDirectory;

    return-object v0
.end method

.method private openObject(Lorg/eclipse/jgit/internal/storage/file/WindowCursor;Lorg/eclipse/jgit/lib/AnyObjectId;Ljava/util/Set;)Lorg/eclipse/jgit/lib/ObjectLoader;
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/internal/storage/file/WindowCursor;",
            "Lorg/eclipse/jgit/lib/AnyObjectId;",
            "Ljava/util/Set<",
            "Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory$AlternateHandle$Id;",
            ">;)",
            "Lorg/eclipse/jgit/lib/ObjectLoader;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 183
    invoke-virtual {p0, p1, p2}, Lorg/eclipse/jgit/internal/storage/file/CachedObjectDirectory;->openLooseObject(Lorg/eclipse/jgit/internal/storage/file/WindowCursor;Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/lib/ObjectLoader;

    move-result-object v0

    if-eqz v0, :cond_7

    return-object v0

    .line 187
    :cond_7
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/CachedObjectDirectory;->wrapped:Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;

    invoke-virtual {v0, p1, p2}, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;->openPackedObject(Lorg/eclipse/jgit/internal/storage/file/WindowCursor;Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/lib/ObjectLoader;

    move-result-object v0

    if-eqz v0, :cond_10

    return-object v0

    .line 191
    :cond_10
    invoke-direct {p0, p3}, Lorg/eclipse/jgit/internal/storage/file/CachedObjectDirectory;->skipMe(Ljava/util/Set;)Ljava/util/Set;

    move-result-object p3

    .line 192
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/file/CachedObjectDirectory;->myAlternates()[Lorg/eclipse/jgit/internal/storage/file/CachedObjectDirectory;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_1a
    if-lt v2, v1, :cond_1e

    const/4 p1, 0x0

    return-object p1

    :cond_1e
    aget-object v3, v0, v2

    .line 193
    invoke-direct {v3}, Lorg/eclipse/jgit/internal/storage/file/CachedObjectDirectory;->getAlternateId()Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory$AlternateHandle$Id;

    move-result-object v4

    invoke-interface {p3, v4}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_31

    .line 194
    invoke-direct {v3, p1, p2, p3}, Lorg/eclipse/jgit/internal/storage/file/CachedObjectDirectory;->openObject(Lorg/eclipse/jgit/internal/storage/file/WindowCursor;Lorg/eclipse/jgit/lib/AnyObjectId;Ljava/util/Set;)Lorg/eclipse/jgit/lib/ObjectLoader;

    move-result-object v3

    if-eqz v3, :cond_31

    return-object v3

    :cond_31
    add-int/lit8 v2, v2, 0x1

    goto :goto_1a
.end method

.method private scanLoose()Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;
    .registers 14
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lorg/eclipse/jgit/lib/ObjectIdOwnerMap<",
            "Lorg/eclipse/jgit/internal/storage/file/CachedObjectDirectory$UnpackedObjectId;",
            ">;"
        }
    .end annotation

    .line 62
    new-instance v0, Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;

    invoke-direct {v0}, Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;-><init>()V

    .line 63
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/CachedObjectDirectory;->wrapped:Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;

    invoke-virtual {v1}, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;->getDirectory()Ljava/io/File;

    move-result-object v1

    .line 64
    invoke-virtual {v1}, Ljava/io/File;->list()[Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_12

    return-object v0

    .line 67
    :cond_12
    array-length v3, v2

    const/4 v4, 0x0

    move v5, v4

    :goto_15
    if-lt v5, v3, :cond_18

    return-object v0

    :cond_18
    aget-object v6, v2, v5

    .line 68
    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v7

    const/4 v8, 0x2

    if-eq v7, v8, :cond_22

    goto :goto_32

    .line 70
    :cond_22
    new-instance v7, Ljava/io/File;

    invoke-direct {v7, v1, v6}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v7}, Ljava/io/File;->list()[Ljava/lang/String;

    move-result-object v7

    if-nez v7, :cond_2e

    goto :goto_32

    .line 73
    :cond_2e
    array-length v8, v7

    move v9, v4

    :goto_30
    if-lt v9, v8, :cond_35

    :goto_32
    add-int/lit8 v5, v5, 0x1

    goto :goto_15

    :cond_35
    aget-object v10, v7, v9

    .line 74
    invoke-virtual {v10}, Ljava/lang/String;->length()I

    move-result v11

    const/16 v12, 0x26

    if-eq v11, v12, :cond_40

    goto :goto_5d

    .line 77
    :cond_40
    :try_start_40
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-static {v6}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v12

    invoke-direct {v11, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v10}, Lorg/eclipse/jgit/lib/ObjectId;->fromString(Ljava/lang/String;)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v10

    .line 78
    new-instance v11, Lorg/eclipse/jgit/internal/storage/file/CachedObjectDirectory$UnpackedObjectId;

    invoke-direct {v11, v10}, Lorg/eclipse/jgit/internal/storage/file/CachedObjectDirectory$UnpackedObjectId;-><init>(Lorg/eclipse/jgit/lib/AnyObjectId;)V

    invoke-virtual {v0, v11}, Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;->add(Lorg/eclipse/jgit/lib/ObjectIdOwnerMap$Entry;)V
    :try_end_5d
    .catch Ljava/lang/IllegalArgumentException; {:try_start_40 .. :try_end_5d} :catch_5d

    :catch_5d
    :goto_5d
    add-int/lit8 v9, v9, 0x1

    goto :goto_30
.end method

.method private skipMe(Ljava/util/Set;)Ljava/util/Set;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory$AlternateHandle$Id;",
            ">;)",
            "Ljava/util/Set<",
            "Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory$AlternateHandle$Id;",
            ">;"
        }
    .end annotation

    .line 135
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    if-eqz p1, :cond_a

    .line 137
    invoke-interface {v0, p1}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 139
    :cond_a
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/file/CachedObjectDirectory;->getAlternateId()Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory$AlternateHandle$Id;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    return-object v0
.end method


# virtual methods
.method public close()V
    .registers 1

    return-void
.end method

.method fileFor(Lorg/eclipse/jgit/lib/AnyObjectId;)Ljava/io/File;
    .registers 3

    .line 106
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/CachedObjectDirectory;->wrapped:Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;->fileFor(Lorg/eclipse/jgit/lib/AnyObjectId;)Ljava/io/File;

    move-result-object p1

    return-object p1
.end method

.method getConfig()Lorg/eclipse/jgit/lib/Config;
    .registers 2

    .line 111
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/CachedObjectDirectory;->wrapped:Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;->getConfig()Lorg/eclipse/jgit/lib/Config;

    move-result-object v0

    return-object v0
.end method

.method getDirectory()Ljava/io/File;
    .registers 2

    .line 101
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/CachedObjectDirectory;->wrapped:Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;->getDirectory()Ljava/io/File;

    move-result-object v0

    return-object v0
.end method

.method getFS()Lorg/eclipse/jgit/util/FS;
    .registers 2

    .line 116
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/CachedObjectDirectory;->wrapped:Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;->getFS()Lorg/eclipse/jgit/util/FS;

    move-result-object v0

    return-object v0
.end method

.method getObjectSize(Lorg/eclipse/jgit/internal/storage/file/WindowCursor;Lorg/eclipse/jgit/lib/AnyObjectId;)J
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 208
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/CachedObjectDirectory;->wrapped:Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;

    invoke-virtual {v0, p1, p2}, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;->getObjectSize(Lorg/eclipse/jgit/internal/storage/file/WindowCursor;Lorg/eclipse/jgit/lib/AnyObjectId;)J

    move-result-wide p1

    return-wide p1
.end method

.method getPacks()Ljava/util/Collection;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Collection<",
            "Lorg/eclipse/jgit/internal/storage/file/Pack;",
            ">;"
        }
    .end annotation

    .line 254
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/CachedObjectDirectory;->wrapped:Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;->getPacks()Ljava/util/Collection;

    move-result-object v0

    return-object v0
.end method

.method getShallowCommits()Ljava/util/Set;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Lorg/eclipse/jgit/lib/ObjectId;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 121
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/CachedObjectDirectory;->wrapped:Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;->getShallowCommits()Ljava/util/Set;

    move-result-object v0

    return-object v0
.end method

.method public has(Lorg/eclipse/jgit/lib/AnyObjectId;)Z
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 152
    invoke-direct {p0, p1, v0}, Lorg/eclipse/jgit/internal/storage/file/CachedObjectDirectory;->has(Lorg/eclipse/jgit/lib/AnyObjectId;Ljava/util/Set;)Z

    move-result p1

    return p1
.end method

.method insertUnpackedObject(Ljava/io/File;Lorg/eclipse/jgit/lib/ObjectId;Z)Lorg/eclipse/jgit/internal/storage/file/FileObjectDatabase$InsertLooseObjectResult;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 226
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/CachedObjectDirectory;->wrapped:Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;

    invoke-virtual {v0, p1, p2, p3}, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;->insertUnpackedObject(Ljava/io/File;Lorg/eclipse/jgit/lib/ObjectId;Z)Lorg/eclipse/jgit/internal/storage/file/FileObjectDatabase$InsertLooseObjectResult;

    move-result-object p1

    .line 228
    invoke-static {}, Lorg/eclipse/jgit/internal/storage/file/CachedObjectDirectory;->$SWITCH_TABLE$org$eclipse$jgit$internal$storage$file$FileObjectDatabase$InsertLooseObjectResult()[I

    move-result-object p3

    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/file/FileObjectDatabase$InsertLooseObjectResult;->ordinal()I

    move-result v0

    aget p3, p3, v0

    const/4 v0, 0x1

    if-eq p3, v0, :cond_17

    const/4 v0, 0x3

    if-eq p3, v0, :cond_17

    goto :goto_21

    .line 231
    :cond_17
    iget-object p3, p0, Lorg/eclipse/jgit/internal/storage/file/CachedObjectDirectory;->unpackedObjects:Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;

    new-instance v0, Lorg/eclipse/jgit/internal/storage/file/CachedObjectDirectory$UnpackedObjectId;

    invoke-direct {v0, p2}, Lorg/eclipse/jgit/internal/storage/file/CachedObjectDirectory$UnpackedObjectId;-><init>(Lorg/eclipse/jgit/lib/AnyObjectId;)V

    invoke-virtual {p3, v0}, Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;->addIfAbsent(Lorg/eclipse/jgit/lib/ObjectIdOwnerMap$Entry;)Lorg/eclipse/jgit/lib/ObjectIdOwnerMap$Entry;

    :goto_21
    return-object p1
.end method

.method public newCachedDatabase()Lorg/eclipse/jgit/lib/ObjectDatabase;
    .registers 1

    return-object p0
.end method

.method openLooseObject(Lorg/eclipse/jgit/internal/storage/file/WindowCursor;Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/lib/ObjectLoader;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 214
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/CachedObjectDirectory;->unpackedObjects:Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;

    invoke-virtual {v0, p2}, Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;->contains(Lorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result v0

    if-eqz v0, :cond_17

    .line 215
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/CachedObjectDirectory;->wrapped:Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;

    invoke-virtual {v0, p1, p2}, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;->openLooseObject(Lorg/eclipse/jgit/internal/storage/file/WindowCursor;Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/lib/ObjectLoader;

    move-result-object p1

    if-eqz p1, :cond_11

    return-object p1

    .line 218
    :cond_11
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/file/CachedObjectDirectory;->scanLoose()Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/CachedObjectDirectory;->unpackedObjects:Lorg/eclipse/jgit/lib/ObjectIdOwnerMap;

    :cond_17
    const/4 p1, 0x0

    return-object p1
.end method

.method openObject(Lorg/eclipse/jgit/internal/storage/file/WindowCursor;Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/lib/ObjectLoader;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 177
    invoke-direct {p0, p1, p2, v0}, Lorg/eclipse/jgit/internal/storage/file/CachedObjectDirectory;->openObject(Lorg/eclipse/jgit/internal/storage/file/WindowCursor;Lorg/eclipse/jgit/lib/AnyObjectId;Ljava/util/Set;)Lorg/eclipse/jgit/lib/ObjectLoader;

    move-result-object p1

    return-object p1
.end method

.method openPack(Ljava/io/File;)Lorg/eclipse/jgit/internal/storage/file/Pack;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 243
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/CachedObjectDirectory;->wrapped:Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;->openPack(Ljava/io/File;)Lorg/eclipse/jgit/internal/storage/file/Pack;

    move-result-object p1

    return-object p1
.end method

.method resolve(Ljava/util/Set;Lorg/eclipse/jgit/lib/AbbreviatedObjectId;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Lorg/eclipse/jgit/lib/ObjectId;",
            ">;",
            "Lorg/eclipse/jgit/lib/AbbreviatedObjectId;",
            ")V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 146
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/CachedObjectDirectory;->wrapped:Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;

    invoke-virtual {v0, p1, p2}, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;->resolve(Ljava/util/Set;Lorg/eclipse/jgit/lib/AbbreviatedObjectId;)V

    return-void
.end method

.method selectObjectRepresentation(Lorg/eclipse/jgit/internal/storage/pack/PackWriter;Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;Lorg/eclipse/jgit/internal/storage/file/WindowCursor;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 249
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/CachedObjectDirectory;->wrapped:Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;

    invoke-virtual {v0, p1, p2, p3}, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;->selectObjectRepresentation(Lorg/eclipse/jgit/internal/storage/pack/PackWriter;Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;Lorg/eclipse/jgit/internal/storage/file/WindowCursor;)V

    return-void
.end method

###### Class org.eclipse.jgit.internal.storage.file.CachedObjectDirectory.UnpackedObjectId (org.eclipse.jgit.internal.storage.file.CachedObjectDirectory$UnpackedObjectId)
.class Lorg/eclipse/jgit/internal/storage/file/CachedObjectDirectory$UnpackedObjectId;
.super Lorg/eclipse/jgit/lib/ObjectIdOwnerMap$Entry;
.source "CachedObjectDirectory.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/internal/storage/file/CachedObjectDirectory;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "UnpackedObjectId"
.end annotation


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/lib/AnyObjectId;)V
    .registers 2

    .line 259
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/lib/ObjectIdOwnerMap$Entry;-><init>(Lorg/eclipse/jgit/lib/AnyObjectId;)V

    return-void
.end method
