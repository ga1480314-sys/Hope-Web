###### Class org.eclipse.jgit.internal.storage.file.RefDirectory (org.eclipse.jgit.internal.storage.file.RefDirectory)
.class public Lorg/eclipse/jgit/internal/storage/file/RefDirectory;
.super Lorg/eclipse/jgit/lib/RefDatabase;
.source "RefDirectory.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/internal/storage/file/RefDirectory$LooseNonTag;,
        Lorg/eclipse/jgit/internal/storage/file/RefDirectory$LoosePeeledTag;,
        Lorg/eclipse/jgit/internal/storage/file/RefDirectory$LooseRef;,
        Lorg/eclipse/jgit/internal/storage/file/RefDirectory$LooseScanner;,
        Lorg/eclipse/jgit/internal/storage/file/RefDirectory$LooseSymbolicRef;,
        Lorg/eclipse/jgit/internal/storage/file/RefDirectory$LooseUnpeeled;,
        Lorg/eclipse/jgit/internal/storage/file/RefDirectory$PackedRefList;
    }
.end annotation


# static fields
.field static final synthetic $assertionsDisabled:Z = false

.field private static final LOG:Lorg/slf4j/Logger;

.field private static final NO_PACKED_REFS:Lorg/eclipse/jgit/internal/storage/file/RefDirectory$PackedRefList;

.field public static final PACKED_REFS_HEADER:Ljava/lang/String; = "# pack-refs with:"

.field public static final PACKED_REFS_PEELED:Ljava/lang/String; = " peeled"

.field private static final RETRY_SLEEP_MS:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field public static final SYMREF:Ljava/lang/String; = "ref: "

.field private static final additionalRefsNames:[Ljava/lang/String;


# instance fields
.field private final gitDir:Ljava/io/File;

.field final inProcessPackedRefsLock:Ljava/util/concurrent/locks/ReentrantLock;

.field private final lastNotifiedModCnt:Ljava/util/concurrent/atomic/AtomicInteger;

.field final logsDir:Ljava/io/File;

.field final logsRefsDir:Ljava/io/File;

.field private final looseRefs:Ljava/util/concurrent/atomic/AtomicReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/atomic/AtomicReference<",
            "Lorg/eclipse/jgit/util/RefList<",
            "Lorg/eclipse/jgit/internal/storage/file/RefDirectory$LooseRef;",
            ">;>;"
        }
    .end annotation
.end field

.field private final modCnt:Ljava/util/concurrent/atomic/AtomicInteger;

.field final packedRefs:Ljava/util/concurrent/atomic/AtomicReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/atomic/AtomicReference<",
            "Lorg/eclipse/jgit/internal/storage/file/RefDirectory$PackedRefList;",
            ">;"
        }
    .end annotation
.end field

.field final packedRefsFile:Ljava/io/File;

.field private final parent:Lorg/eclipse/jgit/internal/storage/file/FileRepository;

.field final refsDir:Ljava/io/File;

.field private retrySleepMs:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 5

    .line 101
    const-class v0, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;

    invoke-static {v0}, Lorg/slf4j/LoggerFactory;->getLogger(Ljava/lang/Class;)Lorg/slf4j/Logger;

    move-result-object v0

    .line 100
    sput-object v0, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->LOG:Lorg/slf4j/Logger;

    const-string v0, "ORIG_HEAD"

    const-string v1, "CHERRY_PICK_HEAD"

    const-string v2, "MERGE_HEAD"

    const-string v3, "FETCH_HEAD"

    .line 115
    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    .line 113
    sput-object v0, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->additionalRefsNames:[Ljava/lang/String;

    const/4 v0, 0x6

    new-array v0, v0, [Ljava/lang/Integer;

    const/4 v1, 0x0

    .line 119
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v0, v1

    const/16 v1, 0x64

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x1

    aput-object v1, v0, v2

    const/16 v1, 0xc8

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x2

    aput-object v1, v0, v2

    const/16 v1, 0x190

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x3

    aput-object v1, v0, v2

    const/16 v1, 0x320

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x4

    aput-object v1, v0, v2

    const/16 v1, 0x640

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x5

    aput-object v1, v0, v2

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    sput-object v0, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->RETRY_SLEEP_MS:Ljava/util/List;

    .line 1334
    new-instance v0, Lorg/eclipse/jgit/internal/storage/file/RefDirectory$PackedRefList;

    .line 1335
    invoke-static {}, Lorg/eclipse/jgit/util/RefList;->emptyList()Lorg/eclipse/jgit/util/RefList;

    move-result-object v1

    sget-object v2, Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;->MISSING_FILE:Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;

    .line 1336
    invoke-static {}, Lorg/eclipse/jgit/lib/ObjectId;->zeroId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v3

    const/4 v4, 0x0

    .line 1334
    invoke-direct {v0, v1, v2, v3, v4}, Lorg/eclipse/jgit/internal/storage/file/RefDirectory$PackedRefList;-><init>(Lorg/eclipse/jgit/util/RefList;Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;Lorg/eclipse/jgit/lib/ObjectId;Lorg/eclipse/jgit/internal/storage/file/RefDirectory$PackedRefList;)V

    sput-object v0, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->NO_PACKED_REFS:Lorg/eclipse/jgit/internal/storage/file/RefDirectory$PackedRefList;

    return-void
.end method

.method constructor <init>(Lorg/eclipse/jgit/internal/storage/file/FileRepository;)V
    .registers 6

    .line 180
    invoke-direct {p0}, Lorg/eclipse/jgit/lib/RefDatabase;-><init>()V

    .line 141
    new-instance v0, Ljava/util/concurrent/atomic/AtomicReference;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicReference;-><init>()V

    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->looseRefs:Ljava/util/concurrent/atomic/AtomicReference;

    .line 144
    new-instance v1, Ljava/util/concurrent/atomic/AtomicReference;

    invoke-direct {v1}, Ljava/util/concurrent/atomic/AtomicReference;-><init>()V

    iput-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->packedRefs:Ljava/util/concurrent/atomic/AtomicReference;

    .line 160
    new-instance v2, Ljava/util/concurrent/locks/ReentrantLock;

    const/4 v3, 0x1

    invoke-direct {v2, v3}, Ljava/util/concurrent/locks/ReentrantLock;-><init>(Z)V

    iput-object v2, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->inProcessPackedRefsLock:Ljava/util/concurrent/locks/ReentrantLock;

    .line 168
    new-instance v2, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {v2}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>()V

    iput-object v2, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->modCnt:Ljava/util/concurrent/atomic/AtomicInteger;

    .line 176
    new-instance v2, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {v2}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>()V

    iput-object v2, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->lastNotifiedModCnt:Ljava/util/concurrent/atomic/AtomicInteger;

    .line 178
    sget-object v2, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->RETRY_SLEEP_MS:Ljava/util/List;

    iput-object v2, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->retrySleepMs:Ljava/util/List;

    .line 181
    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/file/FileRepository;->getFS()Lorg/eclipse/jgit/util/FS;

    move-result-object v2

    .line 182
    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->parent:Lorg/eclipse/jgit/internal/storage/file/FileRepository;

    .line 183
    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/file/FileRepository;->getDirectory()Ljava/io/File;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->gitDir:Ljava/io/File;

    const-string v3, "refs/"

    .line 184
    invoke-virtual {v2, p1, v3}, Lorg/eclipse/jgit/util/FS;->resolve(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v3

    iput-object v3, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->refsDir:Ljava/io/File;

    const-string v3, "logs"

    .line 185
    invoke-virtual {v2, p1, v3}, Lorg/eclipse/jgit/util/FS;->resolve(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v3

    iput-object v3, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->logsDir:Ljava/io/File;

    const-string v3, "logs/refs/"

    .line 186
    invoke-virtual {v2, p1, v3}, Lorg/eclipse/jgit/util/FS;->resolve(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v3

    iput-object v3, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->logsRefsDir:Ljava/io/File;

    const-string v3, "packed-refs"

    .line 187
    invoke-virtual {v2, p1, v3}, Lorg/eclipse/jgit/util/FS;->resolve(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->packedRefsFile:Ljava/io/File;

    .line 189
    invoke-static {}, Lorg/eclipse/jgit/util/RefList;->emptyList()Lorg/eclipse/jgit/util/RefList;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/util/concurrent/atomic/AtomicReference;->set(Ljava/lang/Object;)V

    .line 190
    sget-object p1, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->NO_PACKED_REFS:Lorg/eclipse/jgit/internal/storage/file/RefDirectory$PackedRefList;

    invoke-virtual {v1, p1}, Ljava/util/concurrent/atomic/AtomicReference;->set(Ljava/lang/Object;)V

    return-void
.end method

.method static synthetic access$3(Lorg/eclipse/jgit/internal/storage/file/RefDirectory;)Ljava/util/concurrent/atomic/AtomicInteger;
    .registers 1

    .line 168
    iget-object p0, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->modCnt:Ljava/util/concurrent/atomic/AtomicInteger;

    return-object p0
.end method

.method private clearReferences()V
    .registers 3

    .line 233
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->looseRefs:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-static {}, Lorg/eclipse/jgit/util/RefList;->emptyList()Lorg/eclipse/jgit/util/RefList;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicReference;->set(Ljava/lang/Object;)V

    .line 234
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->packedRefs:Ljava/util/concurrent/atomic/AtomicReference;

    sget-object v1, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->NO_PACKED_REFS:Lorg/eclipse/jgit/internal/storage/file/RefDirectory$PackedRefList;

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicReference;->set(Ljava/lang/Object;)V

    return-void
.end method

.method private static copy(Ljava/lang/String;II)Ljava/lang/String;
    .registers 5

    .line 985
    new-instance v0, Ljava/lang/StringBuilder;

    sub-int v1, p2, p1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    invoke-virtual {v0, p0, p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;II)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static delete(Ljava/io/File;I)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 1234
    invoke-static {p0, p1, v0}, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->delete(Ljava/io/File;ILorg/eclipse/jgit/internal/storage/file/LockFile;)V

    return-void
.end method

.method private static delete(Ljava/io/File;ILorg/eclipse/jgit/internal/storage/file/LockFile;)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1239
    invoke-virtual {p0}, Ljava/io/File;->delete()Z

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-nez v0, :cond_23

    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result v0

    if-nez v0, :cond_f

    goto :goto_23

    .line 1240
    :cond_f
    new-instance p1, Ljava/io/IOException;

    .line 1241
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p2

    iget-object p2, p2, Lorg/eclipse/jgit/internal/JGitText;->fileCannotBeDeleted:Ljava/lang/String;

    new-array v0, v1, [Ljava/lang/Object;

    aput-object p0, v0, v2

    .line 1240
    invoke-static {p2, v0}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_23
    :goto_23
    if-eqz p2, :cond_28

    .line 1245
    invoke-virtual {p2}, Lorg/eclipse/jgit/internal/storage/file/LockFile;->unlock()V

    .line 1247
    :cond_28
    invoke-virtual {p0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object p0

    move p2, v2

    :goto_2d
    if-lt p2, p1, :cond_30

    goto :goto_52

    .line 1250
    :cond_30
    :try_start_30
    invoke-virtual {p0}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v0

    invoke-static {v0}, Ljava/nio/file/Files;->deleteIfExists(Ljava/nio/file/Path;)Z
    :try_end_37
    .catch Ljava/nio/file/DirectoryNotEmptyException; {:try_start_30 .. :try_end_37} :catch_52
    .catch Ljava/io/IOException; {:try_start_30 .. :try_end_37} :catch_3e

    .line 1260
    invoke-virtual {p0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object p0

    add-int/lit8 p2, p2, 0x1

    goto :goto_2d

    :catch_3e
    move-exception p1

    .line 1256
    sget-object p2, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->LOG:Lorg/slf4j/Logger;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->unableToRemovePath:Ljava/lang/String;

    new-array v1, v1, [Ljava/lang/Object;

    aput-object p0, v1, v2

    invoke-static {v0, v1}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-interface {p2, p0, p1}, Lorg/slf4j/Logger;->warn(Ljava/lang/String;Ljava/lang/Throwable;)V

    :catch_52
    :goto_52
    return-void
.end method

.method private doPeel(Lorg/eclipse/jgit/lib/Ref;)Lorg/eclipse/jgit/lib/ObjectIdRef;
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/MissingObjectException;,
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 530
    :try_start_1
    new-instance v1, Lorg/eclipse/jgit/revwalk/RevWalk;

    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->getRepository()Lorg/eclipse/jgit/lib/Repository;

    move-result-object v2

    invoke-direct {v1, v2}, Lorg/eclipse/jgit/revwalk/RevWalk;-><init>(Lorg/eclipse/jgit/lib/Repository;)V
    :try_end_a
    .catchall {:try_start_1 .. :try_end_a} :catchall_4e

    .line 531
    :try_start_a
    invoke-interface {p1}, Lorg/eclipse/jgit/lib/Ref;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v2

    invoke-virtual {v1, v2}, Lorg/eclipse/jgit/revwalk/RevWalk;->parseAny(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/revwalk/RevObject;

    move-result-object v2

    .line 532
    instance-of v3, v2, Lorg/eclipse/jgit/revwalk/RevTag;

    if-eqz v3, :cond_33

    .line 533
    new-instance v3, Lorg/eclipse/jgit/lib/ObjectIdRef$PeeledTag;

    invoke-interface {p1}, Lorg/eclipse/jgit/lib/Ref;->getStorage()Lorg/eclipse/jgit/lib/Ref$Storage;

    move-result-object v4

    .line 534
    invoke-interface {p1}, Lorg/eclipse/jgit/lib/Ref;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-interface {p1}, Lorg/eclipse/jgit/lib/Ref;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p1

    invoke-virtual {v1, v2}, Lorg/eclipse/jgit/revwalk/RevWalk;->peel(Lorg/eclipse/jgit/revwalk/RevObject;)Lorg/eclipse/jgit/revwalk/RevObject;

    move-result-object v2

    invoke-virtual {v2}, Lorg/eclipse/jgit/revwalk/RevObject;->copy()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v2

    .line 533
    invoke-direct {v3, v4, v5, p1, v2}, Lorg/eclipse/jgit/lib/ObjectIdRef$PeeledTag;-><init>(Lorg/eclipse/jgit/lib/Ref$Storage;Ljava/lang/String;Lorg/eclipse/jgit/lib/ObjectId;Lorg/eclipse/jgit/lib/ObjectId;)V
    :try_end_2f
    .catchall {:try_start_a .. :try_end_2f} :catchall_48

    .line 538
    :try_start_2f
    invoke-virtual {v1}, Lorg/eclipse/jgit/revwalk/RevWalk;->close()V
    :try_end_32
    .catchall {:try_start_2f .. :try_end_32} :catchall_4e

    return-object v3

    .line 536
    :cond_33
    :try_start_33
    new-instance v2, Lorg/eclipse/jgit/lib/ObjectIdRef$PeeledNonTag;

    invoke-interface {p1}, Lorg/eclipse/jgit/lib/Ref;->getStorage()Lorg/eclipse/jgit/lib/Ref$Storage;

    move-result-object v3

    .line 537
    invoke-interface {p1}, Lorg/eclipse/jgit/lib/Ref;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-interface {p1}, Lorg/eclipse/jgit/lib/Ref;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p1

    .line 536
    invoke-direct {v2, v3, v4, p1}, Lorg/eclipse/jgit/lib/ObjectIdRef$PeeledNonTag;-><init>(Lorg/eclipse/jgit/lib/Ref$Storage;Ljava/lang/String;Lorg/eclipse/jgit/lib/ObjectId;)V
    :try_end_44
    .catchall {:try_start_33 .. :try_end_44} :catchall_48

    .line 538
    :try_start_44
    invoke-virtual {v1}, Lorg/eclipse/jgit/revwalk/RevWalk;->close()V

    return-object v2

    :catchall_48
    move-exception p1

    move-object v0, p1

    invoke-virtual {v1}, Lorg/eclipse/jgit/revwalk/RevWalk;->close()V

    throw v0
    :try_end_4e
    .catchall {:try_start_44 .. :try_end_4e} :catchall_4e

    :catchall_4e
    move-exception p1

    if-eqz v0, :cond_57

    if-eq v0, p1, :cond_56

    invoke-virtual {v0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_56
    move-object p1, v0

    :cond_57
    throw p1
.end method

.method private hasDanglingHead()Z
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-string v0, "HEAD"

    .line 1174
    invoke-virtual {p0, v0}, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->exactRef(Ljava/lang/String;)Lorg/eclipse/jgit/lib/Ref;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1c

    .line 1176
    invoke-interface {v0}, Lorg/eclipse/jgit/lib/Ref;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v0

    if-eqz v0, :cond_1a

    .line 1177
    invoke-static {}, Lorg/eclipse/jgit/lib/ObjectId;->zeroId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v2

    invoke-virtual {v0, v2}, Lorg/eclipse/jgit/lib/ObjectId;->equals(Lorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result v0

    if-nez v0, :cond_1a

    return v1

    :cond_1a
    const/4 v0, 0x1

    return v0

    :cond_1c
    return v1
.end method

.method private hasLooseRef()Z
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 1183
    :try_start_1
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->refsDir:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v1

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/nio/file/FileVisitOption;

    invoke-static {v1, v2}, Ljava/nio/file/Files;->walk(Ljava/nio/file/Path;[Ljava/nio/file/FileVisitOption;)Ljava/util/stream/Stream;

    move-result-object v1
    :try_end_e
    .catchall {:try_start_1 .. :try_end_e} :catchall_24

    .line 1184
    :try_start_e
    new-instance v2, Lorg/eclipse/jgit/internal/storage/file/RefDirectory$$ExternalSyntheticLambda0;

    invoke-direct {v2}, Lorg/eclipse/jgit/internal/storage/file/RefDirectory$$ExternalSyntheticLambda0;-><init>()V

    invoke-interface {v1, v2}, Ljava/util/stream/Stream;->anyMatch(Ljava/util/function/Predicate;)Z

    move-result v2
    :try_end_17
    .catchall {:try_start_e .. :try_end_17} :catchall_1d

    if-eqz v1, :cond_1c

    .line 1185
    :try_start_19
    invoke-interface {v1}, Ljava/util/stream/Stream;->close()V

    :cond_1c
    return v2

    :catchall_1d
    move-exception v0

    if-eqz v1, :cond_23

    invoke-interface {v1}, Ljava/util/stream/Stream;->close()V

    :cond_23
    throw v0
    :try_end_24
    .catchall {:try_start_19 .. :try_end_24} :catchall_24

    :catchall_24
    move-exception v1

    if-eqz v0, :cond_2d

    if-eq v0, v1, :cond_2e

    invoke-virtual {v0, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_2e

    :cond_2d
    move-object v0, v1

    :cond_2e
    :goto_2e
    throw v0
.end method

.method private static isSymRef([BI)Z
    .registers 5

    const/4 v0, 0x6

    const/4 v1, 0x0

    if-ge p1, v0, :cond_5

    return v1

    .line 1156
    :cond_5
    aget-byte p1, p0, v1

    const/16 v0, 0x72

    if-ne p1, v0, :cond_28

    const/4 p1, 0x1

    .line 1157
    aget-byte v0, p0, p1

    const/16 v2, 0x65

    if-ne v0, v2, :cond_28

    const/4 v0, 0x2

    .line 1158
    aget-byte v0, p0, v0

    const/16 v2, 0x66

    if-ne v0, v2, :cond_28

    const/4 v0, 0x3

    .line 1159
    aget-byte v0, p0, v0

    const/16 v2, 0x3a

    if-ne v0, v2, :cond_28

    const/4 v0, 0x4

    .line 1160
    aget-byte p0, p0, v0

    const/16 v0, 0x20

    if-ne p0, v0, :cond_28

    return p1

    :cond_28
    return v1
.end method

.method static synthetic lambda$1(Ljava/nio/file/Path;)Z
    .registers 2

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/nio/file/LinkOption;

    invoke-static {p0, v0}, Ljava/nio/file/Files;->isRegularFile(Ljava/nio/file/Path;[Ljava/nio/file/LinkOption;)Z

    move-result p0

    return p0
.end method

.method static levelsIn(Ljava/lang/String;)I
    .registers 4

    const/16 v0, 0x2f

    .line 1228
    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    const/4 v2, 0x0

    :goto_7
    if-gez v1, :cond_a

    return v2

    :cond_a
    add-int/lit8 v2, v2, 0x1

    add-int/lit8 v1, v1, 0x1

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->indexOf(II)I

    move-result v1

    goto :goto_7
.end method

.method private lockPackedRefsOrThrow()Lorg/eclipse/jgit/internal/storage/file/LockFile;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 805
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->lockPackedRefs()Lorg/eclipse/jgit/internal/storage/file/LockFile;

    move-result-object v0

    if-eqz v0, :cond_7

    return-object v0

    .line 807
    :cond_7
    new-instance v0, Lorg/eclipse/jgit/errors/LockFailedException;

    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->packedRefsFile:Ljava/io/File;

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/errors/LockFailedException;-><init>(Ljava/io/File;)V

    throw v0
.end method

.method private static newSymbolicRef(Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;Ljava/lang/String;Ljava/lang/String;)Lorg/eclipse/jgit/internal/storage/file/RefDirectory$LooseSymbolicRef;
    .registers 6

    .line 1340
    new-instance v0, Lorg/eclipse/jgit/lib/ObjectIdRef$Unpeeled;

    sget-object v1, Lorg/eclipse/jgit/lib/Ref$Storage;->NEW:Lorg/eclipse/jgit/lib/Ref$Storage;

    const/4 v2, 0x0

    invoke-direct {v0, v1, p2, v2}, Lorg/eclipse/jgit/lib/ObjectIdRef$Unpeeled;-><init>(Lorg/eclipse/jgit/lib/Ref$Storage;Ljava/lang/String;Lorg/eclipse/jgit/lib/ObjectId;)V

    .line 1341
    new-instance p2, Lorg/eclipse/jgit/internal/storage/file/RefDirectory$LooseSymbolicRef;

    invoke-direct {p2, p0, p1, v0}, Lorg/eclipse/jgit/internal/storage/file/RefDirectory$LooseSymbolicRef;-><init>(Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;Ljava/lang/String;Lorg/eclipse/jgit/lib/Ref;)V

    return-object p2
.end method

.method private pack(Ljava/util/Collection;Ljava/util/Map;)Lorg/eclipse/jgit/internal/storage/file/RefDirectory$PackedRefList;
    .registers 19
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/eclipse/jgit/internal/storage/file/LockFile;",
            ">;)",
            "Lorg/eclipse/jgit/internal/storage/file/RefDirectory$PackedRefList;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v1, p0

    .line 682
    invoke-interface/range {p2 .. p2}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_117

    .line 685
    invoke-interface/range {p1 .. p1}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    const/4 v2, 0x0

    if-eqz v0, :cond_18

    return-object v2

    .line 688
    :cond_18
    iget-object v0, v1, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->parent:Lorg/eclipse/jgit/internal/storage/file/FileRepository;

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/file/FileRepository;->getFS()Lorg/eclipse/jgit/util/FS;

    move-result-object v0

    .line 691
    iget-object v3, v1, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->inProcessPackedRefsLock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v3}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    .line 693
    :try_start_23
    invoke-direct/range {p0 .. p0}, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->lockPackedRefsOrThrow()Lorg/eclipse/jgit/internal/storage/file/LockFile;

    move-result-object v3
    :try_end_27
    .catchall {:try_start_23 .. :try_end_27} :catchall_110

    .line 695
    :try_start_27
    invoke-virtual/range {p0 .. p0}, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->getPackedRefs()Lorg/eclipse/jgit/internal/storage/file/RefDirectory$PackedRefList;

    move-result-object v4

    .line 696
    invoke-direct/range {p0 .. p0}, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->readPackedRefs()Lorg/eclipse/jgit/internal/storage/file/RefDirectory$PackedRefList;

    move-result-object v5

    .line 700
    invoke-interface/range {p1 .. p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v6

    const/4 v7, 0x0

    move v8, v7

    :goto_35
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v9
    :try_end_39
    .catchall {:try_start_27 .. :try_end_39} :catchall_10b

    const/4 v10, 0x1

    if-nez v9, :cond_db

    if-nez v8, :cond_47

    .line 785
    :goto_3e
    :try_start_3e
    invoke-virtual {v3}, Lorg/eclipse/jgit/internal/storage/file/LockFile;->unlock()V
    :try_end_41
    .catchall {:try_start_3e .. :try_end_41} :catchall_110

    .line 788
    iget-object v0, v1, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->inProcessPackedRefsLock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    return-object v4

    .line 731
    :cond_47
    :try_start_47
    invoke-virtual {v1, v3, v5, v4, v7}, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->commitPackedRefs(Lorg/eclipse/jgit/internal/storage/file/LockFile;Lorg/eclipse/jgit/util/RefList;Lorg/eclipse/jgit/internal/storage/file/RefDirectory$PackedRefList;Z)Lorg/eclipse/jgit/internal/storage/file/RefDirectory$PackedRefList;

    move-result-object v4

    .line 735
    invoke-interface/range {p1 .. p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_4f
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-nez v8, :cond_56

    goto :goto_3e

    :cond_56
    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    .line 737
    invoke-virtual {v1, v8}, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->fileFor(Ljava/lang/String;)Ljava/io/File;

    move-result-object v9

    .line 738
    invoke-virtual {v0, v9}, Lorg/eclipse/jgit/util/FS;->exists(Ljava/io/File;)Z

    move-result v11

    if-nez v11, :cond_67

    goto :goto_4f

    :cond_67
    move-object/from16 v11, p2

    .line 742
    invoke-interface {v11, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lorg/eclipse/jgit/internal/storage/file/LockFile;

    if-nez v12, :cond_7f

    .line 745
    new-instance v12, Lorg/eclipse/jgit/internal/storage/file/LockFile;

    invoke-direct {v12, v9}, Lorg/eclipse/jgit/internal/storage/file/LockFile;-><init>(Ljava/io/File;)V

    .line 746
    invoke-virtual {v12}, Lorg/eclipse/jgit/internal/storage/file/LockFile;->lock()Z

    move-result v13
    :try_end_7a
    .catchall {:try_start_47 .. :try_end_7a} :catchall_10b

    if-nez v13, :cond_7d

    goto :goto_4f

    :cond_7d
    move v13, v10

    goto :goto_80

    :cond_7f
    move v13, v7

    .line 755
    :goto_80
    :try_start_80
    invoke-virtual {v1, v2, v8}, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->scanRef(Lorg/eclipse/jgit/internal/storage/file/RefDirectory$LooseRef;Ljava/lang/String;)Lorg/eclipse/jgit/internal/storage/file/RefDirectory$LooseRef;

    move-result-object v14

    if-eqz v14, :cond_ce

    .line 756
    invoke-interface {v14}, Lorg/eclipse/jgit/internal/storage/file/RefDirectory$LooseRef;->isSymbolic()Z

    move-result v15

    if-eqz v15, :cond_8d

    goto :goto_ce

    .line 759
    :cond_8d
    invoke-virtual {v5, v8}, Lorg/eclipse/jgit/util/RefList;->get(Ljava/lang/String;)Lorg/eclipse/jgit/lib/Ref;

    move-result-object v15

    .line 760
    invoke-interface {v14}, Lorg/eclipse/jgit/internal/storage/file/RefDirectory$LooseRef;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v14

    if-eqz v14, :cond_c8

    .line 762
    invoke-interface {v15}, Lorg/eclipse/jgit/lib/Ref;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v15

    invoke-virtual {v14, v15}, Lorg/eclipse/jgit/lib/ObjectId;->equals(Lorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result v14

    if-eqz v14, :cond_c8

    .line 765
    :goto_a1
    iget-object v14, v1, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->looseRefs:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v14}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Lorg/eclipse/jgit/util/RefList;

    .line 766
    invoke-virtual {v14, v8}, Lorg/eclipse/jgit/util/RefList;->find(Ljava/lang/String;)I

    move-result v15

    if-gez v15, :cond_b0

    goto :goto_bc

    .line 770
    :cond_b0
    invoke-virtual {v14, v15}, Lorg/eclipse/jgit/util/RefList;->remove(I)Lorg/eclipse/jgit/util/RefList;

    move-result-object v15

    .line 771
    iget-object v2, v1, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->looseRefs:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-static {v2, v14, v15}, Landroidx/lifecycle/LifecycleKt$$ExternalSyntheticBackportWithForwarding0;->m(Ljava/util/concurrent/atomic/AtomicReference;Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_c6

    .line 772
    :goto_bc
    invoke-static {v8}, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->levelsIn(Ljava/lang/String;)I

    move-result v2

    add-int/lit8 v2, v2, -0x2

    .line 773
    invoke-static {v9, v2, v12}, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->delete(Ljava/io/File;ILorg/eclipse/jgit/internal/storage/file/LockFile;)V
    :try_end_c5
    .catchall {:try_start_80 .. :try_end_c5} :catchall_d4

    goto :goto_c8

    :cond_c6
    const/4 v2, 0x0

    goto :goto_a1

    :cond_c8
    :goto_c8
    if-eqz v13, :cond_d1

    .line 777
    :goto_ca
    :try_start_ca
    invoke-virtual {v12}, Lorg/eclipse/jgit/internal/storage/file/LockFile;->unlock()V

    goto :goto_d1

    :cond_ce
    :goto_ce
    if-eqz v13, :cond_d1

    goto :goto_ca

    :cond_d1
    :goto_d1
    const/4 v2, 0x0

    goto/16 :goto_4f

    :catchall_d4
    move-exception v0

    if-eqz v13, :cond_da

    invoke-virtual {v12}, Lorg/eclipse/jgit/internal/storage/file/LockFile;->unlock()V

    .line 779
    :cond_da
    throw v0

    :cond_db
    move-object/from16 v11, p2

    .line 700
    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 701
    invoke-direct {v1, v2, v5}, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->readRef(Ljava/lang/String;Lorg/eclipse/jgit/util/RefList;)Lorg/eclipse/jgit/lib/Ref;

    move-result-object v9

    if-nez v9, :cond_ea

    goto :goto_f7

    .line 705
    :cond_ea
    invoke-interface {v9}, Lorg/eclipse/jgit/lib/Ref;->isSymbolic()Z

    move-result v12

    if-eqz v12, :cond_f1

    goto :goto_f7

    .line 709
    :cond_f1
    invoke-direct {v1, v9}, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->peeledPackedRef(Lorg/eclipse/jgit/lib/Ref;)Lorg/eclipse/jgit/lib/Ref;

    move-result-object v12

    if-ne v12, v9, :cond_fa

    :goto_f7
    const/4 v2, 0x0

    goto/16 :goto_35

    .line 718
    :cond_fa
    invoke-virtual {v5, v2}, Lorg/eclipse/jgit/util/RefList;->find(Ljava/lang/String;)I

    move-result v2

    if-ltz v2, :cond_105

    .line 720
    invoke-virtual {v5, v2, v12}, Lorg/eclipse/jgit/util/RefList;->set(ILorg/eclipse/jgit/lib/Ref;)Lorg/eclipse/jgit/util/RefList;

    move-result-object v5

    goto :goto_109

    .line 722
    :cond_105
    invoke-virtual {v5, v2, v12}, Lorg/eclipse/jgit/util/RefList;->add(ILorg/eclipse/jgit/lib/Ref;)Lorg/eclipse/jgit/util/RefList;

    move-result-object v5
    :try_end_109
    .catchall {:try_start_ca .. :try_end_109} :catchall_10b

    :goto_109
    move v8, v10

    goto :goto_f7

    :catchall_10b
    move-exception v0

    .line 785
    :try_start_10c
    invoke-virtual {v3}, Lorg/eclipse/jgit/internal/storage/file/LockFile;->unlock()V

    .line 786
    throw v0
    :try_end_110
    .catchall {:try_start_10c .. :try_end_110} :catchall_110

    :catchall_110
    move-exception v0

    .line 788
    iget-object v2, v1, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->inProcessPackedRefsLock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v2}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 789
    throw v0

    :cond_117
    move-object/from16 v11, p2

    .line 682
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/eclipse/jgit/internal/storage/file/LockFile;

    .line 683
    invoke-virtual {v2}, Lorg/eclipse/jgit/internal/storage/file/LockFile;->requireLock()V

    goto/16 :goto_a
.end method

.method private parsePackedRefs(Ljava/io/BufferedReader;)Lorg/eclipse/jgit/util/RefList;
    .registers 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/BufferedReader;",
            ")",
            "Lorg/eclipse/jgit/util/RefList<",
            "Lorg/eclipse/jgit/lib/Ref;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 932
    new-instance v0, Lorg/eclipse/jgit/util/RefList$Builder;

    invoke-direct {v0}, Lorg/eclipse/jgit/util/RefList$Builder;-><init>()V

    const/4 v1, 0x0

    const/4 v2, 0x0

    move v3, v2

    move v4, v3

    .line 938
    :cond_9
    :goto_9
    invoke-virtual {p1}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v5

    if-nez v5, :cond_19

    if-eqz v3, :cond_14

    .line 978
    invoke-virtual {v0}, Lorg/eclipse/jgit/util/RefList$Builder;->sort()V

    .line 979
    :cond_14
    invoke-virtual {v0}, Lorg/eclipse/jgit/util/RefList$Builder;->toRefList()Lorg/eclipse/jgit/util/RefList;

    move-result-object p1

    return-object p1

    .line 939
    :cond_19
    invoke-virtual {v5, v2}, Ljava/lang/String;->charAt(I)C

    move-result v6

    const/16 v7, 0x23

    if-ne v6, v7, :cond_36

    const-string v6, "# pack-refs with:"

    .line 940
    invoke-virtual {v5, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_9

    const/16 v4, 0x11

    .line 941
    invoke-virtual {v5, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v4

    const-string v5, " peeled"

    .line 942
    invoke-virtual {v4, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    goto :goto_9

    .line 947
    :cond_36
    invoke-virtual {v5, v2}, Ljava/lang/String;->charAt(I)C

    move-result v6

    const/16 v7, 0x5e

    const/4 v8, 0x1

    if-ne v6, v7, :cond_6e

    if-eqz v1, :cond_62

    .line 951
    invoke-virtual {v5, v8}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lorg/eclipse/jgit/lib/ObjectId;->fromString(Ljava/lang/String;)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v5

    .line 952
    new-instance v6, Lorg/eclipse/jgit/lib/ObjectIdRef$PeeledTag;

    sget-object v7, Lorg/eclipse/jgit/lib/Ref$Storage;->PACKED:Lorg/eclipse/jgit/lib/Ref$Storage;

    invoke-interface {v1}, Lorg/eclipse/jgit/lib/Ref;->getName()Ljava/lang/String;

    move-result-object v9

    .line 953
    invoke-interface {v1}, Lorg/eclipse/jgit/lib/Ref;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v1

    .line 952
    invoke-direct {v6, v7, v9, v1, v5}, Lorg/eclipse/jgit/lib/ObjectIdRef$PeeledTag;-><init>(Lorg/eclipse/jgit/lib/Ref$Storage;Ljava/lang/String;Lorg/eclipse/jgit/lib/ObjectId;Lorg/eclipse/jgit/lib/ObjectId;)V

    .line 954
    invoke-virtual {v0}, Lorg/eclipse/jgit/util/RefList$Builder;->size()I

    move-result v1

    sub-int/2addr v1, v8

    invoke-virtual {v0, v1, v6}, Lorg/eclipse/jgit/util/RefList$Builder;->set(ILorg/eclipse/jgit/lib/Ref;)V

    :goto_60
    move-object v1, v6

    goto :goto_9

    .line 949
    :cond_62
    new-instance p1, Ljava/io/IOException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->peeledLineBeforeRef:Ljava/lang/String;

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_6e
    const/16 v6, 0x20

    .line 958
    invoke-virtual {v5, v6}, Ljava/lang/String;->indexOf(I)I

    move-result v6

    if-ltz v6, :cond_a6

    .line 964
    invoke-virtual {v5, v2, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Lorg/eclipse/jgit/lib/ObjectId;->fromString(Ljava/lang/String;)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v7

    add-int/lit8 v6, v6, 0x1

    .line 965
    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v9

    invoke-static {v5, v6, v9}, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->copy(Ljava/lang/String;II)Ljava/lang/String;

    move-result-object v5

    if-eqz v4, :cond_92

    .line 968
    new-instance v6, Lorg/eclipse/jgit/lib/ObjectIdRef$PeeledNonTag;

    sget-object v9, Lorg/eclipse/jgit/lib/Ref$Storage;->PACKED:Lorg/eclipse/jgit/lib/Ref$Storage;

    invoke-direct {v6, v9, v5, v7}, Lorg/eclipse/jgit/lib/ObjectIdRef$PeeledNonTag;-><init>(Lorg/eclipse/jgit/lib/Ref$Storage;Ljava/lang/String;Lorg/eclipse/jgit/lib/ObjectId;)V

    goto :goto_99

    .line 970
    :cond_92
    new-instance v6, Lorg/eclipse/jgit/lib/ObjectIdRef$Unpeeled;

    sget-object v9, Lorg/eclipse/jgit/lib/Ref$Storage;->PACKED:Lorg/eclipse/jgit/lib/Ref$Storage;

    invoke-direct {v6, v9, v5, v7}, Lorg/eclipse/jgit/lib/ObjectIdRef$Unpeeled;-><init>(Lorg/eclipse/jgit/lib/Ref$Storage;Ljava/lang/String;Lorg/eclipse/jgit/lib/ObjectId;)V

    :goto_99
    if-eqz v1, :cond_a2

    .line 971
    invoke-static {v1, v6}, Lorg/eclipse/jgit/lib/RefComparator;->compareTo(Lorg/eclipse/jgit/lib/Ref;Lorg/eclipse/jgit/lib/Ref;)I

    move-result v1

    if-lez v1, :cond_a2

    move v3, v8

    .line 973
    :cond_a2
    invoke-virtual {v0, v6}, Lorg/eclipse/jgit/util/RefList$Builder;->add(Lorg/eclipse/jgit/lib/Ref;)V

    goto :goto_60

    .line 960
    :cond_a6
    new-instance p1, Ljava/io/IOException;

    .line 961
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->packedRefsCorruptionDetected:Ljava/lang/String;

    new-array v1, v8, [Ljava/lang/Object;

    .line 962
    iget-object v3, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->packedRefsFile:Ljava/io/File;

    invoke-virtual {v3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v1, v2

    .line 960
    invoke-static {v0, v1}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private peeledPackedRef(Lorg/eclipse/jgit/lib/Ref;)Lorg/eclipse/jgit/lib/Ref;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/MissingObjectException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 824
    invoke-interface {p1}, Lorg/eclipse/jgit/lib/Ref;->getStorage()Lorg/eclipse/jgit/lib/Ref$Storage;

    move-result-object v0

    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/Ref$Storage;->isPacked()Z

    move-result v0

    if-eqz v0, :cond_11

    invoke-interface {p1}, Lorg/eclipse/jgit/lib/Ref;->isPeeled()Z

    move-result v0

    if-eqz v0, :cond_11

    return-object p1

    .line 827
    :cond_11
    invoke-interface {p1}, Lorg/eclipse/jgit/lib/Ref;->isPeeled()Z

    move-result v0

    if-nez v0, :cond_1b

    .line 828
    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->peel(Lorg/eclipse/jgit/lib/Ref;)Lorg/eclipse/jgit/lib/Ref;

    move-result-object p1

    .line 830
    :cond_1b
    invoke-interface {p1}, Lorg/eclipse/jgit/lib/Ref;->getPeeledObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v0

    if-eqz v0, :cond_31

    .line 832
    new-instance v1, Lorg/eclipse/jgit/lib/ObjectIdRef$PeeledTag;

    sget-object v2, Lorg/eclipse/jgit/lib/Ref$Storage;->PACKED:Lorg/eclipse/jgit/lib/Ref$Storage;

    invoke-interface {p1}, Lorg/eclipse/jgit/lib/Ref;->getName()Ljava/lang/String;

    move-result-object v3

    .line 833
    invoke-interface {p1}, Lorg/eclipse/jgit/lib/Ref;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p1

    .line 832
    invoke-direct {v1, v2, v3, p1, v0}, Lorg/eclipse/jgit/lib/ObjectIdRef$PeeledTag;-><init>(Lorg/eclipse/jgit/lib/Ref$Storage;Ljava/lang/String;Lorg/eclipse/jgit/lib/ObjectId;Lorg/eclipse/jgit/lib/ObjectId;)V

    return-object v1

    .line 835
    :cond_31
    new-instance v0, Lorg/eclipse/jgit/lib/ObjectIdRef$PeeledNonTag;

    sget-object v1, Lorg/eclipse/jgit/lib/Ref$Storage;->PACKED:Lorg/eclipse/jgit/lib/Ref$Storage;

    invoke-interface {p1}, Lorg/eclipse/jgit/lib/Ref;->getName()Ljava/lang/String;

    move-result-object v2

    .line 836
    invoke-interface {p1}, Lorg/eclipse/jgit/lib/Ref;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p1

    .line 835
    invoke-direct {v0, v1, v2, p1}, Lorg/eclipse/jgit/lib/ObjectIdRef$PeeledNonTag;-><init>(Lorg/eclipse/jgit/lib/Ref$Storage;Ljava/lang/String;Lorg/eclipse/jgit/lib/ObjectId;)V

    return-object v0
.end method

.method private putLooseRef(Lorg/eclipse/jgit/internal/storage/file/RefDirectory$LooseRef;)V
    .registers 5

    .line 605
    :cond_0
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->looseRefs:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/util/RefList;

    .line 606
    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/util/RefList;->put(Lorg/eclipse/jgit/lib/Ref;)Lorg/eclipse/jgit/util/RefList;

    move-result-object v1

    .line 607
    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->looseRefs:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-static {v2, v0, v1}, Landroidx/lifecycle/LifecycleKt$$ExternalSyntheticBackportWithForwarding0;->m(Ljava/util/concurrent/atomic/AtomicReference;Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 608
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->modCnt:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    .line 609
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->fireRefsChanged()V

    return-void
.end method

.method private readAndResolve(Ljava/lang/String;Lorg/eclipse/jgit/util/RefList;)Lorg/eclipse/jgit/lib/Ref;
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lorg/eclipse/jgit/util/RefList<",
            "Lorg/eclipse/jgit/lib/Ref;",
            ">;)",
            "Lorg/eclipse/jgit/lib/Ref;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .annotation runtime Lorg/eclipse/jgit/annotations/Nullable;
    .end annotation

    .line 264
    :try_start_0
    invoke-direct {p0, p1, p2}, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->readRef(Ljava/lang/String;Lorg/eclipse/jgit/util/RefList;)Lorg/eclipse/jgit/lib/Ref;

    move-result-object v1

    if-eqz v1, :cond_f

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    move-object v0, p0

    move-object v5, p2

    .line 266
    invoke-direct/range {v0 .. v5}, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->resolve(Lorg/eclipse/jgit/lib/Ref;ILjava/lang/String;Lorg/eclipse/jgit/util/RefList;Lorg/eclipse/jgit/util/RefList;)Lorg/eclipse/jgit/lib/Ref;

    move-result-object v1
    :try_end_f
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_f} :catch_10

    :cond_f
    return-object v1

    :catch_10
    move-exception p2

    const-string v0, "/"

    .line 270
    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_23

    .line 271
    invoke-virtual {p2}, Ljava/io/IOException;->getCause()Ljava/lang/Throwable;

    move-result-object p1

    instance-of p1, p1, Lorg/eclipse/jgit/errors/InvalidObjectIdException;

    if-eqz p1, :cond_23

    const/4 p1, 0x0

    return-object p1

    .line 272
    :cond_23
    throw p2
.end method

.method private readPackedRefs()Lorg/eclipse/jgit/internal/storage/file/RefDirectory$PackedRefList;
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    move v1, v0

    .line 898
    :goto_2
    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->packedRefsFile:Ljava/io/File;

    invoke-static {v2}, Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;->save(Ljava/io/File;)Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;

    move-result-object v2

    .line 899
    invoke-static {}, Lorg/eclipse/jgit/lib/Constants;->newMessageDigest()Ljava/security/MessageDigest;

    move-result-object v3

    const/4 v4, 0x0

    .line 900
    :try_start_d
    new-instance v5, Ljava/io/BufferedReader;

    new-instance v6, Ljava/io/InputStreamReader;

    .line 901
    new-instance v7, Ljava/security/DigestInputStream;

    new-instance v8, Ljava/io/FileInputStream;

    iget-object v9, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->packedRefsFile:Ljava/io/File;

    invoke-direct {v8, v9}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    invoke-direct {v7, v8, v3}, Ljava/security/DigestInputStream;-><init>(Ljava/io/InputStream;Ljava/security/MessageDigest;)V

    .line 903
    sget-object v8, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v6, v7, v8}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/nio/charset/Charset;)V

    .line 900
    invoke-direct {v5, v6}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_25
    .catchall {:try_start_d .. :try_end_25} :catchall_70

    .line 905
    :try_start_25
    new-instance v6, Lorg/eclipse/jgit/internal/storage/file/RefDirectory$PackedRefList;

    invoke-direct {p0, v5}, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->parsePackedRefs(Ljava/io/BufferedReader;)Lorg/eclipse/jgit/util/RefList;

    move-result-object v7

    .line 906
    invoke-virtual {v3}, Ljava/security/MessageDigest;->digest()[B

    move-result-object v3

    invoke-static {v3}, Lorg/eclipse/jgit/lib/ObjectId;->fromRaw([B)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v3

    .line 905
    invoke-direct {v6, v7, v2, v3, v4}, Lorg/eclipse/jgit/internal/storage/file/RefDirectory$PackedRefList;-><init>(Lorg/eclipse/jgit/util/RefList;Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;Lorg/eclipse/jgit/lib/ObjectId;Lorg/eclipse/jgit/internal/storage/file/RefDirectory$PackedRefList;)V
    :try_end_36
    .catch Ljava/io/IOException; {:try_start_25 .. :try_end_36} :catch_3d
    .catchall {:try_start_25 .. :try_end_36} :catchall_3a

    .line 920
    :try_start_36
    invoke-virtual {v5}, Ljava/io/BufferedReader;->close()V
    :try_end_39
    .catchall {:try_start_36 .. :try_end_39} :catchall_70

    return-object v6

    :catchall_3a
    move-exception v0

    move-object v4, v0

    goto :goto_6c

    :catch_3d
    move-exception v2

    .line 908
    :try_start_3e
    invoke-static {v2}, Lorg/eclipse/jgit/util/FileUtils;->isStaleFileHandleInCausalChain(Ljava/lang/Throwable;)Z

    move-result v3

    if-eqz v3, :cond_6b

    const/4 v3, 0x5

    if-ge v1, v3, :cond_6b

    .line 910
    sget-object v3, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->LOG:Lorg/slf4j/Logger;

    invoke-interface {v3}, Lorg/slf4j/Logger;->isDebugEnabled()Z

    move-result v6

    if-eqz v6, :cond_65

    .line 912
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v6

    iget-object v6, v6, Lorg/eclipse/jgit/internal/JGitText;->packedRefsHandleIsStale:Ljava/lang/String;

    const/4 v7, 0x1

    new-array v7, v7, [Ljava/lang/Object;

    .line 913
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    aput-object v8, v7, v0

    .line 911
    invoke-static {v6, v7}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    invoke-interface {v3, v6, v2}, Lorg/slf4j/Logger;->debug(Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_65
    .catchall {:try_start_3e .. :try_end_65} :catchall_3a

    :cond_65
    add-int/lit8 v1, v1, 0x1

    .line 920
    :try_start_67
    invoke-virtual {v5}, Ljava/io/BufferedReader;->close()V
    :try_end_6a
    .catchall {:try_start_67 .. :try_end_6a} :catchall_70

    goto :goto_2

    .line 918
    :cond_6b
    :try_start_6b
    throw v2
    :try_end_6c
    .catchall {:try_start_6b .. :try_end_6c} :catchall_3a

    .line 920
    :goto_6c
    :try_start_6c
    invoke-virtual {v5}, Ljava/io/BufferedReader;->close()V

    throw v4
    :try_end_70
    .catchall {:try_start_6c .. :try_end_70} :catchall_70

    :catchall_70
    move-exception v0

    if-eqz v4, :cond_79

    if-eq v4, v0, :cond_78

    :try_start_75
    invoke-virtual {v4, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_78
    move-object v0, v4

    :cond_79
    throw v0
    :try_end_7a
    .catch Ljava/io/FileNotFoundException; {:try_start_75 .. :try_end_7a} :catch_7a

    :catch_7a
    move-exception v0

    .line 921
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->packedRefsFile:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_86

    .line 925
    sget-object v0, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->NO_PACKED_REFS:Lorg/eclipse/jgit/internal/storage/file/RefDirectory$PackedRefList;

    return-object v0

    .line 922
    :cond_86
    throw v0
.end method

.method private readRef(Ljava/lang/String;Lorg/eclipse/jgit/util/RefList;)Lorg/eclipse/jgit/lib/Ref;
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lorg/eclipse/jgit/util/RefList<",
            "Lorg/eclipse/jgit/lib/Ref;",
            ">;)",
            "Lorg/eclipse/jgit/lib/Ref;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1046
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->looseRefs:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/util/RefList;

    .line 1047
    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/util/RefList;->find(Ljava/lang/String;)I

    move-result v1

    if-ltz v1, :cond_45

    .line 1049
    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/util/RefList;->get(I)Lorg/eclipse/jgit/lib/Ref;

    move-result-object v2

    check-cast v2, Lorg/eclipse/jgit/internal/storage/file/RefDirectory$LooseRef;

    .line 1050
    invoke-virtual {p0, v2, p1}, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->scanRef(Lorg/eclipse/jgit/internal/storage/file/RefDirectory$LooseRef;Ljava/lang/String;)Lorg/eclipse/jgit/internal/storage/file/RefDirectory$LooseRef;

    move-result-object v3

    if-nez v3, :cond_30

    .line 1052
    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->looseRefs:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/util/RefList;->remove(I)Lorg/eclipse/jgit/util/RefList;

    move-result-object v1

    invoke-static {v2, v0, v1}, Landroidx/lifecycle/LifecycleKt$$ExternalSyntheticBackportWithForwarding0;->m(Ljava/util/concurrent/atomic/AtomicReference;Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2b

    .line 1053
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->modCnt:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    .line 1054
    :cond_2b
    invoke-virtual {p2, p1}, Lorg/eclipse/jgit/util/RefList;->get(Ljava/lang/String;)Lorg/eclipse/jgit/lib/Ref;

    move-result-object p1

    return-object p1

    :cond_30
    if-ne v2, v3, :cond_33

    return-object v3

    .line 1059
    :cond_33
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->looseRefs:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v0, v1, v3}, Lorg/eclipse/jgit/util/RefList;->set(ILorg/eclipse/jgit/lib/Ref;)Lorg/eclipse/jgit/util/RefList;

    move-result-object p2

    invoke-static {p1, v0, p2}, Landroidx/lifecycle/LifecycleKt$$ExternalSyntheticBackportWithForwarding0;->m(Ljava/util/concurrent/atomic/AtomicReference;Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_44

    .line 1060
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->modCnt:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    :cond_44
    return-object v3

    :cond_45
    const/4 v2, 0x0

    .line 1064
    invoke-virtual {p0, v2, p1}, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->scanRef(Lorg/eclipse/jgit/internal/storage/file/RefDirectory$LooseRef;Ljava/lang/String;)Lorg/eclipse/jgit/internal/storage/file/RefDirectory$LooseRef;

    move-result-object v2

    if-nez v2, :cond_51

    .line 1066
    invoke-virtual {p2, p1}, Lorg/eclipse/jgit/util/RefList;->get(Ljava/lang/String;)Lorg/eclipse/jgit/lib/Ref;

    move-result-object p1

    return-object p1

    .line 1070
    :cond_51
    sget-object p2, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->additionalRefsNames:[Ljava/lang/String;

    array-length v3, p2

    const/4 v4, 0x0

    :goto_55
    if-lt v4, v3, :cond_69

    .line 1076
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->looseRefs:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v0, v1, v2}, Lorg/eclipse/jgit/util/RefList;->add(ILorg/eclipse/jgit/lib/Ref;)Lorg/eclipse/jgit/util/RefList;

    move-result-object p2

    invoke-static {p1, v0, p2}, Landroidx/lifecycle/LifecycleKt$$ExternalSyntheticBackportWithForwarding0;->m(Ljava/util/concurrent/atomic/AtomicReference;Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_68

    .line 1077
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->modCnt:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    :cond_68
    return-object v2

    .line 1070
    :cond_69
    aget-object v5, p2, v4

    .line 1071
    invoke-virtual {p1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_72

    return-object v2

    :cond_72
    add-int/lit8 v4, v4, 0x1

    goto :goto_55
.end method

.method private static recreate(Lorg/eclipse/jgit/lib/Ref;Lorg/eclipse/jgit/lib/ObjectIdRef;)Lorg/eclipse/jgit/lib/Ref;
    .registers 3

    .line 542
    invoke-interface {p0}, Lorg/eclipse/jgit/lib/Ref;->isSymbolic()Z

    move-result v0

    if-eqz v0, :cond_18

    .line 543
    invoke-interface {p0}, Lorg/eclipse/jgit/lib/Ref;->getTarget()Lorg/eclipse/jgit/lib/Ref;

    move-result-object v0

    invoke-static {v0, p1}, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->recreate(Lorg/eclipse/jgit/lib/Ref;Lorg/eclipse/jgit/lib/ObjectIdRef;)Lorg/eclipse/jgit/lib/Ref;

    move-result-object p1

    .line 544
    new-instance v0, Lorg/eclipse/jgit/lib/SymbolicRef;

    invoke-interface {p0}, Lorg/eclipse/jgit/lib/Ref;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0, p1}, Lorg/eclipse/jgit/lib/SymbolicRef;-><init>(Ljava/lang/String;Lorg/eclipse/jgit/lib/Ref;)V

    return-object v0

    :cond_18
    return-object p1
.end method

.method private resolve(Lorg/eclipse/jgit/lib/Ref;ILjava/lang/String;Lorg/eclipse/jgit/util/RefList;Lorg/eclipse/jgit/util/RefList;)Lorg/eclipse/jgit/lib/Ref;
    .registers 15
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/lib/Ref;",
            "I",
            "Ljava/lang/String;",
            "Lorg/eclipse/jgit/util/RefList<",
            "Lorg/eclipse/jgit/internal/storage/file/RefDirectory$LooseRef;",
            ">;",
            "Lorg/eclipse/jgit/util/RefList<",
            "Lorg/eclipse/jgit/lib/Ref;",
            ">;)",
            "Lorg/eclipse/jgit/lib/Ref;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 846
    invoke-interface {p1}, Lorg/eclipse/jgit/lib/Ref;->isSymbolic()Z

    move-result v0

    if-eqz v0, :cond_5d

    .line 847
    invoke-interface {p1}, Lorg/eclipse/jgit/lib/Ref;->getTarget()Lorg/eclipse/jgit/lib/Ref;

    move-result-object v0

    const/4 v1, 0x5

    const/4 v2, 0x0

    if-gt v1, p2, :cond_f

    return-object v2

    :cond_f
    if-eqz p4, :cond_3a

    .line 854
    invoke-interface {v0}, Lorg/eclipse/jgit/lib/Ref;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, p3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_3a

    .line 856
    invoke-interface {v0}, Lorg/eclipse/jgit/lib/Ref;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p4, v1}, Lorg/eclipse/jgit/util/RefList;->find(Ljava/lang/String;)I

    move-result v1

    if-ltz v1, :cond_2a

    .line 857
    invoke-virtual {p4, v1}, Lorg/eclipse/jgit/util/RefList;->get(I)Lorg/eclipse/jgit/lib/Ref;

    move-result-object v0

    goto :goto_45

    .line 858
    :cond_2a
    invoke-interface {v0}, Lorg/eclipse/jgit/lib/Ref;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p5, v0}, Lorg/eclipse/jgit/util/RefList;->find(Ljava/lang/String;)I

    move-result v0

    if-ltz v0, :cond_39

    .line 859
    invoke-virtual {p5, v0}, Lorg/eclipse/jgit/util/RefList;->get(I)Lorg/eclipse/jgit/lib/Ref;

    move-result-object v0

    goto :goto_45

    :cond_39
    return-object p1

    .line 863
    :cond_3a
    invoke-interface {v0}, Lorg/eclipse/jgit/lib/Ref;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0, p5}, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->readRef(Ljava/lang/String;Lorg/eclipse/jgit/util/RefList;)Lorg/eclipse/jgit/lib/Ref;

    move-result-object v0

    if-nez v0, :cond_45

    return-object p1

    :cond_45
    :goto_45
    move-object v4, v0

    add-int/lit8 v5, p2, 0x1

    move-object v3, p0

    move-object v6, p3

    move-object v7, p4

    move-object v8, p5

    .line 868
    invoke-direct/range {v3 .. v8}, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->resolve(Lorg/eclipse/jgit/lib/Ref;ILjava/lang/String;Lorg/eclipse/jgit/util/RefList;Lorg/eclipse/jgit/util/RefList;)Lorg/eclipse/jgit/lib/Ref;

    move-result-object p2

    if-nez p2, :cond_53

    return-object v2

    .line 871
    :cond_53
    new-instance p3, Lorg/eclipse/jgit/lib/SymbolicRef;

    invoke-interface {p1}, Lorg/eclipse/jgit/lib/Ref;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p3, p1, p2}, Lorg/eclipse/jgit/lib/SymbolicRef;-><init>(Ljava/lang/String;Lorg/eclipse/jgit/lib/Ref;)V

    return-object p3

    :cond_5d
    return-object p1
.end method

.method static sleep(J)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/InterruptedIOException;
        }
    .end annotation

    const-wide/16 v0, 0x0

    cmp-long v0, p0, v0

    if-gtz v0, :cond_7

    return-void

    .line 1313
    :cond_7
    :try_start_7
    invoke-static {p0, p1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_a
    .catch Ljava/lang/InterruptedException; {:try_start_7 .. :try_end_a} :catch_b

    return-void

    :catch_b
    move-exception p0

    .line 1315
    new-instance p1, Ljava/io/InterruptedIOException;

    invoke-direct {p1}, Ljava/io/InterruptedIOException;-><init>()V

    .line 1316
    invoke-virtual {p1, p0}, Ljava/io/InterruptedIOException;->initCause(Ljava/lang/Throwable;)Ljava/lang/Throwable;

    .line 1317
    throw p1
.end method

.method private upcast(Lorg/eclipse/jgit/util/RefList;)Lorg/eclipse/jgit/util/RefList;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/util/RefList<",
            "+",
            "Lorg/eclipse/jgit/lib/Ref;",
            ">;)",
            "Lorg/eclipse/jgit/util/RefList<",
            "Lorg/eclipse/jgit/lib/Ref;",
            ">;"
        }
    .end annotation

    return-object p1
.end method


# virtual methods
.method public close()V
    .registers 1

    .line 229
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->clearReferences()V

    return-void
.end method

.method commitPackedRefs(Lorg/eclipse/jgit/internal/storage/file/LockFile;Lorg/eclipse/jgit/util/RefList;Lorg/eclipse/jgit/internal/storage/file/RefDirectory$PackedRefList;Z)Lorg/eclipse/jgit/internal/storage/file/RefDirectory$PackedRefList;
    .registers 15
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/internal/storage/file/LockFile;",
            "Lorg/eclipse/jgit/util/RefList<",
            "Lorg/eclipse/jgit/lib/Ref;",
            ">;",
            "Lorg/eclipse/jgit/internal/storage/file/RefDirectory$PackedRefList;",
            "Z)",
            "Lorg/eclipse/jgit/internal/storage/file/RefDirectory$PackedRefList;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 993
    new-instance v8, Ljava/util/concurrent/atomic/AtomicReference;

    invoke-direct {v8}, Ljava/util/concurrent/atomic/AtomicReference;-><init>()V

    .line 994
    new-instance v9, Lorg/eclipse/jgit/internal/storage/file/RefDirectory$1;

    move-object v0, v9

    move-object v1, p0

    move-object v2, p2

    move-object v3, p1

    move-object v4, p2

    move-object v5, p3

    move v6, p4

    move-object v7, v8

    invoke-direct/range {v0 .. v7}, Lorg/eclipse/jgit/internal/storage/file/RefDirectory$1;-><init>(Lorg/eclipse/jgit/internal/storage/file/RefDirectory;Lorg/eclipse/jgit/util/RefList;Lorg/eclipse/jgit/internal/storage/file/LockFile;Lorg/eclipse/jgit/util/RefList;Lorg/eclipse/jgit/internal/storage/file/RefDirectory$PackedRefList;ZLjava/util/concurrent/atomic/AtomicReference;)V

    .line 1041
    invoke-virtual {v9}, Lorg/eclipse/jgit/internal/storage/file/RefDirectory$1;->writePackedRefs()V

    .line 1042
    invoke-virtual {v8}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/eclipse/jgit/internal/storage/file/RefDirectory$PackedRefList;

    return-object p1
.end method

.method public create()V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 220
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->refsDir:Ljava/io/File;

    invoke-static {v0}, Lorg/eclipse/jgit/util/FileUtils;->mkdir(Ljava/io/File;)V

    .line 221
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->refsDir:Ljava/io/File;

    const-string v2, "heads/"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v0}, Lorg/eclipse/jgit/util/FileUtils;->mkdir(Ljava/io/File;)V

    .line 222
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->refsDir:Ljava/io/File;

    const-string v2, "tags/"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v0}, Lorg/eclipse/jgit/util/FileUtils;->mkdir(Ljava/io/File;)V

    const/4 v0, 0x0

    .line 223
    invoke-virtual {p0, v0}, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->newLogWriter(Z)Lorg/eclipse/jgit/internal/storage/file/ReflogWriter;

    move-result-object v0

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/file/ReflogWriter;->create()Lorg/eclipse/jgit/internal/storage/file/ReflogWriter;

    return-void
.end method

.method delete(Lorg/eclipse/jgit/internal/storage/file/RefDirectoryUpdate;)V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 613
    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/file/RefDirectoryUpdate;->getRef()Lorg/eclipse/jgit/lib/Ref;

    move-result-object v0

    .line 614
    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/file/RefDirectoryUpdate;->isDetachingSymbolicRef()Z

    move-result v1

    if-nez v1, :cond_e

    .line 615
    invoke-interface {v0}, Lorg/eclipse/jgit/lib/Ref;->getLeaf()Lorg/eclipse/jgit/lib/Ref;

    move-result-object v0

    .line 617
    :cond_e
    invoke-interface {v0}, Lorg/eclipse/jgit/lib/Ref;->getName()Ljava/lang/String;

    move-result-object v1

    .line 622
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->getPackedRefs()Lorg/eclipse/jgit/internal/storage/file/RefDirectory$PackedRefList;

    move-result-object v2

    .line 623
    invoke-virtual {v2, v1}, Lorg/eclipse/jgit/internal/storage/file/RefDirectory$PackedRefList;->contains(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_4c

    .line 624
    iget-object v3, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->inProcessPackedRefsLock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v3}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    .line 626
    :try_start_21
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->lockPackedRefsOrThrow()Lorg/eclipse/jgit/internal/storage/file/LockFile;

    move-result-object v3
    :try_end_25
    .catchall {:try_start_21 .. :try_end_25} :catchall_45

    .line 628
    :try_start_25
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->readPackedRefs()Lorg/eclipse/jgit/internal/storage/file/RefDirectory$PackedRefList;

    move-result-object v4

    .line 629
    invoke-virtual {v4, v1}, Lorg/eclipse/jgit/internal/storage/file/RefDirectory$PackedRefList;->find(Ljava/lang/String;)I

    move-result v5

    if-ltz v5, :cond_37

    .line 631
    invoke-virtual {v4, v5}, Lorg/eclipse/jgit/internal/storage/file/RefDirectory$PackedRefList;->remove(I)Lorg/eclipse/jgit/util/RefList;

    move-result-object v4

    const/4 v5, 0x1

    invoke-virtual {p0, v3, v4, v2, v5}, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->commitPackedRefs(Lorg/eclipse/jgit/internal/storage/file/LockFile;Lorg/eclipse/jgit/util/RefList;Lorg/eclipse/jgit/internal/storage/file/RefDirectory$PackedRefList;Z)Lorg/eclipse/jgit/internal/storage/file/RefDirectory$PackedRefList;
    :try_end_37
    .catchall {:try_start_25 .. :try_end_37} :catchall_40

    .line 634
    :cond_37
    :try_start_37
    invoke-virtual {v3}, Lorg/eclipse/jgit/internal/storage/file/LockFile;->unlock()V
    :try_end_3a
    .catchall {:try_start_37 .. :try_end_3a} :catchall_45

    .line 637
    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->inProcessPackedRefsLock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v2}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    goto :goto_4c

    :catchall_40
    move-exception p1

    .line 634
    :try_start_41
    invoke-virtual {v3}, Lorg/eclipse/jgit/internal/storage/file/LockFile;->unlock()V

    .line 635
    throw p1
    :try_end_45
    .catchall {:try_start_41 .. :try_end_45} :catchall_45

    :catchall_45
    move-exception p1

    .line 637
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->inProcessPackedRefsLock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 638
    throw p1

    .line 643
    :cond_4c
    :goto_4c
    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->looseRefs:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/eclipse/jgit/util/RefList;

    .line 644
    invoke-virtual {v2, v1}, Lorg/eclipse/jgit/util/RefList;->find(Ljava/lang/String;)I

    move-result v3

    if-gez v3, :cond_5b

    goto :goto_67

    .line 647
    :cond_5b
    invoke-virtual {v2, v3}, Lorg/eclipse/jgit/util/RefList;->remove(I)Lorg/eclipse/jgit/util/RefList;

    move-result-object v3

    .line 648
    iget-object v4, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->looseRefs:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-static {v4, v2, v3}, Landroidx/lifecycle/LifecycleKt$$ExternalSyntheticBackportWithForwarding0;->m(Ljava/util/concurrent/atomic/AtomicReference;Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4c

    .line 650
    :goto_67
    invoke-static {v1}, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->levelsIn(Ljava/lang/String;)I

    move-result v2

    add-int/lit8 v2, v2, -0x2

    .line 651
    invoke-virtual {p0, v1}, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->logFor(Ljava/lang/String;)Ljava/io/File;

    move-result-object v3

    invoke-static {v3, v2}, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->delete(Ljava/io/File;I)V

    .line 652
    invoke-interface {v0}, Lorg/eclipse/jgit/lib/Ref;->getStorage()Lorg/eclipse/jgit/lib/Ref$Storage;

    move-result-object v0

    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/Ref$Storage;->isLoose()Z

    move-result v0

    if-eqz v0, :cond_88

    .line 653
    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/file/RefDirectoryUpdate;->unlock()V

    .line 654
    invoke-virtual {p0, v1}, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->fileFor(Ljava/lang/String;)Ljava/io/File;

    move-result-object p1

    invoke-static {p1, v2}, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->delete(Ljava/io/File;I)V

    .line 657
    :cond_88
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->modCnt:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    .line 658
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->fireRefsChanged()V

    return-void
.end method

.method public varargs exactRef([Ljava/lang/String;)Ljava/util/Map;
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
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

    .line 297
    :try_start_0
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->getPackedRefs()Lorg/eclipse/jgit/internal/storage/file/RefDirectory$PackedRefList;

    move-result-object v0

    .line 298
    new-instance v1, Ljava/util/HashMap;

    array-length v2, p1

    invoke-direct {v1, v2}, Ljava/util/HashMap;-><init>(I)V

    .line 299
    array-length v2, p1
    :try_end_b
    .catchall {:try_start_0 .. :try_end_b} :catchall_20

    const/4 v3, 0x0

    :goto_c
    if-lt v3, v2, :cond_12

    .line 307
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->fireRefsChanged()V

    return-object v1

    .line 299
    :cond_12
    :try_start_12
    aget-object v4, p1, v3

    .line 300
    invoke-direct {p0, v4, v0}, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->readAndResolve(Ljava/lang/String;Lorg/eclipse/jgit/util/RefList;)Lorg/eclipse/jgit/lib/Ref;

    move-result-object v5

    if-eqz v5, :cond_1d

    .line 302
    invoke-interface {v1, v4, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1d
    .catchall {:try_start_12 .. :try_end_1d} :catchall_20

    :cond_1d
    add-int/lit8 v3, v3, 0x1

    goto :goto_c

    :catchall_20
    move-exception p1

    .line 307
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->fireRefsChanged()V

    .line 308
    throw p1
.end method

.method public exactRef(Ljava/lang/String;)Lorg/eclipse/jgit/lib/Ref;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 286
    :try_start_0
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->getPackedRefs()Lorg/eclipse/jgit/internal/storage/file/RefDirectory$PackedRefList;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->readAndResolve(Ljava/lang/String;Lorg/eclipse/jgit/util/RefList;)Lorg/eclipse/jgit/lib/Ref;

    move-result-object p1
    :try_end_8
    .catchall {:try_start_0 .. :try_end_8} :catchall_c

    .line 288
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->fireRefsChanged()V

    return-object p1

    :catchall_c
    move-exception p1

    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->fireRefsChanged()V

    .line 289
    throw p1
.end method

.method fileFor(Ljava/lang/String;)Ljava/io/File;
    .registers 4

    const-string v0, "refs/"

    .line 1219
    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_15

    const/4 v0, 0x5

    .line 1220
    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    .line 1221
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->refsDir:Ljava/io/File;

    invoke-direct {v0, v1, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0

    .line 1223
    :cond_15
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->gitDir:Ljava/io/File;

    invoke-direct {v0, v1, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method fireRefsChanged()V
    .registers 4

    .line 1190
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->lastNotifiedModCnt:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v0

    .line 1191
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->modCnt:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v1

    if-eq v0, v1, :cond_22

    .line 1192
    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->lastNotifiedModCnt:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v2, v0, v1}, Ljava/util/concurrent/atomic/AtomicInteger;->compareAndSet(II)Z

    move-result v1

    if-eqz v1, :cond_22

    if-eqz v0, :cond_22

    .line 1193
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->parent:Lorg/eclipse/jgit/internal/storage/file/FileRepository;

    new-instance v1, Lorg/eclipse/jgit/events/RefsChangedEvent;

    invoke-direct {v1}, Lorg/eclipse/jgit/events/RefsChangedEvent;-><init>()V

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/internal/storage/file/FileRepository;->fireEvent(Lorg/eclipse/jgit/events/RepositoryEvent;)V

    :cond_22
    return-void
.end method

.method public varargs firstExactRef([Ljava/lang/String;)Lorg/eclipse/jgit/lib/Ref;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .annotation runtime Lorg/eclipse/jgit/annotations/Nullable;
    .end annotation

    .line 316
    :try_start_0
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->getPackedRefs()Lorg/eclipse/jgit/internal/storage/file/RefDirectory$PackedRefList;

    move-result-object v0

    .line 317
    array-length v1, p1
    :try_end_5
    .catchall {:try_start_0 .. :try_end_5} :catchall_1c

    const/4 v2, 0x0

    :goto_6
    if-lt v2, v1, :cond_d

    .line 325
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->fireRefsChanged()V

    const/4 p1, 0x0

    return-object p1

    .line 317
    :cond_d
    :try_start_d
    aget-object v3, p1, v2

    .line 318
    invoke-direct {p0, v3, v0}, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->readAndResolve(Ljava/lang/String;Lorg/eclipse/jgit/util/RefList;)Lorg/eclipse/jgit/lib/Ref;

    move-result-object v3
    :try_end_13
    .catchall {:try_start_d .. :try_end_13} :catchall_1c

    if-eqz v3, :cond_19

    .line 325
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->fireRefsChanged()V

    return-object v3

    :cond_19
    add-int/lit8 v2, v2, 0x1

    goto :goto_6

    :catchall_1c
    move-exception p1

    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->fireRefsChanged()V

    .line 326
    throw p1
.end method

.method public getAdditionalRefs()Ljava/util/List;
    .registers 6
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

    .line 372
    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    .line 373
    sget-object v1, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->additionalRefsNames:[Ljava/lang/String;

    array-length v2, v1

    const/4 v3, 0x0

    :goto_9
    if-lt v3, v2, :cond_c

    return-object v0

    :cond_c
    aget-object v4, v1, v3

    .line 374
    invoke-virtual {p0, v4}, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->exactRef(Ljava/lang/String;)Lorg/eclipse/jgit/lib/Ref;

    move-result-object v4

    if-eqz v4, :cond_17

    .line 376
    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_17
    add-int/lit8 v3, v3, 0x1

    goto :goto_9
.end method

.method getPackedRefs()Lorg/eclipse/jgit/internal/storage/file/RefDirectory$PackedRefList;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 877
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->getRepository()Lorg/eclipse/jgit/lib/Repository;

    move-result-object v0

    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/Repository;->getConfig()Lorg/eclipse/jgit/lib/StoredConfig;

    move-result-object v0

    const-string v1, "trustfolderstat"

    const/4 v2, 0x1

    const-string v3, "core"

    invoke-virtual {v0, v3, v1, v2}, Lorg/eclipse/jgit/lib/StoredConfig;->getBoolean(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v0

    .line 881
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->packedRefs:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/eclipse/jgit/internal/storage/file/RefDirectory$PackedRefList;

    if-eqz v0, :cond_28

    .line 882
    invoke-static {v1}, Lorg/eclipse/jgit/internal/storage/file/RefDirectory$PackedRefList;->access$1(Lorg/eclipse/jgit/internal/storage/file/RefDirectory$PackedRefList;)Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;

    move-result-object v0

    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->packedRefsFile:Ljava/io/File;

    invoke-virtual {v0, v2}, Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;->isModified(Ljava/io/File;)Z

    move-result v0

    if-nez v0, :cond_28

    return-object v1

    .line 886
    :cond_28
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->readPackedRefs()Lorg/eclipse/jgit/internal/storage/file/RefDirectory$PackedRefList;

    move-result-object v0

    .line 887
    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->packedRefs:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-static {v2, v1, v0}, Landroidx/lifecycle/LifecycleKt$$ExternalSyntheticBackportWithForwarding0;->m(Ljava/util/concurrent/atomic/AtomicReference;Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_47

    .line 888
    invoke-static {v1}, Lorg/eclipse/jgit/internal/storage/file/RefDirectory$PackedRefList;->access$2(Lorg/eclipse/jgit/internal/storage/file/RefDirectory$PackedRefList;)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v1

    invoke-static {v0}, Lorg/eclipse/jgit/internal/storage/file/RefDirectory$PackedRefList;->access$2(Lorg/eclipse/jgit/internal/storage/file/RefDirectory$PackedRefList;)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v2

    invoke-virtual {v1, v2}, Lorg/eclipse/jgit/lib/ObjectId;->equals(Lorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result v1

    if-nez v1, :cond_47

    .line 889
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->modCnt:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    :cond_47
    return-object v0
.end method

.method public getRefs(Ljava/lang/String;)Ljava/util/Map;
    .registers 13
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

    .line 332
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->looseRefs:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/util/RefList;

    .line 333
    new-instance v1, Lorg/eclipse/jgit/internal/storage/file/RefDirectory$LooseScanner;

    invoke-direct {v1, p0, v0}, Lorg/eclipse/jgit/internal/storage/file/RefDirectory$LooseScanner;-><init>(Lorg/eclipse/jgit/internal/storage/file/RefDirectory;Lorg/eclipse/jgit/util/RefList;)V

    .line 334
    invoke-virtual {v1, p1}, Lorg/eclipse/jgit/internal/storage/file/RefDirectory$LooseScanner;->scan(Ljava/lang/String;)V

    .line 335
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->getPackedRefs()Lorg/eclipse/jgit/internal/storage/file/RefDirectory$PackedRefList;

    move-result-object v8

    .line 338
    iget-object v2, v1, Lorg/eclipse/jgit/internal/storage/file/RefDirectory$LooseScanner;->newLoose:Lorg/eclipse/jgit/util/RefList$Builder;

    if-eqz v2, :cond_31

    .line 339
    iget-object v2, v1, Lorg/eclipse/jgit/internal/storage/file/RefDirectory$LooseScanner;->newLoose:Lorg/eclipse/jgit/util/RefList$Builder;

    invoke-virtual {v2}, Lorg/eclipse/jgit/util/RefList$Builder;->sort()V

    .line 340
    iget-object v2, v1, Lorg/eclipse/jgit/internal/storage/file/RefDirectory$LooseScanner;->newLoose:Lorg/eclipse/jgit/util/RefList$Builder;

    invoke-virtual {v2}, Lorg/eclipse/jgit/util/RefList$Builder;->toRefList()Lorg/eclipse/jgit/util/RefList;

    move-result-object v2

    .line 341
    iget-object v3, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->looseRefs:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-static {v3, v0, v2}, Landroidx/lifecycle/LifecycleKt$$ExternalSyntheticBackportWithForwarding0;->m(Ljava/util/concurrent/atomic/AtomicReference;Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_30

    .line 342
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->modCnt:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    :cond_30
    move-object v0, v2

    .line 345
    :cond_31
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->fireRefsChanged()V

    .line 347
    iget-object v1, v1, Lorg/eclipse/jgit/internal/storage/file/RefDirectory$LooseScanner;->symbolic:Lorg/eclipse/jgit/util/RefList$Builder;

    const/4 v2, 0x0

    move v9, v2

    .line 348
    :cond_38
    :goto_38
    invoke-virtual {v1}, Lorg/eclipse/jgit/util/RefList$Builder;->size()I

    move-result v2

    if-lt v9, v2, :cond_4f

    .line 364
    invoke-virtual {v1}, Lorg/eclipse/jgit/util/RefList$Builder;->sort()V

    .line 366
    new-instance v2, Lorg/eclipse/jgit/util/RefMap;

    invoke-direct {p0, v0}, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->upcast(Lorg/eclipse/jgit/util/RefList;)Lorg/eclipse/jgit/util/RefList;

    move-result-object v0

    invoke-virtual {v1}, Lorg/eclipse/jgit/util/RefList$Builder;->toRefList()Lorg/eclipse/jgit/util/RefList;

    move-result-object v1

    invoke-direct {v2, p1, v8, v0, v1}, Lorg/eclipse/jgit/util/RefMap;-><init>(Ljava/lang/String;Lorg/eclipse/jgit/util/RefList;Lorg/eclipse/jgit/util/RefList;Lorg/eclipse/jgit/util/RefList;)V

    return-object v2

    .line 349
    :cond_4f
    invoke-virtual {v1, v9}, Lorg/eclipse/jgit/util/RefList$Builder;->get(I)Lorg/eclipse/jgit/lib/Ref;

    move-result-object v10

    const/4 v4, 0x0

    move-object v2, p0

    move-object v3, v10

    move-object v5, p1

    move-object v6, v0

    move-object v7, v8

    .line 350
    invoke-direct/range {v2 .. v7}, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->resolve(Lorg/eclipse/jgit/lib/Ref;ILjava/lang/String;Lorg/eclipse/jgit/util/RefList;Lorg/eclipse/jgit/util/RefList;)Lorg/eclipse/jgit/lib/Ref;

    move-result-object v2

    if-eqz v2, :cond_6b

    .line 351
    invoke-interface {v2}, Lorg/eclipse/jgit/lib/Ref;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v3

    if-eqz v3, :cond_6b

    .line 352
    invoke-virtual {v1, v9, v2}, Lorg/eclipse/jgit/util/RefList$Builder;->set(ILorg/eclipse/jgit/lib/Ref;)V

    add-int/lit8 v9, v9, 0x1

    goto :goto_38

    .line 358
    :cond_6b
    invoke-virtual {v1, v9}, Lorg/eclipse/jgit/util/RefList$Builder;->remove(I)V

    .line 359
    invoke-interface {v10}, Lorg/eclipse/jgit/lib/Ref;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lorg/eclipse/jgit/util/RefList;->find(Ljava/lang/String;)I

    move-result v2

    if-ltz v2, :cond_38

    .line 361
    invoke-virtual {v0, v2}, Lorg/eclipse/jgit/util/RefList;->remove(I)Lorg/eclipse/jgit/util/RefList;

    move-result-object v0

    goto :goto_38
.end method

.method getRepository()Lorg/eclipse/jgit/lib/Repository;
    .registers 2

    .line 194
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->parent:Lorg/eclipse/jgit/internal/storage/file/FileRepository;

    return-object v0
.end method

.method getRetrySleepMs()Ljava/lang/Iterable;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/lang/Iterable<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 1288
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->retrySleepMs:Ljava/util/List;

    return-object v0
.end method

.method isInClone()Z
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1170
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->hasDanglingHead()Z

    move-result v0

    if-eqz v0, :cond_16

    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->packedRefsFile:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_16

    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->hasLooseRef()Z

    move-result v0

    if-nez v0, :cond_16

    const/4 v0, 0x1

    return v0

    :cond_16
    const/4 v0, 0x0

    return v0
.end method

.method public isNameConflicting(Ljava/lang/String;)Z
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/16 v0, 0x2f

    .line 248
    invoke-virtual {p1, v0}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v1

    :goto_6
    const/4 v2, 0x1

    if-gtz v1, :cond_24

    .line 258
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v1, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->getRefsByPrefix(Ljava/lang/String;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result p1

    xor-int/2addr p1, v2

    return p1

    :cond_24
    const/4 v3, 0x0

    .line 250
    invoke-virtual {p1, v3, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    .line 251
    invoke-virtual {p0, v3}, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->exactRef(Ljava/lang/String;)Lorg/eclipse/jgit/lib/Ref;

    move-result-object v3

    if-eqz v3, :cond_30

    return v2

    :cond_30
    add-int/lit8 v1, v1, -0x1

    .line 254
    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->lastIndexOf(II)I

    move-result v1

    goto :goto_6
.end method

.method lockPackedRefs()Lorg/eclipse/jgit/internal/storage/file/LockFile;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .annotation runtime Lorg/eclipse/jgit/annotations/Nullable;
    .end annotation

    .line 794
    new-instance v0, Lorg/eclipse/jgit/internal/storage/file/LockFile;

    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->packedRefsFile:Ljava/io/File;

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/internal/storage/file/LockFile;-><init>(Ljava/io/File;)V

    .line 795
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->getRetrySleepMs()Ljava/lang/Iterable;

    move-result-object v1

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_f
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_17

    const/4 v0, 0x0

    return-object v0

    :cond_17
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    int-to-long v2, v2

    .line 796
    invoke-static {v2, v3}, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->sleep(J)V

    .line 797
    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/file/LockFile;->lock()Z

    move-result v2

    if-eqz v2, :cond_f

    return-object v0
.end method

.method log(ZLorg/eclipse/jgit/lib/RefUpdate;Ljava/lang/String;Z)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 841
    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->newLogWriter(Z)Lorg/eclipse/jgit/internal/storage/file/ReflogWriter;

    move-result-object p1

    invoke-virtual {p1, p2, p3, p4}, Lorg/eclipse/jgit/internal/storage/file/ReflogWriter;->log(Lorg/eclipse/jgit/lib/RefUpdate;Ljava/lang/String;Z)Lorg/eclipse/jgit/internal/storage/file/ReflogWriter;

    return-void
.end method

.method public logFor(Ljava/lang/String;)Ljava/io/File;
    .registers 4

    const-string v0, "refs/"

    .line 210
    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_15

    const/4 v0, 0x5

    .line 211
    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    .line 212
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->logsRefsDir:Ljava/io/File;

    invoke-direct {v0, v1, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0

    .line 214
    :cond_15
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->logsDir:Ljava/io/File;

    invoke-direct {v0, v1, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method public newBatchUpdate()Lorg/eclipse/jgit/internal/storage/file/PackedBatchRefUpdate;
    .registers 2

    .line 587
    new-instance v0, Lorg/eclipse/jgit/internal/storage/file/PackedBatchRefUpdate;

    invoke-direct {v0, p0}, Lorg/eclipse/jgit/internal/storage/file/PackedBatchRefUpdate;-><init>(Lorg/eclipse/jgit/internal/storage/file/RefDirectory;)V

    return-object v0
.end method

.method public bridge synthetic newBatchUpdate()Lorg/eclipse/jgit/lib/BatchRefUpdate;
    .registers 2

    .line 1
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->newBatchUpdate()Lorg/eclipse/jgit/internal/storage/file/PackedBatchRefUpdate;

    move-result-object v0

    return-object v0
.end method

.method newLogWriter(Z)Lorg/eclipse/jgit/internal/storage/file/ReflogWriter;
    .registers 3

    .line 198
    new-instance v0, Lorg/eclipse/jgit/internal/storage/file/ReflogWriter;

    invoke-direct {v0, p0, p1}, Lorg/eclipse/jgit/internal/storage/file/ReflogWriter;-><init>(Lorg/eclipse/jgit/internal/storage/file/RefDirectory;Z)V

    return-object v0
.end method

.method public newRename(Ljava/lang/String;Ljava/lang/String;)Lorg/eclipse/jgit/internal/storage/file/RefDirectoryRename;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 579
    invoke-virtual {p0, p1, v0}, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->newUpdate(Ljava/lang/String;Z)Lorg/eclipse/jgit/internal/storage/file/RefDirectoryUpdate;

    move-result-object p1

    .line 580
    invoke-virtual {p0, p2, v0}, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->newUpdate(Ljava/lang/String;Z)Lorg/eclipse/jgit/internal/storage/file/RefDirectoryUpdate;

    move-result-object p2

    .line 581
    new-instance v0, Lorg/eclipse/jgit/internal/storage/file/RefDirectoryRename;

    invoke-direct {v0, p1, p2}, Lorg/eclipse/jgit/internal/storage/file/RefDirectoryRename;-><init>(Lorg/eclipse/jgit/internal/storage/file/RefDirectoryUpdate;Lorg/eclipse/jgit/internal/storage/file/RefDirectoryUpdate;)V

    return-object v0
.end method

.method public bridge synthetic newRename(Ljava/lang/String;Ljava/lang/String;)Lorg/eclipse/jgit/lib/RefRename;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1
    invoke-virtual {p0, p1, p2}, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->newRename(Ljava/lang/String;Ljava/lang/String;)Lorg/eclipse/jgit/internal/storage/file/RefDirectoryRename;

    move-result-object p1

    return-object p1
.end method

.method newTemporaryUpdate()Lorg/eclipse/jgit/internal/storage/file/RefDirectoryUpdate;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-string v0, "_ref"

    .line 1204
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->refsDir:Ljava/io/File;

    const-string v2, "renamed_"

    invoke-static {v2, v0, v1}, Ljava/io/File;->createTempFile(Ljava/lang/String;Ljava/lang/String;Ljava/io/File;)Ljava/io/File;

    move-result-object v0

    .line 1205
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "refs/"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1206
    new-instance v1, Lorg/eclipse/jgit/lib/ObjectIdRef$Unpeeled;

    sget-object v2, Lorg/eclipse/jgit/lib/Ref$Storage;->NEW:Lorg/eclipse/jgit/lib/Ref$Storage;

    const/4 v3, 0x0

    invoke-direct {v1, v2, v0, v3}, Lorg/eclipse/jgit/lib/ObjectIdRef$Unpeeled;-><init>(Lorg/eclipse/jgit/lib/Ref$Storage;Ljava/lang/String;Lorg/eclipse/jgit/lib/ObjectId;)V

    .line 1207
    new-instance v0, Lorg/eclipse/jgit/internal/storage/file/RefDirectoryUpdate;

    invoke-direct {v0, p0, v1}, Lorg/eclipse/jgit/internal/storage/file/RefDirectoryUpdate;-><init>(Lorg/eclipse/jgit/internal/storage/file/RefDirectory;Lorg/eclipse/jgit/lib/Ref;)V

    return-object v0
.end method

.method public newUpdate(Ljava/lang/String;Z)Lorg/eclipse/jgit/internal/storage/file/RefDirectoryUpdate;
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 560
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->getPackedRefs()Lorg/eclipse/jgit/internal/storage/file/RefDirectory$PackedRefList;

    move-result-object v5

    .line 561
    invoke-direct {p0, p1, v5}, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->readRef(Ljava/lang/String;Lorg/eclipse/jgit/util/RefList;)Lorg/eclipse/jgit/lib/Ref;

    move-result-object v1

    if-eqz v1, :cond_12

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    move-object v0, p0

    .line 563
    invoke-direct/range {v0 .. v5}, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->resolve(Lorg/eclipse/jgit/lib/Ref;ILjava/lang/String;Lorg/eclipse/jgit/util/RefList;Lorg/eclipse/jgit/util/RefList;)Lorg/eclipse/jgit/lib/Ref;

    move-result-object v1

    :cond_12
    const/4 v0, 0x0

    if-nez v1, :cond_1e

    .line 565
    new-instance v1, Lorg/eclipse/jgit/lib/ObjectIdRef$Unpeeled;

    sget-object p2, Lorg/eclipse/jgit/lib/Ref$Storage;->NEW:Lorg/eclipse/jgit/lib/Ref$Storage;

    const/4 v2, 0x0

    invoke-direct {v1, p2, p1, v2}, Lorg/eclipse/jgit/lib/ObjectIdRef$Unpeeled;-><init>(Lorg/eclipse/jgit/lib/Ref$Storage;Ljava/lang/String;Lorg/eclipse/jgit/lib/ObjectId;)V

    goto :goto_28

    :cond_1e
    if-eqz p2, :cond_28

    .line 567
    invoke-interface {v1}, Lorg/eclipse/jgit/lib/Ref;->isSymbolic()Z

    move-result p1

    if-eqz p1, :cond_28

    const/4 p1, 0x1

    move v0, p1

    .line 569
    :cond_28
    :goto_28
    new-instance p1, Lorg/eclipse/jgit/internal/storage/file/RefDirectoryUpdate;

    invoke-direct {p1, p0, v1}, Lorg/eclipse/jgit/internal/storage/file/RefDirectoryUpdate;-><init>(Lorg/eclipse/jgit/internal/storage/file/RefDirectory;Lorg/eclipse/jgit/lib/Ref;)V

    if-eqz v0, :cond_32

    .line 571
    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/file/RefDirectoryUpdate;->setDetachingSymbolicRef()V

    :cond_32
    return-object p1
.end method

.method public bridge synthetic newUpdate(Ljava/lang/String;Z)Lorg/eclipse/jgit/lib/RefUpdate;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1
    invoke-virtual {p0, p1, p2}, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->newUpdate(Ljava/lang/String;Z)Lorg/eclipse/jgit/internal/storage/file/RefDirectoryUpdate;

    move-result-object p1

    return-object p1
.end method

.method pack(Ljava/util/Map;)Lorg/eclipse/jgit/internal/storage/file/RefDirectory$PackedRefList;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/eclipse/jgit/internal/storage/file/LockFile;",
            ">;)",
            "Lorg/eclipse/jgit/internal/storage/file/RefDirectory$PackedRefList;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 677
    invoke-interface {p1}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-direct {p0, v0, p1}, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->pack(Ljava/util/Collection;Ljava/util/Map;)Lorg/eclipse/jgit/internal/storage/file/RefDirectory$PackedRefList;

    move-result-object p1

    return-object p1
.end method

.method public pack(Ljava/util/List;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 673
    invoke-static {}, Ljava/util/Collections;->emptyMap()Ljava/util/Map;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->pack(Ljava/util/Collection;Ljava/util/Map;)Lorg/eclipse/jgit/internal/storage/file/RefDirectory$PackedRefList;

    return-void
.end method

.method public peel(Lorg/eclipse/jgit/lib/Ref;)Lorg/eclipse/jgit/lib/Ref;
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 507
    invoke-interface {p1}, Lorg/eclipse/jgit/lib/Ref;->getLeaf()Lorg/eclipse/jgit/lib/Ref;

    move-result-object v0

    .line 508
    invoke-interface {v0}, Lorg/eclipse/jgit/lib/Ref;->isPeeled()Z

    move-result v1

    if-nez v1, :cond_4a

    invoke-interface {v0}, Lorg/eclipse/jgit/lib/Ref;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v1

    if-nez v1, :cond_11

    goto :goto_4a

    .line 511
    :cond_11
    invoke-direct {p0, v0}, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->doPeel(Lorg/eclipse/jgit/lib/Ref;)Lorg/eclipse/jgit/lib/ObjectIdRef;

    move-result-object v1

    .line 515
    invoke-interface {v0}, Lorg/eclipse/jgit/lib/Ref;->getStorage()Lorg/eclipse/jgit/lib/Ref$Storage;

    move-result-object v2

    invoke-virtual {v2}, Lorg/eclipse/jgit/lib/Ref$Storage;->isLoose()Z

    move-result v2

    if-eqz v2, :cond_46

    .line 516
    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->looseRefs:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/eclipse/jgit/util/RefList;

    .line 517
    invoke-interface {v0}, Lorg/eclipse/jgit/lib/Ref;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lorg/eclipse/jgit/util/RefList;->find(Ljava/lang/String;)I

    move-result v3

    if-ltz v3, :cond_46

    .line 518
    invoke-virtual {v2, v3}, Lorg/eclipse/jgit/util/RefList;->get(I)Lorg/eclipse/jgit/lib/Ref;

    move-result-object v4

    if-ne v4, v0, :cond_46

    .line 519
    check-cast v0, Lorg/eclipse/jgit/internal/storage/file/RefDirectory$LooseRef;

    invoke-interface {v0, v1}, Lorg/eclipse/jgit/internal/storage/file/RefDirectory$LooseRef;->peel(Lorg/eclipse/jgit/lib/ObjectIdRef;)Lorg/eclipse/jgit/internal/storage/file/RefDirectory$LooseRef;

    move-result-object v0

    .line 520
    invoke-virtual {v2, v3, v0}, Lorg/eclipse/jgit/util/RefList;->set(ILorg/eclipse/jgit/lib/Ref;)Lorg/eclipse/jgit/util/RefList;

    move-result-object v0

    .line 521
    iget-object v3, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->looseRefs:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-static {v3, v2, v0}, Landroidx/lifecycle/LifecycleKt$$ExternalSyntheticBackportWithForwarding0;->m(Ljava/util/concurrent/atomic/AtomicReference;Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 525
    :cond_46
    invoke-static {p1, v1}, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->recreate(Lorg/eclipse/jgit/lib/Ref;Lorg/eclipse/jgit/lib/ObjectIdRef;)Lorg/eclipse/jgit/lib/Ref;

    move-result-object p1

    :cond_4a
    :goto_4a
    return-object p1
.end method

.method public performsAtomicTransactions()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method public refresh()V
    .registers 1

    .line 240
    invoke-super {p0}, Lorg/eclipse/jgit/lib/RefDatabase;->refresh()V

    .line 241
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->clearReferences()V

    return-void
.end method

.method scanRef(Lorg/eclipse/jgit/internal/storage/file/RefDirectory$LooseRef;Ljava/lang/String;)Lorg/eclipse/jgit/internal/storage/file/RefDirectory$LooseRef;
    .registers 14
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1082
    invoke-virtual {p0, p2}, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->fileFor(Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz p1, :cond_1a

    .line 1086
    invoke-interface {p1}, Lorg/eclipse/jgit/internal/storage/file/RefDirectory$LooseRef;->getSnapShot()Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;

    move-result-object p2

    .line 1087
    invoke-virtual {p2, v0}, Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;->isModified(Ljava/io/File;)Z

    move-result v2

    if-nez v2, :cond_12

    return-object p1

    .line 1089
    :cond_12
    invoke-interface {p1}, Lorg/eclipse/jgit/internal/storage/file/RefDirectory$LooseRef;->getName()Ljava/lang/String;

    move-result-object v2

    move-object v10, v2

    move-object v2, p2

    move-object p2, v10

    goto :goto_1b

    :cond_1a
    move-object v2, v1

    .line 1094
    :goto_1b
    invoke-static {v0}, Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;->save(Ljava/io/File;)Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;

    move-result-object v3

    const/16 v4, 0x1000

    .line 1096
    :try_start_21
    invoke-static {v0, v4}, Lorg/eclipse/jgit/util/IO;->readSome(Ljava/io/File;I)[B

    move-result-object v0
    :try_end_25
    .catch Ljava/io/FileNotFoundException; {:try_start_21 .. :try_end_25} :catch_d9

    .line 1104
    array-length v5, v0

    if-nez v5, :cond_29

    return-object v1

    .line 1108
    :cond_29
    invoke-static {v0, v5}, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->isSymRef([BI)Z

    move-result v6

    const/4 v7, 0x2

    const/4 v8, 0x1

    const/4 v9, 0x0

    if-eqz v6, :cond_86

    if-ne v5, v4, :cond_35

    return-object v1

    :cond_35
    :goto_35
    if-lez v5, :cond_45

    add-int/lit8 v1, v5, -0x1

    .line 1113
    aget-byte v1, v0, v1

    invoke-static {v1}, Ljava/lang/Character;->isWhitespace(I)Z

    move-result v1

    if-nez v1, :cond_42

    goto :goto_45

    :cond_42
    add-int/lit8 v5, v5, -0x1

    goto :goto_35

    :cond_45
    :goto_45
    const/4 v1, 0x6

    if-lt v5, v1, :cond_6c

    const/4 v1, 0x5

    .line 1119
    invoke-static {v0, v1, v5}, Lorg/eclipse/jgit/util/RawParseUtils;->decode([BII)Ljava/lang/String;

    move-result-object v0

    if-eqz p1, :cond_67

    .line 1120
    invoke-interface {p1}, Lorg/eclipse/jgit/internal/storage/file/RefDirectory$LooseRef;->isSymbolic()Z

    move-result v1

    if-eqz v1, :cond_67

    .line 1121
    invoke-interface {p1}, Lorg/eclipse/jgit/internal/storage/file/RefDirectory$LooseRef;->getTarget()Lorg/eclipse/jgit/lib/Ref;

    move-result-object v1

    invoke-interface {v1}, Lorg/eclipse/jgit/lib/Ref;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_67

    .line 1123
    invoke-virtual {v2, v3}, Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;->setClean(Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;)V

    return-object p1

    .line 1126
    :cond_67
    invoke-static {v3, p2, v0}, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->newSymbolicRef(Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;Ljava/lang/String;Ljava/lang/String;)Lorg/eclipse/jgit/internal/storage/file/RefDirectory$LooseSymbolicRef;

    move-result-object p1

    return-object p1

    .line 1116
    :cond_6c
    invoke-static {v0, v9, v5}, Lorg/eclipse/jgit/util/RawParseUtils;->decode([BII)Ljava/lang/String;

    move-result-object p1

    .line 1117
    new-instance v0, Ljava/io/IOException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->notARef:Ljava/lang/String;

    new-array v2, v7, [Ljava/lang/Object;

    aput-object p2, v2, v9

    aput-object p1, v2, v8

    invoke-static {v1, v2}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_86
    const/16 v4, 0x28

    if-ge v5, v4, :cond_8b

    return-object v1

    .line 1134
    :cond_8b
    :try_start_8b
    invoke-static {v0, v9}, Lorg/eclipse/jgit/lib/ObjectId;->fromString([BI)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v1

    if-eqz p1, :cond_a9

    .line 1135
    invoke-interface {p1}, Lorg/eclipse/jgit/internal/storage/file/RefDirectory$LooseRef;->isSymbolic()Z

    move-result v4

    if-nez v4, :cond_a9

    .line 1136
    invoke-interface {p1}, Lorg/eclipse/jgit/internal/storage/file/RefDirectory$LooseRef;->getTarget()Lorg/eclipse/jgit/lib/Ref;

    move-result-object v4

    invoke-interface {v4}, Lorg/eclipse/jgit/lib/Ref;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v4

    invoke-virtual {v1, v4}, Lorg/eclipse/jgit/lib/ObjectId;->equals(Lorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result v4

    if-eqz v4, :cond_a9

    .line 1138
    invoke-virtual {v2, v3}, Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;->setClean(Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;)V
    :try_end_a8
    .catch Ljava/lang/IllegalArgumentException; {:try_start_8b .. :try_end_a8} :catch_af

    return-object p1

    .line 1150
    :cond_a9
    new-instance p1, Lorg/eclipse/jgit/internal/storage/file/RefDirectory$LooseUnpeeled;

    invoke-direct {p1, v3, p2, v1}, Lorg/eclipse/jgit/internal/storage/file/RefDirectory$LooseUnpeeled;-><init>(Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;Ljava/lang/String;Lorg/eclipse/jgit/lib/ObjectId;)V

    return-object p1

    :catch_af
    move-exception p1

    :goto_b0
    if-lez v5, :cond_bf

    add-int/lit8 v1, v5, -0x1

    .line 1143
    aget-byte v1, v0, v1

    invoke-static {v1}, Ljava/lang/Character;->isWhitespace(I)Z

    move-result v1

    if-eqz v1, :cond_bf

    add-int/lit8 v5, v5, -0x1

    goto :goto_b0

    .line 1145
    :cond_bf
    invoke-static {v0, v9, v5}, Lorg/eclipse/jgit/util/RawParseUtils;->decode([BII)Ljava/lang/String;

    move-result-object v0

    .line 1147
    new-instance v1, Ljava/io/IOException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v2

    iget-object v2, v2, Lorg/eclipse/jgit/internal/JGitText;->notARef:Ljava/lang/String;

    new-array v3, v7, [Ljava/lang/Object;

    aput-object p2, v3, v9

    aput-object v0, v3, v8

    invoke-static {v2, v3}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {v1, p2, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1

    :catch_d9
    move-exception p1

    .line 1098
    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result p2

    if-nez p2, :cond_e1

    return-object v1

    .line 1099
    :cond_e1
    throw p1
.end method

.method setRetrySleepMs(Ljava/util/List;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    if-eqz p1, :cond_18

    .line 1292
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_18

    const/4 v0, 0x0

    .line 1293
    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-nez v0, :cond_18

    .line 1296
    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->retrySleepMs:Ljava/util/List;

    return-void

    .line 1294
    :cond_18
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-direct {p1}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p1
.end method

.method stored(Lorg/eclipse/jgit/internal/storage/file/RefDirectoryUpdate;Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;)V
    .registers 5

    .line 597
    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/file/RefDirectoryUpdate;->getNewObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v0

    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/ObjectId;->copy()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v0

    .line 598
    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/file/RefDirectoryUpdate;->getRef()Lorg/eclipse/jgit/lib/Ref;

    move-result-object p1

    invoke-interface {p1}, Lorg/eclipse/jgit/lib/Ref;->getLeaf()Lorg/eclipse/jgit/lib/Ref;

    move-result-object p1

    .line 599
    new-instance v1, Lorg/eclipse/jgit/internal/storage/file/RefDirectory$LooseUnpeeled;

    invoke-interface {p1}, Lorg/eclipse/jgit/lib/Ref;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v1, p2, p1, v0}, Lorg/eclipse/jgit/internal/storage/file/RefDirectory$LooseUnpeeled;-><init>(Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;Ljava/lang/String;Lorg/eclipse/jgit/lib/ObjectId;)V

    invoke-direct {p0, v1}, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->putLooseRef(Lorg/eclipse/jgit/internal/storage/file/RefDirectory$LooseRef;)V

    return-void
.end method

.method storedSymbolicRef(Lorg/eclipse/jgit/internal/storage/file/RefDirectoryUpdate;Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;Ljava/lang/String;)V
    .registers 4

    .line 551
    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/file/RefDirectoryUpdate;->getRef()Lorg/eclipse/jgit/lib/Ref;

    move-result-object p1

    invoke-interface {p1}, Lorg/eclipse/jgit/lib/Ref;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1, p3}, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->newSymbolicRef(Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;Ljava/lang/String;Ljava/lang/String;)Lorg/eclipse/jgit/internal/storage/file/RefDirectory$LooseSymbolicRef;

    move-result-object p1

    invoke-direct {p0, p1}, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->putLooseRef(Lorg/eclipse/jgit/internal/storage/file/RefDirectory$LooseRef;)V

    .line 552
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->fireRefsChanged()V

    return-void
.end method

###### Class org.eclipse.jgit.internal.storage.file.RefDirectory.AnonymousClass1 (org.eclipse.jgit.internal.storage.file.RefDirectory$1)
.class Lorg/eclipse/jgit/internal/storage/file/RefDirectory$1;
.super Lorg/eclipse/jgit/lib/RefWriter;
.source "RefDirectory.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->commitPackedRefs(Lorg/eclipse/jgit/internal/storage/file/LockFile;Lorg/eclipse/jgit/util/RefList;Lorg/eclipse/jgit/internal/storage/file/RefDirectory$PackedRefList;Z)Lorg/eclipse/jgit/internal/storage/file/RefDirectory$PackedRefList;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lorg/eclipse/jgit/internal/storage/file/RefDirectory;

.field private final synthetic val$changed:Z

.field private final synthetic val$lck:Lorg/eclipse/jgit/internal/storage/file/LockFile;

.field private final synthetic val$oldPackedList:Lorg/eclipse/jgit/internal/storage/file/RefDirectory$PackedRefList;

.field private final synthetic val$refs:Lorg/eclipse/jgit/util/RefList;

.field private final synthetic val$result:Ljava/util/concurrent/atomic/AtomicReference;


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/internal/storage/file/RefDirectory;Lorg/eclipse/jgit/util/RefList;Lorg/eclipse/jgit/internal/storage/file/LockFile;Lorg/eclipse/jgit/util/RefList;Lorg/eclipse/jgit/internal/storage/file/RefDirectory$PackedRefList;ZLjava/util/concurrent/atomic/AtomicReference;)V
    .registers 8

    .line 994
    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectory$1;->this$0:Lorg/eclipse/jgit/internal/storage/file/RefDirectory;

    iput-object p3, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectory$1;->val$lck:Lorg/eclipse/jgit/internal/storage/file/LockFile;

    iput-object p4, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectory$1;->val$refs:Lorg/eclipse/jgit/util/RefList;

    iput-object p5, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectory$1;->val$oldPackedList:Lorg/eclipse/jgit/internal/storage/file/RefDirectory$PackedRefList;

    iput-boolean p6, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectory$1;->val$changed:Z

    iput-object p7, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectory$1;->val$result:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-direct {p0, p2}, Lorg/eclipse/jgit/lib/RefWriter;-><init>(Lorg/eclipse/jgit/util/RefList;)V

    return-void
.end method

.method static synthetic lambda$0(Lorg/eclipse/jgit/internal/storage/file/RefDirectory$PackedRefList;Lorg/eclipse/jgit/internal/storage/file/RefDirectory$PackedRefList;Lorg/eclipse/jgit/internal/storage/file/RefDirectory$PackedRefList;)Lorg/eclipse/jgit/internal/storage/file/RefDirectory$PackedRefList;
    .registers 4

    .line 1031
    invoke-static {p2}, Lorg/eclipse/jgit/internal/storage/file/RefDirectory$PackedRefList;->access$2(Lorg/eclipse/jgit/internal/storage/file/RefDirectory$PackedRefList;)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v0

    invoke-static {p0}, Lorg/eclipse/jgit/internal/storage/file/RefDirectory$PackedRefList;->access$2(Lorg/eclipse/jgit/internal/storage/file/RefDirectory$PackedRefList;)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p0

    invoke-virtual {v0, p0}, Lorg/eclipse/jgit/lib/ObjectId;->equals(Lorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result p0

    if-eqz p0, :cond_f

    goto :goto_10

    :cond_f
    move-object p1, p2

    :goto_10
    return-object p1
.end method


# virtual methods
.method protected writeFile(Ljava/lang/String;[B)V
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 998
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectory$1;->val$lck:Lorg/eclipse/jgit/internal/storage/file/LockFile;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/internal/storage/file/LockFile;->setFSync(Z)V

    .line 999
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectory$1;->val$lck:Lorg/eclipse/jgit/internal/storage/file/LockFile;

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/internal/storage/file/LockFile;->setNeedSnapshot(Z)V

    const/4 v0, 0x0

    .line 1001
    :try_start_c
    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectory$1;->val$lck:Lorg/eclipse/jgit/internal/storage/file/LockFile;

    invoke-virtual {v2, p2}, Lorg/eclipse/jgit/internal/storage/file/LockFile;->write([B)V
    :try_end_11
    .catch Ljava/io/IOException; {:try_start_c .. :try_end_11} :catch_ac

    .line 1006
    :try_start_11
    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectory$1;->val$lck:Lorg/eclipse/jgit/internal/storage/file/LockFile;

    invoke-virtual {v2}, Lorg/eclipse/jgit/internal/storage/file/LockFile;->waitForStatChange()V
    :try_end_16
    .catch Ljava/lang/InterruptedException; {:try_start_11 .. :try_end_16} :catch_92

    .line 1014
    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectory$1;->val$lck:Lorg/eclipse/jgit/internal/storage/file/LockFile;

    invoke-virtual {v2}, Lorg/eclipse/jgit/internal/storage/file/LockFile;->commit()Z

    move-result v2

    if-eqz v2, :cond_7e

    .line 1017
    invoke-static {}, Lorg/eclipse/jgit/lib/Constants;->newMessageDigest()Ljava/security/MessageDigest;

    move-result-object v2

    invoke-virtual {v2, p2}, Ljava/security/MessageDigest;->digest([B)[B

    move-result-object p2

    .line 1018
    new-instance v2, Lorg/eclipse/jgit/internal/storage/file/RefDirectory$PackedRefList;

    .line 1019
    iget-object v3, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectory$1;->val$refs:Lorg/eclipse/jgit/util/RefList;

    iget-object v4, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectory$1;->val$lck:Lorg/eclipse/jgit/internal/storage/file/LockFile;

    invoke-virtual {v4}, Lorg/eclipse/jgit/internal/storage/file/LockFile;->getCommitSnapshot()Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;

    move-result-object v4

    invoke-static {p2}, Lorg/eclipse/jgit/lib/ObjectId;->fromRaw([B)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p2

    const/4 v5, 0x0

    .line 1018
    invoke-direct {v2, v3, v4, p2, v5}, Lorg/eclipse/jgit/internal/storage/file/RefDirectory$PackedRefList;-><init>(Lorg/eclipse/jgit/util/RefList;Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;Lorg/eclipse/jgit/lib/ObjectId;Lorg/eclipse/jgit/internal/storage/file/RefDirectory$PackedRefList;)V

    .line 1030
    iget-object p2, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectory$1;->this$0:Lorg/eclipse/jgit/internal/storage/file/RefDirectory;

    iget-object p2, p2, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->packedRefs:Ljava/util/concurrent/atomic/AtomicReference;

    .line 1031
    iget-object v3, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectory$1;->val$oldPackedList:Lorg/eclipse/jgit/internal/storage/file/RefDirectory$PackedRefList;

    new-instance v4, Lorg/eclipse/jgit/internal/storage/file/RefDirectory$1$$ExternalSyntheticLambda0;

    invoke-direct {v4, v3, v2}, Lorg/eclipse/jgit/internal/storage/file/RefDirectory$1$$ExternalSyntheticLambda0;-><init>(Lorg/eclipse/jgit/internal/storage/file/RefDirectory$PackedRefList;Lorg/eclipse/jgit/internal/storage/file/RefDirectory$PackedRefList;)V

    .line 1030
    invoke-virtual {p2, v4}, Ljava/util/concurrent/atomic/AtomicReference;->updateAndGet(Ljava/util/function/UnaryOperator;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lorg/eclipse/jgit/internal/storage/file/RefDirectory$PackedRefList;

    .line 1032
    invoke-static {p2}, Lorg/eclipse/jgit/internal/storage/file/RefDirectory$PackedRefList;->access$2(Lorg/eclipse/jgit/internal/storage/file/RefDirectory$PackedRefList;)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p2

    invoke-static {v2}, Lorg/eclipse/jgit/internal/storage/file/RefDirectory$PackedRefList;->access$2(Lorg/eclipse/jgit/internal/storage/file/RefDirectory$PackedRefList;)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v3

    invoke-virtual {p2, v3}, Lorg/eclipse/jgit/lib/ObjectId;->equals(Lorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result p2

    if-eqz p2, :cond_6a

    .line 1036
    iget-boolean p1, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectory$1;->val$changed:Z

    if-eqz p1, :cond_64

    .line 1037
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectory$1;->this$0:Lorg/eclipse/jgit/internal/storage/file/RefDirectory;

    invoke-static {p1}, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->access$3(Lorg/eclipse/jgit/internal/storage/file/RefDirectory;)Ljava/util/concurrent/atomic/AtomicInteger;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    .line 1039
    :cond_64
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectory$1;->val$result:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {p1, v2}, Ljava/util/concurrent/atomic/AtomicReference;->set(Ljava/lang/Object;)V

    return-void

    .line 1033
    :cond_6a
    new-instance p2, Lorg/eclipse/jgit/errors/ObjectWritingException;

    .line 1034
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v2

    iget-object v2, v2, Lorg/eclipse/jgit/internal/JGitText;->unableToWrite:Ljava/lang/String;

    new-array v1, v1, [Ljava/lang/Object;

    aput-object p1, v1, v0

    invoke-static {v2, v1}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 1033
    invoke-direct {p2, p1}, Lorg/eclipse/jgit/errors/ObjectWritingException;-><init>(Ljava/lang/String;)V

    throw p2

    .line 1015
    :cond_7e
    new-instance p2, Lorg/eclipse/jgit/errors/ObjectWritingException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v2

    iget-object v2, v2, Lorg/eclipse/jgit/internal/JGitText;->unableToWrite:Ljava/lang/String;

    new-array v1, v1, [Ljava/lang/Object;

    aput-object p1, v1, v0

    invoke-static {v2, v1}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Lorg/eclipse/jgit/errors/ObjectWritingException;-><init>(Ljava/lang/String;)V

    throw p2

    :catch_92
    move-exception p2

    .line 1008
    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectory$1;->val$lck:Lorg/eclipse/jgit/internal/storage/file/LockFile;

    invoke-virtual {v2}, Lorg/eclipse/jgit/internal/storage/file/LockFile;->unlock()V

    .line 1009
    new-instance v2, Lorg/eclipse/jgit/errors/ObjectWritingException;

    .line 1011
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v3

    iget-object v3, v3, Lorg/eclipse/jgit/internal/JGitText;->interruptedWriting:Ljava/lang/String;

    new-array v1, v1, [Ljava/lang/Object;

    aput-object p1, v1, v0

    .line 1010
    invoke-static {v3, v1}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 1009
    invoke-direct {v2, p1, p2}, Lorg/eclipse/jgit/errors/ObjectWritingException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v2

    :catch_ac
    move-exception p2

    .line 1003
    new-instance v2, Lorg/eclipse/jgit/errors/ObjectWritingException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v3

    iget-object v3, v3, Lorg/eclipse/jgit/internal/JGitText;->unableToWrite:Ljava/lang/String;

    new-array v1, v1, [Ljava/lang/Object;

    aput-object p1, v1, v0

    invoke-static {v3, v1}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v2, p1, p2}, Lorg/eclipse/jgit/errors/ObjectWritingException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v2
.end method

###### Class org.eclipse.jgit.internal.storage.file.RefDirectory$1$$ExternalSyntheticLambda0 (org.eclipse.jgit.internal.storage.file.RefDirectory$1$$ExternalSyntheticLambda0)
.class public final synthetic Lorg/eclipse/jgit/internal/storage/file/RefDirectory$1$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/UnaryOperator;


# instance fields
.field public final synthetic f$0:Lorg/eclipse/jgit/internal/storage/file/RefDirectory$PackedRefList;

.field public final synthetic f$1:Lorg/eclipse/jgit/internal/storage/file/RefDirectory$PackedRefList;


# direct methods
.method public synthetic constructor <init>(Lorg/eclipse/jgit/internal/storage/file/RefDirectory$PackedRefList;Lorg/eclipse/jgit/internal/storage/file/RefDirectory$PackedRefList;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectory$1$$ExternalSyntheticLambda0;->f$0:Lorg/eclipse/jgit/internal/storage/file/RefDirectory$PackedRefList;

    iput-object p2, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectory$1$$ExternalSyntheticLambda0;->f$1:Lorg/eclipse/jgit/internal/storage/file/RefDirectory$PackedRefList;

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectory$1$$ExternalSyntheticLambda0;->f$0:Lorg/eclipse/jgit/internal/storage/file/RefDirectory$PackedRefList;

    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectory$1$$ExternalSyntheticLambda0;->f$1:Lorg/eclipse/jgit/internal/storage/file/RefDirectory$PackedRefList;

    check-cast p1, Lorg/eclipse/jgit/internal/storage/file/RefDirectory$PackedRefList;

    invoke-static {v0, v1, p1}, Lorg/eclipse/jgit/internal/storage/file/RefDirectory$1;->lambda$0(Lorg/eclipse/jgit/internal/storage/file/RefDirectory$PackedRefList;Lorg/eclipse/jgit/internal/storage/file/RefDirectory$PackedRefList;Lorg/eclipse/jgit/internal/storage/file/RefDirectory$PackedRefList;)Lorg/eclipse/jgit/internal/storage/file/RefDirectory$PackedRefList;

    move-result-object p1

    return-object p1
.end method

###### Class org.eclipse.jgit.internal.storage.file.RefDirectory.LooseNonTag (org.eclipse.jgit.internal.storage.file.RefDirectory$LooseNonTag)
.class final Lorg/eclipse/jgit/internal/storage/file/RefDirectory$LooseNonTag;
.super Lorg/eclipse/jgit/lib/ObjectIdRef$PeeledNonTag;
.source "RefDirectory.java"

# interfaces
.implements Lorg/eclipse/jgit/internal/storage/file/RefDirectory$LooseRef;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/internal/storage/file/RefDirectory;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "LooseNonTag"
.end annotation


# instance fields
.field private final snapShot:Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;Ljava/lang/String;Lorg/eclipse/jgit/lib/ObjectId;)V
    .registers 5

    .line 1377
    sget-object v0, Lorg/eclipse/jgit/lib/Ref$Storage;->LOOSE:Lorg/eclipse/jgit/lib/Ref$Storage;

    invoke-direct {p0, v0, p2, p3}, Lorg/eclipse/jgit/lib/ObjectIdRef$PeeledNonTag;-><init>(Lorg/eclipse/jgit/lib/Ref$Storage;Ljava/lang/String;Lorg/eclipse/jgit/lib/ObjectId;)V

    .line 1378
    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectory$LooseNonTag;->snapShot:Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;

    return-void
.end method


# virtual methods
.method public getSnapShot()Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;
    .registers 2

    .line 1383
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectory$LooseNonTag;->snapShot:Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;

    return-object v0
.end method

.method public peel(Lorg/eclipse/jgit/lib/ObjectIdRef;)Lorg/eclipse/jgit/internal/storage/file/RefDirectory$LooseRef;
    .registers 2

    return-object p0
.end method

###### Class org.eclipse.jgit.internal.storage.file.RefDirectory.LoosePeeledTag (org.eclipse.jgit.internal.storage.file.RefDirectory$LoosePeeledTag)
.class final Lorg/eclipse/jgit/internal/storage/file/RefDirectory$LoosePeeledTag;
.super Lorg/eclipse/jgit/lib/ObjectIdRef$PeeledTag;
.source "RefDirectory.java"

# interfaces
.implements Lorg/eclipse/jgit/internal/storage/file/RefDirectory$LooseRef;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/internal/storage/file/RefDirectory;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "LoosePeeledTag"
.end annotation


# instance fields
.field private final snapShot:Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;Ljava/lang/String;Lorg/eclipse/jgit/lib/ObjectId;Lorg/eclipse/jgit/lib/ObjectId;)V
    .registers 6

    .line 1356
    sget-object v0, Lorg/eclipse/jgit/lib/Ref$Storage;->LOOSE:Lorg/eclipse/jgit/lib/Ref$Storage;

    invoke-direct {p0, v0, p2, p3, p4}, Lorg/eclipse/jgit/lib/ObjectIdRef$PeeledTag;-><init>(Lorg/eclipse/jgit/lib/Ref$Storage;Ljava/lang/String;Lorg/eclipse/jgit/lib/ObjectId;Lorg/eclipse/jgit/lib/ObjectId;)V

    .line 1357
    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectory$LoosePeeledTag;->snapShot:Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;

    return-void
.end method


# virtual methods
.method public getSnapShot()Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;
    .registers 2

    .line 1362
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectory$LoosePeeledTag;->snapShot:Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;

    return-object v0
.end method

.method public peel(Lorg/eclipse/jgit/lib/ObjectIdRef;)Lorg/eclipse/jgit/internal/storage/file/RefDirectory$LooseRef;
    .registers 2

    return-object p0
.end method

###### Class org.eclipse.jgit.internal.storage.file.RefDirectory.LooseRef (org.eclipse.jgit.internal.storage.file.RefDirectory$LooseRef)
.class interface abstract Lorg/eclipse/jgit/internal/storage/file/RefDirectory$LooseRef;
.super Ljava/lang/Object;
.source "RefDirectory.java"

# interfaces
.implements Lorg/eclipse/jgit/lib/Ref;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/internal/storage/file/RefDirectory;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x60a
    name = "LooseRef"
.end annotation


# virtual methods
.method public abstract getSnapShot()Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;
.end method

.method public abstract peel(Lorg/eclipse/jgit/lib/ObjectIdRef;)Lorg/eclipse/jgit/internal/storage/file/RefDirectory$LooseRef;
.end method

###### Class org.eclipse.jgit.internal.storage.file.RefDirectory.LooseScanner (org.eclipse.jgit.internal.storage.file.RefDirectory$LooseScanner)
.class Lorg/eclipse/jgit/internal/storage/file/RefDirectory$LooseScanner;
.super Ljava/lang/Object;
.source "RefDirectory.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/internal/storage/file/RefDirectory;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "LooseScanner"
.end annotation


# instance fields
.field private curIdx:I

.field private final curLoose:Lorg/eclipse/jgit/util/RefList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/eclipse/jgit/util/RefList<",
            "Lorg/eclipse/jgit/internal/storage/file/RefDirectory$LooseRef;",
            ">;"
        }
    .end annotation
.end field

.field newLoose:Lorg/eclipse/jgit/util/RefList$Builder;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/eclipse/jgit/util/RefList$Builder<",
            "Lorg/eclipse/jgit/internal/storage/file/RefDirectory$LooseRef;",
            ">;"
        }
    .end annotation
.end field

.field final symbolic:Lorg/eclipse/jgit/util/RefList$Builder;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/eclipse/jgit/util/RefList$Builder<",
            "Lorg/eclipse/jgit/lib/Ref;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic this$0:Lorg/eclipse/jgit/internal/storage/file/RefDirectory;


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/internal/storage/file/RefDirectory;Lorg/eclipse/jgit/util/RefList;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/util/RefList<",
            "Lorg/eclipse/jgit/internal/storage/file/RefDirectory$LooseRef;",
            ">;)V"
        }
    .end annotation

    .line 395
    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectory$LooseScanner;->this$0:Lorg/eclipse/jgit/internal/storage/file/RefDirectory;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 391
    new-instance p1, Lorg/eclipse/jgit/util/RefList$Builder;

    const/4 v0, 0x4

    invoke-direct {p1, v0}, Lorg/eclipse/jgit/util/RefList$Builder;-><init>(I)V

    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectory$LooseScanner;->symbolic:Lorg/eclipse/jgit/util/RefList$Builder;

    .line 396
    iput-object p2, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectory$LooseScanner;->curLoose:Lorg/eclipse/jgit/util/RefList;

    return-void
.end method

.method private scanOne(Ljava/lang/String;)V
    .registers 5

    .line 457
    iget v0, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectory$LooseScanner;->curIdx:I

    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectory$LooseScanner;->curLoose:Lorg/eclipse/jgit/util/RefList;

    invoke-virtual {v1}, Lorg/eclipse/jgit/util/RefList;->size()I

    move-result v1

    const/4 v2, 0x0

    if-ge v0, v1, :cond_3a

    .line 459
    :cond_b
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectory$LooseScanner;->curLoose:Lorg/eclipse/jgit/util/RefList;

    iget v1, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectory$LooseScanner;->curIdx:I

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/util/RefList;->get(I)Lorg/eclipse/jgit/lib/Ref;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/internal/storage/file/RefDirectory$LooseRef;

    .line 460
    invoke-static {v0, p1}, Lorg/eclipse/jgit/lib/RefComparator;->compareTo(Lorg/eclipse/jgit/lib/Ref;Ljava/lang/String;)I

    move-result v1

    if-gez v1, :cond_38

    .line 464
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectory$LooseScanner;->newLoose:Lorg/eclipse/jgit/util/RefList$Builder;

    if-nez v0, :cond_29

    .line 465
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectory$LooseScanner;->curLoose:Lorg/eclipse/jgit/util/RefList;

    iget v1, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectory$LooseScanner;->curIdx:I

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/util/RefList;->copy(I)Lorg/eclipse/jgit/util/RefList$Builder;

    move-result-object v0

    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectory$LooseScanner;->newLoose:Lorg/eclipse/jgit/util/RefList$Builder;

    .line 466
    :cond_29
    iget v0, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectory$LooseScanner;->curIdx:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectory$LooseScanner;->curIdx:I

    .line 474
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectory$LooseScanner;->curLoose:Lorg/eclipse/jgit/util/RefList;

    invoke-virtual {v1}, Lorg/eclipse/jgit/util/RefList;->size()I

    move-result v1

    if-lt v0, v1, :cond_b

    goto :goto_3a

    :cond_38
    if-lez v1, :cond_3b

    :cond_3a
    :goto_3a
    move-object v0, v2

    .line 480
    :cond_3b
    :try_start_3b
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectory$LooseScanner;->this$0:Lorg/eclipse/jgit/internal/storage/file/RefDirectory;

    invoke-virtual {v1, v0, p1}, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->scanRef(Lorg/eclipse/jgit/internal/storage/file/RefDirectory$LooseRef;Ljava/lang/String;)Lorg/eclipse/jgit/internal/storage/file/RefDirectory$LooseRef;

    move-result-object v2
    :try_end_41
    .catch Ljava/io/IOException; {:try_start_3b .. :try_end_41} :catch_41

    :catch_41
    if-eqz v2, :cond_66

    if-eq v0, v2, :cond_53

    .line 486
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectory$LooseScanner;->newLoose:Lorg/eclipse/jgit/util/RefList$Builder;

    if-nez p1, :cond_53

    .line 487
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectory$LooseScanner;->curLoose:Lorg/eclipse/jgit/util/RefList;

    iget v1, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectory$LooseScanner;->curIdx:I

    invoke-virtual {p1, v1}, Lorg/eclipse/jgit/util/RefList;->copy(I)Lorg/eclipse/jgit/util/RefList$Builder;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectory$LooseScanner;->newLoose:Lorg/eclipse/jgit/util/RefList$Builder;

    .line 488
    :cond_53
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectory$LooseScanner;->newLoose:Lorg/eclipse/jgit/util/RefList$Builder;

    if-eqz p1, :cond_5a

    .line 489
    invoke-virtual {p1, v2}, Lorg/eclipse/jgit/util/RefList$Builder;->add(Lorg/eclipse/jgit/lib/Ref;)V

    .line 490
    :cond_5a
    invoke-interface {v2}, Lorg/eclipse/jgit/internal/storage/file/RefDirectory$LooseRef;->isSymbolic()Z

    move-result p1

    if-eqz p1, :cond_76

    .line 491
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectory$LooseScanner;->symbolic:Lorg/eclipse/jgit/util/RefList$Builder;

    invoke-virtual {p1, v2}, Lorg/eclipse/jgit/util/RefList$Builder;->add(Lorg/eclipse/jgit/lib/Ref;)V

    goto :goto_76

    :cond_66
    if-eqz v0, :cond_76

    .line 495
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectory$LooseScanner;->newLoose:Lorg/eclipse/jgit/util/RefList$Builder;

    if-nez p1, :cond_76

    .line 496
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectory$LooseScanner;->curLoose:Lorg/eclipse/jgit/util/RefList;

    iget v1, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectory$LooseScanner;->curIdx:I

    invoke-virtual {p1, v1}, Lorg/eclipse/jgit/util/RefList;->copy(I)Lorg/eclipse/jgit/util/RefList$Builder;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectory$LooseScanner;->newLoose:Lorg/eclipse/jgit/util/RefList$Builder;

    :cond_76
    :goto_76
    if-eqz v0, :cond_7e

    .line 500
    iget p1, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectory$LooseScanner;->curIdx:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectory$LooseScanner;->curIdx:I

    :cond_7e
    return-void
.end method

.method private scanTree(Ljava/lang/String;Ljava/io/File;)Z
    .registers 11

    .line 433
    sget-object v0, Lorg/eclipse/jgit/internal/storage/file/LockFile;->FILTER:Ljava/io/FilenameFilter;

    invoke-virtual {p2, v0}, Ljava/io/File;->list(Ljava/io/FilenameFilter;)[Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_a

    return v1

    .line 436
    :cond_a
    array-length v2, v0

    const/4 v3, 0x1

    if-lez v2, :cond_7e

    move v2, v1

    .line 437
    :goto_f
    array-length v4, v0

    const/16 v5, 0x2f

    if-lt v2, v4, :cond_59

    .line 443
    invoke-static {v0}, Ljava/util/Arrays;->sort([Ljava/lang/Object;)V

    .line 444
    array-length v4, v0

    :goto_18
    if-lt v1, v4, :cond_1b

    goto :goto_7e

    :cond_1b
    aget-object v2, v0, v1

    .line 445
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v6

    sub-int/2addr v6, v3

    invoke-virtual {v2, v6}, Ljava/lang/String;->charAt(I)C

    move-result v6

    if-ne v6, v5, :cond_42

    .line 446
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    new-instance v7, Ljava/io/File;

    invoke-direct {v7, p2, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-direct {p0, v6, v7}, Lorg/eclipse/jgit/internal/storage/file/RefDirectory$LooseScanner;->scanTree(Ljava/lang/String;Ljava/io/File;)Z

    goto :goto_56

    .line 448
    :cond_42
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lorg/eclipse/jgit/internal/storage/file/RefDirectory$LooseScanner;->scanOne(Ljava/lang/String;)V

    :goto_56
    add-int/lit8 v1, v1, 0x1

    goto :goto_18

    .line 438
    :cond_59
    aget-object v4, v0, v2

    .line 439
    new-instance v6, Ljava/io/File;

    invoke-direct {v6, p2, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 440
    invoke-virtual {v6}, Ljava/io/File;->isDirectory()Z

    move-result v4

    if-eqz v4, :cond_7b

    .line 441
    aget-object v4, v0, v2

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-static {v4}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v6, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    aput-object v4, v0, v2

    :cond_7b
    add-int/lit8 v2, v2, 0x1

    goto :goto_f

    :cond_7e
    :goto_7e
    return v3
.end method


# virtual methods
.method scan(Ljava/lang/String;)V
    .registers 5

    const-string v0, ""

    .line 400
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const-string v1, "refs/"

    if-eqz v0, :cond_30

    const-string p1, "HEAD"

    .line 401
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/internal/storage/file/RefDirectory$LooseScanner;->scanOne(Ljava/lang/String;)V

    .line 402
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectory$LooseScanner;->this$0:Lorg/eclipse/jgit/internal/storage/file/RefDirectory;

    iget-object p1, p1, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->refsDir:Ljava/io/File;

    invoke-direct {p0, v1, p1}, Lorg/eclipse/jgit/internal/storage/file/RefDirectory$LooseScanner;->scanTree(Ljava/lang/String;Ljava/io/File;)Z

    .line 405
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectory$LooseScanner;->newLoose:Lorg/eclipse/jgit/util/RefList$Builder;

    if-nez p1, :cond_b1

    iget p1, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectory$LooseScanner;->curIdx:I

    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectory$LooseScanner;->curLoose:Lorg/eclipse/jgit/util/RefList;

    invoke-virtual {v0}, Lorg/eclipse/jgit/util/RefList;->size()I

    move-result v0

    if-ge p1, v0, :cond_b1

    .line 406
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectory$LooseScanner;->curLoose:Lorg/eclipse/jgit/util/RefList;

    iget v0, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectory$LooseScanner;->curIdx:I

    invoke-virtual {p1, v0}, Lorg/eclipse/jgit/util/RefList;->copy(I)Lorg/eclipse/jgit/util/RefList$Builder;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectory$LooseScanner;->newLoose:Lorg/eclipse/jgit/util/RefList$Builder;

    goto/16 :goto_b1

    .line 408
    :cond_30
    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_b1

    const-string v0, "/"

    invoke-virtual {p1, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_b1

    .line 409
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectory$LooseScanner;->curLoose:Lorg/eclipse/jgit/util/RefList;

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/util/RefList;->find(Ljava/lang/String;)I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    neg-int v0, v0

    iput v0, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectory$LooseScanner;->curIdx:I

    .line 410
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectory$LooseScanner;->this$0:Lorg/eclipse/jgit/internal/storage/file/RefDirectory;

    iget-object v1, v1, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->refsDir:Ljava/io/File;

    const/4 v2, 0x5

    invoke-virtual {p1, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 411
    invoke-direct {p0, p1, v0}, Lorg/eclipse/jgit/internal/storage/file/RefDirectory$LooseScanner;->scanTree(Ljava/lang/String;Ljava/io/File;)Z

    .line 415
    :goto_5a
    iget v0, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectory$LooseScanner;->curIdx:I

    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectory$LooseScanner;->curLoose:Lorg/eclipse/jgit/util/RefList;

    invoke-virtual {v1}, Lorg/eclipse/jgit/util/RefList;->size()I

    move-result v1

    if-lt v0, v1, :cond_65

    goto :goto_79

    .line 416
    :cond_65
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectory$LooseScanner;->curLoose:Lorg/eclipse/jgit/util/RefList;

    iget v1, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectory$LooseScanner;->curIdx:I

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/util/RefList;->get(I)Lorg/eclipse/jgit/lib/Ref;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/internal/storage/file/RefDirectory$LooseRef;

    invoke-interface {v0}, Lorg/eclipse/jgit/internal/storage/file/RefDirectory$LooseRef;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_9c

    .line 425
    :goto_79
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectory$LooseScanner;->newLoose:Lorg/eclipse/jgit/util/RefList$Builder;

    if-eqz p1, :cond_b1

    .line 426
    :goto_7d
    iget p1, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectory$LooseScanner;->curIdx:I

    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectory$LooseScanner;->curLoose:Lorg/eclipse/jgit/util/RefList;

    invoke-virtual {v0}, Lorg/eclipse/jgit/util/RefList;->size()I

    move-result v0

    if-lt p1, v0, :cond_88

    goto :goto_b1

    .line 427
    :cond_88
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectory$LooseScanner;->newLoose:Lorg/eclipse/jgit/util/RefList$Builder;

    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectory$LooseScanner;->curLoose:Lorg/eclipse/jgit/util/RefList;

    iget v1, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectory$LooseScanner;->curIdx:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectory$LooseScanner;->curIdx:I

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/util/RefList;->get(I)Lorg/eclipse/jgit/lib/Ref;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/internal/storage/file/RefDirectory$LooseRef;

    invoke-virtual {p1, v0}, Lorg/eclipse/jgit/util/RefList$Builder;->add(Lorg/eclipse/jgit/lib/Ref;)V

    goto :goto_7d

    .line 418
    :cond_9c
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectory$LooseScanner;->newLoose:Lorg/eclipse/jgit/util/RefList$Builder;

    if-nez v0, :cond_aa

    .line 419
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectory$LooseScanner;->curLoose:Lorg/eclipse/jgit/util/RefList;

    iget v1, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectory$LooseScanner;->curIdx:I

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/util/RefList;->copy(I)Lorg/eclipse/jgit/util/RefList$Builder;

    move-result-object v0

    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectory$LooseScanner;->newLoose:Lorg/eclipse/jgit/util/RefList$Builder;

    .line 420
    :cond_aa
    iget v0, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectory$LooseScanner;->curIdx:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectory$LooseScanner;->curIdx:I

    goto :goto_5a

    :cond_b1
    :goto_b1
    return-void
.end method

###### Class org.eclipse.jgit.internal.storage.file.RefDirectory.LooseSymbolicRef (org.eclipse.jgit.internal.storage.file.RefDirectory$LooseSymbolicRef)
.class final Lorg/eclipse/jgit/internal/storage/file/RefDirectory$LooseSymbolicRef;
.super Lorg/eclipse/jgit/lib/SymbolicRef;
.source "RefDirectory.java"

# interfaces
.implements Lorg/eclipse/jgit/internal/storage/file/RefDirectory$LooseRef;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/internal/storage/file/RefDirectory;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "LooseSymbolicRef"
.end annotation


# instance fields
.field private final snapShot:Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;Ljava/lang/String;Lorg/eclipse/jgit/lib/Ref;)V
    .registers 4

    .line 1433
    invoke-direct {p0, p2, p3}, Lorg/eclipse/jgit/lib/SymbolicRef;-><init>(Ljava/lang/String;Lorg/eclipse/jgit/lib/Ref;)V

    .line 1434
    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectory$LooseSymbolicRef;->snapShot:Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;

    return-void
.end method


# virtual methods
.method public getSnapShot()Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;
    .registers 2

    .line 1439
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectory$LooseSymbolicRef;->snapShot:Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;

    return-object v0
.end method

.method public peel(Lorg/eclipse/jgit/lib/ObjectIdRef;)Lorg/eclipse/jgit/internal/storage/file/RefDirectory$LooseRef;
    .registers 2

    .line 1445
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p1}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p1
.end method

###### Class org.eclipse.jgit.internal.storage.file.RefDirectory.LooseUnpeeled (org.eclipse.jgit.internal.storage.file.RefDirectory$LooseUnpeeled)
.class final Lorg/eclipse/jgit/internal/storage/file/RefDirectory$LooseUnpeeled;
.super Lorg/eclipse/jgit/lib/ObjectIdRef$Unpeeled;
.source "RefDirectory.java"

# interfaces
.implements Lorg/eclipse/jgit/internal/storage/file/RefDirectory$LooseRef;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/internal/storage/file/RefDirectory;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "LooseUnpeeled"
.end annotation


# static fields
.field static final synthetic $assertionsDisabled:Z


# instance fields
.field private snapShot:Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 1392
    const-class v0, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;

    return-void
.end method

.method constructor <init>(Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;Ljava/lang/String;Lorg/eclipse/jgit/lib/ObjectId;)V
    .registers 5

    .line 1398
    sget-object v0, Lorg/eclipse/jgit/lib/Ref$Storage;->LOOSE:Lorg/eclipse/jgit/lib/Ref$Storage;

    invoke-direct {p0, v0, p2, p3}, Lorg/eclipse/jgit/lib/ObjectIdRef$Unpeeled;-><init>(Lorg/eclipse/jgit/lib/Ref$Storage;Ljava/lang/String;Lorg/eclipse/jgit/lib/ObjectId;)V

    .line 1399
    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectory$LooseUnpeeled;->snapShot:Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;

    return-void
.end method


# virtual methods
.method public getObjectId()Lorg/eclipse/jgit/lib/ObjectId;
    .registers 2

    .line 1410
    invoke-super {p0}, Lorg/eclipse/jgit/lib/ObjectIdRef$Unpeeled;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v0

    return-object v0
.end method

.method public getSnapShot()Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;
    .registers 2

    .line 1404
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectory$LooseUnpeeled;->snapShot:Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;

    return-object v0
.end method

.method public peel(Lorg/eclipse/jgit/lib/ObjectIdRef;)Lorg/eclipse/jgit/internal/storage/file/RefDirectory$LooseRef;
    .registers 6

    .line 1417
    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/ObjectIdRef;->getPeeledObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p1

    .line 1418
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/RefDirectory$LooseUnpeeled;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v0

    if-eqz p1, :cond_16

    .line 1420
    new-instance v1, Lorg/eclipse/jgit/internal/storage/file/RefDirectory$LoosePeeledTag;

    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectory$LooseUnpeeled;->snapShot:Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;

    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/RefDirectory$LooseUnpeeled;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v2, v3, v0, p1}, Lorg/eclipse/jgit/internal/storage/file/RefDirectory$LoosePeeledTag;-><init>(Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;Ljava/lang/String;Lorg/eclipse/jgit/lib/ObjectId;Lorg/eclipse/jgit/lib/ObjectId;)V

    return-object v1

    .line 1423
    :cond_16
    new-instance p1, Lorg/eclipse/jgit/internal/storage/file/RefDirectory$LooseNonTag;

    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectory$LooseUnpeeled;->snapShot:Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;

    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/RefDirectory$LooseUnpeeled;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p1, v1, v2, v0}, Lorg/eclipse/jgit/internal/storage/file/RefDirectory$LooseNonTag;-><init>(Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;Ljava/lang/String;Lorg/eclipse/jgit/lib/ObjectId;)V

    return-object p1
.end method

###### Class org.eclipse.jgit.internal.storage.file.RefDirectory.PackedRefList (org.eclipse.jgit.internal.storage.file.RefDirectory$PackedRefList)
.class Lorg/eclipse/jgit/internal/storage/file/RefDirectory$PackedRefList;
.super Lorg/eclipse/jgit/util/RefList;
.source "RefDirectory.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/internal/storage/file/RefDirectory;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "PackedRefList"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/eclipse/jgit/util/RefList<",
        "Lorg/eclipse/jgit/lib/Ref;",
        ">;"
    }
.end annotation


# instance fields
.field private final id:Lorg/eclipse/jgit/lib/ObjectId;

.field private final snapshot:Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;


# direct methods
.method private constructor <init>(Lorg/eclipse/jgit/util/RefList;Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;Lorg/eclipse/jgit/lib/ObjectId;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/util/RefList<",
            "Lorg/eclipse/jgit/lib/Ref;",
            ">;",
            "Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;",
            "Lorg/eclipse/jgit/lib/ObjectId;",
            ")V"
        }
    .end annotation

    .line 1328
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/util/RefList;-><init>(Lorg/eclipse/jgit/util/RefList;)V

    .line 1329
    iput-object p2, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectory$PackedRefList;->snapshot:Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;

    .line 1330
    iput-object p3, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectory$PackedRefList;->id:Lorg/eclipse/jgit/lib/ObjectId;

    return-void
.end method

.method synthetic constructor <init>(Lorg/eclipse/jgit/util/RefList;Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;Lorg/eclipse/jgit/lib/ObjectId;Lorg/eclipse/jgit/internal/storage/file/RefDirectory$PackedRefList;)V
    .registers 5

    .line 1327
    invoke-direct {p0, p1, p2, p3}, Lorg/eclipse/jgit/internal/storage/file/RefDirectory$PackedRefList;-><init>(Lorg/eclipse/jgit/util/RefList;Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;Lorg/eclipse/jgit/lib/ObjectId;)V

    return-void
.end method

.method static synthetic access$1(Lorg/eclipse/jgit/internal/storage/file/RefDirectory$PackedRefList;)Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;
    .registers 1

    .line 1323
    iget-object p0, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectory$PackedRefList;->snapshot:Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;

    return-object p0
.end method

.method static synthetic access$2(Lorg/eclipse/jgit/internal/storage/file/RefDirectory$PackedRefList;)Lorg/eclipse/jgit/lib/ObjectId;
    .registers 1

    .line 1325
    iget-object p0, p0, Lorg/eclipse/jgit/internal/storage/file/RefDirectory$PackedRefList;->id:Lorg/eclipse/jgit/lib/ObjectId;

    return-object p0
.end method

###### Class org.eclipse.jgit.internal.storage.file.RefDirectory$$ExternalSyntheticLambda0 (org.eclipse.jgit.internal.storage.file.RefDirectory$$ExternalSyntheticLambda0)
.class public final synthetic Lorg/eclipse/jgit/internal/storage/file/RefDirectory$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Predicate;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .registers 2

    check-cast p1, Ljava/nio/file/Path;

    invoke-static {p1}, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->lambda$1(Ljava/nio/file/Path;)Z

    move-result p1

    return p1
.end method
