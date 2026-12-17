###### Class org.eclipse.jgit.internal.storage.file.GC (org.eclipse.jgit.internal.storage.file.GC)
.class public Lorg/eclipse/jgit/internal/storage/file/GC;
.super Ljava/lang/Object;
.source "GC.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/internal/storage/file/GC$RepoStatistics;
    }
.end annotation


# static fields
.field private static final BITMAP_EXT:Ljava/lang/String;

.field private static final DEFAULT_AUTOLIMIT:I = 0x1a2c

.field private static final DEFAULT_AUTOPACKLIMIT:I = 0x32

.field private static final INDEX_EXT:Ljava/lang/String;

.field private static final KEEP_EXT:Ljava/lang/String;

.field private static final LOG:Lorg/slf4j/Logger;

.field private static final PACK_EXT:Ljava/lang/String;

.field private static final PATTERN_LOOSE_OBJECT:Ljava/util/regex/Pattern;

.field private static final PRUNE_EXPIRE_DEFAULT:Ljava/lang/String; = "2.weeks.ago"

.field private static final PRUNE_PACK_EXPIRE_DEFAULT:Ljava/lang/String; = "1.hour.ago"

.field private static volatile executor:Ljava/util/concurrent/ExecutorService;


# instance fields
.field private automatic:Z

.field private background:Z

.field private expire:Ljava/util/Date;

.field private expireAgeMillis:J

.field private lastPackedRefs:Ljava/util/Collection;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Collection<",
            "Lorg/eclipse/jgit/lib/Ref;",
            ">;"
        }
    .end annotation
.end field

.field private lastRepackTime:J

.field private packExpire:Ljava/util/Date;

.field private packExpireAgeMillis:J

.field private pconfig:Lorg/eclipse/jgit/storage/pack/PackConfig;

.field private pm:Lorg/eclipse/jgit/lib/ProgressMonitor;

.field private final repo:Lorg/eclipse/jgit/internal/storage/file/FileRepository;


# direct methods
.method public static synthetic $r8$lambda$3dQp3FMmtfwdjUcHxK2cWlr_nDk(Lorg/eclipse/jgit/internal/storage/file/GC;Ljava/nio/file/Path;)V
    .registers 2

    invoke-direct {p0, p1}, Lorg/eclipse/jgit/internal/storage/file/GC;->delete(Ljava/nio/file/Path;)V

    return-void
.end method

.method public static synthetic $r8$lambda$Ilsc2LSwgWjhh8knuNOGrDPguqs(Lorg/eclipse/jgit/internal/storage/file/GC;Ljava/nio/file/Path;)V
    .registers 2

    invoke-direct {p0, p1}, Lorg/eclipse/jgit/internal/storage/file/GC;->deleteDir(Ljava/nio/file/Path;)V

    return-void
.end method

.method public static synthetic $r8$lambda$zAQKFhp6PRKCdYVMnsudCam8SpA(Lorg/eclipse/jgit/internal/storage/file/GC;Ljava/nio/file/Path;)Z
    .registers 2

    invoke-direct {p0, p1}, Lorg/eclipse/jgit/internal/storage/file/GC;->isDirectory(Ljava/nio/file/Path;)Z

    move-result p0

    return p0
.end method

.method static constructor <clinit>()V
    .registers 3

    .line 103
    const-class v0, Lorg/eclipse/jgit/internal/storage/file/GC;

    invoke-static {v0}, Lorg/slf4j/LoggerFactory;->getLogger(Ljava/lang/Class;)Lorg/slf4j/Logger;

    move-result-object v0

    .line 102
    sput-object v0, Lorg/eclipse/jgit/internal/storage/file/GC;->LOG:Lorg/slf4j/Logger;

    const-string v0, "[0-9a-fA-F]{38}"

    .line 110
    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    .line 109
    sput-object v0, Lorg/eclipse/jgit/internal/storage/file/GC;->PATTERN_LOOSE_OBJECT:Ljava/util/regex/Pattern;

    .line 112
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "."

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v2, Lorg/eclipse/jgit/internal/storage/pack/PackExt;->PACK:Lorg/eclipse/jgit/internal/storage/pack/PackExt;

    invoke-virtual {v2}, Lorg/eclipse/jgit/internal/storage/pack/PackExt;->getExtension()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lorg/eclipse/jgit/internal/storage/file/GC;->PACK_EXT:Ljava/lang/String;

    .line 114
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 115
    sget-object v2, Lorg/eclipse/jgit/internal/storage/pack/PackExt;->BITMAP_INDEX:Lorg/eclipse/jgit/internal/storage/pack/PackExt;

    invoke-virtual {v2}, Lorg/eclipse/jgit/internal/storage/pack/PackExt;->getExtension()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 114
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lorg/eclipse/jgit/internal/storage/file/GC;->BITMAP_EXT:Ljava/lang/String;

    .line 117
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v2, Lorg/eclipse/jgit/internal/storage/pack/PackExt;->INDEX:Lorg/eclipse/jgit/internal/storage/pack/PackExt;

    invoke-virtual {v2}, Lorg/eclipse/jgit/internal/storage/pack/PackExt;->getExtension()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lorg/eclipse/jgit/internal/storage/file/GC;->INDEX_EXT:Ljava/lang/String;

    .line 119
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v1, Lorg/eclipse/jgit/internal/storage/pack/PackExt;->KEEP:Lorg/eclipse/jgit/internal/storage/pack/PackExt;

    invoke-virtual {v1}, Lorg/eclipse/jgit/internal/storage/pack/PackExt;->getExtension()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lorg/eclipse/jgit/internal/storage/file/GC;->KEEP_EXT:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Lorg/eclipse/jgit/internal/storage/file/FileRepository;)V
    .registers 4

    .line 184
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, -0x1

    .line 142
    iput-wide v0, p0, Lorg/eclipse/jgit/internal/storage/file/GC;->expireAgeMillis:J

    .line 146
    iput-wide v0, p0, Lorg/eclipse/jgit/internal/storage/file/GC;->packExpireAgeMillis:J

    .line 185
    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/GC;->repo:Lorg/eclipse/jgit/internal/storage/file/FileRepository;

    .line 186
    new-instance v0, Lorg/eclipse/jgit/storage/pack/PackConfig;

    invoke-direct {v0, p1}, Lorg/eclipse/jgit/storage/pack/PackConfig;-><init>(Lorg/eclipse/jgit/lib/Repository;)V

    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/GC;->pconfig:Lorg/eclipse/jgit/storage/pack/PackConfig;

    .line 187
    sget-object p1, Lorg/eclipse/jgit/lib/NullProgressMonitor;->INSTANCE:Lorg/eclipse/jgit/lib/NullProgressMonitor;

    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/GC;->pm:Lorg/eclipse/jgit/lib/ProgressMonitor;

    return-void
.end method

.method private addRepackAllOption()V
    .registers 1

    return-void
.end method

.method private canBeSafelyDeleted(Ljava/nio/file/Path;Ljava/time/Instant;)Z
    .registers 7

    const/4 v0, 0x0

    :try_start_1
    new-array v1, v0, [Ljava/nio/file/LinkOption;

    .line 908
    invoke-static {p1, v1}, Ljava/nio/file/Files;->getLastModifiedTime(Ljava/nio/file/Path;[Ljava/nio/file/LinkOption;)Ljava/nio/file/attribute/FileTime;

    move-result-object v1

    invoke-virtual {v1}, Ljava/nio/file/attribute/FileTime;->toInstant()Ljava/time/Instant;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/time/Instant;->isBefore(Ljava/time/Instant;)Z

    move-result p1
    :try_end_f
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_f} :catch_10

    return p1

    :catch_10
    move-exception p2

    .line 911
    sget-object v1, Lorg/eclipse/jgit/internal/storage/file/GC;->LOG:Lorg/slf4j/Logger;

    .line 912
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v2

    iget-object v2, v2, Lorg/eclipse/jgit/internal/JGitText;->cannotAccessLastModifiedForSafeDeletion:Ljava/lang/String;

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Object;

    aput-object p1, v3, v0

    .line 911
    invoke-static {v2, v3}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-interface {v1, p1, p2}, Lorg/slf4j/Logger;->warn(Ljava/lang/String;Ljava/lang/Throwable;)V

    return v0
.end method

.method private checkCancelled()V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/CancelledException;
        }
    .end annotation

    .line 1274
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/GC;->pm:Lorg/eclipse/jgit/lib/ProgressMonitor;

    invoke-interface {v0}, Lorg/eclipse/jgit/lib/ProgressMonitor;->isCancelled()Z

    move-result v0

    if-nez v0, :cond_13

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->isInterrupted()Z

    move-result v0

    if-nez v0, :cond_13

    return-void

    .line 1275
    :cond_13
    new-instance v0, Lorg/eclipse/jgit/errors/CancelledException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->operationCanceled:Ljava/lang/String;

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/errors/CancelledException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private delete(Ljava/nio/file/Path;)V
    .registers 7

    .line 933
    :try_start_0
    invoke-static {p1}, Ljava/nio/file/Files;->delete(Ljava/nio/file/Path;)V
    :try_end_3
    .catch Ljava/nio/file/DirectoryNotEmptyException; {:try_start_0 .. :try_end_3} :catch_1a
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_3} :catch_4

    goto :goto_1a

    :catch_4
    move-exception v0

    .line 937
    sget-object v1, Lorg/eclipse/jgit/internal/storage/file/GC;->LOG:Lorg/slf4j/Logger;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v2

    iget-object v2, v2, Lorg/eclipse/jgit/internal/JGitText;->cannotDeleteFile:Ljava/lang/String;

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object p1, v3, v4

    invoke-static {v2, v3}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-interface {v1, p1, v0}, Lorg/slf4j/Logger;->error(Ljava/lang/String;Ljava/lang/Throwable;)V

    :catch_1a
    :goto_1a
    return-void
.end method

.method private deleteDir(Ljava/nio/file/Path;)V
    .registers 5

    const/4 v0, 0x0

    const/4 v1, 0x0

    :try_start_2
    new-array v0, v0, [Ljava/nio/file/FileVisitOption;

    .line 919
    invoke-static {p1, v0}, Ljava/nio/file/Files;->walk(Ljava/nio/file/Path;[Ljava/nio/file/FileVisitOption;)Ljava/util/stream/Stream;

    move-result-object p1
    :try_end_8
    .catchall {:try_start_2 .. :try_end_8} :catchall_2f

    .line 920
    :try_start_8
    new-instance v0, Lorg/eclipse/jgit/internal/storage/file/GC$$ExternalSyntheticLambda6;

    invoke-direct {v0, p0}, Lorg/eclipse/jgit/internal/storage/file/GC$$ExternalSyntheticLambda6;-><init>(Lorg/eclipse/jgit/internal/storage/file/GC;)V

    invoke-interface {p1, v0}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object v0

    invoke-static {}, Ljava/util/Comparator;->reverseOrder()Ljava/util/Comparator;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/stream/Stream;->sorted(Ljava/util/Comparator;)Ljava/util/stream/Stream;

    move-result-object v0

    .line 921
    new-instance v2, Lorg/eclipse/jgit/internal/storage/file/GC$$ExternalSyntheticLambda7;

    invoke-direct {v2, p0}, Lorg/eclipse/jgit/internal/storage/file/GC$$ExternalSyntheticLambda7;-><init>(Lorg/eclipse/jgit/internal/storage/file/GC;)V

    invoke-interface {v0, v2}, Ljava/util/stream/Stream;->forEach(Ljava/util/function/Consumer;)V
    :try_end_21
    .catchall {:try_start_8 .. :try_end_21} :catchall_27

    if-eqz p1, :cond_43

    .line 922
    :try_start_23
    invoke-interface {p1}, Ljava/util/stream/Stream;->close()V

    goto :goto_43

    :catchall_27
    move-exception v0

    move-object v1, v0

    if-eqz p1, :cond_2e

    invoke-interface {p1}, Ljava/util/stream/Stream;->close()V

    :cond_2e
    throw v1
    :try_end_2f
    .catchall {:try_start_23 .. :try_end_2f} :catchall_2f

    :catchall_2f
    move-exception p1

    if-eqz v1, :cond_38

    if-eq v1, p1, :cond_37

    :try_start_34
    invoke-virtual {v1, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_37
    move-object p1, v1

    :cond_38
    throw p1
    :try_end_39
    .catch Ljava/io/IOException; {:try_start_34 .. :try_end_39} :catch_39

    :catch_39
    move-exception p1

    .line 923
    sget-object v0, Lorg/eclipse/jgit/internal/storage/file/GC;->LOG:Lorg/slf4j/Logger;

    invoke-virtual {p1}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1, p1}, Lorg/slf4j/Logger;->error(Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_43
    :goto_43
    return-void
.end method

.method private deleteEmptyRefsFolders()V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 891
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/GC;->repo:Lorg/eclipse/jgit/internal/storage/file/FileRepository;

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/file/FileRepository;->getDirectory()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v0

    const-string v1, "refs/"

    invoke-interface {v0, v1}, Ljava/nio/file/Path;->resolve(Ljava/lang/String;)Ljava/nio/file/Path;

    move-result-object v0

    .line 894
    invoke-static {}, Ljava/time/Instant;->now()Ljava/time/Instant;

    move-result-object v1

    const-wide/16 v2, 0x1e

    sget-object v4, Ljava/time/temporal/ChronoUnit;->SECONDS:Ljava/time/temporal/ChronoUnit;

    invoke-virtual {v1, v2, v3, v4}, Ljava/time/Instant;->minus(JLjava/time/temporal/TemporalUnit;)Ljava/time/Instant;

    move-result-object v1

    const/4 v2, 0x0

    .line 895
    :try_start_1d
    invoke-static {v0}, Ljava/nio/file/Files;->list(Ljava/nio/file/Path;)Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v3, Lorg/eclipse/jgit/internal/storage/file/GC$$ExternalSyntheticLambda9;

    invoke-direct {v3}, Lorg/eclipse/jgit/internal/storage/file/GC$$ExternalSyntheticLambda9;-><init>()V

    .line 896
    invoke-interface {v0, v3}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object v0
    :try_end_2a
    .catchall {:try_start_1d .. :try_end_2a} :catchall_75

    .line 897
    :try_start_2a
    invoke-interface {v0}, Ljava/util/stream/Stream;->iterator()Ljava/util/Iterator;

    move-result-object v3

    .line 898
    :cond_2e
    :goto_2e
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4
    :try_end_32
    .catchall {:try_start_2a .. :try_end_32} :catchall_6d

    if-nez v4, :cond_3a

    if-eqz v0, :cond_39

    .line 903
    :try_start_36
    invoke-interface {v0}, Ljava/util/stream/Stream;->close()V
    :try_end_39
    .catchall {:try_start_36 .. :try_end_39} :catchall_75

    :cond_39
    return-void

    .line 899
    :cond_3a
    :try_start_3a
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/nio/file/Path;

    invoke-static {v4}, Ljava/nio/file/Files;->list(Ljava/nio/file/Path;)Ljava/util/stream/Stream;

    move-result-object v4
    :try_end_44
    .catchall {:try_start_3a .. :try_end_44} :catchall_63

    .line 900
    :try_start_44
    new-instance v5, Lorg/eclipse/jgit/internal/storage/file/GC$$ExternalSyntheticLambda10;

    invoke-direct {v5, p0, v1}, Lorg/eclipse/jgit/internal/storage/file/GC$$ExternalSyntheticLambda10;-><init>(Lorg/eclipse/jgit/internal/storage/file/GC;Ljava/time/Instant;)V

    invoke-interface {v4, v5}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object v5

    new-instance v6, Lorg/eclipse/jgit/internal/storage/file/GC$$ExternalSyntheticLambda1;

    invoke-direct {v6, p0}, Lorg/eclipse/jgit/internal/storage/file/GC$$ExternalSyntheticLambda1;-><init>(Lorg/eclipse/jgit/internal/storage/file/GC;)V

    invoke-interface {v5, v6}, Ljava/util/stream/Stream;->forEach(Ljava/util/function/Consumer;)V
    :try_end_55
    .catchall {:try_start_44 .. :try_end_55} :catchall_5b

    if-eqz v4, :cond_2e

    .line 901
    :try_start_57
    invoke-interface {v4}, Ljava/util/stream/Stream;->close()V

    goto :goto_2e

    :catchall_5b
    move-exception v1

    move-object v2, v1

    if-eqz v4, :cond_62

    invoke-interface {v4}, Ljava/util/stream/Stream;->close()V

    :cond_62
    throw v2
    :try_end_63
    .catchall {:try_start_57 .. :try_end_63} :catchall_63

    :catchall_63
    move-exception v1

    if-eqz v2, :cond_6c

    if-eq v2, v1, :cond_6b

    :try_start_68
    invoke-virtual {v2, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_6b
    move-object v1, v2

    :cond_6c
    throw v1
    :try_end_6d
    .catchall {:try_start_68 .. :try_end_6d} :catchall_6d

    :catchall_6d
    move-exception v1

    move-object v2, v1

    if-eqz v0, :cond_74

    .line 903
    :try_start_71
    invoke-interface {v0}, Ljava/util/stream/Stream;->close()V

    :cond_74
    throw v2
    :try_end_75
    .catchall {:try_start_71 .. :try_end_75} :catchall_75

    :catchall_75
    move-exception v0

    if-eqz v2, :cond_7e

    if-eq v2, v0, :cond_7d

    invoke-virtual {v2, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_7d
    move-object v0, v2

    :cond_7e
    throw v0
.end method

.method private deleteOldPacks(Ljava/util/Collection;Ljava/util/Collection;)V
    .registers 14
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "Lorg/eclipse/jgit/internal/storage/file/Pack;",
            ">;",
            "Ljava/util/Collection<",
            "Lorg/eclipse/jgit/internal/storage/file/Pack;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/text/ParseException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 320
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 321
    invoke-interface {p2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_9
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_ac

    .line 326
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/GC;->repo:Lorg/eclipse/jgit/internal/storage/file/FileRepository;

    invoke-virtual {v1}, Lorg/eclipse/jgit/internal/storage/file/FileRepository;->newObjectReader()Lorg/eclipse/jgit/lib/ObjectReader;

    move-result-object v2

    .line 327
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/GC;->repo:Lorg/eclipse/jgit/internal/storage/file/FileRepository;

    invoke-virtual {v1}, Lorg/eclipse/jgit/internal/storage/file/FileRepository;->getObjectDatabase()Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;

    move-result-object v1

    .line 328
    invoke-virtual {v1}, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;->newInserter()Lorg/eclipse/jgit/internal/storage/file/ObjectDirectoryInserter;

    move-result-object v3

    const-string v1, "now"

    .line 329
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/file/GC;->getPruneExpireStr()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3a

    .line 330
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/file/GC;->getExpireDate()J

    move-result-wide v4

    const-wide v6, 0x7fffffffffffffffL

    cmp-long v1, v4, v6

    if-gez v1, :cond_3a

    const/4 v1, 0x1

    goto :goto_3b

    :cond_3a
    const/4 v1, 0x0

    :goto_3b
    move v4, v1

    .line 332
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/file/GC;->prunePreserved()V

    .line 333
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/file/GC;->getPackExpireDate()J

    move-result-wide v5

    .line 334
    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :cond_47
    :goto_47
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-nez p1, :cond_57

    .line 357
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/GC;->repo:Lorg/eclipse/jgit/internal/storage/file/FileRepository;

    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/file/FileRepository;->getObjectDatabase()Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;

    move-result-object p1

    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;->close()V

    return-void

    .line 334
    :cond_57
    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    move-object v8, p1

    check-cast v8, Lorg/eclipse/jgit/internal/storage/file/Pack;

    .line 335
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/file/GC;->checkCancelled()V

    .line 336
    invoke-virtual {v8}, Lorg/eclipse/jgit/internal/storage/file/Pack;->getPackName()Ljava/lang/String;

    move-result-object v9

    .line 339
    invoke-interface {p2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :cond_69
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-nez p1, :cond_9b

    .line 343
    invoke-virtual {v8}, Lorg/eclipse/jgit/internal/storage/file/Pack;->shouldBeKept()Z

    move-result p1

    if-nez p1, :cond_47

    .line 344
    iget-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/GC;->repo:Lorg/eclipse/jgit/internal/storage/file/FileRepository;

    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/file/FileRepository;->getFS()Lorg/eclipse/jgit/util/FS;

    move-result-object p1

    .line 345
    invoke-virtual {v8}, Lorg/eclipse/jgit/internal/storage/file/Pack;->getPackFile()Lorg/eclipse/jgit/internal/storage/file/PackFile;

    move-result-object v1

    invoke-virtual {p1, v1}, Lorg/eclipse/jgit/util/FS;->lastModifiedInstant(Ljava/io/File;)Ljava/time/Instant;

    move-result-object p1

    .line 346
    invoke-virtual {p1}, Ljava/time/Instant;->toEpochMilli()J

    move-result-wide v9

    cmp-long p1, v9, v5

    if-gez p1, :cond_47

    if-eqz v4, :cond_90

    .line 348
    invoke-direct {p0, v3, v2, v8, v0}, Lorg/eclipse/jgit/internal/storage/file/GC;->loosen(Lorg/eclipse/jgit/internal/storage/file/ObjectDirectoryInserter;Lorg/eclipse/jgit/lib/ObjectReader;Lorg/eclipse/jgit/internal/storage/file/Pack;Ljava/util/HashSet;)V

    .line 350
    :cond_90
    invoke-virtual {v8}, Lorg/eclipse/jgit/internal/storage/file/Pack;->close()V

    .line 351
    invoke-virtual {v8}, Lorg/eclipse/jgit/internal/storage/file/Pack;->getPackFile()Lorg/eclipse/jgit/internal/storage/file/PackFile;

    move-result-object p1

    invoke-direct {p0, p1}, Lorg/eclipse/jgit/internal/storage/file/GC;->prunePack(Lorg/eclipse/jgit/internal/storage/file/PackFile;)V

    goto :goto_47

    .line 339
    :cond_9b
    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/eclipse/jgit/internal/storage/file/Pack;

    .line 340
    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/file/Pack;->getPackName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v9, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_69

    goto :goto_47

    .line 321
    :cond_ac
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/eclipse/jgit/internal/storage/file/Pack;

    .line 322
    invoke-virtual {v2}, Lorg/eclipse/jgit/internal/storage/file/Pack;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_b6
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-nez v3, :cond_be

    goto/16 :goto_9

    :cond_be
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/eclipse/jgit/internal/storage/file/PackIndex$MutableEntry;

    .line 323
    invoke-virtual {v3}, Lorg/eclipse/jgit/internal/storage/file/PackIndex$MutableEntry;->toObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    goto :goto_b6
.end method

.method private deleteOrphans()V
    .registers 7

    .line 950
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/GC;->repo:Lorg/eclipse/jgit/internal/storage/file/FileRepository;

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/file/FileRepository;->getObjectDatabase()Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;

    move-result-object v0

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;->getPackDirectory()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v0

    const/4 v1, 0x0

    .line 952
    :try_start_f
    invoke-static {v0}, Ljava/nio/file/Files;->list(Ljava/nio/file/Path;)Ljava/util/stream/Stream;

    move-result-object v2
    :try_end_13
    .catchall {:try_start_f .. :try_end_13} :catchall_a0

    .line 953
    :try_start_13
    new-instance v3, Lorg/eclipse/jgit/internal/storage/file/GC$$ExternalSyntheticLambda4;

    invoke-direct {v3}, Lorg/eclipse/jgit/internal/storage/file/GC$$ExternalSyntheticLambda4;-><init>()V

    invoke-interface {v2, v3}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object v3

    .line 954
    new-instance v4, Lorg/eclipse/jgit/internal/storage/file/GC$$ExternalSyntheticLambda5;

    invoke-direct {v4}, Lorg/eclipse/jgit/internal/storage/file/GC$$ExternalSyntheticLambda5;-><init>()V

    invoke-interface {v3, v4}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object v3

    .line 960
    invoke-static {}, Ljava/util/Collections;->reverseOrder()Ljava/util/Comparator;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/stream/Stream;->sorted(Ljava/util/Comparator;)Ljava/util/stream/Stream;

    move-result-object v3

    .line 961
    invoke-static {}, Ljava/util/stream/Collectors;->toList()Ljava/util/stream/Collector;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;
    :try_end_37
    .catchall {:try_start_13 .. :try_end_37} :catchall_98

    if-eqz v2, :cond_3c

    .line 962
    :try_start_39
    invoke-interface {v2}, Ljava/util/stream/Stream;->close()V
    :try_end_3c
    .catchall {:try_start_39 .. :try_end_3c} :catchall_a0

    :cond_3c
    if-nez v3, :cond_3f

    return-void

    .line 971
    :cond_3f
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_43
    :goto_43
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_4a

    return-void

    :cond_4a
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 972
    new-instance v4, Lorg/eclipse/jgit/internal/storage/file/PackFile;

    invoke-interface {v0}, Ljava/nio/file/Path;->toFile()Ljava/io/File;

    move-result-object v5

    invoke-direct {v4, v5, v2}, Lorg/eclipse/jgit/internal/storage/file/PackFile;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 973
    invoke-virtual {v4}, Lorg/eclipse/jgit/internal/storage/file/PackFile;->getPackExt()Lorg/eclipse/jgit/internal/storage/pack/PackExt;

    move-result-object v2

    .line 974
    sget-object v5, Lorg/eclipse/jgit/internal/storage/pack/PackExt;->PACK:Lorg/eclipse/jgit/internal/storage/pack/PackExt;

    invoke-virtual {v2, v5}, Lorg/eclipse/jgit/internal/storage/pack/PackExt;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_6d

    sget-object v5, Lorg/eclipse/jgit/internal/storage/pack/PackExt;->KEEP:Lorg/eclipse/jgit/internal/storage/pack/PackExt;

    invoke-virtual {v2, v5}, Lorg/eclipse/jgit/internal/storage/pack/PackExt;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_71

    .line 975
    :cond_6d
    invoke-virtual {v4}, Lorg/eclipse/jgit/internal/storage/file/PackFile;->getId()Ljava/lang/String;

    move-result-object v1

    :cond_71
    if-eqz v1, :cond_7d

    .line 977
    invoke-virtual {v4}, Lorg/eclipse/jgit/internal/storage/file/PackFile;->getId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_43

    :cond_7d
    const/4 v2, 0x6

    .line 980
    :try_start_7e
    invoke-static {v4, v2}, Lorg/eclipse/jgit/util/FileUtils;->delete(Ljava/io/File;I)V

    .line 982
    sget-object v2, Lorg/eclipse/jgit/internal/storage/file/GC;->LOG:Lorg/slf4j/Logger;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v5

    iget-object v5, v5, Lorg/eclipse/jgit/internal/JGitText;->deletedOrphanInPackDir:Ljava/lang/String;

    invoke-interface {v2, v5, v4}, Lorg/slf4j/Logger;->warn(Ljava/lang/String;Ljava/lang/Object;)V
    :try_end_8c
    .catch Ljava/io/IOException; {:try_start_7e .. :try_end_8c} :catch_8d

    goto :goto_43

    :catch_8d
    move-exception v2

    .line 984
    sget-object v4, Lorg/eclipse/jgit/internal/storage/file/GC;->LOG:Lorg/slf4j/Logger;

    invoke-virtual {v2}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v4, v5, v2}, Lorg/slf4j/Logger;->error(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_43

    :catchall_98
    move-exception v0

    move-object v1, v0

    if-eqz v2, :cond_9f

    .line 962
    :try_start_9c
    invoke-interface {v2}, Ljava/util/stream/Stream;->close()V

    :cond_9f
    throw v1
    :try_end_a0
    .catchall {:try_start_9c .. :try_end_a0} :catchall_a0

    :catchall_a0
    move-exception v0

    if-eqz v1, :cond_a9

    if-eq v1, v0, :cond_a8

    :try_start_a5
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_a8
    move-object v0, v1

    :cond_a9
    throw v0
    :try_end_aa
    .catch Ljava/io/IOException; {:try_start_a5 .. :try_end_aa} :catch_aa

    :catch_aa
    move-exception v0

    .line 963
    sget-object v1, Lorg/eclipse/jgit/internal/storage/file/GC;->LOG:Lorg/slf4j/Logger;

    invoke-virtual {v0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2, v0}, Lorg/slf4j/Logger;->error(Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method private deleteTempPacksIdx()V
    .registers 6

    .line 991
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/GC;->repo:Lorg/eclipse/jgit/internal/storage/file/FileRepository;

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/file/FileRepository;->getObjectDatabase()Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;

    move-result-object v0

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;->getPackDirectory()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v0

    .line 992
    invoke-static {}, Ljava/time/Instant;->now()Ljava/time/Instant;

    move-result-object v1

    const-wide/16 v2, 0x1

    sget-object v4, Ljava/time/temporal/ChronoUnit;->DAYS:Ljava/time/temporal/ChronoUnit;

    invoke-virtual {v1, v2, v3, v4}, Ljava/time/Instant;->minus(JLjava/time/temporal/TemporalUnit;)Ljava/time/Instant;

    move-result-object v1

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/nio/file/LinkOption;

    .line 993
    invoke-static {v0, v2}, Ljava/nio/file/Files;->exists(Ljava/nio/file/Path;[Ljava/nio/file/LinkOption;)Z

    move-result v2

    if-nez v2, :cond_24

    return-void

    :cond_24
    const/4 v2, 0x0

    :try_start_25
    const-string v3, "gc_*_tmp"

    .line 997
    invoke-static {v0, v3}, Ljava/nio/file/Files;->newDirectoryStream(Ljava/nio/file/Path;Ljava/lang/String;)Ljava/nio/file/DirectoryStream;

    move-result-object v0
    :try_end_2b
    .catchall {:try_start_25 .. :try_end_2b} :catchall_41

    .line 998
    :try_start_2b
    new-instance v3, Lorg/eclipse/jgit/internal/storage/file/GC$$ExternalSyntheticLambda2;

    invoke-direct {v3, v1}, Lorg/eclipse/jgit/internal/storage/file/GC$$ExternalSyntheticLambda2;-><init>(Ljava/time/Instant;)V

    invoke-interface {v0, v3}, Ljava/nio/file/DirectoryStream;->forEach(Ljava/util/function/Consumer;)V
    :try_end_33
    .catchall {:try_start_2b .. :try_end_33} :catchall_39

    if-eqz v0, :cond_55

    .line 1009
    :try_start_35
    invoke-interface {v0}, Ljava/nio/file/DirectoryStream;->close()V

    goto :goto_55

    :catchall_39
    move-exception v1

    move-object v2, v1

    if-eqz v0, :cond_40

    invoke-interface {v0}, Ljava/nio/file/DirectoryStream;->close()V

    :cond_40
    throw v2
    :try_end_41
    .catchall {:try_start_35 .. :try_end_41} :catchall_41

    :catchall_41
    move-exception v0

    if-eqz v2, :cond_4a

    if-eq v2, v0, :cond_49

    :try_start_46
    invoke-virtual {v2, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_49
    move-object v0, v2

    :cond_4a
    throw v0
    :try_end_4b
    .catch Ljava/io/IOException; {:try_start_46 .. :try_end_4b} :catch_4b

    :catch_4b
    move-exception v0

    .line 1010
    sget-object v1, Lorg/eclipse/jgit/internal/storage/file/GC;->LOG:Lorg/slf4j/Logger;

    invoke-virtual {v0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2, v0}, Lorg/slf4j/Logger;->error(Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_55
    :goto_55
    return-void
.end method

.method private doGc()Ljava/util/Collection;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Collection<",
            "Lorg/eclipse/jgit/internal/storage/file/Pack;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/text/ParseException;
        }
    .end annotation

    .line 264
    iget-boolean v0, p0, Lorg/eclipse/jgit/internal/storage/file/GC;->automatic:Z

    if-eqz v0, :cond_f

    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/file/GC;->needGc()Z

    move-result v0

    if-nez v0, :cond_f

    .line 265
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    return-object v0

    .line 267
    :cond_f
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/GC;->pm:Lorg/eclipse/jgit/lib/ProgressMonitor;

    const/4 v1, 0x6

    invoke-interface {v0, v1}, Lorg/eclipse/jgit/lib/ProgressMonitor;->start(I)V

    .line 268
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/GC;->packRefs()V

    .line 270
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/GC;->repack()Ljava/util/Collection;

    move-result-object v0

    .line 271
    invoke-static {}, Ljava/util/Collections;->emptySet()Ljava/util/Set;

    move-result-object v1

    invoke-virtual {p0, v1}, Lorg/eclipse/jgit/internal/storage/file/GC;->prune(Ljava/util/Set;)V

    return-object v0
.end method

.method private static equals(Lorg/eclipse/jgit/lib/Ref;Lorg/eclipse/jgit/lib/Ref;)Z
    .registers 5

    const/4 v0, 0x0

    if-eqz p0, :cond_40

    if-nez p1, :cond_6

    goto :goto_40

    .line 727
    :cond_6
    invoke-interface {p0}, Lorg/eclipse/jgit/lib/Ref;->isSymbolic()Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_2b

    .line 728
    invoke-interface {p1}, Lorg/eclipse/jgit/lib/Ref;->isSymbolic()Z

    move-result v1

    if-eqz v1, :cond_2a

    invoke-interface {p0}, Lorg/eclipse/jgit/lib/Ref;->getTarget()Lorg/eclipse/jgit/lib/Ref;

    move-result-object p0

    invoke-interface {p0}, Lorg/eclipse/jgit/lib/Ref;->getName()Ljava/lang/String;

    move-result-object p0

    .line 729
    invoke-interface {p1}, Lorg/eclipse/jgit/lib/Ref;->getTarget()Lorg/eclipse/jgit/lib/Ref;

    move-result-object p1

    invoke-interface {p1}, Lorg/eclipse/jgit/lib/Ref;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_2a

    return v2

    :cond_2a
    return v0

    .line 731
    :cond_2b
    invoke-interface {p1}, Lorg/eclipse/jgit/lib/Ref;->isSymbolic()Z

    move-result v1

    if-nez v1, :cond_40

    .line 732
    invoke-interface {p0}, Lorg/eclipse/jgit/lib/Ref;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p0

    invoke-interface {p1}, Lorg/eclipse/jgit/lib/Ref;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p1

    invoke-static {p0, p1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_40

    return v2

    :cond_40
    :goto_40
    return v0
.end method

.method private executor()Ljava/util/concurrent/ExecutorService;
    .registers 2

    .line 260
    sget-object v0, Lorg/eclipse/jgit/internal/storage/file/GC;->executor:Ljava/util/concurrent/ExecutorService;

    if-eqz v0, :cond_7

    sget-object v0, Lorg/eclipse/jgit/internal/storage/file/GC;->executor:Ljava/util/concurrent/ExecutorService;

    goto :goto_b

    :cond_7
    invoke-static {}, Lorg/eclipse/jgit/lib/internal/WorkQueue;->getExecutor()Ljava/util/concurrent/ScheduledThreadPoolExecutor;

    move-result-object v0

    :goto_b
    return-object v0
.end method

.method private getAllRefs()Ljava/util/Collection;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Collection<",
            "Lorg/eclipse/jgit/lib/Ref;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1056
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/GC;->repo:Lorg/eclipse/jgit/internal/storage/file/FileRepository;

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/file/FileRepository;->getRefDatabase()Lorg/eclipse/jgit/lib/RefDatabase;

    move-result-object v0

    .line 1057
    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/RefDatabase;->getRefs()Ljava/util/List;

    move-result-object v1

    .line 1058
    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/RefDatabase;->getAdditionalRefs()Ljava/util/List;

    move-result-object v0

    .line 1059
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_49

    .line 1060
    new-instance v2, Ljava/util/ArrayList;

    invoke-interface {v1}, Ljava/util/Collection;->size()I

    move-result v3

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v4

    add-int/2addr v3, v4

    invoke-direct {v2, v3}, Ljava/util/ArrayList;-><init>(I)V

    .line 1061
    invoke-interface {v2, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 1063
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_29
    :goto_29
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_30

    return-object v2

    :cond_30
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/eclipse/jgit/lib/Ref;

    .line 1064
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/file/GC;->checkCancelled()V

    .line 1065
    invoke-interface {v1}, Lorg/eclipse/jgit/lib/Ref;->getName()Ljava/lang/String;

    move-result-object v3

    const-string v4, "refs/"

    invoke-virtual {v3, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_29

    .line 1066
    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_29

    :cond_49
    return-object v1
.end method

.method private getExpireDate()J
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/text/ParseException;
        }
    .end annotation

    .line 651
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/GC;->expire:Ljava/util/Date;

    const-wide/16 v1, -0x1

    if-nez v0, :cond_25

    iget-wide v3, p0, Lorg/eclipse/jgit/internal/storage/file/GC;->expireAgeMillis:J

    cmp-long v0, v3, v1

    if-nez v0, :cond_25

    .line 652
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/file/GC;->getPruneExpireStr()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_14

    const-string v0, "2.weeks.ago"

    .line 656
    :cond_14
    invoke-static {}, Lorg/eclipse/jgit/util/SystemReader;->getInstance()Lorg/eclipse/jgit/util/SystemReader;

    move-result-object v3

    invoke-virtual {v3}, Lorg/eclipse/jgit/util/SystemReader;->getLocale()Ljava/util/Locale;

    move-result-object v3

    const/4 v4, 0x0

    .line 655
    invoke-static {v0, v4, v3}, Lorg/eclipse/jgit/util/GitDateParser;->parse(Ljava/lang/String;Ljava/util/Calendar;Ljava/util/Locale;)Ljava/util/Date;

    move-result-object v0

    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/GC;->expire:Ljava/util/Date;

    .line 657
    iput-wide v1, p0, Lorg/eclipse/jgit/internal/storage/file/GC;->expireAgeMillis:J

    .line 659
    :cond_25
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/GC;->expire:Ljava/util/Date;

    if-eqz v0, :cond_2e

    .line 660
    invoke-virtual {v0}, Ljava/util/Date;->getTime()J

    move-result-wide v3

    goto :goto_33

    :cond_2e
    const-wide v3, 0x7fffffffffffffffL

    .line 661
    :goto_33
    iget-wide v5, p0, Lorg/eclipse/jgit/internal/storage/file/GC;->expireAgeMillis:J

    cmp-long v0, v5, v1

    if-eqz v0, :cond_41

    .line 662
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Lorg/eclipse/jgit/internal/storage/file/GC;->expireAgeMillis:J

    sub-long v3, v0, v2

    :cond_41
    return-wide v3
.end method

.method private getLooseObjectLimit()I
    .registers 5

    .line 1584
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/GC;->repo:Lorg/eclipse/jgit/internal/storage/file/FileRepository;

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/file/FileRepository;->getConfig()Lorg/eclipse/jgit/storage/file/FileBasedConfig;

    move-result-object v0

    const-string v1, "auto"

    const/16 v2, 0x1a2c

    const-string v3, "gc"

    invoke-virtual {v0, v3, v1, v2}, Lorg/eclipse/jgit/storage/file/FileBasedConfig;->getInt(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v0

    return v0
.end method

.method private getPackExpireDate()J
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/text/ParseException;
        }
    .end annotation

    .line 675
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/GC;->packExpire:Ljava/util/Date;

    const-wide/16 v1, -0x1

    if-nez v0, :cond_2f

    iget-wide v3, p0, Lorg/eclipse/jgit/internal/storage/file/GC;->packExpireAgeMillis:J

    cmp-long v0, v3, v1

    if-nez v0, :cond_2f

    .line 676
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/GC;->repo:Lorg/eclipse/jgit/internal/storage/file/FileRepository;

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/file/FileRepository;->getConfig()Lorg/eclipse/jgit/storage/file/FileBasedConfig;

    move-result-object v0

    const-string v3, "gc"

    const-string v4, "prunepackexpire"

    const/4 v5, 0x0

    invoke-virtual {v0, v3, v5, v4}, Lorg/eclipse/jgit/storage/file/FileBasedConfig;->getString(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_1f

    const-string v0, "1.hour.ago"

    .line 682
    :cond_1f
    invoke-static {}, Lorg/eclipse/jgit/util/SystemReader;->getInstance()Lorg/eclipse/jgit/util/SystemReader;

    move-result-object v3

    invoke-virtual {v3}, Lorg/eclipse/jgit/util/SystemReader;->getLocale()Ljava/util/Locale;

    move-result-object v3

    .line 681
    invoke-static {v0, v5, v3}, Lorg/eclipse/jgit/util/GitDateParser;->parse(Ljava/lang/String;Ljava/util/Calendar;Ljava/util/Locale;)Ljava/util/Date;

    move-result-object v0

    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/GC;->packExpire:Ljava/util/Date;

    .line 683
    iput-wide v1, p0, Lorg/eclipse/jgit/internal/storage/file/GC;->packExpireAgeMillis:J

    .line 685
    :cond_2f
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/GC;->packExpire:Ljava/util/Date;

    if-eqz v0, :cond_38

    .line 686
    invoke-virtual {v0}, Ljava/util/Date;->getTime()J

    move-result-wide v3

    goto :goto_3d

    :cond_38
    const-wide v3, 0x7fffffffffffffffL

    .line 687
    :goto_3d
    iget-wide v5, p0, Lorg/eclipse/jgit/internal/storage/file/GC;->packExpireAgeMillis:J

    cmp-long v0, v5, v1

    if-eqz v0, :cond_4b

    .line 688
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Lorg/eclipse/jgit/internal/storage/file/GC;->packExpireAgeMillis:J

    sub-long v3, v0, v2

    :cond_4b
    return-wide v3
.end method

.method private getPruneExpireStr()Ljava/lang/String;
    .registers 5

    .line 667
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/GC;->repo:Lorg/eclipse/jgit/internal/storage/file/FileRepository;

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/file/FileRepository;->getConfig()Lorg/eclipse/jgit/storage/file/FileBasedConfig;

    move-result-object v0

    const/4 v1, 0x0

    const-string v2, "pruneexpire"

    const-string v3, "gc"

    invoke-virtual {v0, v3, v1, v2}, Lorg/eclipse/jgit/storage/file/FileBasedConfig;->getString(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private isDirectory(Ljava/nio/file/Path;)Z
    .registers 2

    .line 928
    invoke-interface {p1}, Ljava/nio/file/Path;->toFile()Ljava/io/File;

    move-result-object p1

    invoke-virtual {p1}, Ljava/io/File;->isDirectory()Z

    move-result p1

    return p1
.end method

.method private static isHead(Lorg/eclipse/jgit/lib/Ref;)Z
    .registers 2

    .line 883
    invoke-interface {p0}, Lorg/eclipse/jgit/lib/Ref;->getName()Ljava/lang/String;

    move-result-object p0

    const-string v0, "refs/heads/"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method private static isTag(Lorg/eclipse/jgit/lib/Ref;)Z
    .registers 2

    .line 887
    invoke-interface {p0}, Lorg/eclipse/jgit/lib/Ref;->getName()Ljava/lang/String;

    move-result-object p0

    const-string v0, "refs/tags/"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method static synthetic lambda$10(Ljava/nio/file/Path;)Z
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1566
    invoke-interface {p0}, Ljava/nio/file/Path;->getFileName()Ljava/nio/file/Path;

    move-result-object v0

    .line 1567
    invoke-interface {p0}, Ljava/nio/file/Path;->toFile()Ljava/io/File;

    move-result-object p0

    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result p0

    if-eqz p0, :cond_22

    if-eqz v0, :cond_22

    .line 1568
    sget-object p0, Lorg/eclipse/jgit/internal/storage/file/GC;->PATTERN_LOOSE_OBJECT:Ljava/util/regex/Pattern;

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    .line 1569
    invoke-virtual {p0}, Ljava/util/regex/Matcher;->matches()Z

    move-result p0

    if-eqz p0, :cond_22

    const/4 p0, 0x1

    return p0

    :cond_22
    const/4 p0, 0x0

    return p0
.end method

.method static synthetic lambda$11(Ljava/nio/file/Path;)Z
    .registers 2

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/nio/file/LinkOption;

    invoke-static {p0, v0}, Ljava/nio/file/Files;->isDirectory(Ljava/nio/file/Path;[Ljava/nio/file/LinkOption;)Z

    move-result p0

    return p0
.end method

.method static synthetic lambda$6(Ljava/nio/file/Path;)Ljava/lang/String;
    .registers 1

    .line 953
    invoke-interface {p0}, Ljava/nio/file/Path;->getFileName()Ljava/nio/file/Path;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$7(Ljava/lang/String;)Z
    .registers 2

    .line 954
    sget-object v0, Lorg/eclipse/jgit/internal/storage/file/GC;->PACK_EXT:Ljava/lang/String;

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_22

    .line 955
    sget-object v0, Lorg/eclipse/jgit/internal/storage/file/GC;->BITMAP_EXT:Ljava/lang/String;

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_22

    .line 956
    sget-object v0, Lorg/eclipse/jgit/internal/storage/file/GC;->INDEX_EXT:Ljava/lang/String;

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_22

    .line 957
    sget-object v0, Lorg/eclipse/jgit/internal/storage/file/GC;->KEEP_EXT:Ljava/lang/String;

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_22

    const/4 p0, 0x0

    goto :goto_23

    :cond_22
    const/4 p0, 0x1

    :goto_23
    return p0
.end method

.method static synthetic lambda$8(Ljava/time/Instant;Ljava/nio/file/Path;)V
    .registers 3

    const/4 v0, 0x0

    :try_start_1
    new-array v0, v0, [Ljava/nio/file/LinkOption;

    .line 1000
    invoke-static {p1, v0}, Ljava/nio/file/Files;->getLastModifiedTime(Ljava/nio/file/Path;[Ljava/nio/file/LinkOption;)Ljava/nio/file/attribute/FileTime;

    move-result-object v0

    .line 1001
    invoke-virtual {v0}, Ljava/nio/file/attribute/FileTime;->toInstant()Ljava/time/Instant;

    move-result-object v0

    .line 1002
    invoke-virtual {v0, p0}, Ljava/time/Instant;->isBefore(Ljava/time/Instant;)Z

    move-result p0

    if-eqz p0, :cond_1f

    .line 1003
    invoke-static {p1}, Ljava/nio/file/Files;->deleteIfExists(Ljava/nio/file/Path;)Z
    :try_end_14
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_14} :catch_15

    goto :goto_1f

    :catch_15
    move-exception p0

    .line 1006
    sget-object p1, Lorg/eclipse/jgit/internal/storage/file/GC;->LOG:Lorg/slf4j/Logger;

    invoke-virtual {p0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v0, p0}, Lorg/slf4j/Logger;->error(Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_1f
    :goto_1f
    return-void
.end method

.method static synthetic lambda$9(Lorg/eclipse/jgit/internal/storage/pack/PackExt;Lorg/eclipse/jgit/internal/storage/pack/PackExt;)I
    .registers 3

    if-ne p0, p1, :cond_4

    const/4 p0, 0x0

    return p0

    .line 1140
    :cond_4
    sget-object v0, Lorg/eclipse/jgit/internal/storage/pack/PackExt;->INDEX:Lorg/eclipse/jgit/internal/storage/pack/PackExt;

    if-ne p0, v0, :cond_a

    const/4 p0, 0x1

    return p0

    .line 1143
    :cond_a
    sget-object v0, Lorg/eclipse/jgit/internal/storage/pack/PackExt;->INDEX:Lorg/eclipse/jgit/internal/storage/pack/PackExt;

    if-ne p1, v0, :cond_10

    const/4 p0, -0x1

    return p0

    .line 1146
    :cond_10
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/pack/PackExt;->hashCode()I

    move-result p0

    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/pack/PackExt;->hashCode()I

    move-result p1

    sub-int/2addr p0, p1

    invoke-static {p0}, Ljava/lang/Integer;->signum(I)I

    move-result p0

    return p0
.end method

.method private listNonHEADIndexObjects()Ljava/util/Set;
    .registers 11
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
            Lorg/eclipse/jgit/errors/CorruptObjectException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 1085
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/GC;->repo:Lorg/eclipse/jgit/internal/storage/file/FileRepository;

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/file/FileRepository;->isBare()Z

    move-result v0

    if-eqz v0, :cond_d

    .line 1086
    invoke-static {}, Ljava/util/Collections;->emptySet()Ljava/util/Set;

    move-result-object v0

    return-object v0

    :cond_d
    const/4 v0, 0x0

    .line 1088
    :try_start_e
    new-instance v1, Lorg/eclipse/jgit/treewalk/TreeWalk;

    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/file/GC;->repo:Lorg/eclipse/jgit/internal/storage/file/FileRepository;

    invoke-direct {v1, v2}, Lorg/eclipse/jgit/treewalk/TreeWalk;-><init>(Lorg/eclipse/jgit/lib/Repository;)V
    :try_end_15
    .catchall {:try_start_e .. :try_end_15} :catchall_d7

    .line 1089
    :try_start_15
    new-instance v2, Lorg/eclipse/jgit/dircache/DirCacheIterator;

    iget-object v3, p0, Lorg/eclipse/jgit/internal/storage/file/GC;->repo:Lorg/eclipse/jgit/internal/storage/file/FileRepository;

    invoke-virtual {v3}, Lorg/eclipse/jgit/internal/storage/file/FileRepository;->readDirCache()Lorg/eclipse/jgit/dircache/DirCache;

    move-result-object v3

    invoke-direct {v2, v3}, Lorg/eclipse/jgit/dircache/DirCacheIterator;-><init>(Lorg/eclipse/jgit/dircache/DirCache;)V

    invoke-virtual {v1, v2}, Lorg/eclipse/jgit/treewalk/TreeWalk;->addTree(Lorg/eclipse/jgit/treewalk/AbstractTreeIterator;)I

    .line 1090
    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/file/GC;->repo:Lorg/eclipse/jgit/internal/storage/file/FileRepository;

    const-string v3, "HEAD"

    invoke-virtual {v2, v3}, Lorg/eclipse/jgit/internal/storage/file/FileRepository;->resolve(Ljava/lang/String;)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v2
    :try_end_2b
    .catchall {:try_start_15 .. :try_end_2b} :catchall_d2

    if-eqz v2, :cond_4f

    .line 1092
    :try_start_2d
    new-instance v3, Lorg/eclipse/jgit/revwalk/RevWalk;

    iget-object v4, p0, Lorg/eclipse/jgit/internal/storage/file/GC;->repo:Lorg/eclipse/jgit/internal/storage/file/FileRepository;

    invoke-direct {v3, v4}, Lorg/eclipse/jgit/revwalk/RevWalk;-><init>(Lorg/eclipse/jgit/lib/Repository;)V
    :try_end_34
    .catchall {:try_start_2d .. :try_end_34} :catchall_44

    .line 1093
    :try_start_34
    invoke-virtual {v3, v2}, Lorg/eclipse/jgit/revwalk/RevWalk;->parseTree(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/revwalk/RevTree;

    move-result-object v2

    invoke-virtual {v1, v2}, Lorg/eclipse/jgit/treewalk/TreeWalk;->addTree(Lorg/eclipse/jgit/lib/AnyObjectId;)I
    :try_end_3b
    .catchall {:try_start_34 .. :try_end_3b} :catchall_3f

    .line 1094
    :try_start_3b
    invoke-virtual {v3}, Lorg/eclipse/jgit/revwalk/RevWalk;->close()V

    goto :goto_4f

    :catchall_3f
    move-exception v0

    invoke-virtual {v3}, Lorg/eclipse/jgit/revwalk/RevWalk;->close()V

    throw v0
    :try_end_44
    .catchall {:try_start_3b .. :try_end_44} :catchall_44

    :catchall_44
    move-exception v2

    if-eqz v0, :cond_4d

    if-eq v0, v2, :cond_4e

    :try_start_49
    invoke-virtual {v0, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_4e

    :cond_4d
    move-object v0, v2

    :cond_4e
    :goto_4e
    throw v0

    .line 1097
    :cond_4f
    :goto_4f
    sget-object v2, Lorg/eclipse/jgit/treewalk/filter/TreeFilter;->ANY_DIFF:Lorg/eclipse/jgit/treewalk/filter/TreeFilter;

    invoke-virtual {v1, v2}, Lorg/eclipse/jgit/treewalk/TreeWalk;->setFilter(Lorg/eclipse/jgit/treewalk/filter/TreeFilter;)V

    const/4 v2, 0x1

    .line 1098
    invoke-virtual {v1, v2}, Lorg/eclipse/jgit/treewalk/TreeWalk;->setRecursive(Z)V

    .line 1099
    new-instance v3, Ljava/util/HashSet;

    invoke-direct {v3}, Ljava/util/HashSet;-><init>()V

    .line 1101
    :cond_5d
    :goto_5d
    invoke-virtual {v1}, Lorg/eclipse/jgit/treewalk/TreeWalk;->next()Z

    move-result v4
    :try_end_61
    .catchall {:try_start_49 .. :try_end_61} :catchall_d2

    if-nez v4, :cond_67

    .line 1124
    :try_start_63
    invoke-virtual {v1}, Lorg/eclipse/jgit/treewalk/TreeWalk;->close()V
    :try_end_66
    .catchall {:try_start_63 .. :try_end_66} :catchall_d7

    return-object v3

    .line 1102
    :cond_67
    :try_start_67
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/file/GC;->checkCancelled()V

    const/4 v4, 0x0

    .line 1103
    invoke-virtual {v1, v4}, Lorg/eclipse/jgit/treewalk/TreeWalk;->getObjectId(I)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v5

    .line 1104
    invoke-virtual {v1, v4}, Lorg/eclipse/jgit/treewalk/TreeWalk;->getRawMode(I)I

    move-result v6

    const v7, 0xf000

    and-int/2addr v6, v7

    if-eqz v6, :cond_5d

    const/16 v7, 0x4000

    if-eq v6, v7, :cond_ce

    const v7, 0x8000

    if-eq v6, v7, :cond_ce

    const v7, 0xa000

    if-eq v6, v7, :cond_ce

    const v7, 0xe000

    if-eq v6, v7, :cond_5d

    .line 1114
    new-instance v0, Ljava/io/IOException;

    .line 1115
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v3

    iget-object v3, v3, Lorg/eclipse/jgit/internal/JGitText;->corruptObjectInvalidMode3:Ljava/lang/String;

    const/4 v6, 0x4

    new-array v6, v6, [Ljava/lang/Object;

    const-string v7, "%o"

    new-array v8, v2, [Ljava/lang/Object;

    .line 1117
    invoke-virtual {v1, v4}, Lorg/eclipse/jgit/treewalk/TreeWalk;->getRawMode(I)I

    move-result v9

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    aput-object v9, v8, v4

    .line 1116
    invoke-static {v7, v8}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    aput-object v7, v6, v4

    if-nez v5, :cond_b0

    const-string v4, "null"

    goto :goto_b4

    .line 1118
    :cond_b0
    invoke-virtual {v5}, Lorg/eclipse/jgit/lib/ObjectId;->name()Ljava/lang/String;

    move-result-object v4

    :goto_b4
    aput-object v4, v6, v2

    .line 1119
    invoke-virtual {v1}, Lorg/eclipse/jgit/treewalk/TreeWalk;->getPathString()Ljava/lang/String;

    move-result-object v2

    const/4 v4, 0x2

    aput-object v2, v6, v4

    .line 1120
    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/file/GC;->repo:Lorg/eclipse/jgit/internal/storage/file/FileRepository;

    invoke-virtual {v2}, Lorg/eclipse/jgit/internal/storage/file/FileRepository;->getIndexFile()Ljava/io/File;

    move-result-object v2

    const/4 v4, 0x3

    aput-object v2, v6, v4

    .line 1114
    invoke-static {v3, v6}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 1111
    :cond_ce
    invoke-interface {v3, v5}, Ljava/util/Set;->add(Ljava/lang/Object;)Z
    :try_end_d1
    .catchall {:try_start_67 .. :try_end_d1} :catchall_d2

    goto :goto_5d

    :catchall_d2
    move-exception v0

    .line 1124
    :try_start_d3
    invoke-virtual {v1}, Lorg/eclipse/jgit/treewalk/TreeWalk;->close()V

    throw v0
    :try_end_d7
    .catchall {:try_start_d3 .. :try_end_d7} :catchall_d7

    :catchall_d7
    move-exception v1

    if-eqz v0, :cond_e0

    if-eq v0, v1, :cond_e1

    invoke-virtual {v0, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_e1

    :cond_e0
    move-object v0, v1

    :cond_e1
    :goto_e1
    throw v0
.end method

.method private listRefLogObjects(Lorg/eclipse/jgit/lib/Ref;J)Ljava/util/Set;
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/lib/Ref;",
            "J)",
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

    .line 1022
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/GC;->repo:Lorg/eclipse/jgit/internal/storage/file/FileRepository;

    invoke-interface {p1}, Lorg/eclipse/jgit/lib/Ref;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/internal/storage/file/FileRepository;->getReflogReader(Ljava/lang/String;)Lorg/eclipse/jgit/lib/ReflogReader;

    move-result-object p1

    if-nez p1, :cond_11

    .line 1024
    invoke-static {}, Ljava/util/Collections;->emptySet()Ljava/util/Set;

    move-result-object p1

    return-object p1

    .line 1027
    :cond_11
    invoke-interface {p1}, Lorg/eclipse/jgit/lib/ReflogReader;->getReverseEntries()Ljava/util/List;

    move-result-object p1

    if-eqz p1, :cond_6c

    .line 1028
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1e

    goto :goto_6c

    .line 1030
    :cond_1e
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 1031
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_27
    :goto_27
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_2e

    goto :goto_44

    :cond_2e
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/eclipse/jgit/lib/ReflogEntry;

    .line 1032
    invoke-interface {v1}, Lorg/eclipse/jgit/lib/ReflogEntry;->getWho()Lorg/eclipse/jgit/lib/PersonIdent;

    move-result-object v2

    invoke-virtual {v2}, Lorg/eclipse/jgit/lib/PersonIdent;->getWhen()Ljava/util/Date;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/Date;->getTime()J

    move-result-wide v2

    cmp-long v2, v2, p2

    if-gez v2, :cond_45

    :goto_44
    return-object v0

    .line 1034
    :cond_45
    invoke-interface {v1}, Lorg/eclipse/jgit/lib/ReflogEntry;->getNewId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v2

    if-eqz v2, :cond_58

    .line 1035
    invoke-static {}, Lorg/eclipse/jgit/lib/ObjectId;->zeroId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v3

    invoke-virtual {v3, v2}, Lorg/eclipse/jgit/lib/ObjectId;->equals(Lorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result v3

    if-nez v3, :cond_58

    .line 1036
    invoke-interface {v0, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 1037
    :cond_58
    invoke-interface {v1}, Lorg/eclipse/jgit/lib/ReflogEntry;->getOldId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v1

    if-eqz v1, :cond_27

    .line 1038
    invoke-static {}, Lorg/eclipse/jgit/lib/ObjectId;->zeroId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v2

    invoke-virtual {v2, v1}, Lorg/eclipse/jgit/lib/ObjectId;->equals(Lorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result v2

    if-nez v2, :cond_27

    .line 1039
    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_27

    .line 1029
    :cond_6c
    :goto_6c
    invoke-static {}, Ljava/util/Collections;->emptySet()Ljava/util/Set;

    move-result-object p1

    return-object p1
.end method

.method private loosen(Lorg/eclipse/jgit/internal/storage/file/ObjectDirectoryInserter;Lorg/eclipse/jgit/lib/ObjectReader;Lorg/eclipse/jgit/internal/storage/file/Pack;Ljava/util/HashSet;)V
    .registers 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/internal/storage/file/ObjectDirectoryInserter;",
            "Lorg/eclipse/jgit/lib/ObjectReader;",
            "Lorg/eclipse/jgit/internal/storage/file/Pack;",
            "Ljava/util/HashSet<",
            "Lorg/eclipse/jgit/lib/ObjectId;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 288
    invoke-virtual {p3}, Lorg/eclipse/jgit/internal/storage/file/Pack;->iterator()Ljava/util/Iterator;

    move-result-object p3

    :goto_4
    invoke-interface {p3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_b

    return-void

    :cond_b
    invoke-interface {p3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/internal/storage/file/PackIndex$MutableEntry;

    .line 289
    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/file/PackIndex$MutableEntry;->toObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v0

    .line 290
    invoke-virtual {p4, v0}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1c

    goto :goto_4

    .line 293
    :cond_1c
    invoke-virtual {p4, v0}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 294
    invoke-virtual {p2, v0}, Lorg/eclipse/jgit/lib/ObjectReader;->open(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/lib/ObjectLoader;

    move-result-object v0

    .line 295
    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/ObjectLoader;->getType()I

    move-result v2

    .line 296
    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/ObjectLoader;->getSize()J

    move-result-wide v3

    .line 297
    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/ObjectLoader;->openStream()Lorg/eclipse/jgit/lib/ObjectStream;

    move-result-object v5

    const/4 v6, 0x1

    move-object v1, p1

    .line 295
    invoke-virtual/range {v1 .. v6}, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectoryInserter;->insert(IJLjava/io/InputStream;Z)Lorg/eclipse/jgit/lib/ObjectId;

    goto :goto_4
.end method

.method private needGc()Z
    .registers 2

    .line 1518
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/GC;->tooManyPacks()Z

    move-result v0

    if-eqz v0, :cond_b

    .line 1519
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/file/GC;->addRepackAllOption()V

    const/4 v0, 0x1

    return v0

    .line 1521
    :cond_b
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/GC;->tooManyLooseObjects()Z

    move-result v0

    return v0
.end method

.method private prunePack(Lorg/eclipse/jgit/internal/storage/file/PackFile;)V
    .registers 7

    .line 411
    :try_start_0
    sget-object v0, Lorg/eclipse/jgit/internal/storage/pack/PackExt;->PACK:Lorg/eclipse/jgit/internal/storage/pack/PackExt;

    invoke-virtual {p1, v0}, Lorg/eclipse/jgit/internal/storage/file/PackFile;->create(Lorg/eclipse/jgit/internal/storage/pack/PackExt;)Lorg/eclipse/jgit/internal/storage/file/PackFile;

    move-result-object v0

    const/4 v1, 0x6

    invoke-direct {p0, v0, v1}, Lorg/eclipse/jgit/internal/storage/file/GC;->removeOldPack(Lorg/eclipse/jgit/internal/storage/file/PackFile;I)V

    .line 416
    invoke-static {}, Lorg/eclipse/jgit/internal/storage/pack/PackExt;->values()[Lorg/eclipse/jgit/internal/storage/pack/PackExt;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_10
    if-lt v2, v1, :cond_13

    goto :goto_29

    :cond_13
    aget-object v3, v0, v2

    .line 417
    sget-object v4, Lorg/eclipse/jgit/internal/storage/pack/PackExt;->PACK:Lorg/eclipse/jgit/internal/storage/pack/PackExt;

    invoke-virtual {v4, v3}, Lorg/eclipse/jgit/internal/storage/pack/PackExt;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_26

    .line 418
    invoke-virtual {p1, v3}, Lorg/eclipse/jgit/internal/storage/file/PackFile;->create(Lorg/eclipse/jgit/internal/storage/pack/PackExt;)Lorg/eclipse/jgit/internal/storage/file/PackFile;

    move-result-object v3

    const/16 v4, 0xe

    invoke-direct {p0, v3, v4}, Lorg/eclipse/jgit/internal/storage/file/GC;->removeOldPack(Lorg/eclipse/jgit/internal/storage/file/PackFile;I)V
    :try_end_26
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_26} :catch_29

    :cond_26
    add-int/lit8 v2, v2, 0x1

    goto :goto_10

    :catch_29
    :goto_29
    return-void
.end method

.method private prunePreserved()V
    .registers 3

    .line 386
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/GC;->pconfig:Lorg/eclipse/jgit/storage/pack/PackConfig;

    invoke-virtual {v0}, Lorg/eclipse/jgit/storage/pack/PackConfig;->isPrunePreserved()Z

    move-result v0

    if-eqz v0, :cond_16

    .line 388
    :try_start_8
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/GC;->repo:Lorg/eclipse/jgit/internal/storage/file/FileRepository;

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/file/FileRepository;->getObjectDatabase()Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;

    move-result-object v0

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;->getPreservedDirectory()Ljava/io/File;

    move-result-object v0

    const/4 v1, 0x7

    invoke-static {v0, v1}, Lorg/eclipse/jgit/util/FileUtils;->delete(Ljava/io/File;I)V
    :try_end_16
    .catch Ljava/io/IOException; {:try_start_8 .. :try_end_16} :catch_16

    :catch_16
    :cond_16
    return-void
.end method

.method private removeOldPack(Lorg/eclipse/jgit/internal/storage/file/PackFile;I)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 370
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/GC;->pconfig:Lorg/eclipse/jgit/storage/pack/PackConfig;

    invoke-virtual {v0}, Lorg/eclipse/jgit/storage/pack/PackConfig;->isPreserveOldPacks()Z

    move-result v0

    if-eqz v0, :cond_1e

    .line 371
    iget-object p2, p0, Lorg/eclipse/jgit/internal/storage/file/GC;->repo:Lorg/eclipse/jgit/internal/storage/file/FileRepository;

    invoke-virtual {p2}, Lorg/eclipse/jgit/internal/storage/file/FileRepository;->getObjectDatabase()Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;

    move-result-object p2

    invoke-virtual {p2}, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;->getPreservedDirectory()Ljava/io/File;

    move-result-object p2

    const/4 v0, 0x1

    .line 372
    invoke-static {p2, v0}, Lorg/eclipse/jgit/util/FileUtils;->mkdir(Ljava/io/File;Z)V

    .line 375
    invoke-virtual {p1, p2}, Lorg/eclipse/jgit/internal/storage/file/PackFile;->createPreservedForDirectory(Ljava/io/File;)Lorg/eclipse/jgit/internal/storage/file/PackFile;

    move-result-object p2

    .line 376
    invoke-static {p1, p2}, Lorg/eclipse/jgit/util/FileUtils;->rename(Ljava/io/File;Ljava/io/File;)V

    goto :goto_21

    .line 378
    :cond_1e
    invoke-static {p1, p2}, Lorg/eclipse/jgit/util/FileUtils;->delete(Ljava/io/File;I)V

    :goto_21
    return-void
.end method

.method private removeReferenced(Ljava/util/Map;Lorg/eclipse/jgit/revwalk/ObjectWalk;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Lorg/eclipse/jgit/lib/ObjectId;",
            "Ljava/io/File;",
            ">;",
            "Lorg/eclipse/jgit/revwalk/ObjectWalk;",
            ")V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/MissingObjectException;,
            Lorg/eclipse/jgit/errors/IncorrectObjectTypeException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 705
    invoke-virtual {p2}, Lorg/eclipse/jgit/revwalk/ObjectWalk;->next()Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object v0

    :goto_4
    if-nez v0, :cond_26

    .line 713
    invoke-virtual {p2}, Lorg/eclipse/jgit/revwalk/ObjectWalk;->nextObject()Lorg/eclipse/jgit/revwalk/RevObject;

    move-result-object v0

    :goto_a
    if-nez v0, :cond_d

    return-void

    .line 715
    :cond_d
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/file/GC;->checkCancelled()V

    .line 716
    invoke-virtual {v0}, Lorg/eclipse/jgit/revwalk/RevObject;->getId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_21

    invoke-interface {p1}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_21

    return-void

    .line 719
    :cond_21
    invoke-virtual {p2}, Lorg/eclipse/jgit/revwalk/ObjectWalk;->nextObject()Lorg/eclipse/jgit/revwalk/RevObject;

    move-result-object v0

    goto :goto_a

    .line 707
    :cond_26
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/file/GC;->checkCancelled()V

    .line 708
    invoke-virtual {v0}, Lorg/eclipse/jgit/revwalk/RevObject;->getId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_3a

    invoke-interface {p1}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_3a

    return-void

    .line 711
    :cond_3a
    invoke-virtual {p2}, Lorg/eclipse/jgit/revwalk/ObjectWalk;->next()Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object v0

    goto :goto_4
.end method

.method public static setExecutor(Ljava/util/concurrent/ExecutorService;)V
    .registers 1

    .line 135
    sput-object p0, Lorg/eclipse/jgit/internal/storage/file/GC;->executor:Ljava/util/concurrent/ExecutorService;

    return-void
.end method

.method private writePack(Ljava/util/Set;Ljava/util/Set;Ljava/util/Set;Ljava/util/Set;Ljava/util/List;)Lorg/eclipse/jgit/internal/storage/file/Pack;
    .registers 21
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "+",
            "Lorg/eclipse/jgit/lib/ObjectId;",
            ">;",
            "Ljava/util/Set<",
            "+",
            "Lorg/eclipse/jgit/lib/ObjectId;",
            ">;",
            "Ljava/util/Set<",
            "Lorg/eclipse/jgit/lib/ObjectId;",
            ">;",
            "Ljava/util/Set<",
            "Lorg/eclipse/jgit/lib/ObjectId;",
            ">;",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/lib/ObjectIdSet;",
            ">;)",
            "Lorg/eclipse/jgit/internal/storage/file/Pack;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object v1, p0

    move-object/from16 v0, p4

    .line 1131
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/file/GC;->checkCancelled()V

    .line 1133
    new-instance v2, Ljava/util/TreeMap;

    new-instance v3, Lorg/eclipse/jgit/internal/storage/file/GC$$ExternalSyntheticLambda8;

    invoke-direct {v3}, Lorg/eclipse/jgit/internal/storage/file/GC$$ExternalSyntheticLambda8;-><init>()V

    invoke-direct {v2, v3}, Ljava/util/TreeMap;-><init>(Ljava/util/Comparator;)V

    const/4 v3, 0x0

    .line 1148
    :try_start_11
    new-instance v10, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;

    .line 1149
    iget-object v4, v1, Lorg/eclipse/jgit/internal/storage/file/GC;->pconfig:Lorg/eclipse/jgit/storage/pack/PackConfig;

    .line 1150
    iget-object v5, v1, Lorg/eclipse/jgit/internal/storage/file/GC;->repo:Lorg/eclipse/jgit/internal/storage/file/FileRepository;

    invoke-virtual {v5}, Lorg/eclipse/jgit/internal/storage/file/FileRepository;->newObjectReader()Lorg/eclipse/jgit/lib/ObjectReader;

    move-result-object v5

    .line 1148
    invoke-direct {v10, v4, v5}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;-><init>(Lorg/eclipse/jgit/storage/pack/PackConfig;Lorg/eclipse/jgit/lib/ObjectReader;)V
    :try_end_1e
    .catchall {:try_start_11 .. :try_end_1e} :catchall_325

    const/4 v11, 0x1

    .line 1152
    :try_start_1f
    invoke-virtual {v10, v11}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->setDeltaBaseAsOffset(Z)V

    const/4 v12, 0x0

    .line 1153
    invoke-virtual {v10, v12}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->setReuseDeltaCommits(Z)V

    if-eqz v0, :cond_2b

    .line 1155
    invoke-virtual {v10, v0}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->setTagTargets(Ljava/util/Set;)V

    :cond_2b
    if-eqz p5, :cond_42

    .line 1158
    invoke-interface/range {p5 .. p5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_31
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-nez v4, :cond_38

    goto :goto_42

    :cond_38
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/eclipse/jgit/lib/ObjectIdSet;

    .line 1159
    invoke-virtual {v10, v4}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->excludeObjects(Lorg/eclipse/jgit/lib/ObjectIdSet;)V

    goto :goto_31

    .line 1160
    :cond_42
    :goto_42
    iget-object v5, v1, Lorg/eclipse/jgit/internal/storage/file/GC;->pm:Lorg/eclipse/jgit/lib/ProgressMonitor;

    sget-object v8, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->NONE:Ljava/util/Set;

    move-object v4, v10

    move-object/from16 v6, p1

    move-object/from16 v7, p2

    move-object/from16 v9, p3

    invoke-virtual/range {v4 .. v9}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->preparePack(Lorg/eclipse/jgit/lib/ProgressMonitor;Ljava/util/Set;Ljava/util/Set;Ljava/util/Set;Ljava/util/Set;)V

    .line 1161
    invoke-virtual {v10}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->getObjectCount()J

    move-result-wide v4
    :try_end_54
    .catchall {:try_start_1f .. :try_end_54} :catchall_31c

    const-wide/16 v6, 0x0

    cmp-long v0, v4, v6

    if-nez v0, :cond_7c

    .line 1263
    :try_start_5a
    invoke-virtual {v10}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->close()V
    :try_end_5d
    .catchall {:try_start_5a .. :try_end_5d} :catchall_325

    .line 1266
    invoke-interface {v2}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_65
    :goto_65
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_6c

    return-object v3

    :cond_6c
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/io/File;

    .line 1267
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v4

    if-eqz v4, :cond_65

    .line 1268
    invoke-virtual {v2}, Ljava/io/File;->delete()Z

    goto :goto_65

    .line 1163
    :cond_7c
    :try_start_7c
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/file/GC;->checkCancelled()V

    .line 1166
    invoke-virtual {v10}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->computeName()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v0

    .line 1167
    iget-object v4, v1, Lorg/eclipse/jgit/internal/storage/file/GC;->repo:Lorg/eclipse/jgit/internal/storage/file/FileRepository;

    invoke-virtual {v4}, Lorg/eclipse/jgit/internal/storage/file/FileRepository;->getObjectDatabase()Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;

    move-result-object v4

    invoke-virtual {v4}, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;->getPackDirectory()Ljava/io/File;

    move-result-object v4

    .line 1168
    invoke-virtual {v4}, Ljava/io/File;->mkdirs()Z

    const-string v5, "gc_"

    const-string v6, ".pack_tmp"

    .line 1169
    invoke-static {v5, v6, v4}, Ljava/io/File;->createTempFile(Ljava/lang/String;Ljava/lang/String;Ljava/io/File;)Ljava/io/File;

    move-result-object v5
    :try_end_98
    .catchall {:try_start_7c .. :try_end_98} :catchall_31c

    .line 1170
    :try_start_98
    invoke-virtual {v5}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v6

    .line 1171
    invoke-virtual {v5}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v7

    const/16 v8, 0x2e

    invoke-virtual {v7, v8}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v7

    invoke-virtual {v6, v12, v7}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v6

    .line 1172
    new-instance v7, Ljava/io/File;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-static {v6}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v9

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v9, ".idx_tmp"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-direct {v7, v4, v8}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 1173
    sget-object v8, Lorg/eclipse/jgit/internal/storage/pack/PackExt;->INDEX:Lorg/eclipse/jgit/internal/storage/pack/PackExt;

    invoke-interface {v2, v8, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1175
    invoke-virtual {v7}, Ljava/io/File;->createNewFile()Z

    move-result v8
    :try_end_cb
    .catchall {:try_start_98 .. :try_end_cb} :catchall_31a

    if-eqz v8, :cond_302

    .line 1180
    :try_start_cd
    new-instance v8, Ljava/io/FileOutputStream;

    invoke-direct {v8, v5}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_d2
    .catchall {:try_start_cd .. :try_end_d2} :catchall_2f7

    .line 1181
    :try_start_d2
    invoke-virtual {v8}, Ljava/io/FileOutputStream;->getChannel()Ljava/nio/channels/FileChannel;

    move-result-object v9
    :try_end_d6
    .catchall {:try_start_d2 .. :try_end_d6} :catchall_2e9

    .line 1183
    :try_start_d6
    invoke-static {v9}, Ljava/nio/channels/Channels;->newOutputStream(Ljava/nio/channels/WritableByteChannel;)Ljava/io/OutputStream;

    move-result-object v13
    :try_end_da
    .catchall {:try_start_d6 .. :try_end_da} :catchall_2d9

    .line 1184
    :try_start_da
    iget-object v14, v1, Lorg/eclipse/jgit/internal/storage/file/GC;->pm:Lorg/eclipse/jgit/lib/ProgressMonitor;

    invoke-virtual {v10, v14, v14, v13}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->writePack(Lorg/eclipse/jgit/lib/ProgressMonitor;Lorg/eclipse/jgit/lib/ProgressMonitor;Ljava/io/OutputStream;)V

    .line 1185
    invoke-virtual {v9, v11}, Ljava/nio/channels/FileChannel;->force(Z)V
    :try_end_e2
    .catchall {:try_start_da .. :try_end_e2} :catchall_2d1

    if-eqz v13, :cond_e7

    .line 1186
    :try_start_e4
    invoke-virtual {v13}, Ljava/io/OutputStream;->close()V
    :try_end_e7
    .catchall {:try_start_e4 .. :try_end_e7} :catchall_2d9

    :cond_e7
    if-eqz v9, :cond_ec

    :try_start_e9
    invoke-virtual {v9}, Ljava/nio/channels/FileChannel;->close()V
    :try_end_ec
    .catchall {:try_start_e9 .. :try_end_ec} :catchall_2e9

    :cond_ec
    :try_start_ec
    invoke-virtual {v8}, Ljava/io/FileOutputStream;->close()V
    :try_end_ef
    .catchall {:try_start_ec .. :try_end_ef} :catchall_2f7

    .line 1189
    :try_start_ef
    new-instance v8, Ljava/io/FileOutputStream;

    invoke-direct {v8, v7}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_f4
    .catchall {:try_start_ef .. :try_end_f4} :catchall_2c6

    .line 1190
    :try_start_f4
    invoke-virtual {v8}, Ljava/io/FileOutputStream;->getChannel()Ljava/nio/channels/FileChannel;

    move-result-object v7
    :try_end_f8
    .catchall {:try_start_f4 .. :try_end_f8} :catchall_2b8

    .line 1192
    :try_start_f8
    invoke-static {v7}, Ljava/nio/channels/Channels;->newOutputStream(Ljava/nio/channels/WritableByteChannel;)Ljava/io/OutputStream;

    move-result-object v9
    :try_end_fc
    .catchall {:try_start_f8 .. :try_end_fc} :catchall_2a8

    .line 1193
    :try_start_fc
    invoke-virtual {v10, v9}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->writeIndex(Ljava/io/OutputStream;)V

    .line 1194
    invoke-virtual {v7, v11}, Ljava/nio/channels/FileChannel;->force(Z)V
    :try_end_102
    .catchall {:try_start_fc .. :try_end_102} :catchall_2a0

    if-eqz v9, :cond_107

    .line 1195
    :try_start_104
    invoke-virtual {v9}, Ljava/io/OutputStream;->close()V
    :try_end_107
    .catchall {:try_start_104 .. :try_end_107} :catchall_2a8

    :cond_107
    if-eqz v7, :cond_10c

    :try_start_109
    invoke-virtual {v7}, Ljava/nio/channels/FileChannel;->close()V
    :try_end_10c
    .catchall {:try_start_109 .. :try_end_10c} :catchall_2b8

    :cond_10c
    :try_start_10c
    invoke-virtual {v8}, Ljava/io/FileOutputStream;->close()V
    :try_end_10f
    .catchall {:try_start_10c .. :try_end_10f} :catchall_2c6

    .line 1197
    :try_start_10f
    iget-object v7, v1, Lorg/eclipse/jgit/internal/storage/file/GC;->pm:Lorg/eclipse/jgit/lib/ProgressMonitor;

    invoke-virtual {v10, v7}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->prepareBitmapIndex(Lorg/eclipse/jgit/lib/ProgressMonitor;)Z

    move-result v7

    if-eqz v7, :cond_1a4

    .line 1198
    new-instance v7, Ljava/io/File;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-static {v6}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    invoke-direct {v8, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v6, ".bitmap_tmp"

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v7, v4, v6}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 1199
    sget-object v4, Lorg/eclipse/jgit/internal/storage/pack/PackExt;->BITMAP_INDEX:Lorg/eclipse/jgit/internal/storage/pack/PackExt;

    invoke-interface {v2, v4, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1201
    invoke-virtual {v7}, Ljava/io/File;->createNewFile()Z

    move-result v4
    :try_end_138
    .catchall {:try_start_10f .. :try_end_138} :catchall_31a

    if-eqz v4, :cond_18c

    .line 1206
    :try_start_13a
    new-instance v4, Ljava/io/FileOutputStream;

    invoke-direct {v4, v7}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_13f
    .catchall {:try_start_13a .. :try_end_13f} :catchall_181

    .line 1207
    :try_start_13f
    invoke-virtual {v4}, Ljava/io/FileOutputStream;->getChannel()Ljava/nio/channels/FileChannel;

    move-result-object v6
    :try_end_143
    .catchall {:try_start_13f .. :try_end_143} :catchall_173

    .line 1209
    :try_start_143
    invoke-static {v6}, Ljava/nio/channels/Channels;->newOutputStream(Ljava/nio/channels/WritableByteChannel;)Ljava/io/OutputStream;

    move-result-object v7
    :try_end_147
    .catchall {:try_start_143 .. :try_end_147} :catchall_163

    .line 1210
    :try_start_147
    invoke-virtual {v10, v7}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->writeBitmapIndex(Ljava/io/OutputStream;)V

    .line 1211
    invoke-virtual {v6, v11}, Ljava/nio/channels/FileChannel;->force(Z)V
    :try_end_14d
    .catchall {:try_start_147 .. :try_end_14d} :catchall_15b

    if-eqz v7, :cond_152

    .line 1212
    :try_start_14f
    invoke-virtual {v7}, Ljava/io/OutputStream;->close()V
    :try_end_152
    .catchall {:try_start_14f .. :try_end_152} :catchall_163

    :cond_152
    if-eqz v6, :cond_157

    :try_start_154
    invoke-virtual {v6}, Ljava/nio/channels/FileChannel;->close()V
    :try_end_157
    .catchall {:try_start_154 .. :try_end_157} :catchall_173

    :cond_157
    :try_start_157
    invoke-virtual {v4}, Ljava/io/FileOutputStream;->close()V
    :try_end_15a
    .catchall {:try_start_157 .. :try_end_15a} :catchall_181

    goto :goto_1a4

    :catchall_15b
    move-exception v0

    move-object v3, v0

    if-eqz v7, :cond_162

    :try_start_15f
    invoke-virtual {v7}, Ljava/io/OutputStream;->close()V

    :cond_162
    throw v3
    :try_end_163
    .catchall {:try_start_15f .. :try_end_163} :catchall_163

    :catchall_163
    move-exception v0

    if-nez v3, :cond_168

    move-object v3, v0

    goto :goto_16d

    :cond_168
    if-eq v3, v0, :cond_16d

    :try_start_16a
    invoke-virtual {v3, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_16d
    :goto_16d
    if-eqz v6, :cond_172

    invoke-virtual {v6}, Ljava/nio/channels/FileChannel;->close()V

    :cond_172
    throw v3
    :try_end_173
    .catchall {:try_start_16a .. :try_end_173} :catchall_173

    :catchall_173
    move-exception v0

    if-eqz v3, :cond_17c

    if-eq v3, v0, :cond_17d

    :try_start_178
    invoke-virtual {v3, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_17d

    :cond_17c
    move-object v3, v0

    :cond_17d
    :goto_17d
    invoke-virtual {v4}, Ljava/io/FileOutputStream;->close()V

    throw v3
    :try_end_181
    .catchall {:try_start_178 .. :try_end_181} :catchall_181

    :catchall_181
    move-exception v0

    if-eqz v3, :cond_18a

    if-eq v3, v0, :cond_18b

    :try_start_186
    invoke-virtual {v3, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_18b

    :cond_18a
    move-object v3, v0

    :cond_18b
    :goto_18b
    throw v3

    .line 1202
    :cond_18c
    new-instance v0, Ljava/io/IOException;

    .line 1203
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v3

    iget-object v3, v3, Lorg/eclipse/jgit/internal/JGitText;->cannotCreateIndexfile:Ljava/lang/String;

    new-array v4, v11, [Ljava/lang/Object;

    .line 1204
    invoke-virtual {v7}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v6

    aput-object v6, v4, v12

    .line 1202
    invoke-static {v3, v4}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 1216
    :cond_1a4
    :goto_1a4
    iget-object v4, v1, Lorg/eclipse/jgit/internal/storage/file/GC;->repo:Lorg/eclipse/jgit/internal/storage/file/FileRepository;

    invoke-virtual {v4}, Lorg/eclipse/jgit/internal/storage/file/FileRepository;->getObjectDatabase()Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;

    move-result-object v4

    invoke-virtual {v4}, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;->getPackDirectory()Ljava/io/File;

    move-result-object v4

    .line 1217
    new-instance v6, Lorg/eclipse/jgit/internal/storage/file/PackFile;

    sget-object v7, Lorg/eclipse/jgit/internal/storage/pack/PackExt;->PACK:Lorg/eclipse/jgit/internal/storage/pack/PackExt;

    invoke-direct {v6, v4, v0, v7}, Lorg/eclipse/jgit/internal/storage/file/PackFile;-><init>(Ljava/io/File;Lorg/eclipse/jgit/lib/ObjectId;Lorg/eclipse/jgit/internal/storage/pack/PackExt;)V

    .line 1219
    iget-object v7, v1, Lorg/eclipse/jgit/internal/storage/file/GC;->repo:Lorg/eclipse/jgit/internal/storage/file/FileRepository;

    invoke-virtual {v7}, Lorg/eclipse/jgit/internal/storage/file/FileRepository;->getObjectDatabase()Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;

    move-result-object v7

    invoke-virtual {v7, v6}, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;->closeAllPackHandles(Ljava/io/File;)V

    .line 1220
    invoke-virtual {v5}, Ljava/io/File;->setReadOnly()Z

    new-array v7, v11, [Ljava/nio/file/CopyOption;

    .line 1222
    sget-object v8, Ljava/nio/file/StandardCopyOption;->ATOMIC_MOVE:Ljava/nio/file/StandardCopyOption;

    aput-object v8, v7, v12

    invoke-static {v5, v6, v7}, Lorg/eclipse/jgit/util/FileUtils;->rename(Ljava/io/File;Ljava/io/File;[Ljava/nio/file/CopyOption;)V

    .line 1223
    invoke-interface {v2}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v7

    invoke-interface {v7}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_1d2
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8
    :try_end_1d6
    .catchall {:try_start_186 .. :try_end_1d6} :catchall_31a

    if-nez v8, :cond_237

    .line 1248
    :try_start_1d8
    invoke-static {v6}, Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;->save(Ljava/io/File;)Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;

    move-result-object v0

    .line 1249
    iget-object v4, v1, Lorg/eclipse/jgit/internal/storage/file/GC;->pconfig:Lorg/eclipse/jgit/storage/pack/PackConfig;

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;->size()J

    move-result-wide v7

    invoke-virtual {v4, v7, v8}, Lorg/eclipse/jgit/storage/pack/PackConfig;->doWaitPreventRacyPack(J)Z

    move-result v4

    if-eqz v4, :cond_1eb

    .line 1250
    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/file/FileSnapshot;->waitUntilNotRacy()V
    :try_end_1eb
    .catch Ljava/lang/InterruptedException; {:try_start_1d8 .. :try_end_1eb} :catch_1ec
    .catchall {:try_start_1d8 .. :try_end_1eb} :catchall_31a

    :cond_1eb
    move v11, v12

    .line 1256
    :catch_1ec
    :try_start_1ec
    iget-object v0, v1, Lorg/eclipse/jgit/internal/storage/file/GC;->repo:Lorg/eclipse/jgit/internal/storage/file/FileRepository;

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/file/FileRepository;->getObjectDatabase()Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;

    move-result-object v0

    invoke-virtual {v0, v6}, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;->openPack(Ljava/io/File;)Lorg/eclipse/jgit/internal/storage/file/Pack;

    move-result-object v0
    :try_end_1f6
    .catchall {:try_start_1ec .. :try_end_1f6} :catchall_22c

    if-eqz v11, :cond_1ff

    .line 1260
    :try_start_1f8
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Thread;->interrupt()V
    :try_end_1ff
    .catchall {:try_start_1f8 .. :try_end_1ff} :catchall_31a

    .line 1263
    :cond_1ff
    :try_start_1ff
    invoke-virtual {v10}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->close()V
    :try_end_202
    .catchall {:try_start_1ff .. :try_end_202} :catchall_323

    if-eqz v5, :cond_20d

    .line 1264
    invoke-virtual {v5}, Ljava/io/File;->exists()Z

    move-result v3

    if-eqz v3, :cond_20d

    .line 1265
    invoke-virtual {v5}, Ljava/io/File;->delete()Z

    .line 1266
    :cond_20d
    invoke-interface {v2}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_215
    :goto_215
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_21c

    return-object v0

    :cond_21c
    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/io/File;

    .line 1267
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v3

    if-eqz v3, :cond_215

    .line 1268
    invoke-virtual {v2}, Ljava/io/File;->delete()Z

    goto :goto_215

    :catchall_22c
    move-exception v0

    if-eqz v11, :cond_236

    .line 1260
    :try_start_22f
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Thread;->interrupt()V

    .line 1262
    :cond_236
    throw v0

    .line 1223
    :cond_237
    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/util/Map$Entry;

    .line 1224
    invoke-interface {v8}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/io/File;

    .line 1225
    invoke-virtual {v9}, Ljava/io/File;->setReadOnly()Z

    .line 1227
    new-instance v13, Lorg/eclipse/jgit/internal/storage/file/PackFile;

    invoke-interface {v8}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lorg/eclipse/jgit/internal/storage/pack/PackExt;

    invoke-direct {v13, v4, v0, v8}, Lorg/eclipse/jgit/internal/storage/file/PackFile;-><init>(Ljava/io/File;Lorg/eclipse/jgit/lib/ObjectId;Lorg/eclipse/jgit/internal/storage/pack/PackExt;)V
    :try_end_251
    .catchall {:try_start_22f .. :try_end_251} :catchall_31a

    :try_start_251
    new-array v8, v11, [Ljava/nio/file/CopyOption;

    .line 1230
    sget-object v14, Ljava/nio/file/StandardCopyOption;->ATOMIC_MOVE:Ljava/nio/file/StandardCopyOption;

    aput-object v14, v8, v12

    .line 1229
    invoke-static {v9, v13, v8}, Lorg/eclipse/jgit/util/FileUtils;->rename(Ljava/io/File;Ljava/io/File;[Ljava/nio/file/CopyOption;)V
    :try_end_25a
    .catch Ljava/io/IOException; {:try_start_251 .. :try_end_25a} :catch_25c
    .catchall {:try_start_251 .. :try_end_25a} :catchall_31a

    goto/16 :goto_1d2

    :catch_25c
    move-exception v0

    .line 1232
    :try_start_25d
    new-instance v3, Ljava/io/File;

    invoke-virtual {v13}, Lorg/eclipse/jgit/internal/storage/file/PackFile;->getParentFile()Ljava/io/File;

    move-result-object v4

    .line 1233
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Lorg/eclipse/jgit/internal/storage/file/PackFile;->getName()Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v7, ".new"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 1232
    invoke-direct {v3, v4, v6}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V
    :try_end_27d
    .catchall {:try_start_25d .. :try_end_27d} :catchall_31a

    :try_start_27d
    new-array v4, v11, [Ljava/nio/file/CopyOption;

    .line 1236
    sget-object v6, Ljava/nio/file/StandardCopyOption;->ATOMIC_MOVE:Ljava/nio/file/StandardCopyOption;

    aput-object v6, v4, v12

    .line 1235
    invoke-static {v9, v3, v4}, Lorg/eclipse/jgit/util/FileUtils;->rename(Ljava/io/File;Ljava/io/File;[Ljava/nio/file/CopyOption;)V
    :try_end_286
    .catch Ljava/io/IOException; {:try_start_27d .. :try_end_286} :catch_288
    .catchall {:try_start_27d .. :try_end_286} :catchall_31a

    move-object v9, v3

    goto :goto_289

    :catch_288
    move-exception v0

    .line 1241
    :goto_289
    :try_start_289
    new-instance v3, Ljava/io/IOException;

    .line 1242
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v4

    iget-object v4, v4, Lorg/eclipse/jgit/internal/JGitText;->panicCantRenameIndexFile:Ljava/lang/String;

    const/4 v6, 0x2

    new-array v6, v6, [Ljava/lang/Object;

    aput-object v9, v6, v12

    aput-object v13, v6, v11

    .line 1241
    invoke-static {v4, v6}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v3
    :try_end_2a0
    .catchall {:try_start_289 .. :try_end_2a0} :catchall_31a

    :catchall_2a0
    move-exception v0

    move-object v3, v0

    if-eqz v9, :cond_2a7

    .line 1195
    :try_start_2a4
    invoke-virtual {v9}, Ljava/io/OutputStream;->close()V

    :cond_2a7
    throw v3
    :try_end_2a8
    .catchall {:try_start_2a4 .. :try_end_2a8} :catchall_2a8

    :catchall_2a8
    move-exception v0

    if-nez v3, :cond_2ad

    move-object v3, v0

    goto :goto_2b2

    :cond_2ad
    if-eq v3, v0, :cond_2b2

    :try_start_2af
    invoke-virtual {v3, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_2b2
    :goto_2b2
    if-eqz v7, :cond_2b7

    invoke-virtual {v7}, Ljava/nio/channels/FileChannel;->close()V

    :cond_2b7
    throw v3
    :try_end_2b8
    .catchall {:try_start_2af .. :try_end_2b8} :catchall_2b8

    :catchall_2b8
    move-exception v0

    if-eqz v3, :cond_2c1

    if-eq v3, v0, :cond_2c2

    :try_start_2bd
    invoke-virtual {v3, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_2c2

    :cond_2c1
    move-object v3, v0

    :cond_2c2
    :goto_2c2
    invoke-virtual {v8}, Ljava/io/FileOutputStream;->close()V

    throw v3
    :try_end_2c6
    .catchall {:try_start_2bd .. :try_end_2c6} :catchall_2c6

    :catchall_2c6
    move-exception v0

    if-eqz v3, :cond_2cf

    if-eq v3, v0, :cond_2d0

    :try_start_2cb
    invoke-virtual {v3, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_2d0

    :cond_2cf
    move-object v3, v0

    :cond_2d0
    :goto_2d0
    throw v3
    :try_end_2d1
    .catchall {:try_start_2cb .. :try_end_2d1} :catchall_31a

    :catchall_2d1
    move-exception v0

    move-object v3, v0

    if-eqz v13, :cond_2d8

    .line 1186
    :try_start_2d5
    invoke-virtual {v13}, Ljava/io/OutputStream;->close()V

    :cond_2d8
    throw v3
    :try_end_2d9
    .catchall {:try_start_2d5 .. :try_end_2d9} :catchall_2d9

    :catchall_2d9
    move-exception v0

    if-nez v3, :cond_2de

    move-object v3, v0

    goto :goto_2e3

    :cond_2de
    if-eq v3, v0, :cond_2e3

    :try_start_2e0
    invoke-virtual {v3, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_2e3
    :goto_2e3
    if-eqz v9, :cond_2e8

    invoke-virtual {v9}, Ljava/nio/channels/FileChannel;->close()V

    :cond_2e8
    throw v3
    :try_end_2e9
    .catchall {:try_start_2e0 .. :try_end_2e9} :catchall_2e9

    :catchall_2e9
    move-exception v0

    if-eqz v3, :cond_2f2

    if-eq v3, v0, :cond_2f3

    :try_start_2ee
    invoke-virtual {v3, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_2f3

    :cond_2f2
    move-object v3, v0

    :cond_2f3
    :goto_2f3
    invoke-virtual {v8}, Ljava/io/FileOutputStream;->close()V

    throw v3
    :try_end_2f7
    .catchall {:try_start_2ee .. :try_end_2f7} :catchall_2f7

    :catchall_2f7
    move-exception v0

    if-eqz v3, :cond_300

    if-eq v3, v0, :cond_301

    :try_start_2fc
    invoke-virtual {v3, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_301

    :cond_300
    move-object v3, v0

    :cond_301
    :goto_301
    throw v3

    .line 1176
    :cond_302
    new-instance v0, Ljava/io/IOException;

    .line 1177
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v3

    iget-object v3, v3, Lorg/eclipse/jgit/internal/JGitText;->cannotCreateIndexfile:Ljava/lang/String;

    new-array v4, v11, [Ljava/lang/Object;

    invoke-virtual {v7}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v6

    aput-object v6, v4, v12

    .line 1176
    invoke-static {v3, v4}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_31a
    .catchall {:try_start_2fc .. :try_end_31a} :catchall_31a

    :catchall_31a
    move-exception v0

    goto :goto_31e

    :catchall_31c
    move-exception v0

    move-object v5, v3

    :goto_31e
    move-object v3, v0

    .line 1263
    :try_start_31f
    invoke-virtual {v10}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->close()V

    throw v3
    :try_end_323
    .catchall {:try_start_31f .. :try_end_323} :catchall_323

    :catchall_323
    move-exception v0

    goto :goto_327

    :catchall_325
    move-exception v0

    move-object v5, v3

    :goto_327
    if-eqz v3, :cond_32f

    if-eq v3, v0, :cond_330

    :try_start_32b
    invoke-virtual {v3, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_330

    :cond_32f
    move-object v3, v0

    :cond_330
    :goto_330
    throw v3
    :try_end_331
    .catchall {:try_start_32b .. :try_end_331} :catchall_331

    :catchall_331
    move-exception v0

    if-eqz v5, :cond_33d

    .line 1264
    invoke-virtual {v5}, Ljava/io/File;->exists()Z

    move-result v3

    if-eqz v3, :cond_33d

    .line 1265
    invoke-virtual {v5}, Ljava/io/File;->delete()Z

    .line 1266
    :cond_33d
    invoke-interface {v2}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_345
    :goto_345
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_35b

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/io/File;

    .line 1267
    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v4

    if-eqz v4, :cond_345

    .line 1268
    invoke-virtual {v3}, Ljava/io/File;->delete()Z

    goto :goto_345

    .line 1270
    :cond_35b
    throw v0
.end method


# virtual methods
.method public gc()Ljava/util/Collection;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Collection<",
            "Lorg/eclipse/jgit/internal/storage/file/Pack;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/text/ParseException;
        }
    .end annotation

    .line 220
    iget-boolean v0, p0, Lorg/eclipse/jgit/internal/storage/file/GC;->background:Z

    if-nez v0, :cond_9

    .line 221
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/file/GC;->doGc()Ljava/util/Collection;

    move-result-object v0

    return-object v0

    .line 223
    :cond_9
    new-instance v0, Lorg/eclipse/jgit/internal/storage/file/GcLog;

    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/GC;->repo:Lorg/eclipse/jgit/internal/storage/file/FileRepository;

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/internal/storage/file/GcLog;-><init>(Lorg/eclipse/jgit/internal/storage/file/FileRepository;)V

    .line 224
    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/file/GcLog;->lock()Z

    move-result v1

    if-nez v1, :cond_1b

    .line 226
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    return-object v0

    .line 229
    :cond_1b
    new-instance v1, Lorg/eclipse/jgit/internal/storage/file/GC$$ExternalSyntheticLambda3;

    invoke-direct {v1, p0, v0}, Lorg/eclipse/jgit/internal/storage/file/GC$$ExternalSyntheticLambda3;-><init>(Lorg/eclipse/jgit/internal/storage/file/GC;Lorg/eclipse/jgit/internal/storage/file/GcLog;)V

    .line 255
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/file/GC;->executor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/util/concurrent/Callable;)Ljava/util/concurrent/Future;

    .line 256
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public getStatistics()Lorg/eclipse/jgit/internal/storage/file/GC$RepoStatistics;
    .registers 18
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v0, p0

    .line 1348
    new-instance v1, Lorg/eclipse/jgit/internal/storage/file/GC$RepoStatistics;

    invoke-direct {v1}, Lorg/eclipse/jgit/internal/storage/file/GC$RepoStatistics;-><init>()V

    .line 1349
    iget-object v2, v0, Lorg/eclipse/jgit/internal/storage/file/GC;->repo:Lorg/eclipse/jgit/internal/storage/file/FileRepository;

    invoke-virtual {v2}, Lorg/eclipse/jgit/internal/storage/file/FileRepository;->getObjectDatabase()Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;

    move-result-object v2

    invoke-virtual {v2}, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;->getPacks()Ljava/util/Collection;

    move-result-object v2

    .line 1350
    invoke-interface {v2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_15
    :goto_15
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    const-wide/16 v4, 0x1

    if-nez v3, :cond_a9

    .line 1357
    iget-object v2, v0, Lorg/eclipse/jgit/internal/storage/file/GC;->repo:Lorg/eclipse/jgit/internal/storage/file/FileRepository;

    invoke-virtual {v2}, Lorg/eclipse/jgit/internal/storage/file/FileRepository;->getObjectsDirectory()Ljava/io/File;

    move-result-object v2

    .line 1358
    invoke-virtual {v2}, Ljava/io/File;->list()[Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_6f

    .line 1359
    array-length v6, v3

    if-lez v6, :cond_6f

    .line 1360
    array-length v6, v3

    const/4 v7, 0x0

    move v8, v7

    :goto_2f
    if-lt v8, v6, :cond_32

    goto :goto_6f

    :cond_32
    aget-object v9, v3, v8

    .line 1361
    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v10

    const/4 v11, 0x2

    if-eq v10, v11, :cond_3c

    goto :goto_4c

    .line 1363
    :cond_3c
    new-instance v10, Ljava/io/File;

    invoke-direct {v10, v2, v9}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v10}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v9

    if-nez v9, :cond_48

    goto :goto_4c

    .line 1366
    :cond_48
    array-length v10, v9

    move v11, v7

    :goto_4a
    if-lt v11, v10, :cond_4f

    :goto_4c
    add-int/lit8 v8, v8, 0x1

    goto :goto_2f

    :cond_4f
    aget-object v12, v9, v11

    .line 1367
    invoke-virtual {v12}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/String;->length()I

    move-result v13

    const/16 v14, 0x26

    if-eq v13, v14, :cond_5e

    goto :goto_6c

    .line 1369
    :cond_5e
    iget-wide v13, v1, Lorg/eclipse/jgit/internal/storage/file/GC$RepoStatistics;->numberOfLooseObjects:J

    add-long/2addr v13, v4

    iput-wide v13, v1, Lorg/eclipse/jgit/internal/storage/file/GC$RepoStatistics;->numberOfLooseObjects:J

    .line 1370
    iget-wide v13, v1, Lorg/eclipse/jgit/internal/storage/file/GC$RepoStatistics;->sizeOfLooseObjects:J

    invoke-virtual {v12}, Ljava/io/File;->length()J

    move-result-wide v15

    add-long/2addr v13, v15

    iput-wide v13, v1, Lorg/eclipse/jgit/internal/storage/file/GC$RepoStatistics;->sizeOfLooseObjects:J

    :goto_6c
    add-int/lit8 v11, v11, 0x1

    goto :goto_4a

    .line 1375
    :cond_6f
    :goto_6f
    iget-object v2, v0, Lorg/eclipse/jgit/internal/storage/file/GC;->repo:Lorg/eclipse/jgit/internal/storage/file/FileRepository;

    invoke-virtual {v2}, Lorg/eclipse/jgit/internal/storage/file/FileRepository;->getRefDatabase()Lorg/eclipse/jgit/lib/RefDatabase;

    move-result-object v2

    .line 1376
    invoke-virtual {v2}, Lorg/eclipse/jgit/lib/RefDatabase;->getRefs()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_7d
    :goto_7d
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_84

    return-object v1

    :cond_84
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/eclipse/jgit/lib/Ref;

    .line 1377
    invoke-interface {v2}, Lorg/eclipse/jgit/lib/Ref;->getStorage()Lorg/eclipse/jgit/lib/Ref$Storage;

    move-result-object v2

    .line 1378
    sget-object v6, Lorg/eclipse/jgit/lib/Ref$Storage;->LOOSE:Lorg/eclipse/jgit/lib/Ref$Storage;

    if-eq v2, v6, :cond_96

    sget-object v6, Lorg/eclipse/jgit/lib/Ref$Storage;->LOOSE_PACKED:Lorg/eclipse/jgit/lib/Ref$Storage;

    if-ne v2, v6, :cond_9b

    .line 1379
    :cond_96
    iget-wide v6, v1, Lorg/eclipse/jgit/internal/storage/file/GC$RepoStatistics;->numberOfLooseRefs:J

    add-long/2addr v6, v4

    iput-wide v6, v1, Lorg/eclipse/jgit/internal/storage/file/GC$RepoStatistics;->numberOfLooseRefs:J

    .line 1380
    :cond_9b
    sget-object v6, Lorg/eclipse/jgit/lib/Ref$Storage;->PACKED:Lorg/eclipse/jgit/lib/Ref$Storage;

    if-eq v2, v6, :cond_a3

    sget-object v6, Lorg/eclipse/jgit/lib/Ref$Storage;->LOOSE_PACKED:Lorg/eclipse/jgit/lib/Ref$Storage;

    if-ne v2, v6, :cond_7d

    .line 1381
    :cond_a3
    iget-wide v6, v1, Lorg/eclipse/jgit/internal/storage/file/GC$RepoStatistics;->numberOfPackedRefs:J

    add-long/2addr v6, v4

    iput-wide v6, v1, Lorg/eclipse/jgit/internal/storage/file/GC$RepoStatistics;->numberOfPackedRefs:J

    goto :goto_7d

    .line 1350
    :cond_a9
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/eclipse/jgit/internal/storage/file/Pack;

    .line 1351
    iget-wide v6, v1, Lorg/eclipse/jgit/internal/storage/file/GC$RepoStatistics;->numberOfPackedObjects:J

    invoke-virtual {v3}, Lorg/eclipse/jgit/internal/storage/file/Pack;->getIndex()Lorg/eclipse/jgit/internal/storage/file/PackIndex;

    move-result-object v8

    invoke-virtual {v8}, Lorg/eclipse/jgit/internal/storage/file/PackIndex;->getObjectCount()J

    move-result-wide v8

    add-long/2addr v6, v8

    iput-wide v6, v1, Lorg/eclipse/jgit/internal/storage/file/GC$RepoStatistics;->numberOfPackedObjects:J

    .line 1352
    iget-wide v6, v1, Lorg/eclipse/jgit/internal/storage/file/GC$RepoStatistics;->numberOfPackFiles:J

    add-long/2addr v6, v4

    iput-wide v6, v1, Lorg/eclipse/jgit/internal/storage/file/GC$RepoStatistics;->numberOfPackFiles:J

    .line 1353
    iget-wide v4, v1, Lorg/eclipse/jgit/internal/storage/file/GC$RepoStatistics;->sizeOfPackedObjects:J

    invoke-virtual {v3}, Lorg/eclipse/jgit/internal/storage/file/Pack;->getPackFile()Lorg/eclipse/jgit/internal/storage/file/PackFile;

    move-result-object v6

    invoke-virtual {v6}, Lorg/eclipse/jgit/internal/storage/file/PackFile;->length()J

    move-result-wide v6

    add-long/2addr v4, v6

    iput-wide v4, v1, Lorg/eclipse/jgit/internal/storage/file/GC$RepoStatistics;->sizeOfPackedObjects:J

    .line 1354
    invoke-virtual {v3}, Lorg/eclipse/jgit/internal/storage/file/Pack;->getBitmapIndex()Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndex;

    move-result-object v4

    if-eqz v4, :cond_15

    .line 1355
    iget-wide v4, v1, Lorg/eclipse/jgit/internal/storage/file/GC$RepoStatistics;->numberOfBitmaps:J

    invoke-virtual {v3}, Lorg/eclipse/jgit/internal/storage/file/Pack;->getBitmapIndex()Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndex;

    move-result-object v3

    invoke-virtual {v3}, Lorg/eclipse/jgit/internal/storage/file/PackBitmapIndex;->getBitmapCount()I

    move-result v3

    int-to-long v6, v3

    add-long/2addr v4, v6

    iput-wide v4, v1, Lorg/eclipse/jgit/internal/storage/file/GC$RepoStatistics;->numberOfBitmaps:J

    goto/16 :goto_15
.end method

.method synthetic lambda$0$org-eclipse-jgit-internal-storage-file-GC(Lorg/eclipse/jgit/internal/storage/file/GcLog;)Ljava/util/Collection;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 231
    :try_start_0
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/file/GC;->doGc()Ljava/util/Collection;

    move-result-object v0

    .line 232
    iget-boolean v1, p0, Lorg/eclipse/jgit/internal/storage/file/GC;->automatic:Z

    if-eqz v1, :cond_1a

    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/file/GC;->tooManyLooseObjects()Z

    move-result v1

    if-eqz v1, :cond_1a

    .line 233
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->gcTooManyUnpruned:Ljava/lang/String;

    .line 234
    invoke-virtual {p1, v1}, Lorg/eclipse/jgit/internal/storage/file/GcLog;->write(Ljava/lang/String;)V

    .line 235
    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/file/GcLog;->commit()Z
    :try_end_1a
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_1a} :catch_22
    .catch Ljava/text/ParseException; {:try_start_0 .. :try_end_1a} :catch_20
    .catchall {:try_start_0 .. :try_end_1a} :catchall_1e

    .line 250
    :cond_1a
    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/file/GcLog;->unlock()V

    return-object v0

    :catchall_1e
    move-exception v0

    goto :goto_57

    :catch_20
    move-exception v0

    goto :goto_23

    :catch_22
    move-exception v0

    .line 240
    :goto_23
    :try_start_23
    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Lorg/eclipse/jgit/internal/storage/file/GcLog;->write(Ljava/lang/String;)V

    .line 241
    new-instance v1, Ljava/io/StringWriter;

    invoke-direct {v1}, Ljava/io/StringWriter;-><init>()V

    .line 242
    new-instance v2, Ljava/io/PrintWriter;

    invoke-direct {v2, v1}, Ljava/io/PrintWriter;-><init>(Ljava/io/Writer;)V

    invoke-virtual {v0, v2}, Ljava/lang/Exception;->printStackTrace(Ljava/io/PrintWriter;)V

    .line 243
    invoke-virtual {v1}, Ljava/io/StringWriter;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Lorg/eclipse/jgit/internal/storage/file/GcLog;->write(Ljava/lang/String;)V

    .line 244
    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/file/GcLog;->commit()Z
    :try_end_41
    .catch Ljava/io/IOException; {:try_start_23 .. :try_end_41} :catch_42
    .catchall {:try_start_23 .. :try_end_41} :catchall_1e

    goto :goto_4f

    :catch_42
    move-exception v1

    .line 246
    :try_start_43
    invoke-virtual {v1, v0}, Ljava/io/IOException;->addSuppressed(Ljava/lang/Throwable;)V

    .line 247
    sget-object v0, Lorg/eclipse/jgit/internal/storage/file/GC;->LOG:Lorg/slf4j/Logger;

    invoke-virtual {v1}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v2, v1}, Lorg/slf4j/Logger;->error(Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_4f
    .catchall {:try_start_43 .. :try_end_4f} :catchall_1e

    .line 250
    :goto_4f
    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/file/GcLog;->unlock()V

    .line 252
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object p1

    return-object p1

    .line 250
    :goto_57
    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/file/GcLog;->unlock()V

    .line 251
    throw v0
.end method

.method synthetic lambda$2$org-eclipse-jgit-internal-storage-file-GC(Ljava/time/Instant;Ljava/nio/file/Path;)Z
    .registers 3

    .line 900
    invoke-direct {p0, p2, p1}, Lorg/eclipse/jgit/internal/storage/file/GC;->canBeSafelyDeleted(Ljava/nio/file/Path;Ljava/time/Instant;)Z

    move-result p1

    return p1
.end method

.method public packRefs()V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 743
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/GC;->repo:Lorg/eclipse/jgit/internal/storage/file/FileRepository;

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/file/FileRepository;->getRefDatabase()Lorg/eclipse/jgit/lib/RefDatabase;

    move-result-object v0

    .line 744
    instance-of v1, v0, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase;

    const/4 v2, 0x1

    if-eqz v1, :cond_28

    .line 746
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/GC;->pm:Lorg/eclipse/jgit/lib/ProgressMonitor;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v3

    iget-object v3, v3, Lorg/eclipse/jgit/internal/JGitText;->packRefs:Ljava/lang/String;

    invoke-interface {v1, v3, v2}, Lorg/eclipse/jgit/lib/ProgressMonitor;->beginTask(Ljava/lang/String;I)V

    .line 748
    :try_start_16
    check-cast v0, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase;

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/file/FileReftableDatabase;->compactFully()V
    :try_end_1b
    .catchall {:try_start_16 .. :try_end_1b} :catchall_21

    .line 750
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/GC;->pm:Lorg/eclipse/jgit/lib/ProgressMonitor;

    invoke-interface {v0}, Lorg/eclipse/jgit/lib/ProgressMonitor;->endTask()V

    return-void

    :catchall_21
    move-exception v0

    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/GC;->pm:Lorg/eclipse/jgit/lib/ProgressMonitor;

    invoke-interface {v1}, Lorg/eclipse/jgit/lib/ProgressMonitor;->endTask()V

    .line 751
    throw v0

    :cond_28
    const-string v1, "refs/"

    .line 755
    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/lib/RefDatabase;->getRefsByPrefix(Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    .line 756
    new-instance v1, Ljava/util/ArrayList;

    invoke-interface {v0}, Ljava/util/Collection;->size()I

    move-result v3

    invoke-direct {v1, v3}, Ljava/util/ArrayList;-><init>(I)V

    .line 757
    iget-object v3, p0, Lorg/eclipse/jgit/internal/storage/file/GC;->pm:Lorg/eclipse/jgit/lib/ProgressMonitor;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v4

    iget-object v4, v4, Lorg/eclipse/jgit/internal/JGitText;->packRefs:Ljava/lang/String;

    invoke-interface {v0}, Ljava/util/Collection;->size()I

    move-result v5

    invoke-interface {v3, v4, v5}, Lorg/eclipse/jgit/lib/ProgressMonitor;->beginTask(Ljava/lang/String;I)V

    .line 759
    :try_start_46
    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_4a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-nez v3, :cond_61

    .line 765
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/GC;->repo:Lorg/eclipse/jgit/internal/storage/file/FileRepository;

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/file/FileRepository;->getRefDatabase()Lorg/eclipse/jgit/lib/RefDatabase;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;->pack(Ljava/util/List;)V
    :try_end_5b
    .catchall {:try_start_46 .. :try_end_5b} :catchall_87

    .line 767
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/GC;->pm:Lorg/eclipse/jgit/lib/ProgressMonitor;

    invoke-interface {v0}, Lorg/eclipse/jgit/lib/ProgressMonitor;->endTask()V

    return-void

    .line 759
    :cond_61
    :try_start_61
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/eclipse/jgit/lib/Ref;

    .line 760
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/file/GC;->checkCancelled()V

    .line 761
    invoke-interface {v3}, Lorg/eclipse/jgit/lib/Ref;->isSymbolic()Z

    move-result v4

    if-nez v4, :cond_81

    invoke-interface {v3}, Lorg/eclipse/jgit/lib/Ref;->getStorage()Lorg/eclipse/jgit/lib/Ref$Storage;

    move-result-object v4

    invoke-virtual {v4}, Lorg/eclipse/jgit/lib/Ref$Storage;->isLoose()Z

    move-result v4

    if-eqz v4, :cond_81

    .line 762
    invoke-interface {v3}, Lorg/eclipse/jgit/lib/Ref;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 763
    :cond_81
    iget-object v3, p0, Lorg/eclipse/jgit/internal/storage/file/GC;->pm:Lorg/eclipse/jgit/lib/ProgressMonitor;

    invoke-interface {v3, v2}, Lorg/eclipse/jgit/lib/ProgressMonitor;->update(I)V
    :try_end_86
    .catchall {:try_start_61 .. :try_end_86} :catchall_87

    goto :goto_4a

    :catchall_87
    move-exception v0

    .line 767
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/GC;->pm:Lorg/eclipse/jgit/lib/ProgressMonitor;

    invoke-interface {v1}, Lorg/eclipse/jgit/lib/ProgressMonitor;->endTask()V

    .line 768
    throw v0
.end method

.method public prune(Ljava/util/Set;)V
    .registers 21
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Lorg/eclipse/jgit/lib/ObjectId;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/text/ParseException;
        }
    .end annotation

    move-object/from16 v1, p0

    .line 496
    invoke-direct/range {p0 .. p0}, Lorg/eclipse/jgit/internal/storage/file/GC;->getExpireDate()J

    move-result-wide v2

    .line 500
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 502
    iget-object v4, v1, Lorg/eclipse/jgit/internal/storage/file/GC;->repo:Lorg/eclipse/jgit/internal/storage/file/FileRepository;

    invoke-virtual {v4}, Lorg/eclipse/jgit/internal/storage/file/FileRepository;->getObjectsDirectory()Ljava/io/File;

    move-result-object v4

    .line 503
    invoke-virtual {v4}, Ljava/io/File;->list()[Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_259

    .line 504
    array-length v6, v5

    if-nez v6, :cond_1c

    goto/16 :goto_259

    .line 507
    :cond_1c
    iget-object v6, v1, Lorg/eclipse/jgit/internal/storage/file/GC;->pm:Lorg/eclipse/jgit/lib/ProgressMonitor;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v7

    iget-object v7, v7, Lorg/eclipse/jgit/internal/JGitText;->pruneLooseUnreferencedObjects:Ljava/lang/String;

    .line 508
    array-length v8, v5

    .line 507
    invoke-interface {v6, v7, v8}, Lorg/eclipse/jgit/lib/ProgressMonitor;->beginTask(Ljava/lang/String;I)V

    .line 510
    :try_start_28
    array-length v6, v5
    :try_end_29
    .catchall {:try_start_28 .. :try_end_29} :catchall_252

    const/4 v8, 0x0

    const/4 v9, 0x0

    :goto_2b
    if-lt v9, v6, :cond_1bb

    .line 546
    iget-object v4, v1, Lorg/eclipse/jgit/internal/storage/file/GC;->pm:Lorg/eclipse/jgit/lib/ProgressMonitor;

    invoke-interface {v4}, Lorg/eclipse/jgit/lib/ProgressMonitor;->endTask()V

    .line 549
    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_39

    return-void

    .line 553
    :cond_39
    invoke-direct/range {p0 .. p0}, Lorg/eclipse/jgit/internal/storage/file/GC;->checkCancelled()V

    .line 560
    iget-object v4, v1, Lorg/eclipse/jgit/internal/storage/file/GC;->lastPackedRefs:Ljava/util/Collection;

    if-eqz v4, :cond_94

    invoke-interface {v4}, Ljava/util/Collection;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_47

    goto :goto_94

    .line 563
    :cond_47
    new-instance v4, Ljava/util/HashMap;

    invoke-direct {v4}, Ljava/util/HashMap;-><init>()V

    .line 564
    iget-object v5, v1, Lorg/eclipse/jgit/internal/storage/file/GC;->lastPackedRefs:Ljava/util/Collection;

    invoke-interface {v5}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_52
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-nez v6, :cond_86

    .line 567
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    .line 568
    invoke-direct/range {p0 .. p0}, Lorg/eclipse/jgit/internal/storage/file/GC;->getAllRefs()Ljava/util/Collection;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :cond_65
    :goto_65
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-nez v5, :cond_6c

    goto :goto_98

    :cond_6c
    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lorg/eclipse/jgit/lib/Ref;

    .line 569
    invoke-interface {v5}, Lorg/eclipse/jgit/lib/Ref;->getName()Ljava/lang/String;

    move-result-object v8

    invoke-interface {v4, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lorg/eclipse/jgit/lib/Ref;

    .line 570
    invoke-static {v5, v8}, Lorg/eclipse/jgit/internal/storage/file/GC;->equals(Lorg/eclipse/jgit/lib/Ref;Lorg/eclipse/jgit/lib/Ref;)Z

    move-result v8

    if-nez v8, :cond_65

    .line 571
    invoke-interface {v6, v5}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_65

    .line 564
    :cond_86
    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lorg/eclipse/jgit/lib/Ref;

    .line 565
    invoke-interface {v6}, Lorg/eclipse/jgit/lib/Ref;->getName()Ljava/lang/String;

    move-result-object v7

    invoke-interface {v4, v7, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_52

    .line 561
    :cond_94
    :goto_94
    invoke-direct/range {p0 .. p0}, Lorg/eclipse/jgit/internal/storage/file/GC;->getAllRefs()Ljava/util/Collection;

    move-result-object v6

    .line 576
    :goto_98
    invoke-interface {v6}, Ljava/util/Collection;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_f1

    .line 582
    new-instance v4, Lorg/eclipse/jgit/revwalk/ObjectWalk;

    iget-object v5, v1, Lorg/eclipse/jgit/internal/storage/file/GC;->repo:Lorg/eclipse/jgit/internal/storage/file/FileRepository;

    invoke-direct {v4, v5}, Lorg/eclipse/jgit/revwalk/ObjectWalk;-><init>(Lorg/eclipse/jgit/lib/Repository;)V

    .line 584
    :try_start_a5
    invoke-interface {v6}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_a9
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-nez v6, :cond_d7

    .line 588
    iget-object v5, v1, Lorg/eclipse/jgit/internal/storage/file/GC;->lastPackedRefs:Ljava/util/Collection;

    if-eqz v5, :cond_d0

    .line 589
    invoke-interface {v5}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_b7
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-nez v6, :cond_be

    goto :goto_d0

    :cond_be
    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lorg/eclipse/jgit/lib/Ref;

    .line 590
    invoke-interface {v6}, Lorg/eclipse/jgit/lib/Ref;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v6

    invoke-virtual {v4, v6}, Lorg/eclipse/jgit/revwalk/ObjectWalk;->parseAny(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/revwalk/RevObject;

    move-result-object v6

    invoke-virtual {v4, v6}, Lorg/eclipse/jgit/revwalk/ObjectWalk;->markUninteresting(Lorg/eclipse/jgit/revwalk/RevObject;)V

    goto :goto_b7

    .line 592
    :cond_d0
    :goto_d0
    invoke-direct {v1, v0, v4}, Lorg/eclipse/jgit/internal/storage/file/GC;->removeReferenced(Ljava/util/Map;Lorg/eclipse/jgit/revwalk/ObjectWalk;)V
    :try_end_d3
    .catchall {:try_start_a5 .. :try_end_d3} :catchall_ec

    .line 594
    invoke-virtual {v4}, Lorg/eclipse/jgit/revwalk/ObjectWalk;->dispose()V

    goto :goto_f1

    .line 584
    :cond_d7
    :try_start_d7
    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lorg/eclipse/jgit/lib/Ref;

    .line 585
    invoke-direct/range {p0 .. p0}, Lorg/eclipse/jgit/internal/storage/file/GC;->checkCancelled()V

    .line 586
    invoke-interface {v6}, Lorg/eclipse/jgit/lib/Ref;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v6

    invoke-virtual {v4, v6}, Lorg/eclipse/jgit/revwalk/ObjectWalk;->parseAny(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/revwalk/RevObject;

    move-result-object v6

    invoke-virtual {v4, v6}, Lorg/eclipse/jgit/revwalk/ObjectWalk;->markStart(Lorg/eclipse/jgit/revwalk/RevObject;)V
    :try_end_eb
    .catchall {:try_start_d7 .. :try_end_eb} :catchall_ec

    goto :goto_a9

    :catchall_ec
    move-exception v0

    .line 594
    invoke-virtual {v4}, Lorg/eclipse/jgit/revwalk/ObjectWalk;->dispose()V

    .line 595
    throw v0

    .line 598
    :cond_f1
    :goto_f1
    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_f8

    return-void

    .line 606
    :cond_f8
    new-instance v4, Lorg/eclipse/jgit/revwalk/ObjectWalk;

    iget-object v5, v1, Lorg/eclipse/jgit/internal/storage/file/GC;->repo:Lorg/eclipse/jgit/internal/storage/file/FileRepository;

    invoke-direct {v4, v5}, Lorg/eclipse/jgit/revwalk/ObjectWalk;-><init>(Lorg/eclipse/jgit/lib/Repository;)V

    .line 608
    :try_start_ff
    invoke-direct/range {p0 .. p0}, Lorg/eclipse/jgit/internal/storage/file/GC;->getAllRefs()Ljava/util/Collection;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_107
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-nez v6, :cond_18d

    .line 613
    iget-object v5, v1, Lorg/eclipse/jgit/internal/storage/file/GC;->lastPackedRefs:Ljava/util/Collection;

    if-eqz v5, :cond_131

    .line 614
    invoke-interface {v5}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_115
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-nez v6, :cond_11c

    goto :goto_131

    :cond_11c
    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lorg/eclipse/jgit/lib/Ref;

    .line 615
    invoke-direct/range {p0 .. p0}, Lorg/eclipse/jgit/internal/storage/file/GC;->checkCancelled()V

    .line 616
    invoke-interface {v6}, Lorg/eclipse/jgit/lib/Ref;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v6

    invoke-virtual {v4, v6}, Lorg/eclipse/jgit/revwalk/ObjectWalk;->parseAny(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/revwalk/RevObject;

    move-result-object v6

    invoke-virtual {v4, v6}, Lorg/eclipse/jgit/revwalk/ObjectWalk;->markUninteresting(Lorg/eclipse/jgit/revwalk/RevObject;)V

    goto :goto_115

    .line 618
    :cond_131
    :goto_131
    invoke-direct {v1, v0, v4}, Lorg/eclipse/jgit/internal/storage/file/GC;->removeReferenced(Ljava/util/Map;Lorg/eclipse/jgit/revwalk/ObjectWalk;)V
    :try_end_134
    .catchall {:try_start_ff .. :try_end_134} :catchall_1b6

    .line 620
    invoke-virtual {v4}, Lorg/eclipse/jgit/revwalk/ObjectWalk;->dispose()V

    .line 623
    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_13e

    return-void

    .line 626
    :cond_13e
    invoke-direct/range {p0 .. p0}, Lorg/eclipse/jgit/internal/storage/file/GC;->checkCancelled()V

    .line 632
    new-instance v5, Ljava/util/HashSet;

    invoke-direct {v5}, Ljava/util/HashSet;-><init>()V

    .line 633
    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_14e
    :goto_14e
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-nez v4, :cond_174

    .line 640
    invoke-interface {v5}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_158
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_168

    .line 645
    iget-object v0, v1, Lorg/eclipse/jgit/internal/storage/file/GC;->repo:Lorg/eclipse/jgit/internal/storage/file/FileRepository;

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/file/FileRepository;->getObjectDatabase()Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;

    move-result-object v0

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;->close()V

    return-void

    .line 640
    :cond_168
    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/io/File;

    const/16 v2, 0x18

    .line 641
    invoke-static {v0, v2}, Lorg/eclipse/jgit/util/FileUtils;->delete(Ljava/io/File;I)V

    goto :goto_158

    .line 633
    :cond_174
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/io/File;

    .line 634
    invoke-virtual {v4}, Ljava/io/File;->lastModified()J

    move-result-wide v6

    cmp-long v6, v6, v2

    if-gez v6, :cond_14e

    .line 635
    invoke-virtual {v4}, Ljava/io/File;->delete()Z

    .line 636
    invoke-virtual {v4}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v4

    invoke-interface {v5, v4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_14e

    .line 608
    :cond_18d
    :try_start_18d
    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lorg/eclipse/jgit/lib/Ref;

    .line 609
    iget-wide v7, v1, Lorg/eclipse/jgit/internal/storage/file/GC;->lastRepackTime:J

    invoke-direct {v1, v6, v7, v8}, Lorg/eclipse/jgit/internal/storage/file/GC;->listRefLogObjects(Lorg/eclipse/jgit/lib/Ref;J)Ljava/util/Set;

    move-result-object v6

    invoke-interface {v6}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_19d
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-nez v7, :cond_1a5

    goto/16 :goto_107

    :cond_1a5
    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lorg/eclipse/jgit/lib/ObjectId;

    .line 610
    invoke-direct/range {p0 .. p0}, Lorg/eclipse/jgit/internal/storage/file/GC;->checkCancelled()V

    .line 611
    invoke-virtual {v4, v7}, Lorg/eclipse/jgit/revwalk/ObjectWalk;->parseAny(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/revwalk/RevObject;

    move-result-object v7

    invoke-virtual {v4, v7}, Lorg/eclipse/jgit/revwalk/ObjectWalk;->markStart(Lorg/eclipse/jgit/revwalk/RevObject;)V
    :try_end_1b5
    .catchall {:try_start_18d .. :try_end_1b5} :catchall_1b6

    goto :goto_19d

    :catchall_1b6
    move-exception v0

    .line 620
    invoke-virtual {v4}, Lorg/eclipse/jgit/revwalk/ObjectWalk;->dispose()V

    .line 621
    throw v0

    .line 510
    :cond_1bb
    :try_start_1bb
    aget-object v10, v5, v9

    .line 511
    invoke-direct/range {p0 .. p0}, Lorg/eclipse/jgit/internal/storage/file/GC;->checkCancelled()V

    .line 512
    iget-object v11, v1, Lorg/eclipse/jgit/internal/storage/file/GC;->pm:Lorg/eclipse/jgit/lib/ProgressMonitor;

    const/4 v12, 0x1

    invoke-interface {v11, v12}, Lorg/eclipse/jgit/lib/ProgressMonitor;->update(I)V

    .line 513
    invoke-virtual {v10}, Ljava/lang/String;->length()I

    move-result v11

    const/4 v12, 0x2

    if-eq v11, v12, :cond_1ce

    goto :goto_1e2

    .line 515
    :cond_1ce
    new-instance v11, Ljava/io/File;

    invoke-direct {v11, v4, v10}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 516
    invoke-virtual {v11}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v12

    if-eqz v12, :cond_243

    .line 517
    array-length v13, v12

    if-nez v13, :cond_1de

    goto/16 :goto_243

    .line 521
    :cond_1de
    array-length v11, v12

    const/4 v13, 0x0

    :goto_1e0
    if-lt v13, v11, :cond_1e7

    :goto_1e2
    move-object/from16 v7, p1

    move-object/from16 v16, v4

    goto :goto_24c

    :cond_1e7
    aget-object v14, v12, v13

    .line 522
    invoke-direct/range {p0 .. p0}, Lorg/eclipse/jgit/internal/storage/file/GC;->checkCancelled()V

    .line 523
    invoke-virtual {v14}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v15

    .line 524
    invoke-virtual {v15}, Ljava/lang/String;->length()I

    move-result v7

    move-object/from16 v16, v4

    const/16 v4, 0x26

    if-eq v7, v4, :cond_1fd

    :catch_1fa
    :goto_1fa
    move-object/from16 v7, p1

    goto :goto_23e

    .line 526
    :cond_1fd
    iget-object v4, v1, Lorg/eclipse/jgit/internal/storage/file/GC;->repo:Lorg/eclipse/jgit/internal/storage/file/FileRepository;

    invoke-virtual {v4}, Lorg/eclipse/jgit/internal/storage/file/FileRepository;->getFS()Lorg/eclipse/jgit/util/FS;

    move-result-object v4

    invoke-virtual {v4, v14}, Lorg/eclipse/jgit/util/FS;->lastModifiedInstant(Ljava/io/File;)Ljava/time/Instant;

    move-result-object v4

    .line 527
    invoke-virtual {v4}, Ljava/time/Instant;->toEpochMilli()J

    move-result-wide v17
    :try_end_20b
    .catchall {:try_start_1bb .. :try_end_20b} :catchall_252

    cmp-long v4, v17, v2

    if-ltz v4, :cond_210

    goto :goto_1fa

    .line 531
    :cond_210
    :try_start_210
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-static {v10}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    invoke-direct {v4, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lorg/eclipse/jgit/lib/ObjectId;->fromString(Ljava/lang/String;)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v4
    :try_end_225
    .catch Ljava/lang/IllegalArgumentException; {:try_start_210 .. :try_end_225} :catch_1fa
    .catchall {:try_start_210 .. :try_end_225} :catchall_252

    move-object/from16 v7, p1

    .line 532
    :try_start_227
    invoke-interface {v7, v4}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v15

    if-eqz v15, :cond_22e

    goto :goto_23e

    :cond_22e
    if-nez v8, :cond_234

    .line 535
    invoke-direct/range {p0 .. p0}, Lorg/eclipse/jgit/internal/storage/file/GC;->listNonHEADIndexObjects()Ljava/util/Set;

    move-result-object v8

    .line 536
    :cond_234
    invoke-interface {v8, v4}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v15

    if-eqz v15, :cond_23b

    goto :goto_23e

    .line 538
    :cond_23b
    invoke-interface {v0, v4, v14}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_23e
    .catch Ljava/lang/IllegalArgumentException; {:try_start_227 .. :try_end_23e} :catch_23e
    .catchall {:try_start_227 .. :try_end_23e} :catchall_252

    :catch_23e
    :goto_23e
    add-int/lit8 v13, v13, 0x1

    move-object/from16 v4, v16

    goto :goto_1e0

    :cond_243
    :goto_243
    move-object/from16 v7, p1

    move-object/from16 v16, v4

    const/16 v4, 0x8

    .line 518
    :try_start_249
    invoke-static {v11, v4}, Lorg/eclipse/jgit/util/FileUtils;->delete(Ljava/io/File;I)V
    :try_end_24c
    .catchall {:try_start_249 .. :try_end_24c} :catchall_252

    :goto_24c
    add-int/lit8 v9, v9, 0x1

    move-object/from16 v4, v16

    goto/16 :goto_2b

    :catchall_252
    move-exception v0

    .line 546
    iget-object v2, v1, Lorg/eclipse/jgit/internal/storage/file/GC;->pm:Lorg/eclipse/jgit/lib/ProgressMonitor;

    invoke-interface {v2}, Lorg/eclipse/jgit/lib/ProgressMonitor;->endTask()V

    .line 547
    throw v0

    :cond_259
    :goto_259
    return-void
.end method

.method public prunePacked()V
    .registers 16
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 434
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/GC;->repo:Lorg/eclipse/jgit/internal/storage/file/FileRepository;

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/file/FileRepository;->getObjectDatabase()Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;

    move-result-object v0

    .line 435
    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;->getPacks()Ljava/util/Collection;

    move-result-object v1

    .line 436
    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/file/GC;->repo:Lorg/eclipse/jgit/internal/storage/file/FileRepository;

    invoke-virtual {v2}, Lorg/eclipse/jgit/internal/storage/file/FileRepository;->getObjectsDirectory()Ljava/io/File;

    move-result-object v2

    .line 437
    invoke-virtual {v2}, Ljava/io/File;->list()[Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_ab

    .line 439
    array-length v4, v3

    if-lez v4, :cond_ab

    .line 440
    iget-object v4, p0, Lorg/eclipse/jgit/internal/storage/file/GC;->pm:Lorg/eclipse/jgit/lib/ProgressMonitor;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v5

    iget-object v5, v5, Lorg/eclipse/jgit/internal/JGitText;->pruneLoosePackedObjects:Ljava/lang/String;

    array-length v6, v3

    invoke-interface {v4, v5, v6}, Lorg/eclipse/jgit/lib/ProgressMonitor;->beginTask(Ljava/lang/String;I)V

    .line 442
    :try_start_25
    array-length v4, v3
    :try_end_26
    .catchall {:try_start_25 .. :try_end_26} :catchall_a4

    const/4 v5, 0x0

    move v6, v5

    :goto_28
    if-lt v6, v4, :cond_31

    .line 477
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/GC;->pm:Lorg/eclipse/jgit/lib/ProgressMonitor;

    invoke-interface {v0}, Lorg/eclipse/jgit/lib/ProgressMonitor;->endTask()V

    goto/16 :goto_ab

    .line 442
    :cond_31
    :try_start_31
    aget-object v7, v3, v6

    .line 443
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/file/GC;->checkCancelled()V

    .line 444
    iget-object v8, p0, Lorg/eclipse/jgit/internal/storage/file/GC;->pm:Lorg/eclipse/jgit/lib/ProgressMonitor;

    const/4 v9, 0x1

    invoke-interface {v8, v9}, Lorg/eclipse/jgit/lib/ProgressMonitor;->update(I)V

    .line 445
    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v8

    const/4 v10, 0x2

    if-eq v8, v10, :cond_44

    goto :goto_54

    .line 447
    :cond_44
    new-instance v8, Ljava/io/File;

    invoke-direct {v8, v2, v7}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v8}, Ljava/io/File;->list()[Ljava/lang/String;

    move-result-object v8

    if-nez v8, :cond_50

    goto :goto_54

    .line 450
    :cond_50
    array-length v10, v8

    move v11, v5

    :goto_52
    if-lt v11, v10, :cond_57

    :goto_54
    add-int/lit8 v6, v6, 0x1

    goto :goto_28

    :cond_57
    aget-object v12, v8, v11

    .line 451
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/file/GC;->checkCancelled()V

    .line 452
    invoke-virtual {v12}, Ljava/lang/String;->length()I

    move-result v13
    :try_end_60
    .catchall {:try_start_31 .. :try_end_60} :catchall_a4

    const/16 v14, 0x26

    if-eq v13, v14, :cond_65

    goto :goto_a1

    .line 456
    :cond_65
    :try_start_65
    new-instance v13, Ljava/lang/StringBuilder;

    invoke-static {v7}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v14

    invoke-direct {v13, v14}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v13, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-static {v12}, Lorg/eclipse/jgit/lib/ObjectId;->fromString(Ljava/lang/String;)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v12
    :try_end_7a
    .catch Ljava/lang/IllegalArgumentException; {:try_start_65 .. :try_end_7a} :catch_a1
    .catchall {:try_start_65 .. :try_end_7a} :catchall_a4

    .line 463
    :try_start_7a
    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v13

    :cond_7e
    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z

    move-result v14

    if-nez v14, :cond_86

    move v13, v5

    goto :goto_96

    :cond_86
    invoke-interface {v13}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Lorg/eclipse/jgit/internal/storage/file/Pack;

    .line 464
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/file/GC;->checkCancelled()V

    .line 465
    invoke-virtual {v14, v12}, Lorg/eclipse/jgit/internal/storage/file/Pack;->hasObject(Lorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result v14

    if-eqz v14, :cond_7e

    move v13, v9

    :goto_96
    if-eqz v13, :cond_a1

    .line 471
    invoke-virtual {v0, v12}, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;->fileFor(Lorg/eclipse/jgit/lib/AnyObjectId;)Ljava/io/File;

    move-result-object v12

    const/16 v13, 0xe

    invoke-static {v12, v13}, Lorg/eclipse/jgit/util/FileUtils;->delete(Ljava/io/File;I)V
    :try_end_a1
    .catchall {:try_start_7a .. :try_end_a1} :catchall_a4

    :catch_a1
    :cond_a1
    :goto_a1
    add-int/lit8 v11, v11, 0x1

    goto :goto_52

    :catchall_a4
    move-exception v0

    .line 477
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/GC;->pm:Lorg/eclipse/jgit/lib/ProgressMonitor;

    invoke-interface {v1}, Lorg/eclipse/jgit/lib/ProgressMonitor;->endTask()V

    .line 478
    throw v0

    :cond_ab
    :goto_ab
    return-void
.end method

.method public repack()Ljava/util/Collection;
    .registers 19
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Collection<",
            "Lorg/eclipse/jgit/internal/storage/file/Pack;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v7, p0

    .line 786
    iget-object v0, v7, Lorg/eclipse/jgit/internal/storage/file/GC;->repo:Lorg/eclipse/jgit/internal/storage/file/FileRepository;

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/file/FileRepository;->getObjectDatabase()Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;

    move-result-object v0

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;->getPacks()Ljava/util/Collection;

    move-result-object v0

    .line 788
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v8

    .line 789
    invoke-direct/range {p0 .. p0}, Lorg/eclipse/jgit/internal/storage/file/GC;->getAllRefs()Ljava/util/Collection;

    move-result-object v10

    .line 791
    new-instance v11, Ljava/util/HashSet;

    invoke-direct {v11}, Ljava/util/HashSet;-><init>()V

    .line 792
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    .line 793
    new-instance v4, Ljava/util/HashSet;

    invoke-direct {v4}, Ljava/util/HashSet;-><init>()V

    .line 794
    new-instance v12, Ljava/util/HashSet;

    invoke-direct {v12}, Ljava/util/HashSet;-><init>()V

    .line 795
    new-instance v13, Ljava/util/HashSet;

    invoke-direct {v13}, Ljava/util/HashSet;-><init>()V

    .line 796
    new-instance v14, Ljava/util/HashSet;

    invoke-direct {v14}, Ljava/util/HashSet;-><init>()V

    .line 797
    invoke-direct/range {p0 .. p0}, Lorg/eclipse/jgit/internal/storage/file/GC;->listNonHEADIndexObjects()Ljava/util/Set;

    move-result-object v2

    .line 799
    invoke-interface {v10}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_3a
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-nez v5, :cond_110

    .line 817
    new-instance v15, Ljava/util/LinkedList;

    invoke-direct {v15}, Ljava/util/LinkedList;-><init>()V

    .line 818
    iget-object v3, v7, Lorg/eclipse/jgit/internal/storage/file/GC;->repo:Lorg/eclipse/jgit/internal/storage/file/FileRepository;

    invoke-virtual {v3}, Lorg/eclipse/jgit/internal/storage/file/FileRepository;->getObjectDatabase()Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;

    move-result-object v3

    invoke-virtual {v3}, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;->getPacks()Ljava/util/Collection;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_53
    :goto_53
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-nez v3, :cond_f8

    .line 825
    invoke-interface {v4, v1}, Ljava/util/Set;->removeAll(Ljava/util/Collection;)Z

    .line 826
    invoke-interface {v11, v1}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 827
    invoke-interface {v11, v4}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 830
    invoke-interface {v14, v11}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 831
    invoke-interface {v12, v2}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 834
    iget-object v1, v7, Lorg/eclipse/jgit/internal/storage/file/GC;->pconfig:Lorg/eclipse/jgit/storage/pack/PackConfig;

    invoke-virtual {v1}, Lorg/eclipse/jgit/storage/pack/PackConfig;->getSinglePack()Z

    move-result v1

    if-eqz v1, :cond_76

    .line 835
    invoke-interface {v11, v12}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 836
    invoke-interface {v12}, Ljava/util/Set;->clear()V

    .line 839
    :cond_76
    new-instance v6, Ljava/util/ArrayList;

    const/4 v1, 0x2

    invoke-direct {v6, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 841
    invoke-interface {v11}, Ljava/util/Set;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_9e

    .line 842
    sget-object v3, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->NONE:Ljava/util/Set;

    move-object/from16 v1, p0

    move-object v2, v11

    move-object v5, v14

    move-wide/from16 v16, v8

    move-object v8, v6

    move-object v6, v15

    invoke-direct/range {v1 .. v6}, Lorg/eclipse/jgit/internal/storage/file/GC;->writePack(Ljava/util/Set;Ljava/util/Set;Ljava/util/Set;Ljava/util/Set;Ljava/util/List;)Lorg/eclipse/jgit/internal/storage/file/Pack;

    move-result-object v1

    if-eqz v1, :cond_a1

    .line 845
    invoke-interface {v8, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/4 v2, 0x0

    .line 846
    invoke-virtual {v1}, Lorg/eclipse/jgit/internal/storage/file/Pack;->getIndex()Lorg/eclipse/jgit/internal/storage/file/PackIndex;

    move-result-object v1

    invoke-interface {v15, v2, v1}, Ljava/util/List;->add(ILjava/lang/Object;)V

    goto :goto_a1

    :cond_9e
    move-wide/from16 v16, v8

    move-object v8, v6

    .line 849
    :cond_a1
    :goto_a1
    invoke-interface {v12}, Ljava/util/Set;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_b8

    .line 850
    sget-object v4, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->NONE:Ljava/util/Set;

    move-object/from16 v1, p0

    move-object v2, v12

    move-object v3, v11

    move-object v5, v14

    move-object v6, v15

    invoke-direct/range {v1 .. v6}, Lorg/eclipse/jgit/internal/storage/file/GC;->writePack(Ljava/util/Set;Ljava/util/Set;Ljava/util/Set;Ljava/util/Set;Ljava/util/List;)Lorg/eclipse/jgit/internal/storage/file/Pack;

    move-result-object v1

    if-eqz v1, :cond_b8

    .line 853
    invoke-interface {v8, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 855
    :cond_b8
    invoke-interface {v13}, Ljava/util/Set;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_d0

    .line 856
    sget-object v3, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->NONE:Ljava/util/Set;

    sget-object v4, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->NONE:Ljava/util/Set;

    const/4 v5, 0x0

    move-object/from16 v1, p0

    move-object v2, v13

    move-object v6, v15

    invoke-direct/range {v1 .. v6}, Lorg/eclipse/jgit/internal/storage/file/GC;->writePack(Ljava/util/Set;Ljava/util/Set;Ljava/util/Set;Ljava/util/Set;Ljava/util/List;)Lorg/eclipse/jgit/internal/storage/file/Pack;

    move-result-object v1

    if-eqz v1, :cond_d0

    .line 859
    invoke-interface {v8, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 862
    :cond_d0
    :try_start_d0
    invoke-direct {v7, v0, v8}, Lorg/eclipse/jgit/internal/storage/file/GC;->deleteOldPacks(Ljava/util/Collection;Ljava/util/Collection;)V
    :try_end_d3
    .catch Ljava/text/ParseException; {:try_start_d0 .. :try_end_d3} :catch_f0

    .line 869
    invoke-virtual/range {p0 .. p0}, Lorg/eclipse/jgit/internal/storage/file/GC;->prunePacked()V

    .line 870
    iget-object v0, v7, Lorg/eclipse/jgit/internal/storage/file/GC;->repo:Lorg/eclipse/jgit/internal/storage/file/FileRepository;

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/file/FileRepository;->getRefDatabase()Lorg/eclipse/jgit/lib/RefDatabase;

    move-result-object v0

    instance-of v0, v0, Lorg/eclipse/jgit/internal/storage/file/RefDirectory;

    if-eqz v0, :cond_e3

    .line 872
    invoke-direct/range {p0 .. p0}, Lorg/eclipse/jgit/internal/storage/file/GC;->deleteEmptyRefsFolders()V

    .line 874
    :cond_e3
    invoke-direct/range {p0 .. p0}, Lorg/eclipse/jgit/internal/storage/file/GC;->deleteOrphans()V

    .line 875
    invoke-direct/range {p0 .. p0}, Lorg/eclipse/jgit/internal/storage/file/GC;->deleteTempPacksIdx()V

    .line 877
    iput-object v10, v7, Lorg/eclipse/jgit/internal/storage/file/GC;->lastPackedRefs:Ljava/util/Collection;

    move-wide/from16 v0, v16

    .line 878
    iput-wide v0, v7, Lorg/eclipse/jgit/internal/storage/file/GC;->lastRepackTime:J

    return-object v8

    :catch_f0
    move-exception v0

    move-object v1, v0

    .line 867
    new-instance v0, Ljava/io/IOException;

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/Throwable;)V

    throw v0

    .line 818
    :cond_f8
    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/eclipse/jgit/internal/storage/file/Pack;

    .line 819
    invoke-direct/range {p0 .. p0}, Lorg/eclipse/jgit/internal/storage/file/GC;->checkCancelled()V

    .line 820
    invoke-virtual {v3}, Lorg/eclipse/jgit/internal/storage/file/Pack;->shouldBeKept()Z

    move-result v6

    if-eqz v6, :cond_53

    .line 821
    invoke-virtual {v3}, Lorg/eclipse/jgit/internal/storage/file/Pack;->getIndex()Lorg/eclipse/jgit/internal/storage/file/PackIndex;

    move-result-object v3

    invoke-interface {v15, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto/16 :goto_53

    .line 799
    :cond_110
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lorg/eclipse/jgit/lib/Ref;

    .line 800
    invoke-direct/range {p0 .. p0}, Lorg/eclipse/jgit/internal/storage/file/GC;->checkCancelled()V

    move-object v6, v2

    move-object v15, v3

    const-wide/16 v2, 0x0

    .line 801
    invoke-direct {v7, v5, v2, v3}, Lorg/eclipse/jgit/internal/storage/file/GC;->listRefLogObjects(Lorg/eclipse/jgit/lib/Ref;J)Ljava/util/Set;

    move-result-object v2

    invoke-interface {v12, v2}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 802
    invoke-interface {v5}, Lorg/eclipse/jgit/lib/Ref;->isSymbolic()Z

    move-result v2

    if-nez v2, :cond_161

    invoke-interface {v5}, Lorg/eclipse/jgit/lib/Ref;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v2

    if-nez v2, :cond_131

    goto :goto_161

    .line 805
    :cond_131
    invoke-static {v5}, Lorg/eclipse/jgit/internal/storage/file/GC;->isHead(Lorg/eclipse/jgit/lib/Ref;)Z

    move-result v2

    if-eqz v2, :cond_13f

    .line 806
    invoke-interface {v5}, Lorg/eclipse/jgit/lib/Ref;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_154

    .line 807
    :cond_13f
    invoke-static {v5}, Lorg/eclipse/jgit/internal/storage/file/GC;->isTag(Lorg/eclipse/jgit/lib/Ref;)Z

    move-result v2

    if-eqz v2, :cond_14d

    .line 808
    invoke-interface {v5}, Lorg/eclipse/jgit/lib/Ref;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v2

    invoke-interface {v4, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_154

    .line 810
    :cond_14d
    invoke-interface {v5}, Lorg/eclipse/jgit/lib/Ref;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v2

    invoke-interface {v12, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 812
    :goto_154
    invoke-interface {v5}, Lorg/eclipse/jgit/lib/Ref;->getPeeledObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v2

    if-eqz v2, :cond_161

    .line 813
    invoke-interface {v5}, Lorg/eclipse/jgit/lib/Ref;->getPeeledObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v2

    invoke-interface {v14, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :cond_161
    :goto_161
    move-object v2, v6

    move-object v3, v15

    goto/16 :goto_3a
.end method

.method public setAuto(Z)V
    .registers 2

    .line 1506
    iput-boolean p1, p0, Lorg/eclipse/jgit/internal/storage/file/GC;->automatic:Z

    return-void
.end method

.method setBackground(Z)V
    .registers 2

    .line 1514
    iput-boolean p1, p0, Lorg/eclipse/jgit/internal/storage/file/GC;->background:Z

    return-void
.end method

.method public setExpire(Ljava/util/Date;)V
    .registers 4

    .line 1452
    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/GC;->expire:Ljava/util/Date;

    const-wide/16 v0, -0x1

    .line 1453
    iput-wide v0, p0, Lorg/eclipse/jgit/internal/storage/file/GC;->expireAgeMillis:J

    return-void
.end method

.method public setExpireAgeMillis(J)V
    .registers 3

    .line 1408
    iput-wide p1, p0, Lorg/eclipse/jgit/internal/storage/file/GC;->expireAgeMillis:J

    const/4 p1, 0x0

    .line 1409
    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/GC;->expire:Ljava/util/Date;

    return-void
.end method

.method public setPackConfig(Lorg/eclipse/jgit/storage/pack/PackConfig;)V
    .registers 2

    .line 1436
    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/GC;->pconfig:Lorg/eclipse/jgit/storage/pack/PackConfig;

    return-void
.end method

.method public setPackExpire(Ljava/util/Date;)V
    .registers 4

    .line 1466
    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/GC;->packExpire:Ljava/util/Date;

    const-wide/16 v0, -0x1

    .line 1467
    iput-wide v0, p0, Lorg/eclipse/jgit/internal/storage/file/GC;->packExpireAgeMillis:J

    return-void
.end method

.method public setPackExpireAgeMillis(J)V
    .registers 3

    .line 1422
    iput-wide p1, p0, Lorg/eclipse/jgit/internal/storage/file/GC;->packExpireAgeMillis:J

    const/4 p1, 0x0

    .line 1423
    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/GC;->expire:Ljava/util/Date;

    return-void
.end method

.method public setProgressMonitor(Lorg/eclipse/jgit/lib/ProgressMonitor;)Lorg/eclipse/jgit/internal/storage/file/GC;
    .registers 2

    if-nez p1, :cond_4

    .line 1394
    sget-object p1, Lorg/eclipse/jgit/lib/NullProgressMonitor;->INSTANCE:Lorg/eclipse/jgit/lib/NullProgressMonitor;

    :cond_4
    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/GC;->pm:Lorg/eclipse/jgit/lib/ProgressMonitor;

    return-object p0
.end method

.method tooManyLooseObjects()Z
    .registers 8

    .line 1555
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/file/GC;->getLooseObjectLimit()I

    move-result v0

    const/4 v1, 0x0

    if-gtz v0, :cond_8

    return v1

    :cond_8
    add-int/lit16 v0, v0, 0xff

    .line 1560
    div-int/lit16 v0, v0, 0x100

    .line 1561
    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/file/GC;->repo:Lorg/eclipse/jgit/internal/storage/file/FileRepository;

    invoke-virtual {v2}, Lorg/eclipse/jgit/internal/storage/file/FileRepository;->getObjectsDirectory()Ljava/io/File;

    move-result-object v2

    invoke-virtual {v2}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v2

    const-string v3, "17"

    invoke-interface {v2, v3}, Ljava/nio/file/Path;->resolve(Ljava/lang/String;)Ljava/nio/file/Path;

    move-result-object v2

    .line 1562
    invoke-interface {v2}, Ljava/nio/file/Path;->toFile()Ljava/io/File;

    move-result-object v3

    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v3

    if-nez v3, :cond_27

    return v1

    :cond_27
    const/4 v3, 0x0

    .line 1565
    :try_start_28
    new-instance v4, Lorg/eclipse/jgit/internal/storage/file/GC$$ExternalSyntheticLambda0;

    invoke-direct {v4}, Lorg/eclipse/jgit/internal/storage/file/GC$$ExternalSyntheticLambda0;-><init>()V

    invoke-static {v2, v4}, Ljava/nio/file/Files;->newDirectoryStream(Ljava/nio/file/Path;Ljava/nio/file/DirectoryStream$Filter;)Ljava/nio/file/DirectoryStream;

    move-result-object v2
    :try_end_31
    .catchall {:try_start_28 .. :try_end_31} :catchall_58

    .line 1571
    :try_start_31
    invoke-interface {v2}, Ljava/nio/file/DirectoryStream;->iterator()Ljava/util/Iterator;

    move-result-object v4

    move v5, v1

    :goto_36
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v6
    :try_end_3a
    .catchall {:try_start_31 .. :try_end_3a} :catchall_50

    if-nez v6, :cond_42

    if-eqz v2, :cond_6c

    .line 1577
    :try_start_3e
    invoke-interface {v2}, Ljava/nio/file/DirectoryStream;->close()V

    goto :goto_6c

    :cond_42
    const/4 v6, 0x1

    add-int/2addr v5, v6

    if-le v5, v0, :cond_4c

    if-eqz v2, :cond_4b

    invoke-interface {v2}, Ljava/nio/file/DirectoryStream;->close()V
    :try_end_4b
    .catchall {:try_start_3e .. :try_end_4b} :catchall_58

    :cond_4b
    return v6

    .line 1572
    :cond_4c
    :try_start_4c
    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;
    :try_end_4f
    .catchall {:try_start_4c .. :try_end_4f} :catchall_50

    goto :goto_36

    :catchall_50
    move-exception v0

    move-object v3, v0

    if-eqz v2, :cond_57

    .line 1577
    :try_start_54
    invoke-interface {v2}, Ljava/nio/file/DirectoryStream;->close()V

    :cond_57
    throw v3
    :try_end_58
    .catchall {:try_start_54 .. :try_end_58} :catchall_58

    :catchall_58
    move-exception v0

    if-eqz v3, :cond_61

    if-eq v3, v0, :cond_60

    :try_start_5d
    invoke-virtual {v3, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_60
    move-object v0, v3

    :cond_61
    throw v0
    :try_end_62
    .catch Ljava/io/IOException; {:try_start_5d .. :try_end_62} :catch_62

    :catch_62
    move-exception v0

    .line 1578
    sget-object v2, Lorg/eclipse/jgit/internal/storage/file/GC;->LOG:Lorg/slf4j/Logger;

    invoke-virtual {v0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v2, v3, v0}, Lorg/slf4j/Logger;->error(Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_6c
    :goto_6c
    return v1
.end method

.method tooManyPacks()Z
    .registers 5

    .line 1536
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/GC;->repo:Lorg/eclipse/jgit/internal/storage/file/FileRepository;

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/file/FileRepository;->getConfig()Lorg/eclipse/jgit/storage/file/FileBasedConfig;

    move-result-object v0

    const-string v1, "autopacklimit"

    const/16 v2, 0x32

    const-string v3, "gc"

    invoke-virtual {v0, v3, v1, v2}, Lorg/eclipse/jgit/storage/file/FileBasedConfig;->getInt(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v0

    const/4 v1, 0x0

    if-gtz v0, :cond_14

    return v1

    .line 1545
    :cond_14
    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/file/GC;->repo:Lorg/eclipse/jgit/internal/storage/file/FileRepository;

    invoke-virtual {v2}, Lorg/eclipse/jgit/internal/storage/file/FileRepository;->getObjectDatabase()Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;

    move-result-object v2

    invoke-virtual {v2}, Lorg/eclipse/jgit/internal/storage/file/ObjectDirectory;->getPacks()Ljava/util/Collection;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Collection;->size()I

    move-result v2

    const/4 v3, 0x1

    add-int/2addr v0, v3

    if-le v2, v0, :cond_27

    return v3

    :cond_27
    return v1
.end method

###### Class org.eclipse.jgit.internal.storage.file.GC.RepoStatistics (org.eclipse.jgit.internal.storage.file.GC$RepoStatistics)
.class public Lorg/eclipse/jgit/internal/storage/file/GC$RepoStatistics;
.super Ljava/lang/Object;
.source "GC.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/internal/storage/file/GC;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "RepoStatistics"
.end annotation


# instance fields
.field public numberOfBitmaps:J

.field public numberOfLooseObjects:J

.field public numberOfLooseRefs:J

.field public numberOfPackFiles:J

.field public numberOfPackedObjects:J

.field public numberOfPackedRefs:J

.field public sizeOfLooseObjects:J

.field public sizeOfPackedObjects:J


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 1283
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .registers 5

    .line 1328
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "numberOfPackedObjects="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1329
    iget-wide v1, p0, Lorg/eclipse/jgit/internal/storage/file/GC$RepoStatistics;->numberOfPackedObjects:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", numberOfPackFiles="

    .line 1330
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-wide v2, p0, Lorg/eclipse/jgit/internal/storage/file/GC$RepoStatistics;->numberOfPackFiles:J

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", numberOfLooseObjects="

    .line 1331
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-wide v2, p0, Lorg/eclipse/jgit/internal/storage/file/GC$RepoStatistics;->numberOfLooseObjects:J

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", numberOfLooseRefs="

    .line 1332
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-wide v2, p0, Lorg/eclipse/jgit/internal/storage/file/GC$RepoStatistics;->numberOfLooseRefs:J

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", numberOfPackedRefs="

    .line 1333
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-wide v2, p0, Lorg/eclipse/jgit/internal/storage/file/GC$RepoStatistics;->numberOfPackedRefs:J

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", sizeOfLooseObjects="

    .line 1334
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-wide v2, p0, Lorg/eclipse/jgit/internal/storage/file/GC$RepoStatistics;->sizeOfLooseObjects:J

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", sizeOfPackedObjects="

    .line 1335
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-wide v2, p0, Lorg/eclipse/jgit/internal/storage/file/GC$RepoStatistics;->sizeOfPackedObjects:J

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", numberOfBitmaps="

    .line 1336
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-wide v2, p0, Lorg/eclipse/jgit/internal/storage/file/GC$RepoStatistics;->numberOfBitmaps:J

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 1337
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class org.eclipse.jgit.internal.storage.file.GC$$ExternalSyntheticLambda0 (org.eclipse.jgit.internal.storage.file.GC$$ExternalSyntheticLambda0)
.class public final synthetic Lorg/eclipse/jgit/internal/storage/file/GC$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/nio/file/DirectoryStream$Filter;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)Z
    .registers 2

    check-cast p1, Ljava/nio/file/Path;

    invoke-static {p1}, Lorg/eclipse/jgit/internal/storage/file/GC;->lambda$10(Ljava/nio/file/Path;)Z

    move-result p1

    return p1
.end method

###### Class org.eclipse.jgit.internal.storage.file.GC$$ExternalSyntheticLambda1 (org.eclipse.jgit.internal.storage.file.GC$$ExternalSyntheticLambda1)
.class public final synthetic Lorg/eclipse/jgit/internal/storage/file/GC$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic f$0:Lorg/eclipse/jgit/internal/storage/file/GC;


# direct methods
.method public synthetic constructor <init>(Lorg/eclipse/jgit/internal/storage/file/GC;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/GC$$ExternalSyntheticLambda1;->f$0:Lorg/eclipse/jgit/internal/storage/file/GC;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .registers 3

    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/GC$$ExternalSyntheticLambda1;->f$0:Lorg/eclipse/jgit/internal/storage/file/GC;

    check-cast p1, Ljava/nio/file/Path;

    invoke-static {v0, p1}, Lorg/eclipse/jgit/internal/storage/file/GC;->$r8$lambda$Ilsc2LSwgWjhh8knuNOGrDPguqs(Lorg/eclipse/jgit/internal/storage/file/GC;Ljava/nio/file/Path;)V

    return-void
.end method

###### Class org.eclipse.jgit.internal.storage.file.GC$$ExternalSyntheticLambda10 (org.eclipse.jgit.internal.storage.file.GC$$ExternalSyntheticLambda10)
.class public final synthetic Lorg/eclipse/jgit/internal/storage/file/GC$$ExternalSyntheticLambda10;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Predicate;


# instance fields
.field public final synthetic f$0:Lorg/eclipse/jgit/internal/storage/file/GC;

.field public final synthetic f$1:Ljava/time/Instant;


# direct methods
.method public synthetic constructor <init>(Lorg/eclipse/jgit/internal/storage/file/GC;Ljava/time/Instant;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/GC$$ExternalSyntheticLambda10;->f$0:Lorg/eclipse/jgit/internal/storage/file/GC;

    iput-object p2, p0, Lorg/eclipse/jgit/internal/storage/file/GC$$ExternalSyntheticLambda10;->f$1:Ljava/time/Instant;

    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .registers 4

    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/GC$$ExternalSyntheticLambda10;->f$0:Lorg/eclipse/jgit/internal/storage/file/GC;

    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/GC$$ExternalSyntheticLambda10;->f$1:Ljava/time/Instant;

    check-cast p1, Ljava/nio/file/Path;

    invoke-virtual {v0, v1, p1}, Lorg/eclipse/jgit/internal/storage/file/GC;->lambda$2$org-eclipse-jgit-internal-storage-file-GC(Ljava/time/Instant;Ljava/nio/file/Path;)Z

    move-result p1

    return p1
.end method

###### Class org.eclipse.jgit.internal.storage.file.GC$$ExternalSyntheticLambda2 (org.eclipse.jgit.internal.storage.file.GC$$ExternalSyntheticLambda2)
.class public final synthetic Lorg/eclipse/jgit/internal/storage/file/GC$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic f$0:Ljava/time/Instant;


# direct methods
.method public synthetic constructor <init>(Ljava/time/Instant;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/GC$$ExternalSyntheticLambda2;->f$0:Ljava/time/Instant;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .registers 3

    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/GC$$ExternalSyntheticLambda2;->f$0:Ljava/time/Instant;

    check-cast p1, Ljava/nio/file/Path;

    invoke-static {v0, p1}, Lorg/eclipse/jgit/internal/storage/file/GC;->lambda$8(Ljava/time/Instant;Ljava/nio/file/Path;)V

    return-void
.end method

###### Class org.eclipse.jgit.internal.storage.file.GC$$ExternalSyntheticLambda3 (org.eclipse.jgit.internal.storage.file.GC$$ExternalSyntheticLambda3)
.class public final synthetic Lorg/eclipse/jgit/internal/storage/file/GC$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/concurrent/Callable;


# instance fields
.field public final synthetic f$0:Lorg/eclipse/jgit/internal/storage/file/GC;

.field public final synthetic f$1:Lorg/eclipse/jgit/internal/storage/file/GcLog;


# direct methods
.method public synthetic constructor <init>(Lorg/eclipse/jgit/internal/storage/file/GC;Lorg/eclipse/jgit/internal/storage/file/GcLog;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/GC$$ExternalSyntheticLambda3;->f$0:Lorg/eclipse/jgit/internal/storage/file/GC;

    iput-object p2, p0, Lorg/eclipse/jgit/internal/storage/file/GC$$ExternalSyntheticLambda3;->f$1:Lorg/eclipse/jgit/internal/storage/file/GcLog;

    return-void
.end method


# virtual methods
.method public final call()Ljava/lang/Object;
    .registers 3

    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/GC$$ExternalSyntheticLambda3;->f$0:Lorg/eclipse/jgit/internal/storage/file/GC;

    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/GC$$ExternalSyntheticLambda3;->f$1:Lorg/eclipse/jgit/internal/storage/file/GcLog;

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/internal/storage/file/GC;->lambda$0$org-eclipse-jgit-internal-storage-file-GC(Lorg/eclipse/jgit/internal/storage/file/GcLog;)Ljava/util/Collection;

    move-result-object v0

    return-object v0
.end method

###### Class org.eclipse.jgit.internal.storage.file.GC$$ExternalSyntheticLambda4 (org.eclipse.jgit.internal.storage.file.GC$$ExternalSyntheticLambda4)
.class public final synthetic Lorg/eclipse/jgit/internal/storage/file/GC$$ExternalSyntheticLambda4;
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

    check-cast p1, Ljava/nio/file/Path;

    invoke-static {p1}, Lorg/eclipse/jgit/internal/storage/file/GC;->lambda$6(Ljava/nio/file/Path;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

###### Class org.eclipse.jgit.internal.storage.file.GC$$ExternalSyntheticLambda5 (org.eclipse.jgit.internal.storage.file.GC$$ExternalSyntheticLambda5)
.class public final synthetic Lorg/eclipse/jgit/internal/storage/file/GC$$ExternalSyntheticLambda5;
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

    check-cast p1, Ljava/lang/String;

    invoke-static {p1}, Lorg/eclipse/jgit/internal/storage/file/GC;->lambda$7(Ljava/lang/String;)Z

    move-result p1

    return p1
.end method

###### Class org.eclipse.jgit.internal.storage.file.GC$$ExternalSyntheticLambda6 (org.eclipse.jgit.internal.storage.file.GC$$ExternalSyntheticLambda6)
.class public final synthetic Lorg/eclipse/jgit/internal/storage/file/GC$$ExternalSyntheticLambda6;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Predicate;


# instance fields
.field public final synthetic f$0:Lorg/eclipse/jgit/internal/storage/file/GC;


# direct methods
.method public synthetic constructor <init>(Lorg/eclipse/jgit/internal/storage/file/GC;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/GC$$ExternalSyntheticLambda6;->f$0:Lorg/eclipse/jgit/internal/storage/file/GC;

    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .registers 3

    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/GC$$ExternalSyntheticLambda6;->f$0:Lorg/eclipse/jgit/internal/storage/file/GC;

    check-cast p1, Ljava/nio/file/Path;

    invoke-static {v0, p1}, Lorg/eclipse/jgit/internal/storage/file/GC;->$r8$lambda$zAQKFhp6PRKCdYVMnsudCam8SpA(Lorg/eclipse/jgit/internal/storage/file/GC;Ljava/nio/file/Path;)Z

    move-result p1

    return p1
.end method

###### Class org.eclipse.jgit.internal.storage.file.GC$$ExternalSyntheticLambda7 (org.eclipse.jgit.internal.storage.file.GC$$ExternalSyntheticLambda7)
.class public final synthetic Lorg/eclipse/jgit/internal/storage/file/GC$$ExternalSyntheticLambda7;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic f$0:Lorg/eclipse/jgit/internal/storage/file/GC;


# direct methods
.method public synthetic constructor <init>(Lorg/eclipse/jgit/internal/storage/file/GC;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/GC$$ExternalSyntheticLambda7;->f$0:Lorg/eclipse/jgit/internal/storage/file/GC;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .registers 3

    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/file/GC$$ExternalSyntheticLambda7;->f$0:Lorg/eclipse/jgit/internal/storage/file/GC;

    check-cast p1, Ljava/nio/file/Path;

    invoke-static {v0, p1}, Lorg/eclipse/jgit/internal/storage/file/GC;->$r8$lambda$3dQp3FMmtfwdjUcHxK2cWlr_nDk(Lorg/eclipse/jgit/internal/storage/file/GC;Ljava/nio/file/Path;)V

    return-void
.end method

###### Class org.eclipse.jgit.internal.storage.file.GC$$ExternalSyntheticLambda8 (org.eclipse.jgit.internal.storage.file.GC$$ExternalSyntheticLambda8)
.class public final synthetic Lorg/eclipse/jgit/internal/storage/file/GC$$ExternalSyntheticLambda8;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/Comparator;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 3

    check-cast p1, Lorg/eclipse/jgit/internal/storage/pack/PackExt;

    check-cast p2, Lorg/eclipse/jgit/internal/storage/pack/PackExt;

    invoke-static {p1, p2}, Lorg/eclipse/jgit/internal/storage/file/GC;->lambda$9(Lorg/eclipse/jgit/internal/storage/pack/PackExt;Lorg/eclipse/jgit/internal/storage/pack/PackExt;)I

    move-result p1

    return p1
.end method

###### Class org.eclipse.jgit.internal.storage.file.GC$$ExternalSyntheticLambda9 (org.eclipse.jgit.internal.storage.file.GC$$ExternalSyntheticLambda9)
.class public final synthetic Lorg/eclipse/jgit/internal/storage/file/GC$$ExternalSyntheticLambda9;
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

    invoke-static {p1}, Lorg/eclipse/jgit/internal/storage/file/GC;->lambda$11(Ljava/nio/file/Path;)Z

    move-result p1

    return p1
.end method
