###### Class org.eclipse.jgit.internal.storage.file.FileReftableDatabase (org.eclipse.jgit.internal.storage.file.FileReftableDatabase)
.class public Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase;
.super Lorg/eclipse/jgit/lib/RefDatabase;
.source "FileReftableDatabase.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase$FileRefRename;,
        Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase$FileReftableBatchRefUpdate;,
        Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase$FileReftableRefUpdate;
    }
.end annotation


# instance fields
.field private final fileRepository:Lorg/eclipse/jgit/internal/storage/file/FileRepository;

.field private final reftableDatabase:Lorg/eclipse/jgit/internal/storage/reftable/ReftableDatabase;

.field private final reftableStack:Lorg/eclipse/jgit/internal/storage/file/FileReftableStack;


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/internal/storage/file/FileRepository;)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 71
    new-instance v0, Ljava/io/File;

    new-instance v1, Ljava/io/File;

    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/file/FileRepository;->getDirectory()Ljava/io/File;

    move-result-object v2

    const-string v3, "reftable"

    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const-string v2, "tables.list"

    .line 72
    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-direct {p0, p1, v0}, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase;-><init>(Lorg/eclipse/jgit/internal/storage/file/FileRepository;Ljava/io/File;)V

    return-void
.end method

.method constructor <init>(Lorg/eclipse/jgit/internal/storage/file/FileRepository;Ljava/io/File;)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 75
    invoke-direct {p0}, Lorg/eclipse/jgit/lib/RefDatabase;-><init>()V

    .line 76
    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase;->fileRepository:Lorg/eclipse/jgit/internal/storage/file/FileRepository;

    .line 77
    new-instance v0, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack;

    .line 78
    new-instance v1, Ljava/io/File;

    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/file/FileRepository;->getDirectory()Ljava/io/File;

    move-result-object p1

    const-string v2, "reftable"

    invoke-direct {v1, p1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 79
    new-instance p1, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase$$ExternalSyntheticLambda0;

    invoke-direct {p1, p0}, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase$$ExternalSyntheticLambda0;-><init>(Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase;)V

    .line 80
    new-instance v2, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase$$ExternalSyntheticLambda1;

    invoke-direct {v2, p0}, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase$$ExternalSyntheticLambda1;-><init>(Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase;)V

    invoke-direct {v0, p2, v1, p1, v2}, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack;-><init>(Ljava/io/File;Ljava/io/File;Ljava/lang/Runnable;Ljava/util/function/Supplier;)V

    .line 77
    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase;->reftableStack:Lorg/eclipse/jgit/internal/storage/file/FileReftableStack;

    .line 81
    new-instance p1, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase$1;

    invoke-direct {p1, p0}, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase$1;-><init>(Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase;)V

    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase;->reftableDatabase:Lorg/eclipse/jgit/internal/storage/reftable/ReftableDatabase;

    return-void
.end method

.method static synthetic access$0(Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase;)Lorg/eclipse/jgit/internal/storage/reftable/ReftableDatabase;
    .registers 1

    .line 64
    iget-object p0, p0, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase;->reftableDatabase:Lorg/eclipse/jgit/internal/storage/reftable/ReftableDatabase;

    return-object p0
.end method

.method static synthetic access$1(Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase;)Lorg/eclipse/jgit/internal/storage/file/FileRepository;
    .registers 1

    .line 66
    iget-object p0, p0, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase;->fileRepository:Lorg/eclipse/jgit/internal/storage/file/FileRepository;

    return-object p0
.end method

.method static synthetic access$2(Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase;Lorg/eclipse/jgit/internal/storage/file/FileReftableStack$Writer;)Z
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 336
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase;->addReftable(Lorg/eclipse/jgit/internal/storage/file/FileReftableStack$Writer;)Z

    move-result p0

    return p0
.end method

.method static synthetic access$3(Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase;)Ljava/util/concurrent/locks/ReentrantLock;
    .registers 1

    .line 123
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase;->getLock()Ljava/util/concurrent/locks/ReentrantLock;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$4(Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase;)Lorg/eclipse/jgit/internal/storage/file/FileReftableStack;
    .registers 1

    .line 68
    iget-object p0, p0, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase;->reftableStack:Lorg/eclipse/jgit/internal/storage/file/FileReftableStack;

    return-object p0
.end method

.method private addReftable(Lorg/eclipse/jgit/internal/storage/file/FileReftableStack$Writer;)Z
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 337
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase;->reftableStack:Lorg/eclipse/jgit/internal/storage/file/FileReftableStack;

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack;->addReftable(Lorg/eclipse/jgit/internal/storage/file/FileReftableStack$Writer;)Z

    move-result p1

    if-nez p1, :cond_14

    .line 338
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase;->reftableStack:Lorg/eclipse/jgit/internal/storage/file/FileReftableStack;

    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack;->reload()V

    .line 339
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase;->reftableDatabase:Lorg/eclipse/jgit/internal/storage/reftable/ReftableDatabase;

    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableDatabase;->clearCache()V

    const/4 p1, 0x0

    return p1

    .line 342
    :cond_14
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase;->reftableDatabase:Lorg/eclipse/jgit/internal/storage/reftable/ReftableDatabase;

    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableDatabase;->clearCache()V

    const/4 p1, 0x1

    return p1
.end method

.method public static convertFrom(Lorg/eclipse/jgit/internal/storage/file/FileRepository;Z)Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase;
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 627
    :try_start_1
    new-instance v1, Ljava/io/File;

    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/FileRepository;->getDirectory()Ljava/io/File;

    move-result-object v2

    const-string v3, "reftable"

    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 629
    new-instance v2, Ljava/io/File;

    const-string v3, "tables.list"

    invoke-direct {v2, v1, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V
    :try_end_13
    .catchall {:try_start_1 .. :try_end_13} :catchall_45

    .line 630
    :try_start_13
    invoke-virtual {v1}, Ljava/io/File;->isDirectory()Z

    move-result v3

    if-nez v3, :cond_1c

    .line 631
    invoke-virtual {v1}, Ljava/io/File;->mkdir()Z
    :try_end_1c
    .catchall {:try_start_13 .. :try_end_1c} :catchall_42

    .line 634
    :cond_1c
    :try_start_1c
    new-instance v3, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack;

    .line 635
    new-instance v4, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase$$ExternalSyntheticLambda2;

    invoke-direct {v4, p0}, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase$$ExternalSyntheticLambda2;-><init>(Lorg/eclipse/jgit/internal/storage/file/FileRepository;)V

    .line 634
    invoke-direct {v3, v2, v1, v0, v4}, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack;-><init>(Ljava/io/File;Ljava/io/File;Ljava/lang/Runnable;Ljava/util/function/Supplier;)V
    :try_end_26
    .catchall {:try_start_1c .. :try_end_26} :catchall_38

    .line 636
    :try_start_26
    new-instance v1, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase$$ExternalSyntheticLambda3;

    invoke-direct {v1, p0, p1}, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase$$ExternalSyntheticLambda3;-><init>(Lorg/eclipse/jgit/internal/storage/file/FileRepository;Z)V

    invoke-virtual {v3, v1}, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack;->addReftable(Lorg/eclipse/jgit/internal/storage/file/FileReftableStack$Writer;)Z
    :try_end_2e
    .catchall {:try_start_26 .. :try_end_2e} :catchall_32

    .line 637
    :try_start_2e
    invoke-virtual {v3}, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack;->close()V

    return-object v0

    :catchall_32
    move-exception p0

    move-object v0, p0

    invoke-virtual {v3}, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack;->close()V

    throw v0
    :try_end_38
    .catchall {:try_start_2e .. :try_end_38} :catchall_38

    :catchall_38
    move-exception p0

    if-eqz v0, :cond_41

    if-eq v0, p0, :cond_40

    :try_start_3d
    invoke-virtual {v0, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_40
    move-object p0, v0

    :cond_41
    throw p0
    :try_end_42
    .catchall {:try_start_3d .. :try_end_42} :catchall_42

    :catchall_42
    move-exception p0

    move-object v0, v2

    goto :goto_46

    :catchall_45
    move-exception p0

    :goto_46
    if-eqz v0, :cond_4b

    .line 641
    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    .line 643
    :cond_4b
    throw p0
.end method

.method private doPeel(Lorg/eclipse/jgit/lib/Ref;)Lorg/eclipse/jgit/lib/Ref;
    .registers 15
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 209
    :try_start_1
    new-instance v1, Lorg/eclipse/jgit/revwalk/RevWalk;

    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase;->fileRepository:Lorg/eclipse/jgit/internal/storage/file/FileRepository;

    invoke-direct {v1, v2}, Lorg/eclipse/jgit/revwalk/RevWalk;-><init>(Lorg/eclipse/jgit/lib/Repository;)V
    :try_end_8
    .catchall {:try_start_1 .. :try_end_8} :catchall_69

    .line 210
    :try_start_8
    invoke-interface {p1}, Lorg/eclipse/jgit/lib/Ref;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v2

    invoke-virtual {v1, v2}, Lorg/eclipse/jgit/revwalk/RevWalk;->parseAny(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/revwalk/RevObject;

    move-result-object v2

    .line 211
    instance-of v3, v2, Lorg/eclipse/jgit/revwalk/RevTag;

    const-wide/16 v4, -0x1

    if-eqz v3, :cond_3f

    .line 212
    new-instance v3, Lorg/eclipse/jgit/lib/ObjectIdRef$PeeledTag;

    invoke-interface {p1}, Lorg/eclipse/jgit/lib/Ref;->getStorage()Lorg/eclipse/jgit/lib/Ref$Storage;

    move-result-object v7

    .line 213
    invoke-interface {p1}, Lorg/eclipse/jgit/lib/Ref;->getName()Ljava/lang/String;

    move-result-object v8

    invoke-interface {p1}, Lorg/eclipse/jgit/lib/Ref;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v9

    invoke-virtual {v1, v2}, Lorg/eclipse/jgit/revwalk/RevWalk;->peel(Lorg/eclipse/jgit/revwalk/RevObject;)Lorg/eclipse/jgit/revwalk/RevObject;

    move-result-object v2

    invoke-virtual {v2}, Lorg/eclipse/jgit/revwalk/RevObject;->copy()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v10

    .line 214
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase;->hasVersioning()Z

    move-result v2

    if-eqz v2, :cond_36

    invoke-interface {p1}, Lorg/eclipse/jgit/lib/Ref;->getUpdateIndex()J

    move-result-wide v4

    :cond_36
    move-wide v11, v4

    move-object v6, v3

    .line 212
    invoke-direct/range {v6 .. v12}, Lorg/eclipse/jgit/lib/ObjectIdRef$PeeledTag;-><init>(Lorg/eclipse/jgit/lib/Ref$Storage;Ljava/lang/String;Lorg/eclipse/jgit/lib/ObjectId;Lorg/eclipse/jgit/lib/ObjectId;J)V
    :try_end_3b
    .catchall {:try_start_8 .. :try_end_3b} :catchall_63

    .line 222
    :try_start_3b
    invoke-virtual {v1}, Lorg/eclipse/jgit/revwalk/RevWalk;->close()V
    :try_end_3e
    .catchall {:try_start_3b .. :try_end_3e} :catchall_69

    return-object v3

    .line 217
    :cond_3f
    :try_start_3f
    new-instance v8, Lorg/eclipse/jgit/lib/ObjectIdRef$PeeledNonTag;

    invoke-interface {p1}, Lorg/eclipse/jgit/lib/Ref;->getStorage()Lorg/eclipse/jgit/lib/Ref$Storage;

    move-result-object v3

    .line 218
    invoke-interface {p1}, Lorg/eclipse/jgit/lib/Ref;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-interface {p1}, Lorg/eclipse/jgit/lib/Ref;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v7

    .line 219
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase;->hasVersioning()Z

    move-result v2

    if-eqz v2, :cond_57

    invoke-interface {p1}, Lorg/eclipse/jgit/lib/Ref;->getUpdateIndex()J

    move-result-wide v4

    :cond_57
    move-wide v9, v4

    move-object v2, v8

    move-object v4, v6

    move-object v5, v7

    move-wide v6, v9

    .line 217
    invoke-direct/range {v2 .. v7}, Lorg/eclipse/jgit/lib/ObjectIdRef$PeeledNonTag;-><init>(Lorg/eclipse/jgit/lib/Ref$Storage;Ljava/lang/String;Lorg/eclipse/jgit/lib/ObjectId;J)V
    :try_end_5f
    .catchall {:try_start_3f .. :try_end_5f} :catchall_63

    .line 222
    :try_start_5f
    invoke-virtual {v1}, Lorg/eclipse/jgit/revwalk/RevWalk;->close()V

    return-object v8

    :catchall_63
    move-exception p1

    move-object v0, p1

    invoke-virtual {v1}, Lorg/eclipse/jgit/revwalk/RevWalk;->close()V

    throw v0
    :try_end_69
    .catchall {:try_start_5f .. :try_end_69} :catchall_69

    :catchall_69
    move-exception p1

    if-eqz v0, :cond_72

    if-eq v0, p1, :cond_71

    invoke-virtual {v0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_71
    move-object p1, v0

    :cond_72
    throw p1
.end method

.method private getLock()Ljava/util/concurrent/locks/ReentrantLock;
    .registers 2

    .line 124
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase;->reftableDatabase:Lorg/eclipse/jgit/internal/storage/reftable/ReftableDatabase;

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableDatabase;->getLock()Ljava/util/concurrent/locks/ReentrantLock;

    move-result-object v0

    return-object v0
.end method

.method public static isReftable(Ljava/io/File;)Z
    .registers 3

    .line 99
    new-instance v0, Ljava/io/File;

    const-string v1, "reftable"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    move-result p0

    return p0
.end method

.method static synthetic lambda$2(Lorg/eclipse/jgit/internal/storage/file/FileRepository;)Lorg/eclipse/jgit/lib/Config;
    .registers 1

    .line 635
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/FileRepository;->getConfig()Lorg/eclipse/jgit/storage/file/FileBasedConfig;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$3(Lorg/eclipse/jgit/internal/storage/file/FileRepository;ZLorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 636
    invoke-static {p0, p2, p1}, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase;->writeConvertTable(Lorg/eclipse/jgit/lib/Repository;Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;Z)V

    return-void
.end method

.method private static recreate(Lorg/eclipse/jgit/lib/Ref;Lorg/eclipse/jgit/lib/Ref;Z)Lorg/eclipse/jgit/lib/Ref;
    .registers 7

    .line 226
    invoke-interface {p0}, Lorg/eclipse/jgit/lib/Ref;->isSymbolic()Z

    move-result v0

    if-eqz v0, :cond_21

    .line 227
    invoke-interface {p0}, Lorg/eclipse/jgit/lib/Ref;->getTarget()Lorg/eclipse/jgit/lib/Ref;

    move-result-object v0

    invoke-static {v0, p1, p2}, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase;->recreate(Lorg/eclipse/jgit/lib/Ref;Lorg/eclipse/jgit/lib/Ref;Z)Lorg/eclipse/jgit/lib/Ref;

    move-result-object p1

    .line 228
    new-instance v0, Lorg/eclipse/jgit/lib/SymbolicRef;

    invoke-interface {p0}, Lorg/eclipse/jgit/lib/Ref;->getName()Ljava/lang/String;

    move-result-object v1

    if-eqz p2, :cond_1b

    .line 229
    invoke-interface {p0}, Lorg/eclipse/jgit/lib/Ref;->getUpdateIndex()J

    move-result-wide v2

    goto :goto_1d

    :cond_1b
    const-wide/16 v2, -0x1

    .line 228
    :goto_1d
    invoke-direct {v0, v1, p1, v2, v3}, Lorg/eclipse/jgit/lib/SymbolicRef;-><init>(Ljava/lang/String;Lorg/eclipse/jgit/lib/Ref;J)V

    return-object v0

    :cond_21
    return-object p1
.end method

.method private static refForWrite(Lorg/eclipse/jgit/revwalk/RevWalk;Lorg/eclipse/jgit/lib/Ref;)Lorg/eclipse/jgit/lib/Ref;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 591
    invoke-interface {p1}, Lorg/eclipse/jgit/lib/Ref;->isSymbolic()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_20

    .line 592
    new-instance p0, Lorg/eclipse/jgit/lib/SymbolicRef;

    invoke-interface {p1}, Lorg/eclipse/jgit/lib/Ref;->getName()Ljava/lang/String;

    move-result-object v0

    new-instance v2, Lorg/eclipse/jgit/lib/ObjectIdRef$Unpeeled;

    sget-object v3, Lorg/eclipse/jgit/lib/Ref$Storage;->NEW:Lorg/eclipse/jgit/lib/Ref$Storage;

    .line 593
    invoke-interface {p1}, Lorg/eclipse/jgit/lib/Ref;->getTarget()Lorg/eclipse/jgit/lib/Ref;

    move-result-object p1

    invoke-interface {p1}, Lorg/eclipse/jgit/lib/Ref;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v2, v3, p1, v1}, Lorg/eclipse/jgit/lib/ObjectIdRef$Unpeeled;-><init>(Lorg/eclipse/jgit/lib/Ref$Storage;Ljava/lang/String;Lorg/eclipse/jgit/lib/ObjectId;)V

    .line 592
    invoke-direct {p0, v0, v2}, Lorg/eclipse/jgit/lib/SymbolicRef;-><init>(Ljava/lang/String;Lorg/eclipse/jgit/lib/Ref;)V

    return-object p0

    .line 595
    :cond_20
    invoke-interface {p1}, Lorg/eclipse/jgit/lib/Ref;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v0

    .line 598
    :try_start_24
    invoke-virtual {p0, v0}, Lorg/eclipse/jgit/revwalk/RevWalk;->parseAny(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/revwalk/RevObject;

    move-result-object v2

    .line 599
    instance-of v3, v2, Lorg/eclipse/jgit/revwalk/RevTag;

    if-eqz v3, :cond_30

    .line 600
    invoke-virtual {p0, v2}, Lorg/eclipse/jgit/revwalk/RevWalk;->peel(Lorg/eclipse/jgit/revwalk/RevObject;)Lorg/eclipse/jgit/revwalk/RevObject;

    move-result-object v1
    :try_end_30
    .catch Lorg/eclipse/jgit/errors/MissingObjectException; {:try_start_24 .. :try_end_30} :catch_30

    :catch_30
    :cond_30
    if-eqz v1, :cond_42

    .line 606
    new-instance p0, Lorg/eclipse/jgit/lib/ObjectIdRef$PeeledTag;

    sget-object v2, Lorg/eclipse/jgit/lib/Ref$Storage;->PACKED:Lorg/eclipse/jgit/lib/Ref$Storage;

    invoke-interface {p1}, Lorg/eclipse/jgit/lib/Ref;->getName()Ljava/lang/String;

    move-result-object p1

    .line 607
    invoke-virtual {v1}, Lorg/eclipse/jgit/revwalk/RevObject;->copy()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v1

    .line 606
    invoke-direct {p0, v2, p1, v0, v1}, Lorg/eclipse/jgit/lib/ObjectIdRef$PeeledTag;-><init>(Lorg/eclipse/jgit/lib/Ref$Storage;Ljava/lang/String;Lorg/eclipse/jgit/lib/ObjectId;Lorg/eclipse/jgit/lib/ObjectId;)V

    return-object p0

    .line 610
    :cond_42
    new-instance p0, Lorg/eclipse/jgit/lib/ObjectIdRef$PeeledNonTag;

    sget-object v1, Lorg/eclipse/jgit/lib/Ref$Storage;->PACKED:Lorg/eclipse/jgit/lib/Ref$Storage;

    invoke-interface {p1}, Lorg/eclipse/jgit/lib/Ref;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, v1, p1, v0}, Lorg/eclipse/jgit/lib/ObjectIdRef$PeeledNonTag;-><init>(Lorg/eclipse/jgit/lib/Ref$Storage;Ljava/lang/String;Lorg/eclipse/jgit/lib/ObjectId;)V

    return-object p0
.end method

.method private static writeConvertTable(Lorg/eclipse/jgit/lib/Repository;Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;Z)V
    .registers 21
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v9, p1

    .line 551
    invoke-virtual/range {p0 .. p0}, Lorg/eclipse/jgit/lib/Repository;->getRefDatabase()Lorg/eclipse/jgit/lib/RefDatabase;

    move-result-object v1

    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/RefDatabase;->getRefs()Ljava/util/List;

    move-result-object v1

    const/4 v2, 0x0

    if-eqz p2, :cond_37

    .line 553
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_13
    :goto_13
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-nez v4, :cond_1a

    goto :goto_37

    :cond_1a
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/eclipse/jgit/lib/Ref;

    .line 554
    invoke-interface {v4}, Lorg/eclipse/jgit/lib/Ref;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Lorg/eclipse/jgit/lib/Repository;->getReflogReader(Ljava/lang/String;)Lorg/eclipse/jgit/lib/ReflogReader;

    move-result-object v4

    if-eqz v4, :cond_13

    .line 556
    invoke-interface {v4}, Lorg/eclipse/jgit/lib/ReflogReader;->getReverseEntries()Ljava/util/List;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    invoke-static {v4, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    goto :goto_13

    :cond_37
    :goto_37
    move v10, v2

    const-wide/16 v11, 0x1

    .line 561
    invoke-virtual {v9, v11, v12}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->setMinUpdateIndex(J)Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;

    move-result-object v2

    add-int/lit8 v3, v10, 0x1

    int-to-long v3, v3

    invoke-virtual {v2, v3, v4}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->setMaxUpdateIndex(J)Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;

    move-result-object v2

    invoke-virtual {v2}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->begin()Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;

    const/4 v2, 0x0

    .line 566
    :try_start_49
    new-instance v3, Lorg/eclipse/jgit/revwalk/RevWalk;

    invoke-direct {v3, v0}, Lorg/eclipse/jgit/revwalk/RevWalk;-><init>(Lorg/eclipse/jgit/lib/Repository;)V
    :try_end_4e
    .catchall {:try_start_49 .. :try_end_4e} :catchall_d1

    .line 567
    :try_start_4e
    new-instance v4, Ljava/util/ArrayList;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v5

    invoke-direct {v4, v5}, Ljava/util/ArrayList;-><init>(I)V

    .line 568
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_5b
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-nez v6, :cond_bd

    .line 571
    invoke-virtual {v9, v4}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->sortAndWriteRefs(Ljava/util/Collection;)Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;
    :try_end_64
    .catchall {:try_start_4e .. :try_end_64} :catchall_cb

    .line 572
    :try_start_64
    invoke-virtual {v3}, Lorg/eclipse/jgit/revwalk/RevWalk;->close()V
    :try_end_67
    .catchall {:try_start_64 .. :try_end_67} :catchall_d1

    if-eqz p2, :cond_bc

    .line 575
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v13

    :goto_6d
    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_74

    goto :goto_bc

    :cond_74
    invoke-interface {v13}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object v14, v1

    check-cast v14, Lorg/eclipse/jgit/lib/Ref;

    int-to-long v1, v10

    .line 577
    invoke-interface {v14}, Lorg/eclipse/jgit/lib/Ref;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Lorg/eclipse/jgit/lib/Repository;->getReflogReader(Ljava/lang/String;)Lorg/eclipse/jgit/lib/ReflogReader;

    move-result-object v3

    if-nez v3, :cond_87

    goto :goto_6d

    .line 581
    :cond_87
    invoke-interface {v3}, Lorg/eclipse/jgit/lib/ReflogReader;->getReverseEntries()Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v15

    move-wide/from16 v16, v1

    :goto_91
    invoke-interface {v15}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_98

    goto :goto_6d

    :cond_98
    invoke-interface {v15}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/eclipse/jgit/lib/ReflogEntry;

    .line 582
    invoke-interface {v14}, Lorg/eclipse/jgit/lib/Ref;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1}, Lorg/eclipse/jgit/lib/ReflogEntry;->getWho()Lorg/eclipse/jgit/lib/PersonIdent;

    move-result-object v5

    invoke-interface {v1}, Lorg/eclipse/jgit/lib/ReflogEntry;->getOldId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v6

    .line 583
    invoke-interface {v1}, Lorg/eclipse/jgit/lib/ReflogEntry;->getNewId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v7

    invoke-interface {v1}, Lorg/eclipse/jgit/lib/ReflogEntry;->getComment()Ljava/lang/String;

    move-result-object v8

    move-object/from16 v1, p1

    move-wide/from16 v3, v16

    .line 582
    invoke-virtual/range {v1 .. v8}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->writeLog(Ljava/lang/String;JLorg/eclipse/jgit/lib/PersonIdent;Lorg/eclipse/jgit/lib/ObjectId;Lorg/eclipse/jgit/lib/ObjectId;Ljava/lang/String;)V

    sub-long v16, v16, v11

    goto :goto_91

    :cond_bc
    :goto_bc
    return-void

    .line 568
    :cond_bd
    :try_start_bd
    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lorg/eclipse/jgit/lib/Ref;

    .line 569
    invoke-static {v3, v6}, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase;->refForWrite(Lorg/eclipse/jgit/revwalk/RevWalk;Lorg/eclipse/jgit/lib/Ref;)Lorg/eclipse/jgit/lib/Ref;

    move-result-object v6

    invoke-interface {v4, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_ca
    .catchall {:try_start_bd .. :try_end_ca} :catchall_cb

    goto :goto_5b

    :catchall_cb
    move-exception v0

    move-object v2, v0

    .line 572
    :try_start_cd
    invoke-virtual {v3}, Lorg/eclipse/jgit/revwalk/RevWalk;->close()V

    throw v2
    :try_end_d1
    .catchall {:try_start_cd .. :try_end_d1} :catchall_d1

    :catchall_d1
    move-exception v0

    if-eqz v2, :cond_da

    if-eq v2, v0, :cond_db

    invoke-virtual {v2, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_db

    :cond_da
    move-object v2, v0

    :cond_db
    :goto_db
    throw v2
.end method


# virtual methods
.method public close()V
    .registers 2

    .line 325
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase;->reftableStack:Lorg/eclipse/jgit/internal/storage/file/FileReftableStack;

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack;->close()V

    return-void
.end method

.method public compactFully()V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 113
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase;->reftableDatabase:Lorg/eclipse/jgit/internal/storage/reftable/ReftableDatabase;

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableDatabase;->getLock()Ljava/util/concurrent/locks/ReentrantLock;

    move-result-object v0

    .line 114
    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->lock()V

    .line 116
    :try_start_9
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase;->reftableStack:Lorg/eclipse/jgit/internal/storage/file/FileReftableStack;

    invoke-virtual {v1}, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack;->compactFully()V

    .line 117
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase;->reftableDatabase:Lorg/eclipse/jgit/internal/storage/reftable/ReftableDatabase;

    invoke-virtual {v1}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableDatabase;->clearCache()V
    :try_end_13
    .catchall {:try_start_9 .. :try_end_13} :catchall_17

    .line 119
    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    return-void

    :catchall_17
    move-exception v1

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 120
    throw v1
.end method

.method public create()V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 332
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase;->fileRepository:Lorg/eclipse/jgit/internal/storage/file/FileRepository;

    invoke-virtual {v1}, Lorg/eclipse/jgit/internal/storage/file/FileRepository;->getDirectory()Ljava/io/File;

    move-result-object v1

    const-string v2, "reftable"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const/4 v1, 0x1

    .line 331
    invoke-static {v0, v1}, Lorg/eclipse/jgit/util/FileUtils;->mkdir(Ljava/io/File;Z)V

    return-void
.end method

.method public exactRef(Ljava/lang/String;)Lorg/eclipse/jgit/lib/Ref;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 163
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase;->reftableDatabase:Lorg/eclipse/jgit/internal/storage/reftable/ReftableDatabase;

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableDatabase;->exactRef(Ljava/lang/String;)Lorg/eclipse/jgit/lib/Ref;

    move-result-object p1

    return-object p1
.end method

.method public getAdditionalRefs()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/lib/Ref;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 194
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method getReflogReader(Ljava/lang/String;)Lorg/eclipse/jgit/lib/ReflogReader;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 91
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase;->reftableDatabase:Lorg/eclipse/jgit/internal/storage/reftable/ReftableDatabase;

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableDatabase;->getReflogReader(Ljava/lang/String;)Lorg/eclipse/jgit/lib/ReflogReader;

    move-result-object p1

    return-object p1
.end method

.method public getRefs()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/lib/Ref;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 169
    invoke-super {p0}, Lorg/eclipse/jgit/lib/RefDatabase;->getRefs()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public getRefs(Ljava/lang/String;)Ljava/util/Map;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/eclipse/jgit/lib/Ref;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 175
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase;->reftableDatabase:Lorg/eclipse/jgit/internal/storage/reftable/ReftableDatabase;

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableDatabase;->getRefsByPrefix(Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    .line 176
    new-instance v1, Lorg/eclipse/jgit/util/RefList$Builder;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    invoke-direct {v1, v2}, Lorg/eclipse/jgit/util/RefList$Builder;-><init>(I)V

    .line 177
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_13
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_2b

    .line 180
    new-instance v0, Lorg/eclipse/jgit/util/RefMap;

    invoke-virtual {v1}, Lorg/eclipse/jgit/util/RefList$Builder;->toRefList()Lorg/eclipse/jgit/util/RefList;

    move-result-object v1

    invoke-static {}, Lorg/eclipse/jgit/util/RefList;->emptyList()Lorg/eclipse/jgit/util/RefList;

    move-result-object v2

    .line 181
    invoke-static {}, Lorg/eclipse/jgit/util/RefList;->emptyList()Lorg/eclipse/jgit/util/RefList;

    move-result-object v3

    .line 180
    invoke-direct {v0, p1, v1, v2, v3}, Lorg/eclipse/jgit/util/RefMap;-><init>(Ljava/lang/String;Lorg/eclipse/jgit/util/RefList;Lorg/eclipse/jgit/util/RefList;Lorg/eclipse/jgit/util/RefList;)V

    return-object v0

    .line 177
    :cond_2b
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/eclipse/jgit/lib/Ref;

    .line 178
    invoke-virtual {v1, v2}, Lorg/eclipse/jgit/util/RefList$Builder;->add(Lorg/eclipse/jgit/lib/Ref;)V

    goto :goto_13
.end method

.method public getRefsByPrefixWithExclusions(Ljava/lang/String;Ljava/util/Set;)Ljava/util/List;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/lib/Ref;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 188
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase;->reftableDatabase:Lorg/eclipse/jgit/internal/storage/reftable/ReftableDatabase;

    invoke-virtual {v0, p1, p2}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableDatabase;->getRefsByPrefixWithExclusions(Ljava/lang/String;Ljava/util/Set;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public hasFastTipsWithSha1()Z
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 105
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase;->reftableDatabase:Lorg/eclipse/jgit/internal/storage/reftable/ReftableDatabase;

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableDatabase;->hasFastTipsWithSha1()Z

    move-result v0

    return v0
.end method

.method public isNameConflicting(Ljava/lang/String;)Z
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 318
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase;->reftableDatabase:Lorg/eclipse/jgit/internal/storage/reftable/ReftableDatabase;

    new-instance v1, Ljava/util/TreeSet;

    invoke-direct {v1}, Ljava/util/TreeSet;-><init>()V

    .line 319
    new-instance v2, Ljava/util/HashSet;

    invoke-direct {v2}, Ljava/util/HashSet;-><init>()V

    .line 318
    invoke-virtual {v0, p1, v1, v2}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableDatabase;->isNameConflicting(Ljava/lang/String;Ljava/util/TreeSet;Ljava/util/Set;)Z

    move-result p1

    return p1
.end method

.method synthetic lambda$0$org-eclipse-jgit-internal-storage-file-FileReftableDatabase()V
    .registers 3

    .line 79
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase;->fileRepository:Lorg/eclipse/jgit/internal/storage/file/FileRepository;

    new-instance v1, Lorg/eclipse/jgit/events/RefsChangedEvent;

    invoke-direct {v1}, Lorg/eclipse/jgit/events/RefsChangedEvent;-><init>()V

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/internal/storage/file/FileRepository;->fireEvent(Lorg/eclipse/jgit/events/RepositoryEvent;)V

    return-void
.end method

.method synthetic lambda$1$org-eclipse-jgit-internal-storage-file-FileReftableDatabase()Lorg/eclipse/jgit/lib/Config;
    .registers 2

    .line 80
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase;->fileRepository:Lorg/eclipse/jgit/internal/storage/file/FileRepository;

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/file/FileRepository;->getConfig()Lorg/eclipse/jgit/storage/file/FileBasedConfig;

    move-result-object v0

    return-object v0
.end method

.method public newBatchUpdate()Lorg/eclipse/jgit/lib/BatchRefUpdate;
    .registers 3

    .line 137
    new-instance v0, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase$FileReftableBatchRefUpdate;

    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase;->fileRepository:Lorg/eclipse/jgit/internal/storage/file/FileRepository;

    invoke-direct {v0, p0, p0, v1}, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase$FileReftableBatchRefUpdate;-><init>(Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase;Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase;Lorg/eclipse/jgit/lib/Repository;)V

    return-object v0
.end method

.method public newRename(Ljava/lang/String;Ljava/lang/String;)Lorg/eclipse/jgit/lib/RefRename;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x1

    .line 310
    invoke-virtual {p0, p1, v0}, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase;->newUpdate(Ljava/lang/String;Z)Lorg/eclipse/jgit/lib/RefUpdate;

    move-result-object p1

    .line 311
    invoke-virtual {p0, p2, v0}, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase;->newUpdate(Ljava/lang/String;Z)Lorg/eclipse/jgit/lib/RefUpdate;

    move-result-object p2

    .line 312
    new-instance v0, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase$FileRefRename;

    invoke-direct {v0, p0, p1, p2}, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase$FileRefRename;-><init>(Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase;Lorg/eclipse/jgit/lib/RefUpdate;Lorg/eclipse/jgit/lib/RefUpdate;)V

    return-object v0
.end method

.method public newUpdate(Ljava/lang/String;Z)Lorg/eclipse/jgit/lib/RefUpdate;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 145
    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase;->exactRef(Ljava/lang/String;)Lorg/eclipse/jgit/lib/Ref;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_10

    .line 148
    new-instance v0, Lorg/eclipse/jgit/lib/ObjectIdRef$Unpeeled;

    sget-object p2, Lorg/eclipse/jgit/lib/Ref$Storage;->NEW:Lorg/eclipse/jgit/lib/Ref$Storage;

    const/4 v2, 0x0

    invoke-direct {v0, p2, p1, v2}, Lorg/eclipse/jgit/lib/ObjectIdRef$Unpeeled;-><init>(Lorg/eclipse/jgit/lib/Ref$Storage;Ljava/lang/String;Lorg/eclipse/jgit/lib/ObjectId;)V

    goto :goto_1a

    :cond_10
    if-eqz p2, :cond_1a

    .line 150
    invoke-interface {v0}, Lorg/eclipse/jgit/lib/Ref;->isSymbolic()Z

    move-result p1

    if-eqz p1, :cond_1a

    const/4 p1, 0x1

    move v1, p1

    .line 153
    :cond_1a
    :goto_1a
    new-instance p1, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase$FileReftableRefUpdate;

    invoke-direct {p1, p0, v0}, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase$FileReftableRefUpdate;-><init>(Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase;Lorg/eclipse/jgit/lib/Ref;)V

    if-eqz v1, :cond_24

    .line 155
    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/RefUpdate;->setDetachingSymbolicRef()V

    :cond_24
    return-object p1
.end method

.method public peel(Lorg/eclipse/jgit/lib/Ref;)Lorg/eclipse/jgit/lib/Ref;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 200
    invoke-interface {p1}, Lorg/eclipse/jgit/lib/Ref;->getLeaf()Lorg/eclipse/jgit/lib/Ref;

    move-result-object v0

    .line 201
    invoke-interface {v0}, Lorg/eclipse/jgit/lib/Ref;->isPeeled()Z

    move-result v1

    if-nez v1, :cond_1d

    invoke-interface {v0}, Lorg/eclipse/jgit/lib/Ref;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v1

    if-nez v1, :cond_11

    goto :goto_1d

    .line 204
    :cond_11
    invoke-direct {p0, v0}, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase;->doPeel(Lorg/eclipse/jgit/lib/Ref;)Lorg/eclipse/jgit/lib/Ref;

    move-result-object v0

    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase;->hasVersioning()Z

    move-result v1

    invoke-static {p1, v0, v1}, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase;->recreate(Lorg/eclipse/jgit/lib/Ref;Lorg/eclipse/jgit/lib/Ref;Z)Lorg/eclipse/jgit/lib/Ref;

    move-result-object p1

    :cond_1d
    :goto_1d
    return-object p1
.end method

.method public performsAtomicTransactions()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

###### Class org.eclipse.jgit.internal.storage.file.FileReftableDatabase.AnonymousClass1 (org.eclipse.jgit.internal.storage.file.FileReftableDatabase$1)
.class Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase$1;
.super Lorg/eclipse/jgit/internal/storage/reftable/ReftableDatabase;
.source "FileReftableDatabase.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase;-><init>(Lorg/eclipse/jgit/internal/storage/file/FileRepository;Ljava/io/File;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase;


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase;)V
    .registers 2

    .line 81
    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase$1;->this$0:Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase;

    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableDatabase;-><init>()V

    return-void
.end method


# virtual methods
.method public openMergedReftable()Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 85
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase$1;->this$0:Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase;

    invoke-static {v0}, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase;->access$4(Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase;)Lorg/eclipse/jgit/internal/storage/file/FileReftableStack;

    move-result-object v0

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/file/FileReftableStack;->getMergedReftable()Lorg/eclipse/jgit/internal/storage/reftable/MergedReftable;

    move-result-object v0

    return-object v0
.end method

###### Class org.eclipse.jgit.internal.storage.file.FileReftableDatabase.FileRefRename (org.eclipse.jgit.internal.storage.file.FileReftableDatabase$FileRefRename)
.class Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase$FileRefRename;
.super Lorg/eclipse/jgit/lib/RefRename;
.source "FileReftableDatabase.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "FileRefRename"
.end annotation


# instance fields
.field final synthetic this$0:Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase;


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase;Lorg/eclipse/jgit/lib/RefUpdate;Lorg/eclipse/jgit/lib/RefUpdate;)V
    .registers 4

    .line 236
    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase$FileRefRename;->this$0:Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase;

    .line 237
    invoke-direct {p0, p2, p3}, Lorg/eclipse/jgit/lib/RefRename;-><init>(Lorg/eclipse/jgit/lib/RefUpdate;Lorg/eclipse/jgit/lib/RefUpdate;)V

    return-void
.end method

.method static synthetic lambda$0(Lorg/eclipse/jgit/lib/Ref;)Ljava/lang/String;
    .registers 1

    .line 268
    invoke-interface {p0}, Lorg/eclipse/jgit/lib/Ref;->getName()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method protected doRename()Lorg/eclipse/jgit/lib/RefUpdate$Result;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 287
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase$FileRefRename;->this$0:Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase;

    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase$FileRefRename;->source:Lorg/eclipse/jgit/lib/RefUpdate;

    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/RefUpdate;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase;->exactRef(Ljava/lang/String;)Lorg/eclipse/jgit/lib/Ref;

    move-result-object v0

    .line 288
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase$FileRefRename;->this$0:Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase;

    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase$FileRefRename;->destination:Lorg/eclipse/jgit/lib/RefUpdate;

    invoke-virtual {v2}, Lorg/eclipse/jgit/lib/RefUpdate;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase;->exactRef(Ljava/lang/String;)Lorg/eclipse/jgit/lib/Ref;

    move-result-object v1

    if-nez v1, :cond_49

    if-eqz v0, :cond_49

    .line 289
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase$FileRefRename;->source:Lorg/eclipse/jgit/lib/RefUpdate;

    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/RefUpdate;->getOldObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v1

    invoke-interface {v0}, Lorg/eclipse/jgit/lib/Ref;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v2

    invoke-virtual {v1, v2}, Lorg/eclipse/jgit/lib/ObjectId;->equals(Lorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result v1

    if-nez v1, :cond_2d

    goto :goto_49

    .line 293
    :cond_2d
    invoke-interface {v0}, Lorg/eclipse/jgit/lib/Ref;->isSymbolic()Z

    move-result v0

    if-eqz v0, :cond_36

    .line 295
    sget-object v0, Lorg/eclipse/jgit/lib/RefUpdate$Result;->IO_FAILURE:Lorg/eclipse/jgit/lib/RefUpdate$Result;

    return-object v0

    .line 298
    :cond_36
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase$FileRefRename;->this$0:Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase;

    new-instance v1, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase$FileRefRename$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase$FileRefRename$$ExternalSyntheticLambda1;-><init>(Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase$FileRefRename;)V

    invoke-static {v0, v1}, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase;->access$2(Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase;Lorg/eclipse/jgit/internal/storage/file/FileReftableStack$Writer;)Z

    move-result v0

    if-nez v0, :cond_46

    .line 299
    sget-object v0, Lorg/eclipse/jgit/lib/RefUpdate$Result;->LOCK_FAILURE:Lorg/eclipse/jgit/lib/RefUpdate$Result;

    return-object v0

    .line 302
    :cond_46
    sget-object v0, Lorg/eclipse/jgit/lib/RefUpdate$Result;->RENAMED:Lorg/eclipse/jgit/lib/RefUpdate$Result;

    return-object v0

    .line 290
    :cond_49
    :goto_49
    sget-object v0, Lorg/eclipse/jgit/lib/RefUpdate$Result;->LOCK_FAILURE:Lorg/eclipse/jgit/lib/RefUpdate$Result;

    return-object v0
.end method

.method writeRename(Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;)V
    .registers 16
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 241
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase$FileRefRename;->this$0:Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase;

    invoke-static {v0}, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase;->access$0(Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase;)Lorg/eclipse/jgit/internal/storage/reftable/ReftableDatabase;

    move-result-object v0

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableDatabase;->nextUpdateIndex()J

    move-result-wide v9

    .line 242
    invoke-virtual {p1, v9, v10}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->setMinUpdateIndex(J)Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;

    move-result-object v0

    invoke-virtual {v0, v9, v10}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->setMaxUpdateIndex(J)Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;

    move-result-object v0

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->begin()Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;

    .line 243
    new-instance v0, Ljava/util/ArrayList;

    const/4 v1, 0x3

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 245
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase$FileRefRename;->destination:Lorg/eclipse/jgit/lib/RefUpdate;

    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/RefUpdate;->getRef()Lorg/eclipse/jgit/lib/Ref;

    move-result-object v1

    .line 246
    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase$FileRefRename;->this$0:Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase;

    const-string v11, "HEAD"

    invoke-virtual {v2, v11}, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase;->exactRef(Ljava/lang/String;)Lorg/eclipse/jgit/lib/Ref;

    move-result-object v2

    if-eqz v2, :cond_4d

    .line 247
    invoke-interface {v2}, Lorg/eclipse/jgit/lib/Ref;->isSymbolic()Z

    move-result v3

    if-eqz v3, :cond_4d

    .line 248
    invoke-interface {v2}, Lorg/eclipse/jgit/lib/Ref;->getLeaf()Lorg/eclipse/jgit/lib/Ref;

    move-result-object v2

    invoke-interface {v2}, Lorg/eclipse/jgit/lib/Ref;->getName()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase$FileRefRename;->source:Lorg/eclipse/jgit/lib/RefUpdate;

    invoke-virtual {v3}, Lorg/eclipse/jgit/lib/RefUpdate;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4d

    .line 249
    new-instance v2, Lorg/eclipse/jgit/lib/SymbolicRef;

    invoke-direct {v2, v11, v1, v9, v10}, Lorg/eclipse/jgit/lib/SymbolicRef;-><init>(Ljava/lang/String;Lorg/eclipse/jgit/lib/Ref;J)V

    .line 250
    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 253
    :cond_4d
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase$FileRefRename;->source:Lorg/eclipse/jgit/lib/RefUpdate;

    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/RefUpdate;->getRef()Lorg/eclipse/jgit/lib/Ref;

    move-result-object v1

    invoke-interface {v1}, Lorg/eclipse/jgit/lib/Ref;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v12

    .line 256
    new-instance v1, Lorg/eclipse/jgit/lib/ObjectIdRef$PeeledNonTag;

    sget-object v2, Lorg/eclipse/jgit/lib/Ref$Storage;->NEW:Lorg/eclipse/jgit/lib/Ref$Storage;

    .line 257
    iget-object v3, p0, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase$FileRefRename;->destination:Lorg/eclipse/jgit/lib/RefUpdate;

    invoke-virtual {v3}, Lorg/eclipse/jgit/lib/RefUpdate;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v2, v3, v12}, Lorg/eclipse/jgit/lib/ObjectIdRef$PeeledNonTag;-><init>(Lorg/eclipse/jgit/lib/Ref$Storage;Ljava/lang/String;Lorg/eclipse/jgit/lib/ObjectId;)V

    .line 256
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 258
    new-instance v1, Lorg/eclipse/jgit/lib/ObjectIdRef$Unpeeled;

    sget-object v2, Lorg/eclipse/jgit/lib/Ref$Storage;->NEW:Lorg/eclipse/jgit/lib/Ref$Storage;

    iget-object v3, p0, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase$FileRefRename;->source:Lorg/eclipse/jgit/lib/RefUpdate;

    invoke-virtual {v3}, Lorg/eclipse/jgit/lib/RefUpdate;->getName()Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    .line 259
    invoke-direct {v1, v2, v3, v4}, Lorg/eclipse/jgit/lib/ObjectIdRef$Unpeeled;-><init>(Lorg/eclipse/jgit/lib/Ref$Storage;Ljava/lang/String;Lorg/eclipse/jgit/lib/ObjectId;)V

    .line 258
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 261
    invoke-virtual {p1, v0}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->sortAndWriteRefs(Ljava/util/Collection;)Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;

    .line 262
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase$FileRefRename;->destination:Lorg/eclipse/jgit/lib/RefUpdate;

    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/RefUpdate;->getRefLogIdent()Lorg/eclipse/jgit/lib/PersonIdent;

    move-result-object v1

    if-nez v1, :cond_8e

    .line 264
    new-instance v1, Lorg/eclipse/jgit/lib/PersonIdent;

    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase$FileRefRename;->this$0:Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase;

    invoke-static {v2}, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase;->access$1(Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase;)Lorg/eclipse/jgit/internal/storage/file/FileRepository;

    move-result-object v2

    invoke-direct {v1, v2}, Lorg/eclipse/jgit/lib/PersonIdent;-><init>(Lorg/eclipse/jgit/lib/Repository;)V

    :cond_8e
    move-object v13, v1

    .line 267
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase$FileRefRename;->destination:Lorg/eclipse/jgit/lib/RefUpdate;

    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/RefUpdate;->getRefLogMessage()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_108

    .line 268
    invoke-interface {v0}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase$FileRefRename$$ExternalSyntheticLambda0;

    invoke-direct {v1}, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase$FileRefRename$$ExternalSyntheticLambda0;-><init>()V

    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object v0

    .line 269
    invoke-static {}, Ljava/util/stream/Collectors;->toList()Ljava/util/stream/Collector;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    .line 270
    invoke-static {v0}, Ljava/util/Collections;->sort(Ljava/util/List;)V

    .line 271
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_b9
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_c0

    goto :goto_108

    :cond_c0
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object v2, v1

    check-cast v2, Ljava/lang/String;

    .line 272
    invoke-virtual {v11, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_e0

    .line 273
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase$FileRefRename;->source:Lorg/eclipse/jgit/lib/RefUpdate;

    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/RefUpdate;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_da

    goto :goto_e0

    .line 274
    :cond_da
    invoke-static {}, Lorg/eclipse/jgit/lib/ObjectId;->zeroId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v1

    move-object v6, v1

    goto :goto_e1

    :cond_e0
    :goto_e0
    move-object v6, v12

    .line 275
    :goto_e1
    invoke-virtual {v11, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_fa

    .line 276
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase$FileRefRename;->destination:Lorg/eclipse/jgit/lib/RefUpdate;

    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/RefUpdate;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_f4

    goto :goto_fa

    .line 277
    :cond_f4
    invoke-static {}, Lorg/eclipse/jgit/lib/ObjectId;->zeroId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v1

    move-object v7, v1

    goto :goto_fb

    :cond_fa
    :goto_fa
    move-object v7, v12

    .line 280
    :goto_fb
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase$FileRefRename;->destination:Lorg/eclipse/jgit/lib/RefUpdate;

    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/RefUpdate;->getRefLogMessage()Ljava/lang/String;

    move-result-object v8

    move-object v1, p1

    move-wide v3, v9

    move-object v5, v13

    .line 279
    invoke-virtual/range {v1 .. v8}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->writeLog(Ljava/lang/String;JLorg/eclipse/jgit/lib/PersonIdent;Lorg/eclipse/jgit/lib/ObjectId;Lorg/eclipse/jgit/lib/ObjectId;Ljava/lang/String;)V

    goto :goto_b9

    :cond_108
    :goto_108
    return-void
.end method

###### Class org.eclipse.jgit.internal.storage.file.FileReftableDatabase$FileRefRename$$ExternalSyntheticLambda0 (org.eclipse.jgit.internal.storage.file.FileReftableDatabase$FileRefRename$$ExternalSyntheticLambda0)
.class public final synthetic Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase$FileRefRename$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Function;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    check-cast p1, Lorg/eclipse/jgit/lib/Ref;

    invoke-static {p1}, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase$FileRefRename;->lambda$0(Lorg/eclipse/jgit/lib/Ref;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

###### Class org.eclipse.jgit.internal.storage.file.FileReftableDatabase$FileRefRename$$ExternalSyntheticLambda1 (org.eclipse.jgit.internal.storage.file.FileReftableDatabase$FileRefRename$$ExternalSyntheticLambda1)
.class public final synthetic Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase$FileRefRename$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lorg/eclipse/jgit/internal/storage/file/FileReftableStack$Writer;


# instance fields
.field public final synthetic f$0:Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase$FileRefRename;


# direct methods
.method public synthetic constructor <init>(Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase$FileRefRename;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase$FileRefRename$$ExternalSyntheticLambda1;->f$0:Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase$FileRefRename;

    return-void
.end method


# virtual methods
.method public final call(Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;)V
    .registers 3

    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase$FileRefRename$$ExternalSyntheticLambda1;->f$0:Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase$FileRefRename;

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase$FileRefRename;->writeRename(Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;)V

    return-void
.end method

###### Class org.eclipse.jgit.internal.storage.file.FileReftableDatabase.FileReftableBatchRefUpdate (org.eclipse.jgit.internal.storage.file.FileReftableDatabase$FileReftableBatchRefUpdate)
.class Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase$FileReftableBatchRefUpdate;
.super Lorg/eclipse/jgit/internal/storage/reftable/ReftableBatchRefUpdate;
.source "FileReftableDatabase.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "FileReftableBatchRefUpdate"
.end annotation


# instance fields
.field final synthetic this$0:Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase;


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase;Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase;Lorg/eclipse/jgit/lib/Repository;)V
    .registers 5

    .line 349
    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase$FileReftableBatchRefUpdate;->this$0:Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase;

    .line 350
    invoke-static {p2}, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase;->access$0(Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase;)Lorg/eclipse/jgit/internal/storage/reftable/ReftableDatabase;

    move-result-object p1

    invoke-static {p2}, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase;->access$3(Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase;)Ljava/util/concurrent/locks/ReentrantLock;

    move-result-object v0

    invoke-direct {p0, p2, p1, v0, p3}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableBatchRefUpdate;-><init>(Lorg/eclipse/jgit/lib/RefDatabase;Lorg/eclipse/jgit/internal/storage/reftable/ReftableDatabase;Ljava/util/concurrent/locks/Lock;Lorg/eclipse/jgit/lib/Repository;)V

    return-void
.end method


# virtual methods
.method protected applyUpdates(Ljava/util/List;Ljava/util/List;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/lib/Ref;",
            ">;",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/transport/ReceiveCommand;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 356
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase$FileReftableBatchRefUpdate;->this$0:Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase;

    new-instance v1, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase$FileReftableBatchRefUpdate$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1, p2}, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase$FileReftableBatchRefUpdate$$ExternalSyntheticLambda0;-><init>(Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase$FileReftableBatchRefUpdate;Ljava/util/List;Ljava/util/List;)V

    invoke-static {v0, v1}, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase;->access$2(Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase;Lorg/eclipse/jgit/internal/storage/file/FileReftableStack$Writer;)Z

    move-result p1

    if-nez p1, :cond_2c

    .line 357
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_11
    :goto_11
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-nez p2, :cond_18

    goto :goto_2c

    :cond_18
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lorg/eclipse/jgit/transport/ReceiveCommand;

    .line 358
    invoke-virtual {p2}, Lorg/eclipse/jgit/transport/ReceiveCommand;->getResult()Lorg/eclipse/jgit/transport/ReceiveCommand$Result;

    move-result-object v0

    sget-object v1, Lorg/eclipse/jgit/transport/ReceiveCommand$Result;->NOT_ATTEMPTED:Lorg/eclipse/jgit/transport/ReceiveCommand$Result;

    if-ne v0, v1, :cond_11

    .line 359
    sget-object v0, Lorg/eclipse/jgit/lib/RefUpdate$Result;->LOCK_FAILURE:Lorg/eclipse/jgit/lib/RefUpdate$Result;

    invoke-virtual {p2, v0}, Lorg/eclipse/jgit/transport/ReceiveCommand;->setResult(Lorg/eclipse/jgit/lib/RefUpdate$Result;)V

    goto :goto_11

    :cond_2c
    :goto_2c
    return-void
.end method

.method synthetic lambda$0$org-eclipse-jgit-internal-storage-file-FileReftableDatabase$FileReftableBatchRefUpdate(Ljava/util/List;Ljava/util/List;Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 356
    invoke-virtual {p0, p3, p1, p2}, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase$FileReftableBatchRefUpdate;->write(Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;Ljava/util/List;Ljava/util/List;)V

    return-void
.end method

###### Class org.eclipse.jgit.internal.storage.file.FileReftableDatabase$FileReftableBatchRefUpdate$$ExternalSyntheticLambda0 (org.eclipse.jgit.internal.storage.file.FileReftableDatabase$FileReftableBatchRefUpdate$$ExternalSyntheticLambda0)
.class public final synthetic Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase$FileReftableBatchRefUpdate$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lorg/eclipse/jgit/internal/storage/file/FileReftableStack$Writer;


# instance fields
.field public final synthetic f$0:Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase$FileReftableBatchRefUpdate;

.field public final synthetic f$1:Ljava/util/List;

.field public final synthetic f$2:Ljava/util/List;


# direct methods
.method public synthetic constructor <init>(Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase$FileReftableBatchRefUpdate;Ljava/util/List;Ljava/util/List;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase$FileReftableBatchRefUpdate$$ExternalSyntheticLambda0;->f$0:Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase$FileReftableBatchRefUpdate;

    iput-object p2, p0, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase$FileReftableBatchRefUpdate$$ExternalSyntheticLambda0;->f$1:Ljava/util/List;

    iput-object p3, p0, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase$FileReftableBatchRefUpdate$$ExternalSyntheticLambda0;->f$2:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public final call(Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;)V
    .registers 5

    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase$FileReftableBatchRefUpdate$$ExternalSyntheticLambda0;->f$0:Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase$FileReftableBatchRefUpdate;

    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase$FileReftableBatchRefUpdate$$ExternalSyntheticLambda0;->f$1:Ljava/util/List;

    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase$FileReftableBatchRefUpdate$$ExternalSyntheticLambda0;->f$2:Ljava/util/List;

    invoke-virtual {v0, v1, v2, p1}, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase$FileReftableBatchRefUpdate;->lambda$0$org-eclipse-jgit-internal-storage-file-FileReftableDatabase$FileReftableBatchRefUpdate(Ljava/util/List;Ljava/util/List;Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;)V

    return-void
.end method

###### Class org.eclipse.jgit.internal.storage.file.FileReftableDatabase.FileReftableRefUpdate (org.eclipse.jgit.internal.storage.file.FileReftableDatabase$FileReftableRefUpdate)
.class Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase$FileReftableRefUpdate;
.super Lorg/eclipse/jgit/lib/RefUpdate;
.source "FileReftableDatabase.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "FileReftableRefUpdate"
.end annotation


# instance fields
.field private dstRef:Lorg/eclipse/jgit/lib/Ref;

.field private rw:Lorg/eclipse/jgit/revwalk/RevWalk;

.field final synthetic this$0:Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase;


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase;Lorg/eclipse/jgit/lib/Ref;)V
    .registers 3

    .line 367
    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase$FileReftableRefUpdate;->this$0:Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase;

    .line 368
    invoke-direct {p0, p2}, Lorg/eclipse/jgit/lib/RefUpdate;-><init>(Lorg/eclipse/jgit/lib/Ref;)V

    return-void
.end method


# virtual methods
.method protected doDelete(Lorg/eclipse/jgit/lib/RefUpdate$Result;)Lorg/eclipse/jgit/lib/RefUpdate$Result;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 489
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase$FileReftableRefUpdate;->isRefLogIncludingResult()Z

    move-result v0

    if-eqz v0, :cond_29

    .line 491
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase$FileReftableRefUpdate;->getRefLogMessage()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v1, ": "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/RefUpdate$Result;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    .line 490
    invoke-virtual {p0, v0, v1}, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase$FileReftableRefUpdate;->setRefLogMessage(Ljava/lang/String;Z)V

    .line 495
    :cond_29
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase$FileReftableRefUpdate;->this$0:Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase;

    new-instance v1, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase$FileReftableRefUpdate$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase$FileReftableRefUpdate$$ExternalSyntheticLambda0;-><init>(Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase$FileReftableRefUpdate;)V

    invoke-static {v0, v1}, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase;->access$2(Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase;Lorg/eclipse/jgit/internal/storage/file/FileReftableStack$Writer;)Z

    move-result v0

    if-nez v0, :cond_38

    .line 496
    sget-object p1, Lorg/eclipse/jgit/lib/RefUpdate$Result;->LOCK_FAILURE:Lorg/eclipse/jgit/lib/RefUpdate$Result;

    :cond_38
    return-object p1
.end method

.method protected doLink(Ljava/lang/String;)Lorg/eclipse/jgit/lib/RefUpdate$Result;
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 528
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase$FileReftableRefUpdate;->isRefLogIncludingResult()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_2b

    .line 530
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase$FileReftableRefUpdate;->getRefLogMessage()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v2, ": "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v2, Lorg/eclipse/jgit/lib/RefUpdate$Result;->FORCED:Lorg/eclipse/jgit/lib/RefUpdate$Result;

    invoke-virtual {v2}, Lorg/eclipse/jgit/lib/RefUpdate$Result;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 529
    invoke-virtual {p0, v0, v1}, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase$FileReftableRefUpdate;->setRefLogMessage(Ljava/lang/String;Z)V

    .line 534
    :cond_2b
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase$FileReftableRefUpdate;->this$0:Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase;

    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase$FileReftableRefUpdate;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase;->exactRef(Ljava/lang/String;)Lorg/eclipse/jgit/lib/Ref;

    move-result-object v0

    if-eqz v0, :cond_38

    const/4 v1, 0x1

    .line 535
    :cond_38
    new-instance v0, Lorg/eclipse/jgit/lib/SymbolicRef;

    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase$FileReftableRefUpdate;->getName()Ljava/lang/String;

    move-result-object v2

    .line 536
    new-instance v3, Lorg/eclipse/jgit/lib/ObjectIdRef$Unpeeled;

    sget-object v4, Lorg/eclipse/jgit/lib/Ref$Storage;->NEW:Lorg/eclipse/jgit/lib/Ref$Storage;

    const/4 v5, 0x0

    invoke-direct {v3, v4, p1, v5}, Lorg/eclipse/jgit/lib/ObjectIdRef$Unpeeled;-><init>(Lorg/eclipse/jgit/lib/Ref$Storage;Ljava/lang/String;Lorg/eclipse/jgit/lib/ObjectId;)V

    .line 537
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase$FileReftableRefUpdate;->this$0:Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase;

    invoke-static {p1}, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase;->access$0(Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase;)Lorg/eclipse/jgit/internal/storage/reftable/ReftableDatabase;

    move-result-object p1

    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableDatabase;->nextUpdateIndex()J

    move-result-wide v4

    invoke-direct {v0, v2, v3, v4, v5}, Lorg/eclipse/jgit/lib/SymbolicRef;-><init>(Ljava/lang/String;Lorg/eclipse/jgit/lib/Ref;J)V

    .line 535
    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase$FileReftableRefUpdate;->dstRef:Lorg/eclipse/jgit/lib/Ref;

    .line 539
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase$FileReftableRefUpdate;->this$0:Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase;

    new-instance v0, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase$FileReftableRefUpdate$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0}, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase$FileReftableRefUpdate$$ExternalSyntheticLambda1;-><init>(Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase$FileReftableRefUpdate;)V

    invoke-static {p1, v0}, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase;->access$2(Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase;Lorg/eclipse/jgit/internal/storage/file/FileReftableStack$Writer;)Z

    move-result p1

    if-nez p1, :cond_65

    .line 540
    sget-object p1, Lorg/eclipse/jgit/lib/RefUpdate$Result;->LOCK_FAILURE:Lorg/eclipse/jgit/lib/RefUpdate$Result;

    return-object p1

    :cond_65
    if-eqz v1, :cond_6a

    .line 544
    sget-object p1, Lorg/eclipse/jgit/lib/RefUpdate$Result;->FORCED:Lorg/eclipse/jgit/lib/RefUpdate$Result;

    goto :goto_6c

    :cond_6a
    sget-object p1, Lorg/eclipse/jgit/lib/RefUpdate$Result;->NEW:Lorg/eclipse/jgit/lib/RefUpdate$Result;

    :goto_6c
    return-object p1
.end method

.method protected doUpdate(Lorg/eclipse/jgit/lib/RefUpdate$Result;)Lorg/eclipse/jgit/lib/RefUpdate$Result;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 473
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase$FileReftableRefUpdate;->isRefLogIncludingResult()Z

    move-result v0

    if-eqz v0, :cond_29

    .line 475
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase$FileReftableRefUpdate;->getRefLogMessage()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v1, ": "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/RefUpdate$Result;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    .line 474
    invoke-virtual {p0, v0, v1}, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase$FileReftableRefUpdate;->setRefLogMessage(Ljava/lang/String;Z)V

    .line 479
    :cond_29
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase$FileReftableRefUpdate;->this$0:Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase;

    new-instance v1, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase$FileReftableRefUpdate$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0}, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase$FileReftableRefUpdate$$ExternalSyntheticLambda2;-><init>(Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase$FileReftableRefUpdate;)V

    invoke-static {v0, v1}, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase;->access$2(Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase;Lorg/eclipse/jgit/internal/storage/file/FileReftableStack$Writer;)Z

    move-result v0

    if-nez v0, :cond_38

    .line 480
    sget-object p1, Lorg/eclipse/jgit/lib/RefUpdate$Result;->LOCK_FAILURE:Lorg/eclipse/jgit/lib/RefUpdate$Result;

    :cond_38
    return-object p1
.end method

.method protected getRefDatabase()Lorg/eclipse/jgit/lib/RefDatabase;
    .registers 2

    .line 373
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase$FileReftableRefUpdate;->this$0:Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase;

    return-object v0
.end method

.method public getRefLogIdent()Lorg/eclipse/jgit/lib/PersonIdent;
    .registers 3

    .line 444
    invoke-super {p0}, Lorg/eclipse/jgit/lib/RefUpdate;->getRefLogIdent()Lorg/eclipse/jgit/lib/PersonIdent;

    move-result-object v0

    if-nez v0, :cond_f

    .line 446
    new-instance v0, Lorg/eclipse/jgit/lib/PersonIdent;

    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase$FileReftableRefUpdate;->getRepository()Lorg/eclipse/jgit/lib/Repository;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/lib/PersonIdent;-><init>(Lorg/eclipse/jgit/lib/Repository;)V

    :cond_f
    return-object v0
.end method

.method protected getRepository()Lorg/eclipse/jgit/lib/Repository;
    .registers 2

    .line 378
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase$FileReftableRefUpdate;->this$0:Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase;

    invoke-static {v0}, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase;->access$1(Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase;)Lorg/eclipse/jgit/internal/storage/file/FileRepository;

    move-result-object v0

    return-object v0
.end method

.method protected tryLock(Z)Z
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 402
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase$FileReftableRefUpdate;->getRef()Lorg/eclipse/jgit/lib/Ref;

    move-result-object v0

    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase$FileReftableRefUpdate;->dstRef:Lorg/eclipse/jgit/lib/Ref;

    if-eqz p1, :cond_e

    .line 404
    invoke-interface {v0}, Lorg/eclipse/jgit/lib/Ref;->getLeaf()Lorg/eclipse/jgit/lib/Ref;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase$FileReftableRefUpdate;->dstRef:Lorg/eclipse/jgit/lib/Ref;

    .line 407
    :cond_e
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase$FileReftableRefUpdate;->this$0:Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase;

    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase$FileReftableRefUpdate;->dstRef:Lorg/eclipse/jgit/lib/Ref;

    invoke-interface {v0}, Lorg/eclipse/jgit/lib/Ref;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase;->exactRef(Ljava/lang/String;)Lorg/eclipse/jgit/lib/Ref;

    move-result-object p1

    if-eqz p1, :cond_23

    .line 409
    invoke-interface {p1}, Lorg/eclipse/jgit/lib/Ref;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase$FileReftableRefUpdate;->setOldObjectId(Lorg/eclipse/jgit/lib/ObjectId;)V

    :cond_23
    const/4 p1, 0x1

    return p1
.end method

.method protected unlock()V
    .registers 1

    return-void
.end method

.method public update(Lorg/eclipse/jgit/revwalk/RevWalk;)Lorg/eclipse/jgit/lib/RefUpdate$Result;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 393
    :try_start_1
    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase$FileReftableRefUpdate;->rw:Lorg/eclipse/jgit/revwalk/RevWalk;

    .line 394
    invoke-super {p0, p1}, Lorg/eclipse/jgit/lib/RefUpdate;->update(Lorg/eclipse/jgit/revwalk/RevWalk;)Lorg/eclipse/jgit/lib/RefUpdate$Result;

    move-result-object p1
    :try_end_7
    .catchall {:try_start_1 .. :try_end_7} :catchall_a

    .line 396
    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase$FileReftableRefUpdate;->rw:Lorg/eclipse/jgit/revwalk/RevWalk;

    return-object p1

    :catchall_a
    move-exception p1

    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase$FileReftableRefUpdate;->rw:Lorg/eclipse/jgit/revwalk/RevWalk;

    .line 397
    throw p1
.end method

.method writeDelete(Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;)V
    .registers 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 452
    new-instance v0, Lorg/eclipse/jgit/lib/ObjectIdRef$Unpeeled;

    sget-object v1, Lorg/eclipse/jgit/lib/Ref$Storage;->NEW:Lorg/eclipse/jgit/lib/Ref$Storage;

    .line 453
    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase$FileReftableRefUpdate;->dstRef:Lorg/eclipse/jgit/lib/Ref;

    invoke-interface {v2}, Lorg/eclipse/jgit/lib/Ref;->getName()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    .line 452
    invoke-direct {v0, v1, v2, v3}, Lorg/eclipse/jgit/lib/ObjectIdRef$Unpeeled;-><init>(Lorg/eclipse/jgit/lib/Ref$Storage;Ljava/lang/String;Lorg/eclipse/jgit/lib/ObjectId;)V

    .line 454
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase$FileReftableRefUpdate;->this$0:Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase;

    invoke-static {v1}, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase;->access$0(Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase;)Lorg/eclipse/jgit/internal/storage/reftable/ReftableDatabase;

    move-result-object v1

    invoke-virtual {v1}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableDatabase;->nextUpdateIndex()J

    move-result-wide v4

    .line 455
    invoke-virtual {p1, v4, v5}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->setMinUpdateIndex(J)Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;

    move-result-object v1

    invoke-virtual {v1, v4, v5}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->setMaxUpdateIndex(J)Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;

    move-result-object v1

    invoke-virtual {v1}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->begin()Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;

    move-result-object v1

    .line 456
    invoke-virtual {v1, v0}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->writeRef(Lorg/eclipse/jgit/lib/Ref;)V

    .line 458
    invoke-static {}, Lorg/eclipse/jgit/lib/ObjectId;->zeroId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v0

    .line 459
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase$FileReftableRefUpdate;->this$0:Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase;

    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase$FileReftableRefUpdate;->dstRef:Lorg/eclipse/jgit/lib/Ref;

    invoke-interface {v2}, Lorg/eclipse/jgit/lib/Ref;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase;->exactRef(Ljava/lang/String;)Lorg/eclipse/jgit/lib/Ref;

    move-result-object v1

    if-eqz v1, :cond_47

    .line 461
    invoke-interface {v1}, Lorg/eclipse/jgit/lib/Ref;->getLeaf()Lorg/eclipse/jgit/lib/Ref;

    move-result-object v1

    .line 462
    invoke-interface {v1}, Lorg/eclipse/jgit/lib/Ref;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v2

    if-eqz v2, :cond_47

    .line 463
    invoke-interface {v1}, Lorg/eclipse/jgit/lib/Ref;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v0

    :cond_47
    move-object v7, v0

    .line 467
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase$FileReftableRefUpdate;->dstRef:Lorg/eclipse/jgit/lib/Ref;

    invoke-interface {v0}, Lorg/eclipse/jgit/lib/Ref;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase$FileReftableRefUpdate;->getRefLogIdent()Lorg/eclipse/jgit/lib/PersonIdent;

    move-result-object v6

    .line 468
    invoke-static {}, Lorg/eclipse/jgit/lib/ObjectId;->zeroId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v8

    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase$FileReftableRefUpdate;->getRefLogMessage()Ljava/lang/String;

    move-result-object v9

    move-object v2, p1

    .line 467
    invoke-virtual/range {v2 .. v9}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->writeLog(Ljava/lang/String;JLorg/eclipse/jgit/lib/PersonIdent;Lorg/eclipse/jgit/lib/ObjectId;Lorg/eclipse/jgit/lib/ObjectId;Ljava/lang/String;)V

    return-void
.end method

.method writeLink(Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;)V
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 503
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase$FileReftableRefUpdate;->this$0:Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase;

    invoke-static {v0}, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase;->access$0(Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase;)Lorg/eclipse/jgit/internal/storage/reftable/ReftableDatabase;

    move-result-object v0

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableDatabase;->nextUpdateIndex()J

    move-result-wide v3

    .line 504
    invoke-virtual {p1, v3, v4}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->setMinUpdateIndex(J)Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;

    move-result-object v0

    invoke-virtual {v0, v3, v4}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->setMaxUpdateIndex(J)Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;

    move-result-object v0

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->begin()Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;

    move-result-object v0

    .line 505
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase$FileReftableRefUpdate;->dstRef:Lorg/eclipse/jgit/lib/Ref;

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->writeRef(Lorg/eclipse/jgit/lib/Ref;)V

    .line 507
    invoke-static {}, Lorg/eclipse/jgit/lib/ObjectId;->zeroId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v0

    .line 508
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase$FileReftableRefUpdate;->this$0:Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase;

    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase$FileReftableRefUpdate;->dstRef:Lorg/eclipse/jgit/lib/Ref;

    invoke-interface {v2}, Lorg/eclipse/jgit/lib/Ref;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase;->exactRef(Ljava/lang/String;)Lorg/eclipse/jgit/lib/Ref;

    move-result-object v1

    if-eqz v1, :cond_3b

    .line 510
    invoke-interface {v1}, Lorg/eclipse/jgit/lib/Ref;->getLeaf()Lorg/eclipse/jgit/lib/Ref;

    move-result-object v1

    .line 511
    invoke-interface {v1}, Lorg/eclipse/jgit/lib/Ref;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v2

    if-eqz v2, :cond_3b

    .line 512
    invoke-interface {v1}, Lorg/eclipse/jgit/lib/Ref;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v0

    :cond_3b
    move-object v6, v0

    .line 516
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase$FileReftableRefUpdate;->dstRef:Lorg/eclipse/jgit/lib/Ref;

    invoke-interface {v0}, Lorg/eclipse/jgit/lib/Ref;->getLeaf()Lorg/eclipse/jgit/lib/Ref;

    move-result-object v0

    .line 517
    invoke-static {}, Lorg/eclipse/jgit/lib/ObjectId;->zeroId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v1

    .line 518
    invoke-interface {v0}, Lorg/eclipse/jgit/lib/Ref;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v2

    if-eqz v2, :cond_52

    .line 519
    invoke-interface {v0}, Lorg/eclipse/jgit/lib/Ref;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v0

    move-object v7, v0

    goto :goto_53

    :cond_52
    move-object v7, v1

    .line 522
    :goto_53
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase$FileReftableRefUpdate;->dstRef:Lorg/eclipse/jgit/lib/Ref;

    invoke-interface {v0}, Lorg/eclipse/jgit/lib/Ref;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase$FileReftableRefUpdate;->getRefLogIdent()Lorg/eclipse/jgit/lib/PersonIdent;

    move-result-object v5

    .line 523
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase$FileReftableRefUpdate;->getRefLogMessage()Ljava/lang/String;

    move-result-object v8

    move-object v1, p1

    .line 522
    invoke-virtual/range {v1 .. v8}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->writeLog(Ljava/lang/String;JLorg/eclipse/jgit/lib/PersonIdent;Lorg/eclipse/jgit/lib/ObjectId;Lorg/eclipse/jgit/lib/ObjectId;Ljava/lang/String;)V

    return-void
.end method

.method writeUpdate(Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;)V
    .registers 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 417
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase$FileReftableRefUpdate;->rw:Lorg/eclipse/jgit/revwalk/RevWalk;

    if-eqz v0, :cond_3c

    invoke-static {}, Lorg/eclipse/jgit/lib/ObjectId;->zeroId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v0

    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase$FileReftableRefUpdate;->getNewObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/lib/ObjectId;->equals(Lorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result v0

    if-nez v0, :cond_3c

    .line 418
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase$FileReftableRefUpdate;->rw:Lorg/eclipse/jgit/revwalk/RevWalk;

    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase$FileReftableRefUpdate;->getNewObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/revwalk/RevWalk;->parseAny(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/revwalk/RevObject;

    move-result-object v0

    .line 419
    instance-of v1, v0, Lorg/eclipse/jgit/revwalk/RevTag;

    if-eqz v1, :cond_3c

    .line 420
    new-instance v1, Lorg/eclipse/jgit/lib/ObjectIdRef$PeeledTag;

    sget-object v2, Lorg/eclipse/jgit/lib/Ref$Storage;->PACKED:Lorg/eclipse/jgit/lib/Ref$Storage;

    .line 421
    iget-object v3, p0, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase$FileReftableRefUpdate;->dstRef:Lorg/eclipse/jgit/lib/Ref;

    invoke-interface {v3}, Lorg/eclipse/jgit/lib/Ref;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase$FileReftableRefUpdate;->getNewObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v4

    .line 422
    iget-object v5, p0, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase$FileReftableRefUpdate;->rw:Lorg/eclipse/jgit/revwalk/RevWalk;

    invoke-virtual {v5, v0}, Lorg/eclipse/jgit/revwalk/RevWalk;->peel(Lorg/eclipse/jgit/revwalk/RevObject;)Lorg/eclipse/jgit/revwalk/RevObject;

    move-result-object v0

    invoke-virtual {v0}, Lorg/eclipse/jgit/revwalk/RevObject;->copy()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v0

    .line 420
    invoke-direct {v1, v2, v3, v4, v0}, Lorg/eclipse/jgit/lib/ObjectIdRef$PeeledTag;-><init>(Lorg/eclipse/jgit/lib/Ref$Storage;Ljava/lang/String;Lorg/eclipse/jgit/lib/ObjectId;Lorg/eclipse/jgit/lib/ObjectId;)V

    goto :goto_3d

    :cond_3c
    const/4 v1, 0x0

    :goto_3d
    if-nez v1, :cond_50

    .line 426
    new-instance v1, Lorg/eclipse/jgit/lib/ObjectIdRef$PeeledNonTag;

    sget-object v0, Lorg/eclipse/jgit/lib/Ref$Storage;->PACKED:Lorg/eclipse/jgit/lib/Ref$Storage;

    .line 427
    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase$FileReftableRefUpdate;->dstRef:Lorg/eclipse/jgit/lib/Ref;

    invoke-interface {v2}, Lorg/eclipse/jgit/lib/Ref;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase$FileReftableRefUpdate;->getNewObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v3

    .line 426
    invoke-direct {v1, v0, v2, v3}, Lorg/eclipse/jgit/lib/ObjectIdRef$PeeledNonTag;-><init>(Lorg/eclipse/jgit/lib/Ref$Storage;Ljava/lang/String;Lorg/eclipse/jgit/lib/ObjectId;)V

    .line 430
    :cond_50
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase$FileReftableRefUpdate;->this$0:Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase;

    invoke-static {v0}, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase;->access$0(Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase;)Lorg/eclipse/jgit/internal/storage/reftable/ReftableDatabase;

    move-result-object v0

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableDatabase;->nextUpdateIndex()J

    move-result-wide v4

    .line 431
    invoke-virtual {p1, v4, v5}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->setMinUpdateIndex(J)Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;

    move-result-object v0

    invoke-virtual {v0, v4, v5}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->setMaxUpdateIndex(J)Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;

    move-result-object v0

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->begin()Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;

    move-result-object v0

    .line 432
    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->writeRef(Lorg/eclipse/jgit/lib/Ref;)V

    .line 434
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase$FileReftableRefUpdate;->getOldObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v0

    if-nez v0, :cond_73

    .line 436
    invoke-static {}, Lorg/eclipse/jgit/lib/ObjectId;->zeroId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v0

    :cond_73
    move-object v7, v0

    .line 438
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase$FileReftableRefUpdate;->dstRef:Lorg/eclipse/jgit/lib/Ref;

    invoke-interface {v0}, Lorg/eclipse/jgit/lib/Ref;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase$FileReftableRefUpdate;->getRefLogIdent()Lorg/eclipse/jgit/lib/PersonIdent;

    move-result-object v6

    .line 439
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase$FileReftableRefUpdate;->getNewObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v8

    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase$FileReftableRefUpdate;->getRefLogMessage()Ljava/lang/String;

    move-result-object v9

    move-object v2, p1

    .line 438
    invoke-virtual/range {v2 .. v9}, Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;->writeLog(Ljava/lang/String;JLorg/eclipse/jgit/lib/PersonIdent;Lorg/eclipse/jgit/lib/ObjectId;Lorg/eclipse/jgit/lib/ObjectId;Ljava/lang/String;)V

    return-void
.end method

###### Class org.eclipse.jgit.internal.storage.file.FileReftableDatabase$FileReftableRefUpdate$$ExternalSyntheticLambda0 (org.eclipse.jgit.internal.storage.file.FileReftableDatabase$FileReftableRefUpdate$$ExternalSyntheticLambda0)
.class public final synthetic Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase$FileReftableRefUpdate$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lorg/eclipse/jgit/internal/storage/file/FileReftableStack$Writer;


# instance fields
.field public final synthetic f$0:Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase$FileReftableRefUpdate;


# direct methods
.method public synthetic constructor <init>(Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase$FileReftableRefUpdate;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase$FileReftableRefUpdate$$ExternalSyntheticLambda0;->f$0:Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase$FileReftableRefUpdate;

    return-void
.end method


# virtual methods
.method public final call(Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;)V
    .registers 3

    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase$FileReftableRefUpdate$$ExternalSyntheticLambda0;->f$0:Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase$FileReftableRefUpdate;

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase$FileReftableRefUpdate;->writeDelete(Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;)V

    return-void
.end method

###### Class org.eclipse.jgit.internal.storage.file.FileReftableDatabase$FileReftableRefUpdate$$ExternalSyntheticLambda1 (org.eclipse.jgit.internal.storage.file.FileReftableDatabase$FileReftableRefUpdate$$ExternalSyntheticLambda1)
.class public final synthetic Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase$FileReftableRefUpdate$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lorg/eclipse/jgit/internal/storage/file/FileReftableStack$Writer;


# instance fields
.field public final synthetic f$0:Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase$FileReftableRefUpdate;


# direct methods
.method public synthetic constructor <init>(Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase$FileReftableRefUpdate;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase$FileReftableRefUpdate$$ExternalSyntheticLambda1;->f$0:Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase$FileReftableRefUpdate;

    return-void
.end method


# virtual methods
.method public final call(Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;)V
    .registers 3

    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase$FileReftableRefUpdate$$ExternalSyntheticLambda1;->f$0:Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase$FileReftableRefUpdate;

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase$FileReftableRefUpdate;->writeLink(Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;)V

    return-void
.end method

###### Class org.eclipse.jgit.internal.storage.file.FileReftableDatabase$FileReftableRefUpdate$$ExternalSyntheticLambda2 (org.eclipse.jgit.internal.storage.file.FileReftableDatabase$FileReftableRefUpdate$$ExternalSyntheticLambda2)
.class public final synthetic Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase$FileReftableRefUpdate$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lorg/eclipse/jgit/internal/storage/file/FileReftableStack$Writer;


# instance fields
.field public final synthetic f$0:Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase$FileReftableRefUpdate;


# direct methods
.method public synthetic constructor <init>(Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase$FileReftableRefUpdate;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase$FileReftableRefUpdate$$ExternalSyntheticLambda2;->f$0:Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase$FileReftableRefUpdate;

    return-void
.end method


# virtual methods
.method public final call(Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;)V
    .registers 3

    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase$FileReftableRefUpdate$$ExternalSyntheticLambda2;->f$0:Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase$FileReftableRefUpdate;

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase$FileReftableRefUpdate;->writeUpdate(Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;)V

    return-void
.end method

###### Class org.eclipse.jgit.internal.storage.file.FileReftableDatabase$$ExternalSyntheticLambda0 (org.eclipse.jgit.internal.storage.file.FileReftableDatabase$$ExternalSyntheticLambda0)
.class public final synthetic Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase;


# direct methods
.method public synthetic constructor <init>(Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase$$ExternalSyntheticLambda0;->f$0:Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase$$ExternalSyntheticLambda0;->f$0:Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase;

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase;->lambda$0$org-eclipse-jgit-internal-storage-file-FileReftableDatabase()V

    return-void
.end method

###### Class org.eclipse.jgit.internal.storage.file.FileReftableDatabase$$ExternalSyntheticLambda1 (org.eclipse.jgit.internal.storage.file.FileReftableDatabase$$ExternalSyntheticLambda1)
.class public final synthetic Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Supplier;


# instance fields
.field public final synthetic f$0:Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase;


# direct methods
.method public synthetic constructor <init>(Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase$$ExternalSyntheticLambda1;->f$0:Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase;

    return-void
.end method


# virtual methods
.method public final get()Ljava/lang/Object;
    .registers 2

    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase$$ExternalSyntheticLambda1;->f$0:Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase;

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase;->lambda$1$org-eclipse-jgit-internal-storage-file-FileReftableDatabase()Lorg/eclipse/jgit/lib/Config;

    move-result-object v0

    return-object v0
.end method

###### Class org.eclipse.jgit.internal.storage.file.FileReftableDatabase$$ExternalSyntheticLambda2 (org.eclipse.jgit.internal.storage.file.FileReftableDatabase$$ExternalSyntheticLambda2)
.class public final synthetic Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Supplier;


# instance fields
.field public final synthetic f$0:Lorg/eclipse/jgit/internal/storage/file/FileRepository;


# direct methods
.method public synthetic constructor <init>(Lorg/eclipse/jgit/internal/storage/file/FileRepository;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase$$ExternalSyntheticLambda2;->f$0:Lorg/eclipse/jgit/internal/storage/file/FileRepository;

    return-void
.end method


# virtual methods
.method public final get()Ljava/lang/Object;
    .registers 2

    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase$$ExternalSyntheticLambda2;->f$0:Lorg/eclipse/jgit/internal/storage/file/FileRepository;

    invoke-static {v0}, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase;->lambda$2(Lorg/eclipse/jgit/internal/storage/file/FileRepository;)Lorg/eclipse/jgit/lib/Config;

    move-result-object v0

    return-object v0
.end method

###### Class org.eclipse.jgit.internal.storage.file.FileReftableDatabase$$ExternalSyntheticLambda3 (org.eclipse.jgit.internal.storage.file.FileReftableDatabase$$ExternalSyntheticLambda3)
.class public final synthetic Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lorg/eclipse/jgit/internal/storage/file/FileReftableStack$Writer;


# instance fields
.field public final synthetic f$0:Lorg/eclipse/jgit/internal/storage/file/FileRepository;

.field public final synthetic f$1:Z


# direct methods
.method public synthetic constructor <init>(Lorg/eclipse/jgit/internal/storage/file/FileRepository;Z)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase$$ExternalSyntheticLambda3;->f$0:Lorg/eclipse/jgit/internal/storage/file/FileRepository;

    iput-boolean p2, p0, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase$$ExternalSyntheticLambda3;->f$1:Z

    return-void
.end method


# virtual methods
.method public final call(Lorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;)V
    .registers 4

    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase$$ExternalSyntheticLambda3;->f$0:Lorg/eclipse/jgit/internal/storage/file/FileRepository;

    iget-boolean v1, p0, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase$$ExternalSyntheticLambda3;->f$1:Z

    invoke-static {v0, v1, p1}, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase;->lambda$3(Lorg/eclipse/jgit/internal/storage/file/FileRepository;ZLorg/eclipse/jgit/internal/storage/reftable/ReftableWriter;)V

    return-void
.end method
