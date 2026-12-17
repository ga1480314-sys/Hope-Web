###### Class org.eclipse.jgit.lib.Repository (org.eclipse.jgit.lib.Repository)
.class public abstract Lorg/eclipse/jgit/lib/Repository;
.super Ljava/lang/Object;
.source "Repository.java"

# interfaces
.implements Ljava/lang/AutoCloseable;


# static fields
.field static final synthetic $assertionsDisabled:Z

.field private static final FORBIDDEN_BRANCH_NAME_COMPONENTS:Ljava/util/regex/Pattern;

.field private static final LOG:Lorg/slf4j/Logger;

.field private static final globalListeners:Lorg/eclipse/jgit/events/ListenerList;


# instance fields
.field final closedAt:Ljava/util/concurrent/atomic/AtomicLong;

.field private final fs:Lorg/eclipse/jgit/util/FS;

.field private final gitDir:Ljava/io/File;

.field private final indexFile:Ljava/io/File;

.field private final initialBranch:Ljava/lang/String;

.field private final myListeners:Lorg/eclipse/jgit/events/ListenerList;

.field final useCnt:Ljava/util/concurrent/atomic/AtomicInteger;

.field private final workTree:Ljava/io/File;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 88
    const-class v0, Lorg/eclipse/jgit/lib/Repository;

    invoke-static {v0}, Lorg/slf4j/LoggerFactory;->getLogger(Ljava/lang/Class;)Lorg/slf4j/Logger;

    move-result-object v0

    sput-object v0, Lorg/eclipse/jgit/lib/Repository;->LOG:Lorg/slf4j/Logger;

    .line 89
    new-instance v0, Lorg/eclipse/jgit/events/ListenerList;

    invoke-direct {v0}, Lorg/eclipse/jgit/events/ListenerList;-><init>()V

    sput-object v0, Lorg/eclipse/jgit/lib/Repository;->globalListeners:Lorg/eclipse/jgit/events/ListenerList;

    const-string v0, "(^|/)(aux|com[1-9]|con|lpt[1-9]|nul|prn)(\\.[^/]*)?"

    const/4 v1, 0x2

    .line 98
    invoke-static {v0, v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;I)Ljava/util/regex/Pattern;

    move-result-object v0

    .line 97
    sput-object v0, Lorg/eclipse/jgit/lib/Repository;->FORBIDDEN_BRANCH_NAME_COMPONENTS:Ljava/util/regex/Pattern;

    return-void
.end method

.method protected constructor <init>(Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;)V
    .registers 4

    .line 138
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 112
    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>(I)V

    iput-object v0, p0, Lorg/eclipse/jgit/lib/Repository;->useCnt:Ljava/util/concurrent/atomic/AtomicInteger;

    .line 114
    new-instance v0, Ljava/util/concurrent/atomic/AtomicLong;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicLong;-><init>()V

    iput-object v0, p0, Lorg/eclipse/jgit/lib/Repository;->closedAt:Ljava/util/concurrent/atomic/AtomicLong;

    .line 122
    new-instance v0, Lorg/eclipse/jgit/events/ListenerList;

    invoke-direct {v0}, Lorg/eclipse/jgit/events/ListenerList;-><init>()V

    iput-object v0, p0, Lorg/eclipse/jgit/lib/Repository;->myListeners:Lorg/eclipse/jgit/events/ListenerList;

    .line 139
    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;->getGitDir()Ljava/io/File;

    move-result-object v0

    iput-object v0, p0, Lorg/eclipse/jgit/lib/Repository;->gitDir:Ljava/io/File;

    .line 140
    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;->getFS()Lorg/eclipse/jgit/util/FS;

    move-result-object v0

    iput-object v0, p0, Lorg/eclipse/jgit/lib/Repository;->fs:Lorg/eclipse/jgit/util/FS;

    .line 141
    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;->getWorkTree()Ljava/io/File;

    move-result-object v0

    iput-object v0, p0, Lorg/eclipse/jgit/lib/Repository;->workTree:Ljava/io/File;

    .line 142
    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;->getIndexFile()Ljava/io/File;

    move-result-object v0

    iput-object v0, p0, Lorg/eclipse/jgit/lib/Repository;->indexFile:Ljava/io/File;

    .line 143
    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;->getInitialBranch()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/lib/Repository;->initialBranch:Ljava/lang/String;

    return-void
.end method

.method public static getGlobalListenerList()Lorg/eclipse/jgit/events/ListenerList;
    .registers 1

    .line 108
    sget-object v0, Lorg/eclipse/jgit/lib/Repository;->globalListeners:Lorg/eclipse/jgit/events/ListenerList;

    return-object v0
.end method

.method private static isAllHex(Ljava/lang/String;I)Z
    .registers 3

    .line 823
    :goto_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-lt p1, v0, :cond_8

    const/4 p0, 0x1

    return p0

    :cond_8
    add-int/lit8 v0, p1, 0x1

    .line 824
    invoke-virtual {p0, p1}, Ljava/lang/String;->charAt(I)C

    move-result p1

    invoke-static {p1}, Lorg/eclipse/jgit/lib/Repository;->isHex(C)Z

    move-result p1

    if-nez p1, :cond_16

    const/4 p0, 0x0

    return p0

    :cond_16
    move p1, v0

    goto :goto_0
.end method

.method private static isHex(C)Z
    .registers 2

    const/16 v0, 0x30

    if-gt v0, p0, :cond_8

    const/16 v0, 0x39

    if-le p0, v0, :cond_19

    :cond_8
    const/16 v0, 0x61

    if-gt v0, p0, :cond_10

    const/16 v0, 0x66

    if-le p0, v0, :cond_19

    :cond_10
    const/16 v0, 0x41

    if-gt v0, p0, :cond_1b

    const/16 v0, 0x46

    if-le p0, v0, :cond_19

    goto :goto_1b

    :cond_19
    const/4 p0, 0x1

    return p0

    :cond_1b
    :goto_1b
    const/4 p0, 0x0

    return p0
.end method

.method public static isValidRefName(Ljava/lang/String;)Z
    .registers 10

    .line 1371
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    return v1

    :cond_8
    const-string v2, ".lock"

    .line 1375
    invoke-virtual {p0, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_11

    return v1

    .line 1382
    :cond_11
    :try_start_11
    invoke-static {}, Lorg/eclipse/jgit/util/SystemReader;->getInstance()Lorg/eclipse/jgit/util/SystemReader;

    move-result-object v2

    invoke-virtual {v2, p0}, Lorg/eclipse/jgit/util/SystemReader;->checkPath(Ljava/lang/String;)V
    :try_end_18
    .catch Lorg/eclipse/jgit/errors/CorruptObjectException; {:try_start_11 .. :try_end_18} :catch_7a

    const/4 v2, 0x1

    move v3, v1

    move v5, v3

    move v4, v2

    :goto_1c
    if-lt v3, v0, :cond_22

    if-le v4, v2, :cond_21

    return v2

    :cond_21
    return v1

    .line 1390
    :cond_22
    invoke-virtual {p0, v3}, Ljava/lang/String;->charAt(I)C

    move-result v6

    const/16 v7, 0x20

    if-gt v6, v7, :cond_2b

    return v1

    :cond_2b
    const/16 v7, 0x2a

    if-eq v6, v7, :cond_7a

    const/16 v7, 0x3a

    if-eq v6, v7, :cond_7a

    const/16 v7, 0x3f

    if-eq v6, v7, :cond_7a

    const/16 v7, 0x5e

    if-eq v6, v7, :cond_7a

    const/16 v7, 0x7b

    if-eq v6, v7, :cond_71

    const/16 v7, 0x2e

    const/16 v8, 0x2f

    if-eq v6, v7, :cond_66

    if-eq v6, v8, :cond_58

    const/16 v5, 0x5b

    if-eq v6, v5, :cond_7a

    const/16 v5, 0x5c

    if-eq v6, v5, :cond_7a

    const/16 v5, 0x7e

    if-eq v6, v5, :cond_7a

    const/16 v5, 0x7f

    if-eq v6, v5, :cond_7a

    goto :goto_76

    :cond_58
    if-eqz v3, :cond_65

    add-int/lit8 v7, v0, -0x1

    if-ne v3, v7, :cond_5f

    goto :goto_65

    :cond_5f
    if-ne v5, v8, :cond_62

    return v1

    :cond_62
    add-int/lit8 v4, v4, 0x1

    goto :goto_76

    :cond_65
    :goto_65
    return v1

    :cond_66
    if-eqz v5, :cond_70

    if-eq v5, v7, :cond_70

    if-eq v5, v8, :cond_70

    add-int/lit8 v5, v0, -0x1

    if-ne v3, v5, :cond_76

    :cond_70
    return v1

    :cond_71
    const/16 v7, 0x40

    if-ne v5, v7, :cond_76

    return v1

    :cond_76
    :goto_76
    add-int/lit8 v3, v3, 0x1

    move v5, v6

    goto :goto_1c

    :catch_7a
    :cond_7a
    return v1
.end method

.method public static normalizeBranchName(Ljava/lang/String;)Ljava/lang/String;
    .registers 10

    const-string v0, ""

    if-eqz p0, :cond_b6

    .line 1446
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_c

    goto/16 :goto_b6

    .line 1449
    :cond_c
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    const-string v1, "refs/heads/"

    .line 1450
    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1a

    move-object v1, p0

    goto :goto_27

    .line 1451
    :cond_1a
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 1452
    :goto_27
    invoke-static {v1}, Lorg/eclipse/jgit/lib/Repository;->isValidRefName(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2e

    return-object p0

    :cond_2e
    const-string v1, "(?:\\h|\\v)+"

    const-string v2, "_"

    .line 1457
    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 1458
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 1460
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    const/16 v3, 0x2f

    const/4 v4, 0x0

    move v5, v3

    :goto_43
    if-lt v4, v2, :cond_64

    .line 1508
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v1, "[/_.-]+$"

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->replaceFirst(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "\\.lock($|/)"

    const-string v1, "_lock$1"

    .line 1509
    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 1510
    sget-object v0, Lorg/eclipse/jgit/lib/Repository;->FORBIDDEN_BRANCH_NAME_COMPONENTS:Ljava/util/regex/Pattern;

    invoke-virtual {v0, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    const-string v0, "$1+$2$3"

    .line 1511
    invoke-virtual {p0, v0}, Ljava/util/regex/Matcher;->replaceAll(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 1461
    :cond_64
    invoke-virtual {p0, v4}, Ljava/lang/String;->charAt(I)C

    move-result v6

    const/16 v7, 0x20

    if-lt v6, v7, :cond_b3

    const/16 v7, 0x7f

    if-ne v6, v7, :cond_71

    goto :goto_b3

    :cond_71
    const/16 v7, 0x22

    const/16 v8, 0x2d

    if-eq v6, v7, :cond_9b

    const/16 v7, 0x2a

    if-eq v6, v7, :cond_9b

    const/16 v7, 0x3a

    if-eq v6, v7, :cond_9b

    const/16 v7, 0x3c

    if-eq v6, v7, :cond_9b

    const/16 v7, 0x5e

    if-eq v6, v7, :cond_9b

    const/16 v7, 0x7c

    if-eq v6, v7, :cond_9b

    const/16 v7, 0x7e

    if-eq v6, v7, :cond_9b

    const/16 v7, 0x5b

    if-eq v6, v7, :cond_9b

    const/16 v7, 0x5c

    if-eq v6, v7, :cond_9b

    packed-switch v6, :pswitch_data_b8

    goto :goto_9c

    :cond_9b
    :pswitch_9b
    move v6, v8

    :goto_9c
    const/16 v7, 0x5f

    if-eq v6, v7, :cond_aa

    packed-switch v6, :pswitch_data_c2

    move v5, v6

    goto :goto_b0

    :pswitch_a5
    if-ne v5, v3, :cond_a8

    goto :goto_b3

    :cond_a8
    move v5, v3

    goto :goto_b0

    :cond_aa
    :pswitch_aa
    if-eq v5, v3, :cond_b3

    if-ne v5, v8, :cond_af

    goto :goto_b3

    :cond_af
    move v5, v8

    .line 1505
    :goto_b0
    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_b3
    :goto_b3
    add-int/lit8 v4, v4, 0x1

    goto :goto_43

    :cond_b6
    :goto_b6
    return-object v0

    nop

    :pswitch_data_b8
    .packed-switch 0x3e
        :pswitch_9b
        :pswitch_9b
        :pswitch_9b
    .end packed-switch

    :pswitch_data_c2
    .packed-switch 0x2d
        :pswitch_aa
        :pswitch_aa
        :pswitch_a5
    .end packed-switch
.end method

.method private parseSimple(Lorg/eclipse/jgit/revwalk/RevWalk;Ljava/lang/String;)Lorg/eclipse/jgit/revwalk/RevObject;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .annotation runtime Lorg/eclipse/jgit/annotations/Nullable;
    .end annotation

    .line 832
    invoke-direct {p0, p2}, Lorg/eclipse/jgit/lib/Repository;->resolveSimple(Ljava/lang/String;)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p2

    if-eqz p2, :cond_b

    .line 833
    invoke-virtual {p1, p2}, Lorg/eclipse/jgit/revwalk/RevWalk;->parseAny(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/revwalk/RevObject;

    move-result-object p1

    goto :goto_c

    :cond_b
    const/4 p1, 0x0

    :goto_c
    return-object p1
.end method

.method private readCommitMsgFile(Ljava/lang/String;)Ljava/lang/String;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .annotation runtime Lorg/eclipse/jgit/annotations/Nullable;
    .end annotation

    .line 1952
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/Repository;->isBare()Z

    move-result v0

    if-nez v0, :cond_28

    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/Repository;->getDirectory()Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_28

    .line 1955
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/Repository;->getDirectory()Ljava/io/File;

    move-result-object v1

    invoke-direct {v0, v1, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 1957
    :try_start_15
    invoke-static {v0}, Lorg/eclipse/jgit/util/IO;->readFully(Ljava/io/File;)[B

    move-result-object p1

    invoke-static {p1}, Lorg/eclipse/jgit/util/RawParseUtils;->decode([B)Ljava/lang/String;

    move-result-object p1
    :try_end_1d
    .catch Ljava/io/FileNotFoundException; {:try_start_15 .. :try_end_1d} :catch_1e

    return-object p1

    :catch_1e
    move-exception p1

    .line 1959
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_27

    const/4 p1, 0x0

    return-object p1

    .line 1960
    :cond_27
    throw p1

    .line 1953
    :cond_28
    new-instance p1, Lorg/eclipse/jgit/errors/NoWorkTreeException;

    invoke-direct {p1}, Lorg/eclipse/jgit/errors/NoWorkTreeException;-><init>()V

    throw p1
.end method

.method private readGitDirectoryFile(Ljava/lang/String;)[B
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1986
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/Repository;->getDirectory()Ljava/io/File;

    move-result-object v1

    invoke-direct {v0, v1, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const/4 p1, 0x0

    .line 1988
    :try_start_a
    invoke-static {v0}, Lorg/eclipse/jgit/util/IO;->readFully(Ljava/io/File;)[B

    move-result-object v1

    .line 1989
    array-length v0, v1
    :try_end_f
    .catch Ljava/io/FileNotFoundException; {:try_start_a .. :try_end_f} :catch_13

    if-lez v0, :cond_12

    move-object p1, v1

    :cond_12
    return-object p1

    :catch_13
    move-exception v1

    .line 1991
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_1b

    return-object p1

    .line 1992
    :cond_1b
    throw v1
.end method

.method private resolve(Lorg/eclipse/jgit/revwalk/RevWalk;Ljava/lang/String;)Ljava/lang/Object;
    .registers 19
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .annotation runtime Lorg/eclipse/jgit/annotations/Nullable;
    .end annotation

    move-object/from16 v1, p0

    move-object/from16 v0, p1

    move-object/from16 v2, p2

    .line 512
    invoke-virtual/range {p2 .. p2}, Ljava/lang/String;->toCharArray()[C

    move-result-object v3

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v7, v4

    move-object v8, v7

    move v6, v5

    move v9, v6

    .line 516
    :goto_10
    array-length v10, v3

    const-string v11, "x/"

    const/4 v12, 0x1

    if-lt v6, v10, :cond_5e

    if-eqz v7, :cond_1d

    .line 801
    invoke-virtual {v7}, Lorg/eclipse/jgit/revwalk/RevObject;->copy()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v0

    return-object v0

    :cond_1d
    if-eqz v8, :cond_20

    return-object v8

    .line 804
    :cond_20
    invoke-virtual/range {p2 .. p2}, Ljava/lang/String;->length()I

    move-result v0

    if-ne v9, v0, :cond_27

    return-object v4

    .line 806
    :cond_27
    invoke-virtual {v2, v9}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    .line 807
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lorg/eclipse/jgit/lib/Repository;->isValidRefName(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_4a

    .line 811
    invoke-virtual {v1, v0}, Lorg/eclipse/jgit/lib/Repository;->findRef(Ljava/lang/String;)Lorg/eclipse/jgit/lib/Ref;

    move-result-object v2

    if-eqz v2, :cond_45

    return-object v0

    .line 813
    :cond_45
    invoke-direct {v1, v0}, Lorg/eclipse/jgit/lib/Repository;->resolveSimple(Ljava/lang/String;)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v0

    return-object v0

    .line 808
    :cond_4a
    new-instance v3, Lorg/eclipse/jgit/errors/RevisionSyntaxException;

    .line 809
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v4

    iget-object v4, v4, Lorg/eclipse/jgit/internal/JGitText;->invalidRefName:Ljava/lang/String;

    new-array v6, v12, [Ljava/lang/Object;

    aput-object v0, v6, v5

    invoke-static {v4, v6}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 808
    invoke-direct {v3, v0, v2}, Lorg/eclipse/jgit/errors/RevisionSyntaxException;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    throw v3

    .line 517
    :cond_5e
    aget-char v10, v3, v6

    const/16 v13, 0x3a

    const-string v14, "HEAD"

    if-eq v10, v13, :cond_35f

    const/16 v13, 0x40

    const/16 v15, 0x7b

    if-eq v10, v13, :cond_1fe

    const/16 v11, 0x5e

    const-string v13, "commit"

    if-eq v10, v11, :cond_f0

    const/16 v11, 0x7e

    if-eq v10, v11, :cond_80

    if-nez v7, :cond_7a

    goto/16 :goto_335

    .line 797
    :cond_7a
    new-instance v0, Lorg/eclipse/jgit/errors/RevisionSyntaxException;

    invoke-direct {v0, v2}, Lorg/eclipse/jgit/errors/RevisionSyntaxException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_80
    if-nez v7, :cond_93

    if-nez v8, :cond_8b

    if-nez v9, :cond_fc

    .line 630
    new-instance v8, Ljava/lang/String;

    invoke-direct {v8, v3, v9, v6}, Ljava/lang/String;-><init>([CII)V

    .line 635
    :cond_8b
    invoke-direct {v1, v0, v8}, Lorg/eclipse/jgit/lib/Repository;->parseSimple(Lorg/eclipse/jgit/revwalk/RevWalk;Ljava/lang/String;)Lorg/eclipse/jgit/revwalk/RevObject;

    move-result-object v7

    if-nez v7, :cond_92

    return-object v4

    :cond_92
    move-object v8, v4

    .line 640
    :cond_93
    invoke-virtual {v0, v7}, Lorg/eclipse/jgit/revwalk/RevWalk;->peel(Lorg/eclipse/jgit/revwalk/RevObject;)Lorg/eclipse/jgit/revwalk/RevObject;

    move-result-object v7

    .line 641
    instance-of v9, v7, Lorg/eclipse/jgit/revwalk/RevCommit;

    if-eqz v9, :cond_ea

    add-int/lit8 v9, v6, 0x1

    move v10, v9

    .line 645
    :goto_9e
    array-length v11, v3

    if-lt v10, v11, :cond_a2

    goto :goto_aa

    .line 646
    :cond_a2
    aget-char v11, v3, v10

    invoke-static {v11}, Ljava/lang/Character;->isDigit(C)Z

    move-result v11

    if-nez v11, :cond_e7

    :goto_aa
    sub-int v6, v10, v6

    if-le v6, v12, :cond_cb

    .line 651
    new-instance v11, Ljava/lang/String;

    add-int/lit8 v6, v6, -0x1

    invoke-direct {v11, v3, v9, v6}, Ljava/lang/String;-><init>([CII)V

    .line 653
    :try_start_b5
    invoke-static {v11}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v6
    :try_end_b9
    .catch Ljava/lang/NumberFormatException; {:try_start_b5 .. :try_end_b9} :catch_ba

    goto :goto_cc

    :catch_ba
    move-exception v0

    move-object v3, v0

    .line 655
    new-instance v0, Lorg/eclipse/jgit/errors/RevisionSyntaxException;

    .line 656
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v4

    iget-object v4, v4, Lorg/eclipse/jgit/internal/JGitText;->invalidAncestryLength:Ljava/lang/String;

    .line 655
    invoke-direct {v0, v4, v2}, Lorg/eclipse/jgit/errors/RevisionSyntaxException;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 657
    invoke-virtual {v0, v3}, Lorg/eclipse/jgit/errors/RevisionSyntaxException;->initCause(Ljava/lang/Throwable;)Ljava/lang/Throwable;

    .line 658
    throw v0

    :cond_cb
    move v6, v12

    :goto_cc
    if-gtz v6, :cond_cf

    goto :goto_d8

    .line 663
    :cond_cf
    check-cast v7, Lorg/eclipse/jgit/revwalk/RevCommit;

    .line 664
    invoke-virtual {v7}, Lorg/eclipse/jgit/revwalk/RevCommit;->getParentCount()I

    move-result v9

    if-nez v9, :cond_dd

    move-object v7, v4

    :goto_d8
    add-int/lit8 v6, v10, -0x1

    move v9, v10

    goto/16 :goto_335

    .line 668
    :cond_dd
    invoke-virtual {v7, v5}, Lorg/eclipse/jgit/revwalk/RevCommit;->getParent(I)Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object v7

    .line 669
    invoke-virtual {v0, v7}, Lorg/eclipse/jgit/revwalk/RevWalk;->parseHeaders(Lorg/eclipse/jgit/revwalk/RevObject;)V

    add-int/lit8 v6, v6, -0x1

    goto :goto_cc

    :cond_e7
    add-int/lit8 v10, v10, 0x1

    goto :goto_9e

    .line 642
    :cond_ea
    new-instance v0, Lorg/eclipse/jgit/errors/IncorrectObjectTypeException;

    invoke-direct {v0, v7, v13}, Lorg/eclipse/jgit/errors/IncorrectObjectTypeException;-><init>(Lorg/eclipse/jgit/lib/ObjectId;Ljava/lang/String;)V

    throw v0

    :cond_f0
    if-nez v7, :cond_108

    if-nez v8, :cond_100

    if-nez v9, :cond_fc

    .line 522
    new-instance v8, Ljava/lang/String;

    invoke-direct {v8, v3, v9, v6}, Ljava/lang/String;-><init>([CII)V

    goto :goto_100

    :cond_fc
    :goto_fc
    add-int/lit8 v9, v6, 0x1

    goto/16 :goto_335

    .line 527
    :cond_100
    :goto_100
    invoke-direct {v1, v0, v8}, Lorg/eclipse/jgit/lib/Repository;->parseSimple(Lorg/eclipse/jgit/revwalk/RevWalk;Ljava/lang/String;)Lorg/eclipse/jgit/revwalk/RevObject;

    move-result-object v7

    if-nez v7, :cond_107

    return-object v4

    :cond_107
    move-object v8, v4

    :cond_108
    add-int/lit8 v9, v6, 0x1

    .line 532
    array-length v10, v3

    if-ge v9, v10, :cond_1df

    .line 533
    aget-char v10, v3, v9

    if-eq v10, v15, :cond_179

    packed-switch v10, :pswitch_data_3a2

    .line 601
    invoke-virtual {v0, v7}, Lorg/eclipse/jgit/revwalk/RevWalk;->peel(Lorg/eclipse/jgit/revwalk/RevObject;)Lorg/eclipse/jgit/revwalk/RevObject;

    move-result-object v7

    .line 602
    instance-of v9, v7, Lorg/eclipse/jgit/revwalk/RevCommit;

    if-eqz v9, :cond_12b

    .line 603
    check-cast v7, Lorg/eclipse/jgit/revwalk/RevCommit;

    .line 604
    invoke-virtual {v7}, Lorg/eclipse/jgit/revwalk/RevCommit;->getParentCount()I

    move-result v9

    if-nez v9, :cond_126

    goto/16 :goto_1ef

    .line 607
    :cond_126
    invoke-virtual {v7, v5}, Lorg/eclipse/jgit/revwalk/RevCommit;->getParent(I)Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object v7

    goto :goto_fc

    .line 609
    :cond_12b
    new-instance v0, Lorg/eclipse/jgit/errors/IncorrectObjectTypeException;

    invoke-direct {v0, v7, v13}, Lorg/eclipse/jgit/errors/IncorrectObjectTypeException;-><init>(Lorg/eclipse/jgit/lib/ObjectId;Ljava/lang/String;)V

    throw v0

    .line 545
    :pswitch_131
    invoke-virtual {v0, v7}, Lorg/eclipse/jgit/revwalk/RevWalk;->parseCommit(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object v10

    move v7, v9

    .line 546
    :goto_136
    array-length v11, v3

    if-lt v7, v11, :cond_13a

    goto :goto_142

    .line 547
    :cond_13a
    aget-char v11, v3, v7

    invoke-static {v11}, Ljava/lang/Character;->isDigit(C)Z

    move-result v11

    if-nez v11, :cond_176

    .line 550
    :goto_142
    new-instance v11, Ljava/lang/String;

    sub-int v6, v7, v6

    sub-int/2addr v6, v12

    invoke-direct {v11, v3, v9, v6}, Ljava/lang/String;-><init>([CII)V

    .line 554
    :try_start_14a
    invoke-static {v11}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v6
    :try_end_14e
    .catch Ljava/lang/NumberFormatException; {:try_start_14a .. :try_end_14e} :catch_165

    if-eqz v6, :cond_161

    .line 563
    move-object v9, v10

    check-cast v9, Lorg/eclipse/jgit/revwalk/RevCommit;

    .line 564
    invoke-virtual {v10}, Lorg/eclipse/jgit/revwalk/RevCommit;->getParentCount()I

    move-result v9

    if-le v6, v9, :cond_15b

    move-object v10, v4

    goto :goto_161

    :cond_15b
    add-int/lit8 v6, v6, -0x1

    .line 567
    invoke-virtual {v10, v6}, Lorg/eclipse/jgit/revwalk/RevCommit;->getParent(I)Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object v10

    :cond_161
    :goto_161
    add-int/lit8 v6, v7, -0x1

    move-object v7, v10

    goto :goto_fc

    :catch_165
    move-exception v0

    move-object v3, v0

    .line 556
    new-instance v0, Lorg/eclipse/jgit/errors/RevisionSyntaxException;

    .line 557
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v4

    iget-object v4, v4, Lorg/eclipse/jgit/internal/JGitText;->invalidCommitParentNumber:Ljava/lang/String;

    .line 556
    invoke-direct {v0, v4, v2}, Lorg/eclipse/jgit/errors/RevisionSyntaxException;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 559
    invoke-virtual {v0, v3}, Lorg/eclipse/jgit/errors/RevisionSyntaxException;->initCause(Ljava/lang/Throwable;)Ljava/lang/Throwable;

    .line 560
    throw v0

    :cond_176
    add-int/lit8 v7, v7, 0x1

    goto :goto_136

    :cond_179
    add-int/lit8 v9, v6, 0x2

    move v10, v9

    .line 575
    :goto_17c
    array-length v11, v3

    if-lt v10, v11, :cond_181

    move-object v11, v4

    goto :goto_190

    .line 576
    :cond_181
    aget-char v11, v3, v10

    const/16 v14, 0x7d

    if-ne v11, v14, :cond_1dc

    .line 577
    new-instance v11, Ljava/lang/String;

    sub-int v6, v10, v6

    add-int/lit8 v6, v6, -0x2

    invoke-direct {v11, v3, v9, v6}, Ljava/lang/String;-><init>([CII)V

    :goto_190
    if-eqz v11, :cond_1d6

    const-string v6, "tree"

    .line 583
    invoke-virtual {v11, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_19f

    .line 584
    invoke-virtual {v0, v7}, Lorg/eclipse/jgit/revwalk/RevWalk;->parseTree(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/revwalk/RevTree;

    move-result-object v6

    goto :goto_1cc

    .line 585
    :cond_19f
    invoke-virtual {v11, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_1aa

    .line 586
    invoke-virtual {v0, v7}, Lorg/eclipse/jgit/revwalk/RevWalk;->parseCommit(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object v6

    goto :goto_1cc

    :cond_1aa
    const-string v6, "blob"

    .line 587
    invoke-virtual {v11, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_1c2

    .line 588
    invoke-virtual {v0, v7}, Lorg/eclipse/jgit/revwalk/RevWalk;->peel(Lorg/eclipse/jgit/revwalk/RevObject;)Lorg/eclipse/jgit/revwalk/RevObject;

    move-result-object v7

    .line 589
    instance-of v9, v7, Lorg/eclipse/jgit/revwalk/RevBlob;

    if-eqz v9, :cond_1bc

    move-object v6, v7

    goto :goto_1cc

    .line 590
    :cond_1bc
    new-instance v0, Lorg/eclipse/jgit/errors/IncorrectObjectTypeException;

    invoke-direct {v0, v7, v6}, Lorg/eclipse/jgit/errors/IncorrectObjectTypeException;-><init>(Lorg/eclipse/jgit/lib/ObjectId;Ljava/lang/String;)V

    throw v0

    .line 592
    :cond_1c2
    invoke-virtual {v11}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_1d0

    .line 593
    invoke-virtual {v0, v7}, Lorg/eclipse/jgit/revwalk/RevWalk;->peel(Lorg/eclipse/jgit/revwalk/RevObject;)Lorg/eclipse/jgit/revwalk/RevObject;

    move-result-object v6

    :goto_1cc
    move-object v7, v6

    move v6, v10

    goto/16 :goto_fc

    .line 595
    :cond_1d0
    new-instance v0, Lorg/eclipse/jgit/errors/RevisionSyntaxException;

    invoke-direct {v0, v2}, Lorg/eclipse/jgit/errors/RevisionSyntaxException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 597
    :cond_1d6
    new-instance v0, Lorg/eclipse/jgit/errors/RevisionSyntaxException;

    invoke-direct {v0, v2}, Lorg/eclipse/jgit/errors/RevisionSyntaxException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1dc
    add-int/lit8 v10, v10, 0x1

    goto :goto_17c

    .line 613
    :cond_1df
    invoke-virtual {v0, v7}, Lorg/eclipse/jgit/revwalk/RevWalk;->peel(Lorg/eclipse/jgit/revwalk/RevObject;)Lorg/eclipse/jgit/revwalk/RevObject;

    move-result-object v7

    .line 614
    instance-of v9, v7, Lorg/eclipse/jgit/revwalk/RevCommit;

    if-eqz v9, :cond_1f8

    .line 615
    check-cast v7, Lorg/eclipse/jgit/revwalk/RevCommit;

    .line 616
    invoke-virtual {v7}, Lorg/eclipse/jgit/revwalk/RevCommit;->getParentCount()I

    move-result v9

    if-nez v9, :cond_1f2

    :goto_1ef
    move-object v7, v4

    goto/16 :goto_fc

    .line 619
    :cond_1f2
    invoke-virtual {v7, v5}, Lorg/eclipse/jgit/revwalk/RevCommit;->getParent(I)Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object v7

    goto/16 :goto_fc

    .line 621
    :cond_1f8
    new-instance v0, Lorg/eclipse/jgit/errors/IncorrectObjectTypeException;

    invoke-direct {v0, v7, v13}, Lorg/eclipse/jgit/errors/IncorrectObjectTypeException;-><init>(Lorg/eclipse/jgit/lib/ObjectId;Ljava/lang/String;)V

    throw v0

    :cond_1fe
    if-nez v7, :cond_359

    add-int/lit8 v10, v6, 0x1

    .line 679
    array-length v13, v3

    if-ne v10, v13, :cond_207

    goto/16 :goto_335

    .line 681
    :cond_207
    array-length v13, v3

    if-ge v10, v13, :cond_210

    aget-char v10, v3, v10

    if-eq v10, v15, :cond_210

    goto/16 :goto_335

    :cond_210
    add-int/lit8 v10, v6, 0x2

    move v13, v10

    .line 685
    :goto_213
    array-length v15, v3

    if-lt v13, v15, :cond_218

    move-object v5, v4

    goto :goto_227

    .line 686
    :cond_218
    aget-char v15, v3, v13

    const/16 v5, 0x7d

    if-ne v15, v5, :cond_354

    .line 687
    new-instance v5, Ljava/lang/String;

    sub-int v15, v13, v6

    add-int/lit8 v15, v15, -0x2

    invoke-direct {v5, v3, v10, v15}, Ljava/lang/String;-><init>([CII)V

    :goto_227
    if-eqz v5, :cond_34e

    const-string v10, "upstream"

    .line 692
    invoke-virtual {v5, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_2d4

    if-nez v8, :cond_238

    .line 694
    new-instance v8, Ljava/lang/String;

    invoke-direct {v8, v3, v9, v6}, Ljava/lang/String;-><init>([CII)V

    .line 695
    :cond_238
    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_23f

    goto :goto_240

    :cond_23f
    move-object v14, v8

    .line 699
    :goto_240
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lorg/eclipse/jgit/lib/Repository;->isValidRefName(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_2bf

    .line 704
    invoke-virtual {v1, v14}, Lorg/eclipse/jgit/lib/Repository;->findRef(Ljava/lang/String;)Lorg/eclipse/jgit/lib/Ref;

    move-result-object v5

    if-nez v5, :cond_25a

    return-object v4

    .line 708
    :cond_25a
    invoke-interface {v5}, Lorg/eclipse/jgit/lib/Ref;->isSymbolic()Z

    move-result v6

    if-eqz v6, :cond_264

    .line 709
    invoke-interface {v5}, Lorg/eclipse/jgit/lib/Ref;->getLeaf()Lorg/eclipse/jgit/lib/Ref;

    move-result-object v5

    .line 710
    :cond_264
    invoke-interface {v5}, Lorg/eclipse/jgit/lib/Ref;->getName()Ljava/lang/String;

    move-result-object v6

    .line 714
    :try_start_268
    new-instance v8, Lorg/eclipse/jgit/transport/RemoteConfig;

    invoke-virtual/range {p0 .. p0}, Lorg/eclipse/jgit/lib/Repository;->getConfig()Lorg/eclipse/jgit/lib/StoredConfig;

    move-result-object v10

    const-string v11, "origin"

    invoke-direct {v8, v10, v11}, Lorg/eclipse/jgit/transport/RemoteConfig;-><init>(Lorg/eclipse/jgit/lib/Config;Ljava/lang/String;)V
    :try_end_273
    .catch Ljava/net/URISyntaxException; {:try_start_268 .. :try_end_273} :catch_2b5

    .line 722
    invoke-virtual/range {p0 .. p0}, Lorg/eclipse/jgit/lib/Repository;->getConfig()Lorg/eclipse/jgit/lib/StoredConfig;

    move-result-object v10

    .line 725
    invoke-interface {v5}, Lorg/eclipse/jgit/lib/Ref;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lorg/eclipse/jgit/lib/Repository;->shortenRefName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v11, "merge"

    const-string v14, "branch"

    .line 723
    invoke-virtual {v10, v14, v5, v11}, Lorg/eclipse/jgit/lib/StoredConfig;->getString(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 728
    invoke-virtual {v8}, Lorg/eclipse/jgit/transport/RemoteConfig;->getFetchRefSpecs()Ljava/util/List;

    move-result-object v8

    .line 729
    invoke-interface {v8}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :cond_28f
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-nez v10, :cond_296

    goto :goto_2aa

    :cond_296
    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lorg/eclipse/jgit/transport/RefSpec;

    .line 730
    invoke-virtual {v10, v5}, Lorg/eclipse/jgit/transport/RefSpec;->matchSource(Ljava/lang/String;)Z

    move-result v11

    if-eqz v11, :cond_28f

    .line 732
    invoke-virtual {v10, v5}, Lorg/eclipse/jgit/transport/RefSpec;->expandFromSource(Ljava/lang/String;)Lorg/eclipse/jgit/transport/RefSpec;

    move-result-object v5

    .line 733
    invoke-virtual {v5}, Lorg/eclipse/jgit/transport/RefSpec;->getDestination()Ljava/lang/String;

    move-result-object v6

    :goto_2aa
    if-eqz v6, :cond_2af

    move-object v8, v6

    goto/16 :goto_334

    .line 738
    :cond_2af
    new-instance v0, Lorg/eclipse/jgit/errors/RevisionSyntaxException;

    invoke-direct {v0, v2}, Lorg/eclipse/jgit/errors/RevisionSyntaxException;-><init>(Ljava/lang/String;)V

    throw v0

    :catch_2b5
    move-exception v0

    .line 717
    new-instance v3, Lorg/eclipse/jgit/errors/RevisionSyntaxException;

    invoke-direct {v3, v2}, Lorg/eclipse/jgit/errors/RevisionSyntaxException;-><init>(Ljava/lang/String;)V

    .line 719
    invoke-virtual {v3, v0}, Lorg/eclipse/jgit/errors/RevisionSyntaxException;->initCause(Ljava/lang/Throwable;)Ljava/lang/Throwable;

    .line 720
    throw v3

    .line 700
    :cond_2bf
    new-instance v0, Lorg/eclipse/jgit/errors/RevisionSyntaxException;

    .line 701
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v3

    iget-object v3, v3, Lorg/eclipse/jgit/internal/JGitText;->invalidRefName:Ljava/lang/String;

    new-array v4, v12, [Ljava/lang/Object;

    const/4 v5, 0x0

    aput-object v14, v4, v5

    invoke-static {v3, v4}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    .line 700
    invoke-direct {v0, v3, v2}, Lorg/eclipse/jgit/errors/RevisionSyntaxException;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    throw v0

    :cond_2d4
    const-string v10, "^-\\d+$"

    .line 739
    invoke-virtual {v5, v10}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_2fb

    if-nez v8, :cond_2f5

    .line 744
    invoke-static {v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v5

    neg-int v5, v5

    .line 743
    invoke-direct {v1, v5}, Lorg/eclipse/jgit/lib/Repository;->resolveReflogCheckout(I)Ljava/lang/String;

    move-result-object v5

    .line 745
    invoke-static {v5}, Lorg/eclipse/jgit/lib/ObjectId;->isId(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_2f3

    .line 746
    invoke-direct {v1, v0, v5}, Lorg/eclipse/jgit/lib/Repository;->parseSimple(Lorg/eclipse/jgit/revwalk/RevWalk;Ljava/lang/String;)Lorg/eclipse/jgit/revwalk/RevObject;

    move-result-object v5

    :goto_2f1
    move-object v7, v5

    goto :goto_334

    :cond_2f3
    move-object v8, v5

    goto :goto_334

    .line 741
    :cond_2f5
    new-instance v0, Lorg/eclipse/jgit/errors/RevisionSyntaxException;

    invoke-direct {v0, v2}, Lorg/eclipse/jgit/errors/RevisionSyntaxException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2fb
    if-nez v8, :cond_302

    .line 752
    new-instance v8, Ljava/lang/String;

    invoke-direct {v8, v3, v9, v6}, Ljava/lang/String;-><init>([CII)V

    .line 753
    :cond_302
    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_309

    goto :goto_30a

    :cond_309
    move-object v14, v8

    .line 755
    :goto_30a
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lorg/eclipse/jgit/lib/Repository;->isValidRefName(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_339

    .line 760
    invoke-virtual {v1, v14}, Lorg/eclipse/jgit/lib/Repository;->findRef(Ljava/lang/String;)Lorg/eclipse/jgit/lib/Ref;

    move-result-object v6

    if-nez v6, :cond_324

    return-object v4

    .line 766
    :cond_324
    invoke-interface {v6}, Lorg/eclipse/jgit/lib/Ref;->isSymbolic()Z

    move-result v7

    if-eqz v7, :cond_32e

    .line 767
    invoke-interface {v6}, Lorg/eclipse/jgit/lib/Ref;->getLeaf()Lorg/eclipse/jgit/lib/Ref;

    move-result-object v6

    .line 768
    :cond_32e
    invoke-direct {v1, v0, v6, v5}, Lorg/eclipse/jgit/lib/Repository;->resolveReflog(Lorg/eclipse/jgit/revwalk/RevWalk;Lorg/eclipse/jgit/lib/Ref;Ljava/lang/String;)Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object v5

    move-object v8, v4

    goto :goto_2f1

    :goto_334
    move v6, v13

    :goto_335
    add-int/2addr v6, v12

    const/4 v5, 0x0

    goto/16 :goto_10

    .line 756
    :cond_339
    new-instance v0, Lorg/eclipse/jgit/errors/RevisionSyntaxException;

    .line 757
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v3

    iget-object v3, v3, Lorg/eclipse/jgit/internal/JGitText;->invalidRefName:Ljava/lang/String;

    new-array v4, v12, [Ljava/lang/Object;

    const/4 v5, 0x0

    aput-object v14, v4, v5

    invoke-static {v3, v4}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    .line 756
    invoke-direct {v0, v3, v2}, Lorg/eclipse/jgit/errors/RevisionSyntaxException;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    throw v0

    .line 772
    :cond_34e
    new-instance v0, Lorg/eclipse/jgit/errors/RevisionSyntaxException;

    invoke-direct {v0, v2}, Lorg/eclipse/jgit/errors/RevisionSyntaxException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_354
    add-int/lit8 v13, v13, 0x1

    const/4 v5, 0x0

    goto/16 :goto_213

    .line 678
    :cond_359
    new-instance v0, Lorg/eclipse/jgit/errors/RevisionSyntaxException;

    invoke-direct {v0, v2}, Lorg/eclipse/jgit/errors/RevisionSyntaxException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_35f
    if-nez v7, :cond_374

    if-nez v8, :cond_368

    .line 778
    new-instance v8, Ljava/lang/String;

    invoke-direct {v8, v3, v9, v6}, Ljava/lang/String;-><init>([CII)V

    .line 779
    :cond_368
    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_36f

    goto :goto_370

    :cond_36f
    move-object v14, v8

    .line 781
    :goto_370
    invoke-direct {v1, v0, v14}, Lorg/eclipse/jgit/lib/Repository;->parseSimple(Lorg/eclipse/jgit/revwalk/RevWalk;Ljava/lang/String;)Lorg/eclipse/jgit/revwalk/RevObject;

    move-result-object v7

    :cond_374
    if-nez v7, :cond_377

    return-object v4

    .line 786
    :cond_377
    invoke-virtual {v0, v7}, Lorg/eclipse/jgit/revwalk/RevWalk;->parseTree(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/revwalk/RevTree;

    move-result-object v2

    .line 787
    array-length v5, v3

    sub-int/2addr v5, v12

    if-ne v6, v5, :cond_384

    .line 788
    invoke-virtual {v2}, Lorg/eclipse/jgit/revwalk/RevTree;->copy()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v0

    return-object v0

    .line 790
    :cond_384
    invoke-virtual/range {p1 .. p1}, Lorg/eclipse/jgit/revwalk/RevWalk;->getObjectReader()Lorg/eclipse/jgit/lib/ObjectReader;

    move-result-object v0

    .line 791
    new-instance v5, Ljava/lang/String;

    add-int/lit8 v7, v6, 0x1

    array-length v8, v3

    sub-int/2addr v8, v6

    sub-int/2addr v8, v12

    invoke-direct {v5, v3, v7, v8}, Ljava/lang/String;-><init>([CII)V

    new-array v3, v12, [Lorg/eclipse/jgit/lib/AnyObjectId;

    const/4 v6, 0x0

    aput-object v2, v3, v6

    .line 790
    invoke-static {v0, v5, v3}, Lorg/eclipse/jgit/treewalk/TreeWalk;->forPath(Lorg/eclipse/jgit/lib/ObjectReader;Ljava/lang/String;[Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/treewalk/TreeWalk;

    move-result-object v0

    if-eqz v0, :cond_3a1

    .line 793
    invoke-virtual {v0, v6}, Lorg/eclipse/jgit/treewalk/TreeWalk;->getObjectId(I)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v4

    :cond_3a1
    return-object v4

    :pswitch_data_3a2
    .packed-switch 0x30
        :pswitch_131
        :pswitch_131
        :pswitch_131
        :pswitch_131
        :pswitch_131
        :pswitch_131
        :pswitch_131
        :pswitch_131
        :pswitch_131
        :pswitch_131
    .end packed-switch
.end method

.method private resolveAbbreviation(Ljava/lang/String;)Lorg/eclipse/jgit/lib/ObjectId;
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/eclipse/jgit/errors/AmbiguousObjectException;
        }
    .end annotation

    .annotation runtime Lorg/eclipse/jgit/annotations/Nullable;
    .end annotation

    .line 912
    invoke-static {p1}, Lorg/eclipse/jgit/lib/AbbreviatedObjectId;->fromString(Ljava/lang/String;)Lorg/eclipse/jgit/lib/AbbreviatedObjectId;

    move-result-object p1

    const/4 v0, 0x0

    .line 913
    :try_start_5
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/Repository;->newObjectReader()Lorg/eclipse/jgit/lib/ObjectReader;

    move-result-object v1
    :try_end_9
    .catchall {:try_start_5 .. :try_end_9} :catchall_3e

    .line 914
    :try_start_9
    invoke-virtual {v1, p1}, Lorg/eclipse/jgit/lib/ObjectReader;->resolve(Lorg/eclipse/jgit/lib/AbbreviatedObjectId;)Ljava/util/Collection;

    move-result-object v2

    .line 915
    invoke-interface {v2}, Ljava/util/Collection;->isEmpty()Z

    move-result v3
    :try_end_11
    .catchall {:try_start_9 .. :try_end_11} :catchall_36

    if-eqz v3, :cond_19

    if-eqz v1, :cond_18

    .line 921
    :try_start_15
    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/ObjectReader;->close()V
    :try_end_18
    .catchall {:try_start_15 .. :try_end_18} :catchall_3e

    :cond_18
    return-object v0

    .line 917
    :cond_19
    :try_start_19
    invoke-interface {v2}, Ljava/util/Collection;->size()I

    move-result v3

    const/4 v4, 0x1

    if-ne v3, v4, :cond_30

    .line 918
    invoke-interface {v2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/eclipse/jgit/lib/ObjectId;
    :try_end_2a
    .catchall {:try_start_19 .. :try_end_2a} :catchall_36

    if-eqz v1, :cond_2f

    .line 921
    :try_start_2c
    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/ObjectReader;->close()V
    :try_end_2f
    .catchall {:try_start_2c .. :try_end_2f} :catchall_3e

    :cond_2f
    return-object p1

    .line 920
    :cond_30
    :try_start_30
    new-instance v0, Lorg/eclipse/jgit/errors/AmbiguousObjectException;

    invoke-direct {v0, p1, v2}, Lorg/eclipse/jgit/errors/AmbiguousObjectException;-><init>(Lorg/eclipse/jgit/lib/AbbreviatedObjectId;Ljava/util/Collection;)V

    throw v0
    :try_end_36
    .catchall {:try_start_30 .. :try_end_36} :catchall_36

    :catchall_36
    move-exception p1

    move-object v0, p1

    if-eqz v1, :cond_3d

    .line 921
    :try_start_3a
    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/ObjectReader;->close()V

    :cond_3d
    throw v0
    :try_end_3e
    .catchall {:try_start_3a .. :try_end_3e} :catchall_3e

    :catchall_3e
    move-exception p1

    if-eqz v0, :cond_47

    if-eq v0, p1, :cond_46

    invoke-virtual {v0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_46
    move-object p1, v0

    :cond_47
    throw p1
.end method

.method private resolveReflog(Lorg/eclipse/jgit/revwalk/RevWalk;Lorg/eclipse/jgit/lib/Ref;Ljava/lang/String;)Lorg/eclipse/jgit/revwalk/RevCommit;
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    const/4 v1, 0x1

    .line 885
    :try_start_2
    invoke-static {p3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p3
    :try_end_6
    .catch Ljava/lang/NumberFormatException; {:try_start_2 .. :try_end_6} :catch_5c

    .line 894
    invoke-interface {p2}, Lorg/eclipse/jgit/lib/Ref;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Lorg/eclipse/jgit/lib/Repository;->getReflogReader(Ljava/lang/String;)Lorg/eclipse/jgit/lib/ReflogReader;

    move-result-object v2

    const/4 v3, 0x2

    if-eqz v2, :cond_3e

    .line 900
    invoke-interface {v2, p3}, Lorg/eclipse/jgit/lib/ReflogReader;->getReverseEntry(I)Lorg/eclipse/jgit/lib/ReflogEntry;

    move-result-object v2

    if-eqz v2, :cond_20

    .line 906
    invoke-interface {v2}, Lorg/eclipse/jgit/lib/ReflogEntry;->getNewId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p2

    invoke-virtual {p1, p2}, Lorg/eclipse/jgit/revwalk/RevWalk;->parseCommit(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object p1

    return-object p1

    .line 902
    :cond_20
    new-instance p1, Lorg/eclipse/jgit/errors/RevisionSyntaxException;

    .line 903
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v2

    iget-object v2, v2, Lorg/eclipse/jgit/internal/JGitText;->reflogEntryNotFound:Ljava/lang/String;

    new-array v3, v3, [Ljava/lang/Object;

    .line 904
    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    aput-object p3, v3, v0

    invoke-interface {p2}, Lorg/eclipse/jgit/lib/Ref;->getName()Ljava/lang/String;

    move-result-object p2

    aput-object p2, v3, v1

    .line 902
    invoke-static {v2, v3}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Lorg/eclipse/jgit/errors/RevisionSyntaxException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 896
    :cond_3e
    new-instance p1, Lorg/eclipse/jgit/errors/RevisionSyntaxException;

    .line 897
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v2

    iget-object v2, v2, Lorg/eclipse/jgit/internal/JGitText;->reflogEntryNotFound:Ljava/lang/String;

    new-array v3, v3, [Ljava/lang/Object;

    .line 898
    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    aput-object p3, v3, v0

    invoke-interface {p2}, Lorg/eclipse/jgit/lib/Ref;->getName()Ljava/lang/String;

    move-result-object p2

    aput-object p2, v3, v1

    .line 897
    invoke-static {v2, v3}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    .line 896
    invoke-direct {p1, p2}, Lorg/eclipse/jgit/errors/RevisionSyntaxException;-><init>(Ljava/lang/String;)V

    throw p1

    :catch_5c
    move-exception p1

    .line 887
    new-instance p2, Lorg/eclipse/jgit/errors/RevisionSyntaxException;

    .line 888
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v2

    iget-object v2, v2, Lorg/eclipse/jgit/internal/JGitText;->invalidReflogRevision:Ljava/lang/String;

    new-array v1, v1, [Ljava/lang/Object;

    aput-object p3, v1, v0

    invoke-static {v2, v1}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p3

    .line 887
    invoke-direct {p2, p3}, Lorg/eclipse/jgit/errors/RevisionSyntaxException;-><init>(Ljava/lang/String;)V

    .line 890
    invoke-virtual {p2, p1}, Lorg/eclipse/jgit/errors/RevisionSyntaxException;->initCause(Ljava/lang/Throwable;)Ljava/lang/Throwable;

    .line 891
    throw p2
.end method

.method private resolveReflogCheckout(I)Ljava/lang/String;
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .annotation runtime Lorg/eclipse/jgit/annotations/Nullable;
    .end annotation

    const-string v0, "HEAD"

    .line 867
    invoke-virtual {p0, v0}, Lorg/eclipse/jgit/lib/Repository;->getReflogReader(Ljava/lang/String;)Lorg/eclipse/jgit/lib/ReflogReader;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_a

    return-object v1

    .line 871
    :cond_a
    invoke-interface {v0}, Lorg/eclipse/jgit/lib/ReflogReader;->getReverseEntries()Ljava/util/List;

    move-result-object v0

    .line 872
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_12
    :goto_12
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_19

    return-object v1

    :cond_19
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/eclipse/jgit/lib/ReflogEntry;

    .line 873
    invoke-interface {v2}, Lorg/eclipse/jgit/lib/ReflogEntry;->parseCheckout()Lorg/eclipse/jgit/lib/CheckoutEntry;

    move-result-object v2

    if-eqz v2, :cond_12

    add-int/lit8 v3, p1, -0x1

    const/4 v4, 0x1

    if-ne p1, v4, :cond_2f

    .line 876
    invoke-interface {v2}, Lorg/eclipse/jgit/lib/CheckoutEntry;->getFromBranch()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_2f
    move p1, v3

    goto :goto_12
.end method

.method private resolveSimple(Ljava/lang/String;)Lorg/eclipse/jgit/lib/ObjectId;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .annotation runtime Lorg/eclipse/jgit/annotations/Nullable;
    .end annotation

    .line 838
    invoke-static {p1}, Lorg/eclipse/jgit/lib/ObjectId;->isId(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_b

    .line 839
    invoke-static {p1}, Lorg/eclipse/jgit/lib/ObjectId;->fromString(Ljava/lang/String;)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p1

    return-object p1

    .line 841
    :cond_b
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "x/"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lorg/eclipse/jgit/lib/Repository;->isValidRefName(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2f

    .line 842
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/Repository;->getRefDatabase()Lorg/eclipse/jgit/lib/RefDatabase;

    move-result-object v0

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/lib/RefDatabase;->findRef(Ljava/lang/String;)Lorg/eclipse/jgit/lib/Ref;

    move-result-object v0

    if-eqz v0, :cond_2f

    .line 844
    invoke-interface {v0}, Lorg/eclipse/jgit/lib/Ref;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p1

    return-object p1

    .line 847
    :cond_2f
    invoke-static {p1}, Lorg/eclipse/jgit/lib/AbbreviatedObjectId;->isId(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3a

    .line 848
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/lib/Repository;->resolveAbbreviation(Ljava/lang/String;)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p1

    return-object p1

    :cond_3a
    const-string v0, "-g"

    .line 850
    invoke-virtual {p1, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    add-int/lit8 v1, v0, 0x5

    .line 851
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v1, v2, :cond_79

    if-ltz v0, :cond_79

    add-int/lit8 v1, v0, 0x2

    .line 852
    invoke-virtual {p1, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    invoke-static {v2}, Lorg/eclipse/jgit/lib/Repository;->isHex(C)Z

    move-result v2

    if-eqz v2, :cond_79

    add-int/lit8 v2, v0, 0x3

    .line 853
    invoke-virtual {p1, v2}, Ljava/lang/String;->charAt(I)C

    move-result v2

    invoke-static {v2}, Lorg/eclipse/jgit/lib/Repository;->isHex(C)Z

    move-result v2

    if-eqz v2, :cond_79

    add-int/lit8 v0, v0, 0x4

    .line 854
    invoke-static {p1, v0}, Lorg/eclipse/jgit/lib/Repository;->isAllHex(Ljava/lang/String;I)Z

    move-result v0

    if-eqz v0, :cond_79

    .line 856
    invoke-virtual {p1, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    .line 857
    invoke-static {p1}, Lorg/eclipse/jgit/lib/AbbreviatedObjectId;->isId(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_79

    .line 858
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/lib/Repository;->resolveAbbreviation(Ljava/lang/String;)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p1

    return-object p1

    :cond_79
    const/4 p1, 0x0

    return-object p1
.end method

.method public static shortenRefName(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    const-string v0, "refs/heads/"

    .line 1601
    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_f

    const/16 v0, 0xb

    .line 1602
    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_f
    const-string v0, "refs/tags/"

    .line 1603
    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1e

    const/16 v0, 0xa

    .line 1604
    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_1e
    const-string v0, "refs/remotes/"

    .line 1605
    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2c

    const/16 v0, 0xd

    .line 1606
    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    :cond_2c
    return-object p0
.end method

.method public static stripWorkDir(Ljava/io/File;Ljava/io/File;)Ljava/lang/String;
    .registers 6

    .line 1526
    invoke-virtual {p1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v0

    .line 1527
    invoke-virtual {p0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v1

    .line 1529
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v3

    if-le v2, v3, :cond_3c

    .line 1530
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v2

    sget-char v3, Ljava/io/File;->separatorChar:C

    if-ne v2, v3, :cond_3c

    .line 1531
    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_25

    goto :goto_3c

    .line 1541
    :cond_25
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result p0

    add-int/lit8 p0, p0, 0x1

    invoke-virtual {v0, p0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    .line 1542
    sget-char p1, Ljava/io/File;->separatorChar:C

    const/16 v0, 0x2f

    if-eq p1, v0, :cond_3b

    .line 1543
    sget-char p1, Ljava/io/File;->separatorChar:C

    invoke-virtual {p0, p1, v0}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p0

    :cond_3b
    return-object p0

    .line 1532
    :cond_3c
    :goto_3c
    invoke-virtual {p0}, Ljava/io/File;->isAbsolute()Z

    move-result v0

    if-eqz v0, :cond_44

    move-object v0, p0

    goto :goto_48

    .line 1533
    :cond_44
    invoke-virtual {p0}, Ljava/io/File;->getAbsoluteFile()Ljava/io/File;

    move-result-object v0

    .line 1534
    :goto_48
    invoke-virtual {p1}, Ljava/io/File;->isAbsolute()Z

    move-result v1

    if-eqz v1, :cond_50

    move-object v1, p1

    goto :goto_54

    :cond_50
    invoke-virtual {p1}, Ljava/io/File;->getAbsoluteFile()Ljava/io/File;

    move-result-object v1

    .line 1535
    :goto_54
    invoke-virtual {v0, p0}, Ljava/io/File;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_63

    invoke-virtual {v1, p1}, Ljava/io/File;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_63

    const-string p0, ""

    return-object p0

    .line 1538
    :cond_63
    invoke-static {v0, v1}, Lorg/eclipse/jgit/lib/Repository;->stripWorkDir(Ljava/io/File;Ljava/io/File;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private writeCommitMsg(Ljava/io/File;Ljava/lang/String;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    if-eqz p2, :cond_25

    const/4 v0, 0x0

    .line 1969
    :try_start_3
    new-instance v1, Ljava/io/FileOutputStream;

    invoke-direct {v1, p1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_8
    .catchall {:try_start_3 .. :try_end_8} :catchall_1b

    .line 1970
    :try_start_8
    sget-object p1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p2, p1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/io/FileOutputStream;->write([B)V
    :try_end_11
    .catchall {:try_start_8 .. :try_end_11} :catchall_15

    .line 1971
    :try_start_11
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V

    goto :goto_29

    :catchall_15
    move-exception p1

    move-object v0, p1

    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V

    throw v0
    :try_end_1b
    .catchall {:try_start_11 .. :try_end_1b} :catchall_1b

    :catchall_1b
    move-exception p1

    if-eqz v0, :cond_24

    if-eq v0, p1, :cond_23

    invoke-virtual {v0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_23
    move-object p1, v0

    :cond_24
    throw p1

    :cond_25
    const/4 p2, 0x4

    .line 1973
    invoke-static {p1, p2}, Lorg/eclipse/jgit/util/FileUtils;->delete(Ljava/io/File;I)V

    :goto_29
    return-void
.end method

.method private writeHeadsFile(Ljava/util/List;Ljava/lang/String;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "+",
            "Lorg/eclipse/jgit/lib/ObjectId;",
            ">;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/FileNotFoundException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 2010
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/Repository;->getDirectory()Ljava/io/File;

    move-result-object v1

    invoke-direct {v0, v1, p2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    if-eqz p1, :cond_43

    const/4 p2, 0x0

    .line 2012
    :try_start_c
    new-instance v1, Ljava/io/BufferedOutputStream;

    .line 2013
    new-instance v2, Ljava/io/FileOutputStream;

    invoke-direct {v2, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 2012
    invoke-direct {v1, v2}, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;)V
    :try_end_16
    .catchall {:try_start_c .. :try_end_16} :catchall_39

    .line 2014
    :try_start_16
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_1a
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0
    :try_end_1e
    .catchall {:try_start_16 .. :try_end_1e} :catchall_33

    if-nez v0, :cond_24

    .line 2018
    :try_start_20
    invoke-virtual {v1}, Ljava/io/OutputStream;->close()V
    :try_end_23
    .catchall {:try_start_20 .. :try_end_23} :catchall_39

    goto :goto_47

    .line 2014
    :cond_24
    :try_start_24
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/lib/ObjectId;

    .line 2015
    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/lib/ObjectId;->copyTo(Ljava/io/OutputStream;)V

    const/16 v0, 0xa

    .line 2016
    invoke-virtual {v1, v0}, Ljava/io/OutputStream;->write(I)V
    :try_end_32
    .catchall {:try_start_24 .. :try_end_32} :catchall_33

    goto :goto_1a

    :catchall_33
    move-exception p1

    move-object p2, p1

    .line 2018
    :try_start_35
    invoke-virtual {v1}, Ljava/io/OutputStream;->close()V

    throw p2
    :try_end_39
    .catchall {:try_start_35 .. :try_end_39} :catchall_39

    :catchall_39
    move-exception p1

    if-eqz p2, :cond_42

    if-eq p2, p1, :cond_41

    invoke-virtual {p2, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_41
    move-object p1, p2

    :cond_42
    throw p1

    :cond_43
    const/4 p1, 0x4

    .line 2020
    invoke-static {v0, p1}, Lorg/eclipse/jgit/util/FileUtils;->delete(Ljava/io/File;I)V

    :goto_47
    return-void
.end method


# virtual methods
.method public autoGC(Lorg/eclipse/jgit/lib/ProgressMonitor;)V
    .registers 2

    return-void
.end method

.method public close()V
    .registers 5

    .line 938
    iget-object v0, p0, Lorg/eclipse/jgit/lib/Repository;->useCnt:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->decrementAndGet()I

    move-result v0

    if-nez v0, :cond_1c

    .line 940
    invoke-static {p0}, Lorg/eclipse/jgit/lib/RepositoryCache;->isCached(Lorg/eclipse/jgit/lib/Repository;)Z

    move-result v0

    if-eqz v0, :cond_18

    .line 941
    iget-object v0, p0, Lorg/eclipse/jgit/lib/Repository;->closedAt:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/atomic/AtomicLong;->set(J)V

    goto :goto_56

    .line 943
    :cond_18
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/Repository;->doClose()V

    goto :goto_56

    :cond_1c
    const/4 v1, -0x1

    if-ne v0, v1, :cond_56

    .line 948
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->corruptUseCnt:Ljava/lang/String;

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    .line 949
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/Repository;->toString()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v1, v2

    .line 948
    invoke-static {v0, v1}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 950
    sget-object v1, Lorg/eclipse/jgit/lib/Repository;->LOG:Lorg/slf4j/Logger;

    invoke-interface {v1}, Lorg/slf4j/Logger;->isDebugEnabled()Z

    move-result v2

    if-eqz v2, :cond_44

    .line 951
    new-instance v2, Ljava/lang/IllegalStateException;

    invoke-direct {v2}, Ljava/lang/IllegalStateException;-><init>()V

    invoke-interface {v1, v0, v2}, Lorg/slf4j/Logger;->debug(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_47

    .line 953
    :cond_44
    invoke-interface {v1, v0}, Lorg/slf4j/Logger;->warn(Ljava/lang/String;)V

    .line 955
    :goto_47
    invoke-static {p0}, Lorg/eclipse/jgit/lib/RepositoryCache;->isCached(Lorg/eclipse/jgit/lib/Repository;)Z

    move-result v0

    if-eqz v0, :cond_56

    .line 956
    iget-object v0, p0, Lorg/eclipse/jgit/lib/Repository;->closedAt:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/atomic/AtomicLong;->set(J)V

    :cond_56
    :goto_56
    return-void
.end method

.method public create()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 181
    invoke-virtual {p0, v0}, Lorg/eclipse/jgit/lib/Repository;->create(Z)V

    return-void
.end method

.method public abstract create(Z)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract createAttributesNodeProvider()Lorg/eclipse/jgit/attributes/AttributesNodeProvider;
.end method

.method protected doClose()V
    .registers 2

    .line 967
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/Repository;->getObjectDatabase()Lorg/eclipse/jgit/lib/ObjectDatabase;

    move-result-object v0

    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/ObjectDatabase;->close()V

    .line 968
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/Repository;->getRefDatabase()Lorg/eclipse/jgit/lib/RefDatabase;

    move-result-object v0

    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/RefDatabase;->close()V

    return-void
.end method

.method public final exactRef(Ljava/lang/String;)Lorg/eclipse/jgit/lib/Ref;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .annotation runtime Lorg/eclipse/jgit/annotations/Nullable;
    .end annotation

    .line 1077
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/Repository;->getRefDatabase()Lorg/eclipse/jgit/lib/RefDatabase;

    move-result-object v0

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/lib/RefDatabase;->exactRef(Ljava/lang/String;)Lorg/eclipse/jgit/lib/Ref;

    move-result-object p1

    return-object p1
.end method

.method public final findRef(Ljava/lang/String;)Lorg/eclipse/jgit/lib/Ref;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .annotation runtime Lorg/eclipse/jgit/annotations/Nullable;
    .end annotation

    .line 1093
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/Repository;->getRefDatabase()Lorg/eclipse/jgit/lib/RefDatabase;

    move-result-object v0

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/lib/RefDatabase;->findRef(Ljava/lang/String;)Lorg/eclipse/jgit/lib/Ref;

    move-result-object p1

    return-object p1
.end method

.method public fireEvent(Lorg/eclipse/jgit/events/RepositoryEvent;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/events/RepositoryEvent<",
            "*>;)V"
        }
    .end annotation

    .line 166
    invoke-virtual {p1, p0}, Lorg/eclipse/jgit/events/RepositoryEvent;->setRepository(Lorg/eclipse/jgit/lib/Repository;)V

    .line 167
    iget-object v0, p0, Lorg/eclipse/jgit/lib/Repository;->myListeners:Lorg/eclipse/jgit/events/ListenerList;

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/events/ListenerList;->dispatch(Lorg/eclipse/jgit/events/RepositoryEvent;)V

    .line 168
    sget-object v0, Lorg/eclipse/jgit/lib/Repository;->globalListeners:Lorg/eclipse/jgit/events/ListenerList;

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/events/ListenerList;->dispatch(Lorg/eclipse/jgit/events/RepositoryEvent;)V

    return-void
.end method

.method public getAdditionalHaves()Ljava/util/Set;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Lorg/eclipse/jgit/lib/ObjectId;",
            ">;"
        }
    .end annotation

    .line 1061
    invoke-static {}, Ljava/util/Collections;->emptySet()Ljava/util/Set;

    move-result-object v0

    return-object v0
.end method

.method public getAllRefs()Ljava/util/Map;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/eclipse/jgit/lib/Ref;",
            ">;"
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 1107
    :try_start_0
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/Repository;->getRefDatabase()Lorg/eclipse/jgit/lib/RefDatabase;

    move-result-object v0

    const-string v1, ""

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/lib/RefDatabase;->getRefs(Ljava/lang/String;)Ljava/util/Map;

    move-result-object v0
    :try_end_a
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_a} :catch_b

    return-object v0

    :catch_b
    move-exception v0

    .line 1109
    new-instance v1, Ljava/io/UncheckedIOException;

    invoke-direct {v1, v0}, Ljava/io/UncheckedIOException;-><init>(Ljava/io/IOException;)V

    throw v1
.end method

.method public getAllRefsByPeeledObjectId()Ljava/util/Map;
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Lorg/eclipse/jgit/lib/AnyObjectId;",
            "Ljava/util/Set<",
            "Lorg/eclipse/jgit/lib/Ref;",
            ">;>;"
        }
    .end annotation

    .line 1166
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/Repository;->getAllRefs()Ljava/util/Map;

    move-result-object v0

    .line 1167
    new-instance v1, Ljava/util/HashMap;

    invoke-interface {v0}, Ljava/util/Map;->size()I

    move-result v2

    invoke-direct {v1, v2}, Ljava/util/HashMap;-><init>(I)V

    .line 1168
    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_15
    :goto_15
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_1c

    return-object v1

    :cond_1c
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/eclipse/jgit/lib/Ref;

    .line 1169
    invoke-virtual {p0, v2}, Lorg/eclipse/jgit/lib/Repository;->peel(Lorg/eclipse/jgit/lib/Ref;)Lorg/eclipse/jgit/lib/Ref;

    move-result-object v2

    .line 1170
    invoke-interface {v2}, Lorg/eclipse/jgit/lib/Ref;->getPeeledObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v3

    if-nez v3, :cond_30

    .line 1172
    invoke-interface {v2}, Lorg/eclipse/jgit/lib/Ref;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v3

    .line 1174
    :cond_30
    invoke-static {v2}, Ljava/util/Collections;->singleton(Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v4

    invoke-interface {v1, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Set;

    if-eqz v4, :cond_15

    .line 1177
    invoke-interface {v4}, Ljava/util/Set;->size()I

    move-result v5

    const/4 v6, 0x1

    if-ne v5, v6, :cond_49

    .line 1179
    new-instance v5, Ljava/util/HashSet;

    invoke-direct {v5, v4}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    move-object v4, v5

    .line 1181
    :cond_49
    invoke-interface {v1, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1182
    invoke-interface {v4, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_15
.end method

.method public getBranch()Ljava/lang/String;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .annotation runtime Lorg/eclipse/jgit/annotations/Nullable;
    .end annotation

    .line 1033
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/Repository;->getFullBranch()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_b

    .line 1035
    invoke-static {v0}, Lorg/eclipse/jgit/lib/Repository;->shortenRefName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_b
    const/4 v0, 0x0

    return-object v0
.end method

.method public abstract getConfig()Lorg/eclipse/jgit/lib/StoredConfig;
.end method

.method public getDirectory()Ljava/io/File;
    .registers 2

    .line 209
    iget-object v0, p0, Lorg/eclipse/jgit/lib/Repository;->gitDir:Ljava/io/File;

    return-object v0
.end method

.method public getFS()Lorg/eclipse/jgit/util/FS;
    .registers 2

    .line 291
    iget-object v0, p0, Lorg/eclipse/jgit/lib/Repository;->fs:Lorg/eclipse/jgit/util/FS;

    return-object v0
.end method

.method public getFullBranch()Ljava/lang/String;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .annotation runtime Lorg/eclipse/jgit/annotations/Nullable;
    .end annotation

    const-string v0, "HEAD"

    .line 1005
    invoke-virtual {p0, v0}, Lorg/eclipse/jgit/lib/Repository;->exactRef(Ljava/lang/String;)Lorg/eclipse/jgit/lib/Ref;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_a

    return-object v1

    .line 1009
    :cond_a
    invoke-interface {v0}, Lorg/eclipse/jgit/lib/Ref;->isSymbolic()Z

    move-result v2

    if-eqz v2, :cond_19

    .line 1010
    invoke-interface {v0}, Lorg/eclipse/jgit/lib/Ref;->getTarget()Lorg/eclipse/jgit/lib/Ref;

    move-result-object v0

    invoke-interface {v0}, Lorg/eclipse/jgit/lib/Ref;->getName()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 1012
    :cond_19
    invoke-interface {v0}, Lorg/eclipse/jgit/lib/Ref;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v0

    if-eqz v0, :cond_24

    .line 1014
    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/ObjectId;->name()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_24
    return-object v1
.end method

.method public getGitwebDescription()Ljava/lang/String;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .annotation runtime Lorg/eclipse/jgit/annotations/Nullable;
    .end annotation

    const/4 v0, 0x0

    return-object v0
.end method

.method public abstract getIdentifier()Ljava/lang/String;
.end method

.method public getIndexFile()Ljava/io/File;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/NoWorkTreeException;
        }
    .end annotation

    .line 1199
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/Repository;->isBare()Z

    move-result v0

    if-nez v0, :cond_9

    .line 1201
    iget-object v0, p0, Lorg/eclipse/jgit/lib/Repository;->indexFile:Ljava/io/File;

    return-object v0

    .line 1200
    :cond_9
    new-instance v0, Lorg/eclipse/jgit/errors/NoWorkTreeException;

    invoke-direct {v0}, Lorg/eclipse/jgit/errors/NoWorkTreeException;-><init>()V

    throw v0
.end method

.method protected getInitialBranch()Ljava/lang/String;
    .registers 2

    .line 1046
    iget-object v0, p0, Lorg/eclipse/jgit/lib/Repository;->initialBranch:Ljava/lang/String;

    return-object v0
.end method

.method public getListenerList()Lorg/eclipse/jgit/events/ListenerList;
    .registers 2

    .line 153
    iget-object v0, p0, Lorg/eclipse/jgit/lib/Repository;->myListeners:Lorg/eclipse/jgit/events/ListenerList;

    return-object v0
.end method

.method public abstract getObjectDatabase()Lorg/eclipse/jgit/lib/ObjectDatabase;
.end method

.method public abstract getRefDatabase()Lorg/eclipse/jgit/lib/RefDatabase;
.end method

.method public abstract getReflogReader(Ljava/lang/String;)Lorg/eclipse/jgit/lib/ReflogReader;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .annotation runtime Lorg/eclipse/jgit/annotations/Nullable;
    .end annotation
.end method

.method public getRemoteName(Ljava/lang/String;)Ljava/lang/String;
    .registers 6
    .annotation runtime Lorg/eclipse/jgit/annotations/Nullable;
    .end annotation

    .line 1644
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/Repository;->getRemoteNames()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_8
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_10

    const/4 p1, 0x0

    return-object p1

    :cond_10
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 1645
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "refs/remotes/"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "/"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 1646
    invoke-virtual {p1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_8

    return-object v1
.end method

.method public getRemoteNames()Ljava/util/Set;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 2072
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/Repository;->getConfig()Lorg/eclipse/jgit/lib/StoredConfig;

    move-result-object v0

    const-string v1, "remote"

    .line 2073
    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/lib/StoredConfig;->getSubsections(Ljava/lang/String;)Ljava/util/Set;

    move-result-object v0

    return-object v0
.end method

.method public getRepositoryState()Lorg/eclipse/jgit/lib/RepositoryState;
    .registers 4

    .line 1292
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/Repository;->isBare()Z

    move-result v0

    if-nez v0, :cond_129

    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/Repository;->getDirectory()Ljava/io/File;

    move-result-object v0

    if-nez v0, :cond_e

    goto/16 :goto_129

    .line 1296
    :cond_e
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/Repository;->getWorkTree()Ljava/io/File;

    move-result-object v1

    const-string v2, ".dotest"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_22

    .line 1297
    sget-object v0, Lorg/eclipse/jgit/lib/RepositoryState;->REBASING:Lorg/eclipse/jgit/lib/RepositoryState;

    return-object v0

    .line 1298
    :cond_22
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/Repository;->getDirectory()Ljava/io/File;

    move-result-object v1

    const-string v2, ".dotest-merge"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_36

    .line 1299
    sget-object v0, Lorg/eclipse/jgit/lib/RepositoryState;->REBASING_INTERACTIVE:Lorg/eclipse/jgit/lib/RepositoryState;

    return-object v0

    .line 1302
    :cond_36
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/Repository;->getDirectory()Ljava/io/File;

    move-result-object v1

    const-string v2, "rebase-apply/rebasing"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_4a

    .line 1303
    sget-object v0, Lorg/eclipse/jgit/lib/RepositoryState;->REBASING_REBASING:Lorg/eclipse/jgit/lib/RepositoryState;

    return-object v0

    .line 1304
    :cond_4a
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/Repository;->getDirectory()Ljava/io/File;

    move-result-object v1

    const-string v2, "rebase-apply/applying"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_5e

    .line 1305
    sget-object v0, Lorg/eclipse/jgit/lib/RepositoryState;->APPLY:Lorg/eclipse/jgit/lib/RepositoryState;

    return-object v0

    .line 1306
    :cond_5e
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/Repository;->getDirectory()Ljava/io/File;

    move-result-object v1

    const-string v2, "rebase-apply"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_72

    .line 1307
    sget-object v0, Lorg/eclipse/jgit/lib/RepositoryState;->REBASING:Lorg/eclipse/jgit/lib/RepositoryState;

    return-object v0

    .line 1309
    :cond_72
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/Repository;->getDirectory()Ljava/io/File;

    move-result-object v1

    const-string v2, "rebase-merge/interactive"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_86

    .line 1310
    sget-object v0, Lorg/eclipse/jgit/lib/RepositoryState;->REBASING_INTERACTIVE:Lorg/eclipse/jgit/lib/RepositoryState;

    return-object v0

    .line 1311
    :cond_86
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/Repository;->getDirectory()Ljava/io/File;

    move-result-object v1

    const-string v2, "rebase-merge"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_9a

    .line 1312
    sget-object v0, Lorg/eclipse/jgit/lib/RepositoryState;->REBASING_MERGE:Lorg/eclipse/jgit/lib/RepositoryState;

    return-object v0

    .line 1315
    :cond_9a
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/Repository;->getDirectory()Ljava/io/File;

    move-result-object v1

    const-string v2, "MERGE_HEAD"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_c2

    .line 1318
    :try_start_ab
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/Repository;->readDirCache()Lorg/eclipse/jgit/dircache/DirCache;

    move-result-object v0

    invoke-virtual {v0}, Lorg/eclipse/jgit/dircache/DirCache;->hasUnmergedPaths()Z

    move-result v0

    if-nez v0, :cond_b8

    .line 1320
    sget-object v0, Lorg/eclipse/jgit/lib/RepositoryState;->MERGING_RESOLVED:Lorg/eclipse/jgit/lib/RepositoryState;
    :try_end_b7
    .catch Ljava/io/IOException; {:try_start_ab .. :try_end_b7} :catch_bb

    return-object v0

    .line 1325
    :cond_b8
    sget-object v0, Lorg/eclipse/jgit/lib/RepositoryState;->MERGING:Lorg/eclipse/jgit/lib/RepositoryState;

    return-object v0

    :catch_bb
    move-exception v0

    .line 1323
    new-instance v1, Ljava/io/UncheckedIOException;

    invoke-direct {v1, v0}, Ljava/io/UncheckedIOException;-><init>(Ljava/io/IOException;)V

    throw v1

    .line 1328
    :cond_c2
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/Repository;->getDirectory()Ljava/io/File;

    move-result-object v1

    const-string v2, "BISECT_LOG"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_d6

    .line 1329
    sget-object v0, Lorg/eclipse/jgit/lib/RepositoryState;->BISECTING:Lorg/eclipse/jgit/lib/RepositoryState;

    return-object v0

    .line 1331
    :cond_d6
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/Repository;->getDirectory()Ljava/io/File;

    move-result-object v1

    const-string v2, "CHERRY_PICK_HEAD"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_fe

    .line 1333
    :try_start_e7
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/Repository;->readDirCache()Lorg/eclipse/jgit/dircache/DirCache;

    move-result-object v0

    invoke-virtual {v0}, Lorg/eclipse/jgit/dircache/DirCache;->hasUnmergedPaths()Z

    move-result v0

    if-nez v0, :cond_f4

    .line 1335
    sget-object v0, Lorg/eclipse/jgit/lib/RepositoryState;->CHERRY_PICKING_RESOLVED:Lorg/eclipse/jgit/lib/RepositoryState;
    :try_end_f3
    .catch Ljava/io/IOException; {:try_start_e7 .. :try_end_f3} :catch_f7

    return-object v0

    .line 1341
    :cond_f4
    sget-object v0, Lorg/eclipse/jgit/lib/RepositoryState;->CHERRY_PICKING:Lorg/eclipse/jgit/lib/RepositoryState;

    return-object v0

    :catch_f7
    move-exception v0

    .line 1338
    new-instance v1, Ljava/io/UncheckedIOException;

    invoke-direct {v1, v0}, Ljava/io/UncheckedIOException;-><init>(Ljava/io/IOException;)V

    throw v1

    .line 1344
    :cond_fe
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/Repository;->getDirectory()Ljava/io/File;

    move-result-object v1

    const-string v2, "REVERT_HEAD"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_126

    .line 1346
    :try_start_10f
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/Repository;->readDirCache()Lorg/eclipse/jgit/dircache/DirCache;

    move-result-object v0

    invoke-virtual {v0}, Lorg/eclipse/jgit/dircache/DirCache;->hasUnmergedPaths()Z

    move-result v0

    if-nez v0, :cond_11c

    .line 1348
    sget-object v0, Lorg/eclipse/jgit/lib/RepositoryState;->REVERTING_RESOLVED:Lorg/eclipse/jgit/lib/RepositoryState;
    :try_end_11b
    .catch Ljava/io/IOException; {:try_start_10f .. :try_end_11b} :catch_11f

    return-object v0

    .line 1354
    :cond_11c
    sget-object v0, Lorg/eclipse/jgit/lib/RepositoryState;->REVERTING:Lorg/eclipse/jgit/lib/RepositoryState;

    return-object v0

    :catch_11f
    move-exception v0

    .line 1351
    new-instance v1, Ljava/io/UncheckedIOException;

    invoke-direct {v1, v0}, Ljava/io/UncheckedIOException;-><init>(Ljava/io/IOException;)V

    throw v1

    .line 1357
    :cond_126
    sget-object v0, Lorg/eclipse/jgit/lib/RepositoryState;->SAFE:Lorg/eclipse/jgit/lib/RepositoryState;

    return-object v0

    .line 1293
    :cond_129
    :goto_129
    sget-object v0, Lorg/eclipse/jgit/lib/RepositoryState;->BARE:Lorg/eclipse/jgit/lib/RepositoryState;

    return-object v0
.end method

.method public getTags()Ljava/util/Map;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/eclipse/jgit/lib/Ref;",
            ">;"
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 1125
    :try_start_0
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/Repository;->getRefDatabase()Lorg/eclipse/jgit/lib/RefDatabase;

    move-result-object v0

    const-string v1, "refs/tags/"

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/lib/RefDatabase;->getRefs(Ljava/lang/String;)Ljava/util/Map;

    move-result-object v0
    :try_end_a
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_a} :catch_b

    return-object v0

    :catch_b
    move-exception v0

    .line 1127
    new-instance v1, Ljava/io/UncheckedIOException;

    invoke-direct {v1, v0}, Ljava/io/UncheckedIOException;-><init>(Ljava/io/IOException;)V

    throw v1
.end method

.method public getWorkTree()Ljava/io/File;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/NoWorkTreeException;
        }
    .end annotation

    .line 1569
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/Repository;->isBare()Z

    move-result v0

    if-nez v0, :cond_9

    .line 1571
    iget-object v0, p0, Lorg/eclipse/jgit/lib/Repository;->workTree:Ljava/io/File;

    return-object v0

    .line 1570
    :cond_9
    new-instance v0, Lorg/eclipse/jgit/errors/NoWorkTreeException;

    invoke-direct {v0}, Lorg/eclipse/jgit/errors/NoWorkTreeException;-><init>()V

    throw v0
.end method

.method public hasObject(Lorg/eclipse/jgit/lib/AnyObjectId;)Z
    .registers 3
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 307
    :try_start_0
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/Repository;->getObjectDatabase()Lorg/eclipse/jgit/lib/ObjectDatabase;

    move-result-object v0

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/lib/ObjectDatabase;->has(Lorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result p1
    :try_end_8
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_8} :catch_9

    return p1

    :catch_9
    move-exception p1

    .line 309
    new-instance v0, Ljava/io/UncheckedIOException;

    invoke-direct {v0, p1}, Ljava/io/UncheckedIOException;-><init>(Ljava/io/IOException;)V

    throw v0
.end method

.method public incrementOpen()V
    .registers 2

    .line 928
    iget-object v0, p0, Lorg/eclipse/jgit/lib/Repository;->useCnt:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    return-void
.end method

.method public isBare()Z
    .registers 2

    .line 1554
    iget-object v0, p0, Lorg/eclipse/jgit/lib/Repository;->workTree:Ljava/io/File;

    if-nez v0, :cond_6

    const/4 v0, 0x1

    return v0

    :cond_6
    const/4 v0, 0x0

    return v0
.end method

.method synthetic lambda$0$org-eclipse-jgit-lib-Repository(Lorg/eclipse/jgit/events/IndexChangedEvent;)V
    .registers 2

    const/4 p1, 0x1

    .line 1280
    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/lib/Repository;->notifyIndexChanged(Z)V

    return-void
.end method

.method public lockDirCache()Lorg/eclipse/jgit/dircache/DirCache;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/NoWorkTreeException;,
            Lorg/eclipse/jgit/errors/CorruptObjectException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 1279
    new-instance v0, Lorg/eclipse/jgit/lib/Repository$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lorg/eclipse/jgit/lib/Repository$$ExternalSyntheticLambda0;-><init>(Lorg/eclipse/jgit/lib/Repository;)V

    .line 1282
    invoke-static {p0, v0}, Lorg/eclipse/jgit/dircache/DirCache;->lock(Lorg/eclipse/jgit/lib/Repository;Lorg/eclipse/jgit/events/IndexChangedListener;)Lorg/eclipse/jgit/dircache/DirCache;

    move-result-object v0

    return-object v0
.end method

.method public newObjectInserter()Lorg/eclipse/jgit/lib/ObjectInserter;
    .registers 2

    .line 236
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/Repository;->getObjectDatabase()Lorg/eclipse/jgit/lib/ObjectDatabase;

    move-result-object v0

    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/ObjectDatabase;->newInserter()Lorg/eclipse/jgit/lib/ObjectInserter;

    move-result-object v0

    return-object v0
.end method

.method public newObjectReader()Lorg/eclipse/jgit/lib/ObjectReader;
    .registers 2

    .line 246
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/Repository;->getObjectDatabase()Lorg/eclipse/jgit/lib/ObjectDatabase;

    move-result-object v0

    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/ObjectDatabase;->newReader()Lorg/eclipse/jgit/lib/ObjectReader;

    move-result-object v0

    return-object v0
.end method

.method public abstract notifyIndexChanged(Z)V
.end method

.method public open(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/lib/ObjectLoader;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/MissingObjectException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 331
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/Repository;->getObjectDatabase()Lorg/eclipse/jgit/lib/ObjectDatabase;

    move-result-object v0

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/lib/ObjectDatabase;->open(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/lib/ObjectLoader;

    move-result-object p1

    return-object p1
.end method

.method public open(Lorg/eclipse/jgit/lib/AnyObjectId;I)Lorg/eclipse/jgit/lib/ObjectLoader;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/MissingObjectException;,
            Lorg/eclipse/jgit/errors/IncorrectObjectTypeException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 361
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/Repository;->getObjectDatabase()Lorg/eclipse/jgit/lib/ObjectDatabase;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lorg/eclipse/jgit/lib/ObjectDatabase;->open(Lorg/eclipse/jgit/lib/AnyObjectId;I)Lorg/eclipse/jgit/lib/ObjectLoader;

    move-result-object p1

    return-object p1
.end method

.method public parseCommit(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/revwalk/RevCommit;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/IncorrectObjectTypeException;,
            Ljava/io/IOException;,
            Lorg/eclipse/jgit/errors/MissingObjectException;
        }
    .end annotation

    .line 1223
    instance-of v0, p1, Lorg/eclipse/jgit/revwalk/RevCommit;

    if-eqz v0, :cond_e

    move-object v0, p1

    check-cast v0, Lorg/eclipse/jgit/revwalk/RevCommit;

    invoke-virtual {v0}, Lorg/eclipse/jgit/revwalk/RevCommit;->getRawBuffer()[B

    move-result-object v1

    if-eqz v1, :cond_e

    return-object v0

    :cond_e
    const/4 v0, 0x0

    .line 1226
    :try_start_f
    new-instance v1, Lorg/eclipse/jgit/revwalk/RevWalk;

    invoke-direct {v1, p0}, Lorg/eclipse/jgit/revwalk/RevWalk;-><init>(Lorg/eclipse/jgit/lib/Repository;)V
    :try_end_14
    .catchall {:try_start_f .. :try_end_14} :catchall_21

    .line 1227
    :try_start_14
    invoke-virtual {v1, p1}, Lorg/eclipse/jgit/revwalk/RevWalk;->parseCommit(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object p1
    :try_end_18
    .catchall {:try_start_14 .. :try_end_18} :catchall_1c

    .line 1228
    :try_start_18
    invoke-virtual {v1}, Lorg/eclipse/jgit/revwalk/RevWalk;->close()V

    return-object p1

    :catchall_1c
    move-exception v0

    invoke-virtual {v1}, Lorg/eclipse/jgit/revwalk/RevWalk;->close()V

    throw v0
    :try_end_21
    .catchall {:try_start_18 .. :try_end_21} :catchall_21

    :catchall_21
    move-exception p1

    if-eqz v0, :cond_2a

    if-eq v0, p1, :cond_29

    invoke-virtual {v0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_29
    move-object p1, v0

    :cond_2a
    throw p1
.end method

.method public peel(Lorg/eclipse/jgit/lib/Ref;)Lorg/eclipse/jgit/lib/Ref;
    .registers 3
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 1150
    :try_start_0
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/Repository;->getRefDatabase()Lorg/eclipse/jgit/lib/RefDatabase;

    move-result-object v0

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/lib/RefDatabase;->peel(Lorg/eclipse/jgit/lib/Ref;)Lorg/eclipse/jgit/lib/Ref;

    move-result-object p1
    :try_end_8
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_8} :catch_8

    :catch_8
    return-object p1
.end method

.method public readCherryPickHead()Lorg/eclipse/jgit/lib/ObjectId;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/eclipse/jgit/errors/NoWorkTreeException;
        }
    .end annotation

    .annotation runtime Lorg/eclipse/jgit/annotations/Nullable;
    .end annotation

    .line 1821
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/Repository;->isBare()Z

    move-result v0

    if-nez v0, :cond_1c

    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/Repository;->getDirectory()Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_1c

    const-string v0, "CHERRY_PICK_HEAD"

    .line 1824
    invoke-direct {p0, v0}, Lorg/eclipse/jgit/lib/Repository;->readGitDirectoryFile(Ljava/lang/String;)[B

    move-result-object v0

    if-nez v0, :cond_16

    const/4 v0, 0x0

    return-object v0

    :cond_16
    const/4 v1, 0x0

    .line 1828
    invoke-static {v0, v1}, Lorg/eclipse/jgit/lib/ObjectId;->fromString([BI)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v0

    return-object v0

    .line 1822
    :cond_1c
    new-instance v0, Lorg/eclipse/jgit/errors/NoWorkTreeException;

    invoke-direct {v0}, Lorg/eclipse/jgit/errors/NoWorkTreeException;-><init>()V

    throw v0
.end method

.method public readCommitEditMsg()Ljava/lang/String;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/eclipse/jgit/errors/NoWorkTreeException;
        }
    .end annotation

    .annotation runtime Lorg/eclipse/jgit/annotations/Nullable;
    .end annotation

    const-string v0, "COMMIT_EDITMSG"

    .line 1742
    invoke-direct {p0, v0}, Lorg/eclipse/jgit/lib/Repository;->readCommitMsgFile(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public readDirCache()Lorg/eclipse/jgit/dircache/DirCache;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/NoWorkTreeException;,
            Lorg/eclipse/jgit/errors/CorruptObjectException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 1252
    invoke-static {p0}, Lorg/eclipse/jgit/dircache/DirCache;->read(Lorg/eclipse/jgit/lib/Repository;)Lorg/eclipse/jgit/dircache/DirCache;

    move-result-object v0

    return-object v0
.end method

.method public readMergeCommitMsg()Ljava/lang/String;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/eclipse/jgit/errors/NoWorkTreeException;
        }
    .end annotation

    .annotation runtime Lorg/eclipse/jgit/annotations/Nullable;
    .end annotation

    const-string v0, "MERGE_MSG"

    .line 1708
    invoke-direct {p0, v0}, Lorg/eclipse/jgit/lib/Repository;->readCommitMsgFile(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public readMergeHeads()Ljava/util/List;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/lib/ObjectId;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/eclipse/jgit/errors/NoWorkTreeException;
        }
    .end annotation

    .annotation runtime Lorg/eclipse/jgit/annotations/Nullable;
    .end annotation

    .line 1776
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/Repository;->isBare()Z

    move-result v0

    if-nez v0, :cond_2e

    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/Repository;->getDirectory()Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_2e

    const-string v0, "MERGE_HEAD"

    .line 1779
    invoke-direct {p0, v0}, Lorg/eclipse/jgit/lib/Repository;->readGitDirectoryFile(Ljava/lang/String;)[B

    move-result-object v0

    if-nez v0, :cond_16

    const/4 v0, 0x0

    return-object v0

    .line 1783
    :cond_16
    new-instance v1, Ljava/util/LinkedList;

    invoke-direct {v1}, Ljava/util/LinkedList;-><init>()V

    const/4 v2, 0x0

    .line 1784
    :goto_1c
    array-length v3, v0

    if-lt v2, v3, :cond_20

    return-object v1

    .line 1785
    :cond_20
    invoke-static {v0, v2}, Lorg/eclipse/jgit/lib/ObjectId;->fromString([BI)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x28

    .line 1787
    invoke-static {v0, v2}, Lorg/eclipse/jgit/util/RawParseUtils;->nextLF([BI)I

    move-result v2

    goto :goto_1c

    .line 1777
    :cond_2e
    new-instance v0, Lorg/eclipse/jgit/errors/NoWorkTreeException;

    invoke-direct {v0}, Lorg/eclipse/jgit/errors/NoWorkTreeException;-><init>()V

    throw v0
.end method

.method public readOrigHead()Lorg/eclipse/jgit/lib/ObjectId;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/eclipse/jgit/errors/NoWorkTreeException;
        }
    .end annotation

    .annotation runtime Lorg/eclipse/jgit/annotations/Nullable;
    .end annotation

    .line 1910
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/Repository;->isBare()Z

    move-result v0

    if-nez v0, :cond_1c

    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/Repository;->getDirectory()Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_1c

    const-string v0, "ORIG_HEAD"

    .line 1913
    invoke-direct {p0, v0}, Lorg/eclipse/jgit/lib/Repository;->readGitDirectoryFile(Ljava/lang/String;)[B

    move-result-object v0

    if-eqz v0, :cond_1a

    const/4 v1, 0x0

    .line 1914
    invoke-static {v0, v1}, Lorg/eclipse/jgit/lib/ObjectId;->fromString([BI)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v0

    goto :goto_1b

    :cond_1a
    const/4 v0, 0x0

    :goto_1b
    return-object v0

    .line 1911
    :cond_1c
    new-instance v0, Lorg/eclipse/jgit/errors/NoWorkTreeException;

    invoke-direct {v0}, Lorg/eclipse/jgit/errors/NoWorkTreeException;-><init>()V

    throw v0
.end method

.method public readRebaseTodo(Ljava/lang/String;Z)Ljava/util/List;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Z)",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/lib/RebaseTodoLine;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2042
    new-instance v0, Lorg/eclipse/jgit/lib/RebaseTodoFile;

    invoke-direct {v0, p0}, Lorg/eclipse/jgit/lib/RebaseTodoFile;-><init>(Lorg/eclipse/jgit/lib/Repository;)V

    invoke-virtual {v0, p1, p2}, Lorg/eclipse/jgit/lib/RebaseTodoFile;->readRebaseTodo(Ljava/lang/String;Z)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public readRevertHead()Lorg/eclipse/jgit/lib/ObjectId;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/eclipse/jgit/errors/NoWorkTreeException;
        }
    .end annotation

    .annotation runtime Lorg/eclipse/jgit/annotations/Nullable;
    .end annotation

    .line 1844
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/Repository;->isBare()Z

    move-result v0

    if-nez v0, :cond_1c

    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/Repository;->getDirectory()Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_1c

    const-string v0, "REVERT_HEAD"

    .line 1847
    invoke-direct {p0, v0}, Lorg/eclipse/jgit/lib/Repository;->readGitDirectoryFile(Ljava/lang/String;)[B

    move-result-object v0

    if-nez v0, :cond_16

    const/4 v0, 0x0

    return-object v0

    :cond_16
    const/4 v1, 0x0

    .line 1850
    invoke-static {v0, v1}, Lorg/eclipse/jgit/lib/ObjectId;->fromString([BI)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v0

    return-object v0

    .line 1845
    :cond_1c
    new-instance v0, Lorg/eclipse/jgit/errors/NoWorkTreeException;

    invoke-direct {v0}, Lorg/eclipse/jgit/errors/NoWorkTreeException;-><init>()V

    throw v0
.end method

.method public readSquashCommitMsg()Ljava/lang/String;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .annotation runtime Lorg/eclipse/jgit/annotations/Nullable;
    .end annotation

    const-string v0, "SQUASH_MSG"

    .line 1931
    invoke-direct {p0, v0}, Lorg/eclipse/jgit/lib/Repository;->readCommitMsgFile(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public renameRef(Ljava/lang/String;Ljava/lang/String;)Lorg/eclipse/jgit/lib/RefRename;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 413
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/Repository;->getRefDatabase()Lorg/eclipse/jgit/lib/RefDatabase;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lorg/eclipse/jgit/lib/RefDatabase;->newRename(Ljava/lang/String;Ljava/lang/String;)Lorg/eclipse/jgit/lib/RefRename;

    move-result-object p1

    return-object p1
.end method

.method public resolve(Ljava/lang/String;)Lorg/eclipse/jgit/lib/ObjectId;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/AmbiguousObjectException;,
            Lorg/eclipse/jgit/errors/IncorrectObjectTypeException;,
            Lorg/eclipse/jgit/errors/RevisionSyntaxException;,
            Ljava/io/IOException;
        }
    .end annotation

    .annotation runtime Lorg/eclipse/jgit/annotations/Nullable;
    .end annotation

    const/4 v0, 0x0

    .line 470
    :try_start_1
    new-instance v1, Lorg/eclipse/jgit/revwalk/RevWalk;

    invoke-direct {v1, p0}, Lorg/eclipse/jgit/revwalk/RevWalk;-><init>(Lorg/eclipse/jgit/lib/Repository;)V
    :try_end_6
    .catchall {:try_start_1 .. :try_end_6} :catchall_34

    const/4 v2, 0x0

    .line 471
    :try_start_7
    invoke-virtual {v1, v2}, Lorg/eclipse/jgit/revwalk/RevWalk;->setRetainBody(Z)V

    .line 472
    invoke-direct {p0, v1, p1}, Lorg/eclipse/jgit/lib/Repository;->resolve(Lorg/eclipse/jgit/revwalk/RevWalk;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    .line 473
    instance-of v2, p1, Ljava/lang/String;

    if-eqz v2, :cond_28

    .line 474
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/lib/Repository;->findRef(Ljava/lang/String;)Lorg/eclipse/jgit/lib/Ref;

    move-result-object p1

    if-eqz p1, :cond_23

    .line 475
    invoke-interface {p1}, Lorg/eclipse/jgit/lib/Ref;->getLeaf()Lorg/eclipse/jgit/lib/Ref;

    move-result-object p1

    invoke-interface {p1}, Lorg/eclipse/jgit/lib/Ref;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p1
    :try_end_22
    .catchall {:try_start_7 .. :try_end_22} :catchall_2e

    goto :goto_24

    :cond_23
    move-object p1, v0

    .line 478
    :goto_24
    :try_start_24
    invoke-virtual {v1}, Lorg/eclipse/jgit/revwalk/RevWalk;->close()V
    :try_end_27
    .catchall {:try_start_24 .. :try_end_27} :catchall_34

    return-object p1

    .line 477
    :cond_28
    :try_start_28
    check-cast p1, Lorg/eclipse/jgit/lib/ObjectId;
    :try_end_2a
    .catchall {:try_start_28 .. :try_end_2a} :catchall_2e

    .line 478
    :try_start_2a
    invoke-virtual {v1}, Lorg/eclipse/jgit/revwalk/RevWalk;->close()V

    return-object p1

    :catchall_2e
    move-exception p1

    move-object v0, p1

    invoke-virtual {v1}, Lorg/eclipse/jgit/revwalk/RevWalk;->close()V

    throw v0
    :try_end_34
    .catchall {:try_start_2a .. :try_end_34} :catchall_34

    :catchall_34
    move-exception p1

    if-eqz v0, :cond_3d

    if-eq v0, p1, :cond_3c

    invoke-virtual {v0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_3c
    move-object p1, v0

    :cond_3d
    throw p1
.end method

.method public abstract scanForRepoChanges()V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public setGitwebDescription(Ljava/lang/String;)V
    .registers 3
    .param p1    # Ljava/lang/String;
        .annotation runtime Lorg/eclipse/jgit/annotations/Nullable;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1676
    new-instance p1, Ljava/io/IOException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->unsupportedRepositoryDescription:Ljava/lang/String;

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public shortenRemoteBranchName(Ljava/lang/String;)Ljava/lang/String;
    .registers 6
    .annotation runtime Lorg/eclipse/jgit/annotations/Nullable;
    .end annotation

    .line 1623
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/Repository;->getRemoteNames()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_8
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_10

    const/4 p1, 0x0

    return-object p1

    :cond_10
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 1624
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "refs/remotes/"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 1625
    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_8

    .line 1626
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public simplify(Ljava/lang/String;)Ljava/lang/String;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/AmbiguousObjectException;,
            Ljava/io/IOException;
        }
    .end annotation

    .annotation runtime Lorg/eclipse/jgit/annotations/Nullable;
    .end annotation

    const/4 v0, 0x0

    .line 496
    :try_start_1
    new-instance v1, Lorg/eclipse/jgit/revwalk/RevWalk;

    invoke-direct {v1, p0}, Lorg/eclipse/jgit/revwalk/RevWalk;-><init>(Lorg/eclipse/jgit/lib/Repository;)V
    :try_end_6
    .catchall {:try_start_1 .. :try_end_6} :catchall_2e

    const/4 v2, 0x1

    .line 497
    :try_start_7
    invoke-virtual {v1, v2}, Lorg/eclipse/jgit/revwalk/RevWalk;->setRetainBody(Z)V

    .line 498
    invoke-direct {p0, v1, p1}, Lorg/eclipse/jgit/lib/Repository;->resolve(Lorg/eclipse/jgit/revwalk/RevWalk;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    if-eqz p1, :cond_24

    .line 500
    instance-of v2, p1, Ljava/lang/String;

    if-eqz v2, :cond_1a

    .line 501
    check-cast p1, Ljava/lang/String;
    :try_end_16
    .catchall {:try_start_7 .. :try_end_16} :catchall_28

    .line 506
    :try_start_16
    invoke-virtual {v1}, Lorg/eclipse/jgit/revwalk/RevWalk;->close()V
    :try_end_19
    .catchall {:try_start_16 .. :try_end_19} :catchall_2e

    return-object p1

    .line 503
    :cond_1a
    :try_start_1a
    check-cast p1, Lorg/eclipse/jgit/lib/AnyObjectId;

    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/AnyObjectId;->getName()Ljava/lang/String;

    move-result-object p1
    :try_end_20
    .catchall {:try_start_1a .. :try_end_20} :catchall_28

    .line 506
    :try_start_20
    invoke-virtual {v1}, Lorg/eclipse/jgit/revwalk/RevWalk;->close()V

    return-object p1

    :cond_24
    invoke-virtual {v1}, Lorg/eclipse/jgit/revwalk/RevWalk;->close()V

    return-object v0

    :catchall_28
    move-exception p1

    move-object v0, p1

    invoke-virtual {v1}, Lorg/eclipse/jgit/revwalk/RevWalk;->close()V

    throw v0
    :try_end_2e
    .catchall {:try_start_20 .. :try_end_2e} :catchall_2e

    :catchall_2e
    move-exception p1

    if-eqz v0, :cond_37

    if-eq v0, p1, :cond_36

    invoke-virtual {v0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_36
    move-object p1, v0

    :cond_37
    throw p1
.end method

.method public toString()Ljava/lang/String;
    .registers 4

    .line 976
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/Repository;->getDirectory()Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_b

    .line 978
    invoke-virtual {v0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v0

    goto :goto_2e

    .line 980
    :cond_b
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v1, "-"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 981
    invoke-static {p0}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 980
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 982
    :goto_2e
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Repository["

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public updateRef(Ljava/lang/String;)Lorg/eclipse/jgit/lib/RefUpdate;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 378
    invoke-virtual {p0, p1, v0}, Lorg/eclipse/jgit/lib/Repository;->updateRef(Ljava/lang/String;Z)Lorg/eclipse/jgit/lib/RefUpdate;

    move-result-object p1

    return-object p1
.end method

.method public updateRef(Ljava/lang/String;Z)Lorg/eclipse/jgit/lib/RefUpdate;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 397
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/Repository;->getRefDatabase()Lorg/eclipse/jgit/lib/RefDatabase;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lorg/eclipse/jgit/lib/RefDatabase;->newUpdate(Ljava/lang/String;Z)Lorg/eclipse/jgit/lib/RefUpdate;

    move-result-object p1

    return-object p1
.end method

.method public writeCherryPickHead(Lorg/eclipse/jgit/lib/ObjectId;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    if-eqz p1, :cond_7

    .line 1863
    invoke-static {p1}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    goto :goto_8

    :cond_7
    const/4 p1, 0x0

    :goto_8
    const-string v0, "CHERRY_PICK_HEAD"

    .line 1865
    invoke-direct {p0, p1, v0}, Lorg/eclipse/jgit/lib/Repository;->writeHeadsFile(Ljava/util/List;Ljava/lang/String;)V

    return-void
.end method

.method public writeCommitEditMsg(Ljava/lang/String;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1757
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lorg/eclipse/jgit/lib/Repository;->gitDir:Ljava/io/File;

    const-string v2, "COMMIT_EDITMSG"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 1758
    invoke-direct {p0, v0, p1}, Lorg/eclipse/jgit/lib/Repository;->writeCommitMsg(Ljava/io/File;Ljava/lang/String;)V

    return-void
.end method

.method public writeMergeCommitMsg(Ljava/lang/String;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1723
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lorg/eclipse/jgit/lib/Repository;->gitDir:Ljava/io/File;

    const-string v2, "MERGE_MSG"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 1724
    invoke-direct {p0, v0, p1}, Lorg/eclipse/jgit/lib/Repository;->writeCommitMsg(Ljava/io/File;Ljava/lang/String;)V

    return-void
.end method

.method public writeMergeHeads(Ljava/util/List;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "+",
            "Lorg/eclipse/jgit/lib/ObjectId;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-string v0, "MERGE_HEAD"

    .line 1804
    invoke-direct {p0, p1, v0}, Lorg/eclipse/jgit/lib/Repository;->writeHeadsFile(Ljava/util/List;Ljava/lang/String;)V

    return-void
.end method

.method public writeOrigHead(Lorg/eclipse/jgit/lib/ObjectId;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    if-eqz p1, :cond_7

    .line 1892
    invoke-static {p1}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    goto :goto_8

    :cond_7
    const/4 p1, 0x0

    :goto_8
    const-string v0, "ORIG_HEAD"

    .line 1894
    invoke-direct {p0, p1, v0}, Lorg/eclipse/jgit/lib/Repository;->writeHeadsFile(Ljava/util/List;Ljava/lang/String;)V

    return-void
.end method

.method public writeRebaseTodoFile(Ljava/lang/String;Ljava/util/List;Z)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/lib/RebaseTodoLine;",
            ">;Z)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2061
    new-instance v0, Lorg/eclipse/jgit/lib/RebaseTodoFile;

    invoke-direct {v0, p0}, Lorg/eclipse/jgit/lib/RebaseTodoFile;-><init>(Lorg/eclipse/jgit/lib/Repository;)V

    invoke-virtual {v0, p1, p2, p3}, Lorg/eclipse/jgit/lib/RebaseTodoFile;->writeRebaseTodoFile(Ljava/lang/String;Ljava/util/List;Z)V

    return-void
.end method

.method public writeRevertHead(Lorg/eclipse/jgit/lib/ObjectId;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    if-eqz p1, :cond_7

    .line 1878
    invoke-static {p1}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    goto :goto_8

    :cond_7
    const/4 p1, 0x0

    :goto_8
    const-string v0, "REVERT_HEAD"

    .line 1880
    invoke-direct {p0, p1, v0}, Lorg/eclipse/jgit/lib/Repository;->writeHeadsFile(Ljava/util/List;Ljava/lang/String;)V

    return-void
.end method

.method public writeSquashCommitMsg(Ljava/lang/String;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1946
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lorg/eclipse/jgit/lib/Repository;->gitDir:Ljava/io/File;

    const-string v2, "SQUASH_MSG"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 1947
    invoke-direct {p0, v0, p1}, Lorg/eclipse/jgit/lib/Repository;->writeCommitMsg(Ljava/io/File;Ljava/lang/String;)V

    return-void
.end method

###### Class org.eclipse.jgit.lib.Repository$$ExternalSyntheticLambda0 (org.eclipse.jgit.lib.Repository$$ExternalSyntheticLambda0)
.class public final synthetic Lorg/eclipse/jgit/lib/Repository$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lorg/eclipse/jgit/events/IndexChangedListener;


# instance fields
.field public final synthetic f$0:Lorg/eclipse/jgit/lib/Repository;


# direct methods
.method public synthetic constructor <init>(Lorg/eclipse/jgit/lib/Repository;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/eclipse/jgit/lib/Repository$$ExternalSyntheticLambda0;->f$0:Lorg/eclipse/jgit/lib/Repository;

    return-void
.end method


# virtual methods
.method public final onIndexChanged(Lorg/eclipse/jgit/events/IndexChangedEvent;)V
    .registers 3

    iget-object v0, p0, Lorg/eclipse/jgit/lib/Repository$$ExternalSyntheticLambda0;->f$0:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/lib/Repository;->lambda$0$org-eclipse-jgit-lib-Repository(Lorg/eclipse/jgit/events/IndexChangedEvent;)V

    return-void
.end method
