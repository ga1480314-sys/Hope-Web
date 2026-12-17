###### Class org.eclipse.jgit.internal.storage.file.ObjectDirectory (org.eclipse.jgit.internal.storage.file.ObjectDirectory)
.class public Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;
.super Lorg/eclipse/jgit/internal/storage/file/FileObjectDatabase;
.source "ObjectDirectory.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory$AlternateHandle;,
        Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory$AlternateRepository;
    }
.end annotation


# static fields
.field private static final RESOLVE_ABBREV_LIMIT:I = 0x100


# instance fields
.field private final alternates:Ljava/util/concurrent/atomic/AtomicReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/atomic/AtomicReference<",
            "[",
            "Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory$AlternateHandle;",
            ">;"
        }
    .end annotation
.end field

.field private final alternatesFile:Ljava/io/File;

.field private final config:Lorg/eclipse/jgit/lib/Config;

.field private final fs:Lorg/eclipse/jgit/util/FS;

.field private final handle:Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory$AlternateHandle;

.field private final infoDirectory:Ljava/io/File;

.field private final loose:Lorg/eclipse/jgit/internal/storage/file/LooseObjects;

.field private final objects:Ljava/io/File;

.field private final packed:Lorg/eclipse/jgit/internal/storage/file/PackDirectory;

.field private final preserved:Lorg/eclipse/jgit/internal/storage/file/PackDirectory;

.field private shallowCommitsIds:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lorg/eclipse/jgit/lib/ObjectId;",
            ">;"
        }
    .end annotation
.end field

.field private final shallowFile:Ljava/io/File;

.field private shallowFileSnapshot:Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;


# direct methods
.method public constructor <init>(Lorg/eclipse/jgit/lib/Config;Ljava/io/File;[Ljava/io/File;Lorg/eclipse/jgit/util/FS;Ljava/io/File;)V
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 115
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/file/FileObjectDatabase;-><init>()V

    .line 71
    new-instance v0, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory$AlternateHandle;

    invoke-direct {v0, p0}, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory$AlternateHandle;-><init>(Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;)V

    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;->handle:Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory$AlternateHandle;

    .line 93
    sget-object v0, Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;->DIRTY:Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;

    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;->shallowFileSnapshot:Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;

    .line 117
    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;->config:Lorg/eclipse/jgit/lib/Config;

    .line 118
    iput-object p2, p0, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;->objects:Ljava/io/File;

    .line 119
    new-instance v0, Ljava/io/File;

    const-string v1, "info"

    invoke-direct {v0, p2, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;->infoDirectory:Ljava/io/File;

    .line 120
    new-instance v0, Ljava/io/File;

    const-string v1, "pack"

    invoke-direct {v0, p2, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 121
    new-instance v1, Ljava/io/File;

    const-string v2, "preserved"

    invoke-direct {v1, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 122
    new-instance v2, Ljava/io/File;

    const-string v3, "info/alternates"

    invoke-direct {v2, p2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    iput-object v2, p0, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;->alternatesFile:Ljava/io/File;

    .line 123
    new-instance v2, Lorg/eclipse/jgit/internal/storage/file/LooseObjects;

    invoke-direct {v2, p2}, Lorg/eclipse/jgit/internal/storage/file/LooseObjects;-><init>(Ljava/io/File;)V

    iput-object v2, p0, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;->loose:Lorg/eclipse/jgit/internal/storage/file/LooseObjects;

    .line 124
    new-instance p2, Lorg/eclipse/jgit/internal/storage/file/PackDirectory;

    invoke-direct {p2, p1, v0}, Lorg/eclipse/jgit/internal/storage/file/PackDirectory;-><init>(Lorg/eclipse/jgit/lib/Config;Ljava/io/File;)V

    iput-object p2, p0, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;->packed:Lorg/eclipse/jgit/internal/storage/file/PackDirectory;

    .line 125
    new-instance p2, Lorg/eclipse/jgit/internal/storage/file/PackDirectory;

    invoke-direct {p2, p1, v1}, Lorg/eclipse/jgit/internal/storage/file/PackDirectory;-><init>(Lorg/eclipse/jgit/lib/Config;Ljava/io/File;)V

    iput-object p2, p0, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;->preserved:Lorg/eclipse/jgit/internal/storage/file/PackDirectory;

    .line 126
    iput-object p4, p0, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;->fs:Lorg/eclipse/jgit/util/FS;

    .line 127
    iput-object p5, p0, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;->shallowFile:Ljava/io/File;

    .line 129
    new-instance p1, Ljava/util/concurrent/atomic/AtomicReference;

    invoke-direct {p1}, Ljava/util/concurrent/atomic/AtomicReference;-><init>()V

    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;->alternates:Ljava/util/concurrent/atomic/AtomicReference;

    if-eqz p3, :cond_6c

    .line 133
    array-length p1, p3

    new-array p1, p1, [Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory$AlternateHandle;

    const/4 p2, 0x0

    .line 134
    :goto_58
    array-length p4, p3

    if-lt p2, p4, :cond_61

    .line 136
    iget-object p2, p0, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;->alternates:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {p2, p1}, Ljava/util/concurrent/atomic/AtomicReference;->set(Ljava/lang/Object;)V

    goto :goto_6c

    .line 135
    :cond_61
    aget-object p4, p3, p2

    invoke-direct {p0, p4}, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;->openAlternate(Ljava/io/File;)Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory$AlternateHandle;

    move-result-object p4

    aput-object p4, p1, p2

    add-int/lit8 p2, p2, 0x1

    goto :goto_58

    :cond_6c
    :goto_6c
    return-void
.end method

.method private getLooseSizeFromSelfOrAlternate(Lorg/eclipse/jgit/internal/storage/file/WindowCursor;Lorg/eclipse/jgit/lib/AnyObjectId;Ljava/util/Set;)J
    .registers 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/internal/storage/file/WindowCursor;",
            "Lorg/eclipse/jgit/lib/AnyObjectId;",
            "Ljava/util/Set<",
            "Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory$AlternateHandle$Id;",
            ">;)J"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 443
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;->loose:Lorg/eclipse/jgit/internal/storage/file/LooseObjects;

    invoke-virtual {v0, p1, p2}, Lorg/eclipse/jgit/internal/storage/file/LooseObjects;->getSize(Lorg/eclipse/jgit/internal/storage/file/WindowCursor;Lorg/eclipse/jgit/lib/AnyObjectId;)J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v4, v2, v0

    if-gtz v4, :cond_d

    return-wide v0

    .line 447
    :cond_d
    invoke-virtual {p0, p3}, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;->addMe(Ljava/util/Set;)Ljava/util/Set;

    move-result-object p3

    .line 448
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;->myAlternates()[Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory$AlternateHandle;

    move-result-object v0

    array-length v1, v0

    const/4 v4, 0x0

    :goto_17
    if-lt v4, v1, :cond_1c

    const-wide/16 p1, -0x1

    return-wide p1

    :cond_1c
    aget-object v5, v0, v4

    .line 449
    invoke-virtual {v5}, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory$AlternateHandle;->getId()Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory$AlternateHandle$Id;

    move-result-object v6

    invoke-interface {p3, v6}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_33

    .line 450
    iget-object v5, v5, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory$AlternateHandle;->db:Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;

    invoke-direct {v5, p1, p2, p3}, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;->getLooseSizeFromSelfOrAlternate(Lorg/eclipse/jgit/internal/storage/file/WindowCursor;Lorg/eclipse/jgit/lib/AnyObjectId;Ljava/util/Set;)J

    move-result-wide v5

    cmp-long v7, v2, v5

    if-gtz v7, :cond_33

    return-wide v5

    :cond_33
    add-int/lit8 v4, v4, 0x1

    goto :goto_17
.end method

.method private getObjectSizeWithoutRestoring(Lorg/eclipse/jgit/internal/storage/file/WindowCursor;Lorg/eclipse/jgit/lib/AnyObjectId;)J
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 410
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;->loose:Lorg/eclipse/jgit/internal/storage/file/LooseObjects;

    invoke-virtual {v0, p2}, Lorg/eclipse/jgit/internal/storage/file/LooseObjects;->hasCached(Lorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result v0

    const-wide/16 v1, 0x0

    if-eqz v0, :cond_15

    .line 411
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;->loose:Lorg/eclipse/jgit/internal/storage/file/LooseObjects;

    invoke-virtual {v0, p1, p2}, Lorg/eclipse/jgit/internal/storage/file/LooseObjects;->getSize(Lorg/eclipse/jgit/internal/storage/file/WindowCursor;Lorg/eclipse/jgit/lib/AnyObjectId;)J

    move-result-wide v3

    cmp-long v0, v1, v3

    if-gtz v0, :cond_15

    return-wide v3

    :cond_15
    const/4 v0, 0x0

    .line 416
    invoke-direct {p0, p1, p2, v0}, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;->getPackedSizeFromSelfOrAlternate(Lorg/eclipse/jgit/internal/storage/file/WindowCursor;Lorg/eclipse/jgit/lib/AnyObjectId;Ljava/util/Set;)J

    move-result-wide v3

    cmp-long v1, v1, v3

    if-gtz v1, :cond_1f

    return-wide v3

    .line 420
    :cond_1f
    invoke-direct {p0, p1, p2, v0}, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;->getLooseSizeFromSelfOrAlternate(Lorg/eclipse/jgit/internal/storage/file/WindowCursor;Lorg/eclipse/jgit/lib/AnyObjectId;Ljava/util/Set;)J

    move-result-wide p1

    return-wide p1
.end method

.method private getPackedSizeFromSelfOrAlternate(Lorg/eclipse/jgit/internal/storage/file/WindowCursor;Lorg/eclipse/jgit/lib/AnyObjectId;Ljava/util/Set;)J
    .registers 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/internal/storage/file/WindowCursor;",
            "Lorg/eclipse/jgit/lib/AnyObjectId;",
            "Ljava/util/Set<",
            "Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory$AlternateHandle$Id;",
            ">;)J"
        }
    .end annotation

    .line 425
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;->packed:Lorg/eclipse/jgit/internal/storage/file/PackDirectory;

    invoke-virtual {v0, p1, p2}, Lorg/eclipse/jgit/internal/storage/file/PackDirectory;->getSize(Lorg/eclipse/jgit/internal/storage/file/WindowCursor;Lorg/eclipse/jgit/lib/AnyObjectId;)J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v4, v2, v0

    if-gtz v4, :cond_d

    return-wide v0

    .line 429
    :cond_d
    invoke-virtual {p0, p3}, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;->addMe(Ljava/util/Set;)Ljava/util/Set;

    move-result-object p3

    .line 430
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;->myAlternates()[Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory$AlternateHandle;

    move-result-object v0

    array-length v1, v0

    const/4 v4, 0x0

    :goto_17
    if-lt v4, v1, :cond_1c

    const-wide/16 p1, -0x1

    return-wide p1

    :cond_1c
    aget-object v5, v0, v4

    .line 431
    invoke-virtual {v5}, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory$AlternateHandle;->getId()Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory$AlternateHandle$Id;

    move-result-object v6

    invoke-interface {p3, v6}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_33

    .line 432
    iget-object v5, v5, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory$AlternateHandle;->db:Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;

    invoke-direct {v5, p1, p2, p3}, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;->getPackedSizeFromSelfOrAlternate(Lorg/eclipse/jgit/internal/storage/file/WindowCursor;Lorg/eclipse/jgit/lib/AnyObjectId;Ljava/util/Set;)J

    move-result-wide v5

    cmp-long v7, v2, v5

    if-gtz v7, :cond_33

    return-wide v5

    :cond_33
    add-int/lit8 v4, v4, 0x1

    goto :goto_17
.end method

.method private hasLooseInSelfOrAlternate(Lorg/eclipse/jgit/lib/AnyObjectId;Ljava/util/Set;)Z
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

    .line 283
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;->loose:Lorg/eclipse/jgit/internal/storage/file/LooseObjects;

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/internal/storage/file/LooseObjects;->has(Lorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_a

    return v1

    .line 286
    :cond_a
    invoke-virtual {p0, p2}, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;->addMe(Ljava/util/Set;)Ljava/util/Set;

    move-result-object p2

    .line 287
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;->myAlternates()[Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory$AlternateHandle;

    move-result-object v0

    array-length v2, v0

    const/4 v3, 0x0

    move v4, v3

    :goto_15
    if-lt v4, v2, :cond_18

    return v3

    :cond_18
    aget-object v5, v0, v4

    .line 288
    invoke-virtual {v5}, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory$AlternateHandle;->getId()Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory$AlternateHandle$Id;

    move-result-object v6

    invoke-interface {p2, v6}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_2d

    .line 289
    iget-object v5, v5, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory$AlternateHandle;->db:Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;

    invoke-direct {v5, p1, p2}, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;->hasLooseInSelfOrAlternate(Lorg/eclipse/jgit/lib/AnyObjectId;Ljava/util/Set;)Z

    move-result v5

    if-eqz v5, :cond_2d

    return v1

    :cond_2d
    add-int/lit8 v4, v4, 0x1

    goto :goto_15
.end method

.method private hasPackedInSelfOrAlternate(Lorg/eclipse/jgit/lib/AnyObjectId;Ljava/util/Set;)Z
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

    .line 267
    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;->hasPackedObject(Lorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_8

    return v1

    .line 270
    :cond_8
    invoke-virtual {p0, p2}, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;->addMe(Ljava/util/Set;)Ljava/util/Set;

    move-result-object p2

    .line 271
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;->myAlternates()[Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory$AlternateHandle;

    move-result-object v0

    array-length v2, v0

    const/4 v3, 0x0

    move v4, v3

    :goto_13
    if-lt v4, v2, :cond_16

    return v3

    :cond_16
    aget-object v5, v0, v4

    .line 272
    invoke-virtual {v5}, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory$AlternateHandle;->getId()Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory$AlternateHandle$Id;

    move-result-object v6

    invoke-interface {p2, v6}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_2b

    .line 273
    iget-object v5, v5, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory$AlternateHandle;->db:Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;

    invoke-direct {v5, p1, p2}, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;->hasPackedInSelfOrAlternate(Lorg/eclipse/jgit/lib/AnyObjectId;Ljava/util/Set;)Z

    move-result v5

    if-eqz v5, :cond_2b

    return v1

    :cond_2b
    add-int/lit8 v4, v4, 0x1

    goto :goto_13
.end method

.method private hasPackedOrLooseInSelfOrAlternate(Lorg/eclipse/jgit/lib/AnyObjectId;)Z
    .registers 4

    const/4 v0, 0x0

    .line 261
    invoke-direct {p0, p1, v0}, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;->hasPackedInSelfOrAlternate(Lorg/eclipse/jgit/lib/AnyObjectId;Ljava/util/Set;)Z

    move-result v1

    if-nez v1, :cond_f

    .line 262
    invoke-direct {p0, p1, v0}, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;->hasLooseInSelfOrAlternate(Lorg/eclipse/jgit/lib/AnyObjectId;Ljava/util/Set;)Z

    move-result p1

    if-nez p1, :cond_f

    const/4 p1, 0x0

    return p1

    :cond_f
    const/4 p1, 0x1

    return p1
.end method

.method private loadAlternates()[Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory$AlternateHandle;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 618
    new-instance v0, Ljava/util/ArrayList;

    const/4 v1, 0x4

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    const/4 v1, 0x0

    .line 619
    :try_start_7
    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;->alternatesFile:Ljava/io/File;

    invoke-static {v2}, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;->open(Ljava/io/File;)Ljava/io/BufferedReader;

    move-result-object v2
    :try_end_d
    .catchall {:try_start_7 .. :try_end_d} :catchall_32

    .line 621
    :goto_d
    :try_start_d
    invoke-virtual {v2}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v3
    :try_end_11
    .catchall {:try_start_d .. :try_end_11} :catchall_2a

    if-nez v3, :cond_22

    if-eqz v2, :cond_18

    .line 624
    :try_start_15
    invoke-virtual {v2}, Ljava/io/BufferedReader;->close()V
    :try_end_18
    .catchall {:try_start_15 .. :try_end_18} :catchall_32

    :cond_18
    const/4 v1, 0x0

    new-array v1, v1, [Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory$AlternateHandle;

    .line 625
    invoke-interface {v0, v1}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory$AlternateHandle;

    return-object v0

    .line 622
    :cond_22
    :try_start_22
    invoke-direct {p0, v3}, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;->openAlternate(Ljava/lang/String;)Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory$AlternateHandle;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_29
    .catchall {:try_start_22 .. :try_end_29} :catchall_2a

    goto :goto_d

    :catchall_2a
    move-exception v0

    move-object v1, v0

    if-eqz v2, :cond_31

    .line 624
    :try_start_2e
    invoke-virtual {v2}, Ljava/io/BufferedReader;->close()V

    :cond_31
    throw v1
    :try_end_32
    .catchall {:try_start_2e .. :try_end_32} :catchall_32

    :catchall_32
    move-exception v0

    if-eqz v1, :cond_3b

    if-eq v1, v0, :cond_3a

    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_3a
    move-object v0, v1

    :cond_3b
    throw v0
.end method

.method private static open(Ljava/io/File;)Ljava/io/BufferedReader;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/io/FileNotFoundException;
        }
    .end annotation

    .line 630
    invoke-virtual {p0}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object p0

    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-static {p0, v0}, Ljava/nio/file/Files;->newBufferedReader(Ljava/nio/file/Path;Ljava/nio/charset/Charset;)Ljava/io/BufferedReader;

    move-result-object p0

    return-object p0
.end method

.method private openAlternate(Ljava/io/File;)Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory$AlternateHandle;
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 640
    invoke-virtual {p1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v0

    .line 641
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;->fs:Lorg/eclipse/jgit/util/FS;

    invoke-static {v0, v1}, Lorg/eclipse/jgit/lib/RepositoryCache$FileKey;->isGitRepository(Ljava/io/File;Lorg/eclipse/jgit/util/FS;)Z

    move-result v1

    if-eqz v1, :cond_1e

    .line 642
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;->fs:Lorg/eclipse/jgit/util/FS;

    invoke-static {v0, p1}, Lorg/eclipse/jgit/lib/RepositoryCache$FileKey;->exact(Ljava/io/File;Lorg/eclipse/jgit/util/FS;)Lorg/eclipse/jgit/lib/RepositoryCache$FileKey;

    move-result-object p1

    .line 643
    invoke-static {p1}, Lorg/eclipse/jgit/lib/RepositoryCache;->open(Lorg/eclipse/jgit/lib/RepositoryCache$Key;)Lorg/eclipse/jgit/lib/Repository;

    move-result-object p1

    check-cast p1, Lorg/eclipse/jgit/internal/storage/file/FileRepository;

    .line 644
    new-instance v0, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory$AlternateRepository;

    invoke-direct {v0, p1}, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory$AlternateRepository;-><init>(Lorg/eclipse/jgit/internal/storage/file/FileRepository;)V

    return-object v0

    .line 647
    :cond_1e
    new-instance v0, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;

    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;->config:Lorg/eclipse/jgit/lib/Config;

    const/4 v4, 0x0

    iget-object v5, p0, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;->fs:Lorg/eclipse/jgit/util/FS;

    const/4 v6, 0x0

    move-object v1, v0

    move-object v3, p1

    invoke-direct/range {v1 .. v6}, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;-><init>(Lorg/eclipse/jgit/lib/Config;Ljava/io/File;[Ljava/io/File;Lorg/eclipse/jgit/util/FS;Ljava/io/File;)V

    .line 648
    new-instance p1, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory$AlternateHandle;

    invoke-direct {p1, v0}, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory$AlternateHandle;-><init>(Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;)V

    return-object p1
.end method

.method private openAlternate(Ljava/lang/String;)Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory$AlternateHandle;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 635
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;->fs:Lorg/eclipse/jgit/util/FS;

    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;->objects:Ljava/io/File;

    invoke-virtual {v0, v1, p1}, Lorg/eclipse/jgit/util/FS;->resolve(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object p1

    .line 636
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;->openAlternate(Ljava/io/File;)Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory$AlternateHandle;

    move-result-object p1

    return-object p1
.end method

.method private openLooseFromSelfOrAlternate(Lorg/eclipse/jgit/internal/storage/file/WindowCursor;Lorg/eclipse/jgit/lib/AnyObjectId;Ljava/util/Set;)Lorg/eclipse/jgit/lib/ObjectLoader;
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

    .line 373
    invoke-virtual {p0, p1, p2}, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;->openLooseObject(Lorg/eclipse/jgit/internal/storage/file/WindowCursor;Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/lib/ObjectLoader;

    move-result-object v0

    if-eqz v0, :cond_7

    return-object v0

    .line 377
    :cond_7
    invoke-virtual {p0, p3}, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;->addMe(Ljava/util/Set;)Ljava/util/Set;

    move-result-object p3

    .line 378
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;->myAlternates()[Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory$AlternateHandle;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_11
    if-lt v2, v1, :cond_15

    const/4 p1, 0x0

    return-object p1

    :cond_15
    aget-object v3, v0, v2

    .line 379
    invoke-virtual {v3}, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory$AlternateHandle;->getId()Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory$AlternateHandle$Id;

    move-result-object v4

    invoke-interface {p3, v4}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_2a

    .line 380
    iget-object v3, v3, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory$AlternateHandle;->db:Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;

    invoke-direct {v3, p1, p2, p3}, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;->openLooseFromSelfOrAlternate(Lorg/eclipse/jgit/internal/storage/file/WindowCursor;Lorg/eclipse/jgit/lib/AnyObjectId;Ljava/util/Set;)Lorg/eclipse/jgit/lib/ObjectLoader;

    move-result-object v3

    if-eqz v3, :cond_2a

    return-object v3

    :cond_2a
    add-int/lit8 v2, v2, 0x1

    goto :goto_11
.end method

.method private openObjectWithoutRestoring(Lorg/eclipse/jgit/internal/storage/file/WindowCursor;Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/lib/ObjectLoader;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 339
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;->loose:Lorg/eclipse/jgit/internal/storage/file/LooseObjects;

    invoke-virtual {v0, p2}, Lorg/eclipse/jgit/internal/storage/file/LooseObjects;->hasCached(Lorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result v0

    if-eqz v0, :cond_f

    .line 340
    invoke-virtual {p0, p1, p2}, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;->openLooseObject(Lorg/eclipse/jgit/internal/storage/file/WindowCursor;Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/lib/ObjectLoader;

    move-result-object v0

    if-eqz v0, :cond_f

    return-object v0

    :cond_f
    const/4 v0, 0x0

    .line 345
    invoke-direct {p0, p1, p2, v0}, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;->openPackedFromSelfOrAlternate(Lorg/eclipse/jgit/internal/storage/file/WindowCursor;Lorg/eclipse/jgit/lib/AnyObjectId;Ljava/util/Set;)Lorg/eclipse/jgit/lib/ObjectLoader;

    move-result-object v1

    if-eqz v1, :cond_17

    return-object v1

    .line 349
    :cond_17
    invoke-direct {p0, p1, p2, v0}, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;->openLooseFromSelfOrAlternate(Lorg/eclipse/jgit/internal/storage/file/WindowCursor;Lorg/eclipse/jgit/lib/AnyObjectId;Ljava/util/Set;)Lorg/eclipse/jgit/lib/ObjectLoader;

    move-result-object p1

    return-object p1
.end method

.method private openPackedFromSelfOrAlternate(Lorg/eclipse/jgit/internal/storage/file/WindowCursor;Lorg/eclipse/jgit/lib/AnyObjectId;Ljava/util/Set;)Lorg/eclipse/jgit/lib/ObjectLoader;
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

    .line 354
    invoke-virtual {p0, p1, p2}, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;->openPackedObject(Lorg/eclipse/jgit/internal/storage/file/WindowCursor;Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/lib/ObjectLoader;

    move-result-object v0

    if-eqz v0, :cond_7

    return-object v0

    .line 358
    :cond_7
    invoke-virtual {p0, p3}, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;->addMe(Ljava/util/Set;)Ljava/util/Set;

    move-result-object p3

    .line 359
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;->myAlternates()[Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory$AlternateHandle;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_11
    if-lt v2, v1, :cond_15

    const/4 p1, 0x0

    return-object p1

    :cond_15
    aget-object v3, v0, v2

    .line 360
    invoke-virtual {v3}, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory$AlternateHandle;->getId()Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory$AlternateHandle$Id;

    move-result-object v4

    invoke-interface {p3, v4}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_2a

    .line 361
    iget-object v3, v3, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory$AlternateHandle;->db:Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;

    invoke-direct {v3, p1, p2, p3}, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;->openPackedFromSelfOrAlternate(Lorg/eclipse/jgit/internal/storage/file/WindowCursor;Lorg/eclipse/jgit/lib/AnyObjectId;Ljava/util/Set;)Lorg/eclipse/jgit/lib/ObjectLoader;

    move-result-object v3

    if-eqz v3, :cond_2a

    return-object v3

    :cond_2a
    add-int/lit8 v2, v2, 0x1

    goto :goto_11
.end method

.method private resolve(Ljava/util/Set;Lorg/eclipse/jgit/lib/AbbreviatedObjectId;Ljava/util/Set;)V
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Lorg/eclipse/jgit/lib/ObjectId;",
            ">;",
            "Lorg/eclipse/jgit/lib/AbbreviatedObjectId;",
            "Ljava/util/Set<",
            "Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory$AlternateHandle$Id;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 310
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;->packed:Lorg/eclipse/jgit/internal/storage/file/PackDirectory;

    const/16 v1, 0x100

    invoke-virtual {v0, p1, p2, v1}, Lorg/eclipse/jgit/internal/storage/file/PackDirectory;->resolve(Ljava/util/Set;Lorg/eclipse/jgit/lib/AbbreviatedObjectId;I)Z

    move-result v0

    if-nez v0, :cond_b

    return-void

    .line 313
    :cond_b
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;->loose:Lorg/eclipse/jgit/internal/storage/file/LooseObjects;

    invoke-virtual {v0, p1, p2, v1}, Lorg/eclipse/jgit/internal/storage/file/LooseObjects;->resolve(Ljava/util/Set;Lorg/eclipse/jgit/lib/AbbreviatedObjectId;I)Z

    move-result v0

    if-nez v0, :cond_14

    return-void

    .line 316
    :cond_14
    invoke-virtual {p0, p3}, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;->addMe(Ljava/util/Set;)Ljava/util/Set;

    move-result-object p3

    .line 317
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;->myAlternates()[Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory$AlternateHandle;

    move-result-object v0

    array-length v2, v0

    const/4 v3, 0x0

    :goto_1e
    if-lt v3, v2, :cond_21

    return-void

    :cond_21
    aget-object v4, v0, v3

    .line 318
    invoke-virtual {v4}, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory$AlternateHandle;->getId()Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory$AlternateHandle$Id;

    move-result-object v5

    invoke-interface {p3, v5}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_39

    .line 319
    iget-object v4, v4, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory$AlternateHandle;->db:Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;

    invoke-direct {v4, p1, p2, p3}, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;->resolve(Ljava/util/Set;Lorg/eclipse/jgit/lib/AbbreviatedObjectId;Ljava/util/Set;)V

    .line 320
    invoke-interface {p1}, Ljava/util/Set;->size()I

    move-result v4

    if-le v4, v1, :cond_39

    return-void

    :cond_39
    add-int/lit8 v3, v3, 0x1

    goto :goto_1e
.end method

.method private restore(Lorg/eclipse/jgit/internal/storage/file/PackFile;)Z
    .registers 3

    .line 513
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;->packed:Lorg/eclipse/jgit/internal/storage/file/PackDirectory;

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/file/PackDirectory;->getDirectory()Ljava/io/File;

    move-result-object v0

    invoke-virtual {p1, v0}, Lorg/eclipse/jgit/internal/storage/file/PackFile;->createForDirectory(Ljava/io/File;)Lorg/eclipse/jgit/internal/storage/file/PackFile;

    move-result-object v0

    .line 515
    :try_start_a
    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/file/PackFile;->toPath()Ljava/nio/file/Path;

    move-result-object v0

    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/file/PackFile;->toPath()Ljava/nio/file/Path;

    move-result-object p1

    invoke-static {v0, p1}, Ljava/nio/file/Files;->createLink(Ljava/nio/file/Path;Ljava/nio/file/Path;)Ljava/nio/file/Path;
    :try_end_15
    .catch Ljava/io/IOException; {:try_start_a .. :try_end_15} :catch_17

    const/4 p1, 0x1

    return p1

    :catch_17
    const/4 p1, 0x0

    return p1
.end method

.method private restoreFromSelf(Lorg/eclipse/jgit/lib/AnyObjectId;)Z
    .registers 7

    .line 495
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;->preserved:Lorg/eclipse/jgit/internal/storage/file/PackDirectory;

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/internal/storage/file/PackDirectory;->getPack(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/internal/storage/file/Pack;

    move-result-object p1

    const/4 v0, 0x0

    if-nez p1, :cond_a

    return v0

    .line 499
    :cond_a
    new-instance v1, Lorg/eclipse/jgit/internal/storage/file/PackFile;

    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/file/Pack;->getPackFile()Lorg/eclipse/jgit/internal/storage/file/PackFile;

    move-result-object p1

    invoke-direct {v1, p1}, Lorg/eclipse/jgit/internal/storage/file/PackFile;-><init>(Ljava/io/File;)V

    .line 502
    invoke-static {}, Lorg/eclipse/jgit/internal/storage/pack/PackExt;->values()[Lorg/eclipse/jgit/internal/storage/pack/PackExt;

    move-result-object p1

    array-length v2, p1

    :goto_18
    if-lt v0, v2, :cond_25

    .line 507
    sget-object p1, Lorg/eclipse/jgit/internal/storage/pack/PackExt;->INDEX:Lorg/eclipse/jgit/internal/storage/pack/PackExt;

    invoke-virtual {v1, p1}, Lorg/eclipse/jgit/internal/storage/file/PackFile;->create(Lorg/eclipse/jgit/internal/storage/pack/PackExt;)Lorg/eclipse/jgit/internal/storage/file/PackFile;

    move-result-object p1

    invoke-direct {p0, p1}, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;->restore(Lorg/eclipse/jgit/internal/storage/file/PackFile;)Z

    const/4 p1, 0x1

    return p1

    .line 502
    :cond_25
    aget-object v3, p1, v0

    .line 503
    sget-object v4, Lorg/eclipse/jgit/internal/storage/pack/PackExt;->INDEX:Lorg/eclipse/jgit/internal/storage/pack/PackExt;

    invoke-virtual {v4, v3}, Lorg/eclipse/jgit/internal/storage/pack/PackExt;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_36

    .line 504
    invoke-virtual {v1, v3}, Lorg/eclipse/jgit/internal/storage/file/PackFile;->create(Lorg/eclipse/jgit/internal/storage/pack/PackExt;)Lorg/eclipse/jgit/internal/storage/file/PackFile;

    move-result-object v3

    invoke-direct {p0, v3}, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;->restore(Lorg/eclipse/jgit/internal/storage/file/PackFile;)Z

    :cond_36
    add-int/lit8 v0, v0, 0x1

    goto :goto_18
.end method

.method private restoreFromSelfOrAlternate(Lorg/eclipse/jgit/lib/AnyObjectId;Ljava/util/Set;)Z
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

    .line 479
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;->restoreFromSelf(Lorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_8

    return v1

    .line 483
    :cond_8
    invoke-virtual {p0, p2}, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;->addMe(Ljava/util/Set;)Ljava/util/Set;

    move-result-object p2

    .line 484
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;->myAlternates()[Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory$AlternateHandle;

    move-result-object v0

    array-length v2, v0

    const/4 v3, 0x0

    move v4, v3

    :goto_13
    if-lt v4, v2, :cond_16

    return v3

    :cond_16
    aget-object v5, v0, v4

    .line 485
    invoke-virtual {v5}, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory$AlternateHandle;->getId()Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory$AlternateHandle$Id;

    move-result-object v6

    invoke-interface {p2, v6}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_2b

    .line 486
    iget-object v5, v5, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory$AlternateHandle;->db:Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;

    invoke-direct {v5, p1, p2}, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;->restoreFromSelfOrAlternate(Lorg/eclipse/jgit/lib/AnyObjectId;Ljava/util/Set;)Z

    move-result v5

    if-eqz v5, :cond_2b

    return v1

    :cond_2b
    add-int/lit8 v4, v4, 0x1

    goto :goto_13
.end method

.method private selectObjectRepresentation(Lorg/eclipse/jgit/internal/storage/pack/PackWriter;Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;Lorg/eclipse/jgit/internal/storage/file/WindowCursor;Ljava/util/Set;)V
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/internal/storage/pack/PackWriter;",
            "Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;",
            "Lorg/eclipse/jgit/internal/storage/file/WindowCursor;",
            "Ljava/util/Set<",
            "Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory$AlternateHandle$Id;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 467
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;->packed:Lorg/eclipse/jgit/internal/storage/file/PackDirectory;

    invoke-virtual {v0, p1, p2, p3}, Lorg/eclipse/jgit/internal/storage/file/PackDirectory;->selectRepresentation(Lorg/eclipse/jgit/internal/storage/pack/PackWriter;Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;Lorg/eclipse/jgit/internal/storage/file/WindowCursor;)V

    .line 469
    invoke-virtual {p0, p4}, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;->addMe(Ljava/util/Set;)Ljava/util/Set;

    move-result-object p4

    .line 470
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;->myAlternates()[Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory$AlternateHandle;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_f
    if-lt v2, v1, :cond_12

    return-void

    :cond_12
    aget-object v3, v0, v2

    .line 471
    invoke-virtual {v3}, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory$AlternateHandle;->getId()Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory$AlternateHandle$Id;

    move-result-object v4

    invoke-interface {p4, v4}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_23

    .line 472
    iget-object v3, v3, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory$AlternateHandle;->db:Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;

    invoke-direct {v3, p1, p2, p3, p4}, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;->selectObjectRepresentation(Lorg/eclipse/jgit/internal/storage/pack/PackWriter;Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;Lorg/eclipse/jgit/internal/storage/file/WindowCursor;Ljava/util/Set;)V

    :cond_23
    add-int/lit8 v2, v2, 0x1

    goto :goto_f
.end method


# virtual methods
.method addMe(Ljava/util/Set;)Ljava/util/Set;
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

    if-nez p1, :cond_7

    .line 611
    new-instance p1, Ljava/util/HashSet;

    invoke-direct {p1}, Ljava/util/HashSet;-><init>()V

    .line 613
    :cond_7
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;->handle:Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory$AlternateHandle;

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory$AlternateHandle;->getId()Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory$AlternateHandle$Id;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    return-object p1
.end method

.method public close()V
    .registers 5

    .line 197
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;->loose:Lorg/eclipse/jgit/internal/storage/file/LooseObjects;

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/file/LooseObjects;->close()V

    .line 199
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;->packed:Lorg/eclipse/jgit/internal/storage/file/PackDirectory;

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/file/PackDirectory;->close()V

    .line 202
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;->alternates:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory$AlternateHandle;

    if-eqz v0, :cond_2a

    .line 203
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;->alternates:Ljava/util/concurrent/atomic/AtomicReference;

    const/4 v2, 0x0

    invoke-static {v1, v0, v2}, Landroidx/lifecycle/LifecycleKt$$ExternalSyntheticBackportWithForwarding0;->m(Ljava/util/concurrent/atomic/AtomicReference;Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2a

    .line 204
    array-length v1, v0

    const/4 v2, 0x0

    :goto_1f
    if-lt v2, v1, :cond_22

    goto :goto_2a

    :cond_22
    aget-object v3, v0, v2

    .line 205
    invoke-virtual {v3}, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory$AlternateHandle;->close()V

    add-int/lit8 v2, v2, 0x1

    goto :goto_1f

    :cond_2a
    :goto_2a
    return-void
.end method

.method closeAllPackHandles(Ljava/io/File;)V
    .registers 6

    .line 581
    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_32

    .line 582
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;->packed:Lorg/eclipse/jgit/internal/storage/file/PackDirectory;

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/file/PackDirectory;->getPacks()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_10
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_17

    goto :goto_32

    :cond_17
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/eclipse/jgit/internal/storage/file/Pack;

    .line 583
    invoke-virtual {p1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1}, Lorg/eclipse/jgit/internal/storage/file/Pack;->getPackFile()Lorg/eclipse/jgit/internal/storage/file/PackFile;

    move-result-object v3

    invoke-virtual {v3}, Lorg/eclipse/jgit/internal/storage/file/PackFile;->getPath()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_10

    .line 584
    invoke-virtual {v1}, Lorg/eclipse/jgit/internal/storage/file/Pack;->close()V

    :cond_32
    :goto_32
    return-void
.end method

.method public create()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 173
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;->loose:Lorg/eclipse/jgit/internal/storage/file/LooseObjects;

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/file/LooseObjects;->create()V

    .line 174
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;->infoDirectory:Ljava/io/File;

    invoke-static {v0}, Lorg/eclipse/jgit/util/FileUtils;->mkdir(Ljava/io/File;)V

    .line 175
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;->packed:Lorg/eclipse/jgit/internal/storage/file/PackDirectory;

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/file/PackDirectory;->create()V

    return-void
.end method

.method public exists()Z
    .registers 3

    .line 167
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;->fs:Lorg/eclipse/jgit/util/FS;

    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;->objects:Ljava/io/File;

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/util/FS;->exists(Ljava/io/File;)Z

    move-result v0

    return v0
.end method

.method public fileFor(Lorg/eclipse/jgit/lib/AnyObjectId;)Ljava/io/File;
    .registers 3

    .line 656
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;->loose:Lorg/eclipse/jgit/internal/storage/file/LooseObjects;

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/internal/storage/file/LooseObjects;->fileFor(Lorg/eclipse/jgit/lib/AnyObjectId;)Ljava/io/File;

    move-result-object p1

    return-object p1
.end method

.method getAlternateId()Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory$AlternateHandle$Id;
    .registers 3

    .line 732
    new-instance v0, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory$AlternateHandle$Id;

    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;->objects:Ljava/io/File;

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory$AlternateHandle$Id;-><init>(Ljava/io/File;)V

    return-object v0
.end method

.method getConfig()Lorg/eclipse/jgit/lib/Config;
    .registers 2

    .line 540
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;->config:Lorg/eclipse/jgit/lib/Config;

    return-object v0
.end method

.method public final getDirectory()Ljava/io/File;
    .registers 2

    .line 143
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;->loose:Lorg/eclipse/jgit/internal/storage/file/LooseObjects;

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/file/LooseObjects;->getDirectory()Ljava/io/File;

    move-result-object v0

    return-object v0
.end method

.method getFS()Lorg/eclipse/jgit/util/FS;
    .registers 2

    .line 545
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;->fs:Lorg/eclipse/jgit/util/FS;

    return-object v0
.end method

.method getObjectSize(Lorg/eclipse/jgit/internal/storage/file/WindowCursor;Lorg/eclipse/jgit/lib/AnyObjectId;)J
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 401
    invoke-direct {p0, p1, p2}, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;->getObjectSizeWithoutRestoring(Lorg/eclipse/jgit/internal/storage/file/WindowCursor;Lorg/eclipse/jgit/lib/AnyObjectId;)J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v2, v2, v0

    if-lez v2, :cond_15

    const/4 v2, 0x0

    .line 402
    invoke-direct {p0, p2, v2}, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;->restoreFromSelfOrAlternate(Lorg/eclipse/jgit/lib/AnyObjectId;Ljava/util/Set;)Z

    move-result v2

    if-eqz v2, :cond_15

    .line 403
    invoke-direct {p0, p1, p2}, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;->getObjectSizeWithoutRestoring(Lorg/eclipse/jgit/internal/storage/file/WindowCursor;Lorg/eclipse/jgit/lib/AnyObjectId;)J

    move-result-wide v0

    :cond_15
    return-wide v0
.end method

.method public final getPackDirectory()Ljava/io/File;
    .registers 2

    .line 152
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;->packed:Lorg/eclipse/jgit/internal/storage/file/PackDirectory;

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/file/PackDirectory;->getDirectory()Ljava/io/File;

    move-result-object v0

    return-object v0
.end method

.method public getPacks()Ljava/util/Collection;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Collection<",
            "Lorg/eclipse/jgit/internal/storage/file/Pack;",
            ">;"
        }
    .end annotation

    .line 212
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;->packed:Lorg/eclipse/jgit/internal/storage/file/PackDirectory;

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/file/PackDirectory;->getPacks()Ljava/util/Collection;

    move-result-object v0

    return-object v0
.end method

.method public final getPreservedDirectory()Ljava/io/File;
    .registers 2

    .line 161
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;->preserved:Lorg/eclipse/jgit/internal/storage/file/PackDirectory;

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/file/PackDirectory;->getDirectory()Ljava/io/File;

    move-result-object v0

    return-object v0
.end method

.method getShallowCommits()Ljava/util/Set;
    .registers 8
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

    .line 550
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;->shallowFile:Ljava/io/File;

    if-eqz v0, :cond_6e

    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v0

    if-nez v0, :cond_b

    goto :goto_6e

    .line 553
    :cond_b
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;->shallowFileSnapshot:Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;

    if-eqz v0, :cond_17

    .line 554
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;->shallowFile:Ljava/io/File;

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;->isModified(Ljava/io/File;)Z

    move-result v0

    if-eqz v0, :cond_38

    .line 555
    :cond_17
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;->shallowCommitsIds:Ljava/util/Set;

    const/4 v0, 0x0

    .line 557
    :try_start_1f
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;->shallowFile:Ljava/io/File;

    invoke-static {v1}, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;->open(Ljava/io/File;)Ljava/io/BufferedReader;

    move-result-object v1
    :try_end_25
    .catchall {:try_start_1f .. :try_end_25} :catchall_63

    .line 559
    :goto_25
    :try_start_25
    invoke-virtual {v1}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v2
    :try_end_29
    .catchall {:try_start_25 .. :try_end_29} :catchall_5c

    if-nez v2, :cond_3b

    if-eqz v1, :cond_30

    .line 568
    :try_start_2d
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V
    :try_end_30
    .catchall {:try_start_2d .. :try_end_30} :catchall_63

    .line 570
    :cond_30
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;->shallowFile:Ljava/io/File;

    invoke-static {v0}, Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;->save(Ljava/io/File;)Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;

    move-result-object v0

    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;->shallowFileSnapshot:Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;

    .line 573
    :cond_38
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;->shallowCommitsIds:Ljava/util/Set;

    return-object v0

    .line 561
    :cond_3b
    :try_start_3b
    iget-object v3, p0, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;->shallowCommitsIds:Ljava/util/Set;

    invoke-static {v2}, Lorg/eclipse/jgit/lib/ObjectId;->fromString(Ljava/lang/String;)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z
    :try_end_44
    .catch Ljava/lang/IllegalArgumentException; {:try_start_3b .. :try_end_44} :catch_45
    .catchall {:try_start_3b .. :try_end_44} :catchall_5c

    goto :goto_25

    :catch_45
    move-exception v0

    .line 563
    :try_start_46
    new-instance v3, Ljava/io/IOException;

    .line 564
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v4

    iget-object v4, v4, Lorg/eclipse/jgit/internal/JGitText;->badShallowLine:Ljava/lang/String;

    const/4 v5, 0x1

    new-array v5, v5, [Ljava/lang/Object;

    const/4 v6, 0x0

    aput-object v2, v5, v6

    invoke-static {v4, v5}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    .line 563
    invoke-direct {v3, v2, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v3
    :try_end_5c
    .catchall {:try_start_46 .. :try_end_5c} :catchall_5c

    :catchall_5c
    move-exception v0

    if-eqz v1, :cond_62

    .line 568
    :try_start_5f
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V

    :cond_62
    throw v0
    :try_end_63
    .catchall {:try_start_5f .. :try_end_63} :catchall_63

    :catchall_63
    move-exception v1

    if-eqz v0, :cond_6c

    if-eq v0, v1, :cond_6d

    invoke-virtual {v0, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_6d

    :cond_6c
    move-object v0, v1

    :cond_6d
    :goto_6d
    throw v0

    .line 551
    :cond_6e
    :goto_6e
    invoke-static {}, Ljava/util/Collections;->emptySet()Ljava/util/Set;

    move-result-object v0

    return-object v0
.end method

.method public has(Lorg/eclipse/jgit/lib/AnyObjectId;)Z
    .registers 3

    .line 254
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;->loose:Lorg/eclipse/jgit/internal/storage/file/LooseObjects;

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/internal/storage/file/LooseObjects;->hasCached(Lorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result v0

    if-nez v0, :cond_1d

    .line 255
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;->hasPackedOrLooseInSelfOrAlternate(Lorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result v0

    if-nez v0, :cond_1d

    const/4 v0, 0x0

    .line 256
    invoke-direct {p0, p1, v0}, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;->restoreFromSelfOrAlternate(Lorg/eclipse/jgit/lib/AnyObjectId;Ljava/util/Set;)Z

    move-result v0

    if-eqz v0, :cond_1b

    .line 257
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;->hasPackedOrLooseInSelfOrAlternate(Lorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result p1

    if-nez p1, :cond_1d

    :cond_1b
    const/4 p1, 0x0

    return p1

    :cond_1d
    const/4 p1, 0x1

    return p1
.end method

.method hasPackedObject(Lorg/eclipse/jgit/lib/AnyObjectId;)Z
    .registers 3

    .line 298
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;->packed:Lorg/eclipse/jgit/internal/storage/file/PackDirectory;

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/internal/storage/file/PackDirectory;->has(Lorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result p1

    return p1
.end method

.method insertUnpackedObject(Ljava/io/File;Lorg/eclipse/jgit/lib/ObjectId;Z)Lorg/eclipse/jgit/internal/storage/file/FileObjectDatabase$InsertLooseObjectResult;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 527
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;->loose:Lorg/eclipse/jgit/internal/storage/file/LooseObjects;

    invoke-virtual {v0, p2}, Lorg/eclipse/jgit/internal/storage/file/LooseObjects;->hasCached(Lorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result v0

    const/4 v1, 0x2

    if-eqz v0, :cond_f

    .line 528
    invoke-static {p1, v1}, Lorg/eclipse/jgit/util/FileUtils;->delete(Ljava/io/File;I)V

    .line 529
    sget-object p1, Lorg/eclipse/jgit/internal/storage/file/FileObjectDatabase$InsertLooseObjectResult;->EXISTS_LOOSE:Lorg/eclipse/jgit/internal/storage/file/FileObjectDatabase$InsertLooseObjectResult;

    return-object p1

    :cond_f
    if-nez p3, :cond_1d

    .line 531
    invoke-virtual {p0, p2}, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;->has(Lorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result p3

    if-eqz p3, :cond_1d

    .line 532
    invoke-static {p1, v1}, Lorg/eclipse/jgit/util/FileUtils;->delete(Ljava/io/File;I)V

    .line 533
    sget-object p1, Lorg/eclipse/jgit/internal/storage/file/FileObjectDatabase$InsertLooseObjectResult;->EXISTS_PACKED:Lorg/eclipse/jgit/internal/storage/file/FileObjectDatabase$InsertLooseObjectResult;

    return-object p1

    .line 535
    :cond_1d
    iget-object p3, p0, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;->loose:Lorg/eclipse/jgit/internal/storage/file/LooseObjects;

    invoke-virtual {p3, p1, p2}, Lorg/eclipse/jgit/internal/storage/file/LooseObjects;->insert(Ljava/io/File;Lorg/eclipse/jgit/lib/ObjectId;)Lorg/eclipse/jgit/internal/storage/file/FileObjectDatabase$InsertLooseObjectResult;

    move-result-object p1

    return-object p1
.end method

.method myAlternates()[Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory$AlternateHandle;
    .registers 4

    .line 592
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;->alternates:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory$AlternateHandle;

    if-nez v0, :cond_29

    .line 594
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;->alternates:Ljava/util/concurrent/atomic/AtomicReference;

    monitor-enter v1

    .line 595
    :try_start_d
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;->alternates:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory$AlternateHandle;
    :try_end_15
    .catchall {:try_start_d .. :try_end_15} :catchall_26

    if-nez v0, :cond_24

    .line 598
    :try_start_17
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;->loadAlternates()[Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory$AlternateHandle;

    move-result-object v0
    :try_end_1b
    .catch Ljava/io/IOException; {:try_start_17 .. :try_end_1b} :catch_1c
    .catchall {:try_start_17 .. :try_end_1b} :catchall_26

    goto :goto_1f

    :catch_1c
    const/4 v0, 0x0

    :try_start_1d
    new-array v0, v0, [Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory$AlternateHandle;

    .line 602
    :goto_1f
    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;->alternates:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v2, v0}, Ljava/util/concurrent/atomic/AtomicReference;->set(Ljava/lang/Object;)V

    .line 594
    :cond_24
    monitor-exit v1

    goto :goto_29

    :catchall_26
    move-exception v0

    monitor-exit v1
    :try_end_28
    .catchall {:try_start_1d .. :try_end_28} :catchall_26

    throw v0

    :cond_29
    :goto_29
    return-object v0
.end method

.method public newCachedDatabase()Lorg/eclipse/jgit/lib/ObjectDatabase;
    .registers 2

    .line 724
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;->newCachedFileObjectDatabase()Lorg/eclipse/jgit/internal/storage/file/CachedObjectDirectory;

    move-result-object v0

    return-object v0
.end method

.method newCachedFileObjectDatabase()Lorg/eclipse/jgit/internal/storage/file/CachedObjectDirectory;
    .registers 2

    .line 728
    new-instance v0, Lorg/eclipse/jgit/internal/storage/file/CachedObjectDirectory;

    invoke-direct {v0, p0}, Lorg/eclipse/jgit/internal/storage/file/CachedObjectDirectory;-><init>(Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;)V

    return-object v0
.end method

.method public newInserter()Lorg/eclipse/jgit/internal/storage/file/ObjectDirectoryInserter;
    .registers 3

    .line 181
    new-instance v0, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectoryInserter;

    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;->config:Lorg/eclipse/jgit/lib/Config;

    invoke-direct {v0, p0, v1}, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectoryInserter;-><init>(Lorg/eclipse/jgit/internal/storage/file/FileObjectDatabase;Lorg/eclipse/jgit/lib/Config;)V

    return-object v0
.end method

.method public bridge synthetic newInserter()Lorg/eclipse/jgit/lib/ObjectInserter;
    .registers 2

    .line 1
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;->newInserter()Lorg/eclipse/jgit/internal/storage/file/ObjectDirectoryInserter;

    move-result-object v0

    return-object v0
.end method

.method public newPackInserter()Lorg/eclipse/jgit/internal/storage/file/PackInserter;
    .registers 2

    .line 191
    new-instance v0, Lorg/eclipse/jgit/internal/storage/file/PackInserter;

    invoke-direct {v0, p0}, Lorg/eclipse/jgit/internal/storage/file/PackInserter;-><init>(Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;)V

    return-object v0
.end method

.method public bridge synthetic newReader()Lorg/eclipse/jgit/lib/ObjectReader;
    .registers 2

    .line 1
    invoke-super {p0}, Lorg/eclipse/jgit/internal/storage/file/FileObjectDatabase;->newReader()Lorg/eclipse/jgit/lib/ObjectReader;

    move-result-object v0

    return-object v0
.end method

.method openLooseObject(Lorg/eclipse/jgit/internal/storage/file/WindowCursor;Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/lib/ObjectLoader;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 396
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;->loose:Lorg/eclipse/jgit/internal/storage/file/LooseObjects;

    invoke-virtual {v0, p1, p2}, Lorg/eclipse/jgit/internal/storage/file/LooseObjects;->open(Lorg/eclipse/jgit/internal/storage/file/WindowCursor;Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/lib/ObjectLoader;

    move-result-object p1

    return-object p1
.end method

.method openObject(Lorg/eclipse/jgit/internal/storage/file/WindowCursor;Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/lib/ObjectLoader;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 330
    invoke-direct {p0, p1, p2}, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;->openObjectWithoutRestoring(Lorg/eclipse/jgit/internal/storage/file/WindowCursor;Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/lib/ObjectLoader;

    move-result-object v0

    if-nez v0, :cond_11

    const/4 v1, 0x0

    .line 331
    invoke-direct {p0, p2, v1}, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;->restoreFromSelfOrAlternate(Lorg/eclipse/jgit/lib/AnyObjectId;Ljava/util/Set;)Z

    move-result v1

    if-eqz v1, :cond_11

    .line 332
    invoke-direct {p0, p1, p2}, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;->openObjectWithoutRestoring(Lorg/eclipse/jgit/internal/storage/file/WindowCursor;Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/lib/ObjectLoader;

    move-result-object v0

    :cond_11
    return-object v0
.end method

.method public openPack(Ljava/io/File;)Lorg/eclipse/jgit/internal/storage/file/Pack;
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    const/4 v1, 0x1

    .line 224
    :try_start_2
    new-instance v2, Lorg/eclipse/jgit/internal/storage/file/PackFile;

    invoke-direct {v2, p1}, Lorg/eclipse/jgit/internal/storage/file/PackFile;-><init>(Ljava/io/File;)V
    :try_end_7
    .catch Ljava/lang/IllegalArgumentException; {:try_start_2 .. :try_end_7} :catch_54

    .line 231
    invoke-virtual {v2}, Lorg/eclipse/jgit/internal/storage/file/PackFile;->getName()Ljava/lang/String;

    move-result-object v3

    .line 233
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v4

    const/16 v5, 0x32

    if-ne v4, v5, :cond_40

    const-string v4, "pack-"

    invoke-virtual {v3, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_40

    .line 234
    invoke-virtual {v2}, Lorg/eclipse/jgit/internal/storage/file/PackFile;->getPackExt()Lorg/eclipse/jgit/internal/storage/pack/PackExt;

    move-result-object v3

    sget-object v4, Lorg/eclipse/jgit/internal/storage/pack/PackExt;->PACK:Lorg/eclipse/jgit/internal/storage/pack/PackExt;

    invoke-virtual {v3, v4}, Lorg/eclipse/jgit/internal/storage/pack/PackExt;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_40

    .line 239
    sget-object v0, Lorg/eclipse/jgit/internal/storage/pack/PackExt;->BITMAP_INDEX:Lorg/eclipse/jgit/internal/storage/pack/PackExt;

    invoke-virtual {v2, v0}, Lorg/eclipse/jgit/internal/storage/file/PackFile;->create(Lorg/eclipse/jgit/internal/storage/pack/PackExt;)Lorg/eclipse/jgit/internal/storage/file/PackFile;

    move-result-object v0

    .line 240
    new-instance v1, Lorg/eclipse/jgit/internal/storage/file/Pack;

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/file/PackFile;->exists()Z

    move-result v2

    if-eqz v2, :cond_36

    goto :goto_37

    :cond_36
    const/4 v0, 0x0

    :goto_37
    invoke-direct {v1, p1, v0}, Lorg/eclipse/jgit/internal/storage/file/Pack;-><init>(Ljava/io/File;Lorg/eclipse/jgit/internal/storage/file/PackFile;)V

    .line 241
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;->packed:Lorg/eclipse/jgit/internal/storage/file/PackDirectory;

    invoke-virtual {p1, v1}, Lorg/eclipse/jgit/internal/storage/file/PackDirectory;->insert(Lorg/eclipse/jgit/internal/storage/file/Pack;)V

    return-object v1

    .line 235
    :cond_40
    new-instance v2, Ljava/io/IOException;

    .line 236
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v3

    iget-object v3, v3, Lorg/eclipse/jgit/internal/JGitText;->notAValidPack:Ljava/lang/String;

    new-array v1, v1, [Ljava/lang/Object;

    aput-object p1, v1, v0

    invoke-static {v3, v1}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 235
    invoke-direct {v2, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v2

    :catch_54
    move-exception v2

    .line 226
    new-instance v3, Ljava/io/IOException;

    .line 227
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v4

    iget-object v4, v4, Lorg/eclipse/jgit/internal/JGitText;->notAValidPack:Ljava/lang/String;

    new-array v1, v1, [Ljava/lang/Object;

    aput-object p1, v1, v0

    invoke-static {v4, v1}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 226
    invoke-direct {v3, p1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v3
.end method

.method openPackedObject(Lorg/eclipse/jgit/internal/storage/file/WindowCursor;Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/lib/ObjectLoader;
    .registers 4

    .line 390
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;->packed:Lorg/eclipse/jgit/internal/storage/file/PackDirectory;

    invoke-virtual {v0, p1, p2}, Lorg/eclipse/jgit/internal/storage/file/PackDirectory;->open(Lorg/eclipse/jgit/internal/storage/file/WindowCursor;Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/lib/ObjectLoader;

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

    const/4 v0, 0x0

    .line 304
    invoke-direct {p0, p1, p2, v0}, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;->resolve(Ljava/util/Set;Lorg/eclipse/jgit/lib/AbbreviatedObjectId;Ljava/util/Set;)V

    return-void
.end method

.method selectObjectRepresentation(Lorg/eclipse/jgit/internal/storage/pack/PackWriter;Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;Lorg/eclipse/jgit/internal/storage/file/WindowCursor;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 462
    invoke-direct {p0, p1, p2, p3, v0}, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;->selectObjectRepresentation(Lorg/eclipse/jgit/internal/storage/pack/PackWriter;Lorg/eclipse/jgit/internal/storage/pack/ObjectToPack;Lorg/eclipse/jgit/internal/storage/file/WindowCursor;Ljava/util/Set;)V

    return-void
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 248
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "ObjectDirectory["

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;->getDirectory()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class org.eclipse.jgit.internal.storage.file.ObjectDirectory.AlternateHandle (org.eclipse.jgit.internal.storage.file.ObjectDirectory$AlternateHandle)
.class Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory$AlternateHandle;
.super Ljava/lang/Object;
.source "ObjectDirectory.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "AlternateHandle"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory$AlternateHandle$Id;
    }
.end annotation


# instance fields
.field final db:Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;)V
    .registers 2

    .line 694
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 695
    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory$AlternateHandle;->db:Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;

    return-void
.end method


# virtual methods
.method close()V
    .registers 2

    .line 699
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory$AlternateHandle;->db:Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;->close()V

    return-void
.end method

.method public getId()Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory$AlternateHandle$Id;
    .registers 2

    .line 703
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory$AlternateHandle;->db:Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;->getAlternateId()Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory$AlternateHandle$Id;

    move-result-object v0

    return-object v0
.end method

###### Class org.eclipse.jgit.internal.storage.file.ObjectDirectory.AlternateHandle.Id (org.eclipse.jgit.internal.storage.file.ObjectDirectory$AlternateHandle$Id)
.class Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory$AlternateHandle$Id;
.super Ljava/lang/Object;
.source "ObjectDirectory.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory$AlternateHandle;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "Id"
.end annotation


# instance fields
.field alternateId:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/io/File;)V
    .registers 2

    .line 663
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 665
    :try_start_3
    invoke-virtual {p1}, Ljava/io/File;->getCanonicalPath()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory$AlternateHandle$Id;->alternateId:Ljava/lang/String;
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_9} :catch_a

    goto :goto_d

    :catch_a
    const/4 p1, 0x0

    .line 667
    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory$AlternateHandle$Id;->alternateId:Ljava/lang/String;

    :goto_d
    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 3

    if-ne p1, p0, :cond_4

    const/4 p1, 0x1

    return p1

    :cond_4
    if-eqz p1, :cond_16

    .line 676
    instance-of v0, p1, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory$AlternateHandle$Id;

    if-nez v0, :cond_b

    goto :goto_16

    .line 679
    :cond_b
    check-cast p1, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory$AlternateHandle$Id;

    .line 680
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory$AlternateHandle$Id;->alternateId:Ljava/lang/String;

    iget-object p1, p1, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory$AlternateHandle$Id;->alternateId:Ljava/lang/String;

    invoke-static {v0, p1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    return p1

    :cond_16
    :goto_16
    const/4 p1, 0x0

    return p1
.end method

.method public hashCode()I
    .registers 2

    .line 685
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory$AlternateHandle$Id;->alternateId:Ljava/lang/String;

    if-nez v0, :cond_6

    const/4 v0, 0x1

    return v0

    .line 688
    :cond_6
    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    return v0
.end method

###### Class org.eclipse.jgit.internal.storage.file.ObjectDirectory.AlternateRepository (org.eclipse.jgit.internal.storage.file.ObjectDirectory$AlternateRepository)
.class Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory$AlternateRepository;
.super Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory$AlternateHandle;
.source "ObjectDirectory.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "AlternateRepository"
.end annotation


# instance fields
.field final repository:Lorg/eclipse/jgit/internal/storage/file/FileRepository;


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/internal/storage/file/FileRepository;)V
    .registers 3

    .line 711
    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/file/FileRepository;->getObjectDatabase()Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;

    move-result-object v0

    invoke-direct {p0, v0}, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory$AlternateHandle;-><init>(Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;)V

    .line 712
    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory$AlternateRepository;->repository:Lorg/eclipse/jgit/internal/storage/file/FileRepository;

    return-void
.end method


# virtual methods
.method close()V
    .registers 2

    .line 717
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory$AlternateRepository;->repository:Lorg/eclipse/jgit/internal/storage/file/FileRepository;

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/file/FileRepository;->close()V

    return-void
.end method
