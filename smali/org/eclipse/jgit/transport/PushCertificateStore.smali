###### Class org.eclipse.jgit.transport.PushCertificateStore (org.eclipse.jgit.transport.PushCertificateStore)
.class public Lorg/eclipse/jgit/transport/PushCertificateStore;
.super Ljava/lang/Object;
.source "PushCertificateStore.java"

# interfaces
.implements Ljava/lang/AutoCloseable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/transport/PushCertificateStore$PendingCert;
    }
.end annotation


# static fields
.field private static volatile synthetic $SWITCH_TABLE$org$eclipse$jgit$lib$RefUpdate$Result:[I = null

.field static final REF_NAME:Ljava/lang/String; = "refs/meta/push-certs"


# instance fields
.field commit:Lorg/eclipse/jgit/revwalk/RevCommit;

.field private final db:Lorg/eclipse/jgit/lib/Repository;

.field private final pending:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/transport/PushCertificateStore$PendingCert;",
            ">;"
        }
    .end annotation
.end field

.field reader:Lorg/eclipse/jgit/lib/ObjectReader;


# direct methods
.method static synthetic $SWITCH_TABLE$org$eclipse$jgit$lib$RefUpdate$Result()[I
    .registers 3

    .line 69
    sget-object v0, Lorg/eclipse/jgit/transport/PushCertificateStore;->$SWITCH_TABLE$org$eclipse$jgit$lib$RefUpdate$Result:[I

    if-eqz v0, :cond_5

    return-object v0

    :cond_5
    invoke-static {}, Lorg/eclipse/jgit/lib/RefUpdate$Result;->values()[Lorg/eclipse/jgit/lib/RefUpdate$Result;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    :try_start_c
    sget-object v1, Lorg/eclipse/jgit/lib/RefUpdate$Result;->FAST_FORWARD:Lorg/eclipse/jgit/lib/RefUpdate$Result;

    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/RefUpdate$Result;->ordinal()I

    move-result v1

    const/4 v2, 0x6

    aput v2, v0, v1
    :try_end_15
    .catch Ljava/lang/NoSuchFieldError; {:try_start_c .. :try_end_15} :catch_15

    :catch_15
    :try_start_15
    sget-object v1, Lorg/eclipse/jgit/lib/RefUpdate$Result;->FORCED:Lorg/eclipse/jgit/lib/RefUpdate$Result;

    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/RefUpdate$Result;->ordinal()I

    move-result v1

    const/4 v2, 0x5

    aput v2, v0, v1
    :try_end_1e
    .catch Ljava/lang/NoSuchFieldError; {:try_start_15 .. :try_end_1e} :catch_1e

    :catch_1e
    :try_start_1e
    sget-object v1, Lorg/eclipse/jgit/lib/RefUpdate$Result;->IO_FAILURE:Lorg/eclipse/jgit/lib/RefUpdate$Result;

    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/RefUpdate$Result;->ordinal()I

    move-result v1

    const/16 v2, 0x9

    aput v2, v0, v1
    :try_end_28
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1e .. :try_end_28} :catch_28

    :catch_28
    :try_start_28
    sget-object v1, Lorg/eclipse/jgit/lib/RefUpdate$Result;->LOCK_FAILURE:Lorg/eclipse/jgit/lib/RefUpdate$Result;

    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/RefUpdate$Result;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_31
    .catch Ljava/lang/NoSuchFieldError; {:try_start_28 .. :try_end_31} :catch_31

    :catch_31
    :try_start_31
    sget-object v1, Lorg/eclipse/jgit/lib/RefUpdate$Result;->NEW:Lorg/eclipse/jgit/lib/RefUpdate$Result;

    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/RefUpdate$Result;->ordinal()I

    move-result v1

    const/4 v2, 0x4

    aput v2, v0, v1
    :try_end_3a
    .catch Ljava/lang/NoSuchFieldError; {:try_start_31 .. :try_end_3a} :catch_3a

    :catch_3a
    :try_start_3a
    sget-object v1, Lorg/eclipse/jgit/lib/RefUpdate$Result;->NOT_ATTEMPTED:Lorg/eclipse/jgit/lib/RefUpdate$Result;

    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/RefUpdate$Result;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_43
    .catch Ljava/lang/NoSuchFieldError; {:try_start_3a .. :try_end_43} :catch_43

    :catch_43
    :try_start_43
    sget-object v1, Lorg/eclipse/jgit/lib/RefUpdate$Result;->NO_CHANGE:Lorg/eclipse/jgit/lib/RefUpdate$Result;

    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/RefUpdate$Result;->ordinal()I

    move-result v1

    const/4 v2, 0x3

    aput v2, v0, v1
    :try_end_4c
    .catch Ljava/lang/NoSuchFieldError; {:try_start_43 .. :try_end_4c} :catch_4c

    :catch_4c
    :try_start_4c
    sget-object v1, Lorg/eclipse/jgit/lib/RefUpdate$Result;->REJECTED:Lorg/eclipse/jgit/lib/RefUpdate$Result;

    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/RefUpdate$Result;->ordinal()I

    move-result v1

    const/4 v2, 0x7

    aput v2, v0, v1
    :try_end_55
    .catch Ljava/lang/NoSuchFieldError; {:try_start_4c .. :try_end_55} :catch_55

    :catch_55
    :try_start_55
    sget-object v1, Lorg/eclipse/jgit/lib/RefUpdate$Result;->REJECTED_CURRENT_BRANCH:Lorg/eclipse/jgit/lib/RefUpdate$Result;

    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/RefUpdate$Result;->ordinal()I

    move-result v1

    const/16 v2, 0x8

    aput v2, v0, v1
    :try_end_5f
    .catch Ljava/lang/NoSuchFieldError; {:try_start_55 .. :try_end_5f} :catch_5f

    :catch_5f
    :try_start_5f
    sget-object v1, Lorg/eclipse/jgit/lib/RefUpdate$Result;->REJECTED_MISSING_OBJECT:Lorg/eclipse/jgit/lib/RefUpdate$Result;

    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/RefUpdate$Result;->ordinal()I

    move-result v1

    const/16 v2, 0xb

    aput v2, v0, v1
    :try_end_69
    .catch Ljava/lang/NoSuchFieldError; {:try_start_5f .. :try_end_69} :catch_69

    :catch_69
    :try_start_69
    sget-object v1, Lorg/eclipse/jgit/lib/RefUpdate$Result;->REJECTED_OTHER_REASON:Lorg/eclipse/jgit/lib/RefUpdate$Result;

    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/RefUpdate$Result;->ordinal()I

    move-result v1

    const/16 v2, 0xc

    aput v2, v0, v1
    :try_end_73
    .catch Ljava/lang/NoSuchFieldError; {:try_start_69 .. :try_end_73} :catch_73

    :catch_73
    :try_start_73
    sget-object v1, Lorg/eclipse/jgit/lib/RefUpdate$Result;->RENAMED:Lorg/eclipse/jgit/lib/RefUpdate$Result;

    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/RefUpdate$Result;->ordinal()I

    move-result v1

    const/16 v2, 0xa

    aput v2, v0, v1
    :try_end_7d
    .catch Ljava/lang/NoSuchFieldError; {:try_start_73 .. :try_end_7d} :catch_7d

    :catch_7d
    sput-object v0, Lorg/eclipse/jgit/transport/PushCertificateStore;->$SWITCH_TABLE$org$eclipse$jgit$lib$RefUpdate$Result:[I

    return-object v0
.end method

.method public constructor <init>(Lorg/eclipse/jgit/lib/Repository;)V
    .registers 2

    .line 98
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 99
    iput-object p1, p0, Lorg/eclipse/jgit/transport/PushCertificateStore;->db:Lorg/eclipse/jgit/lib/Repository;

    .line 100
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lorg/eclipse/jgit/transport/PushCertificateStore;->pending:Ljava/util/List;

    return-void
.end method

.method private static buildMessage(Lorg/eclipse/jgit/transport/PushCertificate;)Ljava/lang/String;
    .registers 5

    .line 499
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 500
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/PushCertificate;->getCommands()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-ne v1, v3, :cond_31

    .line 502
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->storePushCertOneRef:Ljava/lang/String;

    new-array v3, v3, [Ljava/lang/Object;

    .line 503
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/PushCertificate;->getCommands()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lorg/eclipse/jgit/transport/ReceiveCommand;

    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/ReceiveCommand;->getRefName()Ljava/lang/String;

    move-result-object p0

    aput-object p0, v3, v2

    .line 501
    invoke-static {v1, v3}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_4e

    .line 506
    :cond_31
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->storePushCertMultipleRefs:Ljava/lang/String;

    new-array v3, v3, [Ljava/lang/Object;

    .line 507
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/PushCertificate;->getCommands()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    aput-object p0, v3, v2

    .line 505
    invoke-static {v1, v3}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :goto_4e
    const/16 p0, 0xa

    .line 509
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static commandsEqual(Lorg/eclipse/jgit/transport/ReceiveCommand;Lorg/eclipse/jgit/transport/ReceiveCommand;)Z
    .registers 6

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-eqz p0, :cond_33

    if-nez p1, :cond_7

    goto :goto_33

    .line 471
    :cond_7
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/ReceiveCommand;->getRefName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/ReceiveCommand;->getRefName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_32

    .line 472
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/ReceiveCommand;->getOldId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v2

    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/ReceiveCommand;->getOldId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v3

    invoke-virtual {v2, v3}, Lorg/eclipse/jgit/lib/ObjectId;->equals(Lorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result v2

    if-eqz v2, :cond_32

    .line 473
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/ReceiveCommand;->getNewId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p0

    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/ReceiveCommand;->getNewId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/lib/ObjectId;->equals(Lorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result p0

    if-eqz p0, :cond_32

    return v0

    :cond_32
    return v1

    :cond_33
    :goto_33
    if-ne p0, p1, :cond_36

    return v0

    :cond_36
    return v1
.end method

.method static synthetic lambda$1(Lorg/eclipse/jgit/transport/PushCertificateStore$PendingCert;Lorg/eclipse/jgit/transport/PushCertificateStore$PendingCert;)I
    .registers 4

    .line 409
    iget-object p0, p0, Lorg/eclipse/jgit/transport/PushCertificateStore$PendingCert;->ident:Lorg/eclipse/jgit/lib/PersonIdent;

    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/PersonIdent;->getWhen()Ljava/util/Date;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/Date;->getTime()J

    move-result-wide v0

    iget-object p0, p1, Lorg/eclipse/jgit/transport/PushCertificateStore$PendingCert;->ident:Lorg/eclipse/jgit/lib/PersonIdent;

    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/PersonIdent;->getWhen()Ljava/util/Date;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/Date;->getTime()J

    move-result-wide p0

    sub-long/2addr v0, p0

    .line 408
    invoke-static {v0, v1}, Ljava/lang/Long;->signum(J)I

    move-result p0

    return p0
.end method

.method private newDirCache()Lorg/eclipse/jgit/dircache/DirCache;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 413
    iget-object v0, p0, Lorg/eclipse/jgit/transport/PushCertificateStore;->commit:Lorg/eclipse/jgit/revwalk/RevCommit;

    if-eqz v0, :cond_f

    .line 414
    iget-object v1, p0, Lorg/eclipse/jgit/transport/PushCertificateStore;->reader:Lorg/eclipse/jgit/lib/ObjectReader;

    invoke-virtual {v0}, Lorg/eclipse/jgit/revwalk/RevCommit;->getTree()Lorg/eclipse/jgit/revwalk/RevTree;

    move-result-object v0

    invoke-static {v1, v0}, Lorg/eclipse/jgit/dircache/DirCache;->read(Lorg/eclipse/jgit/lib/ObjectReader;Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/dircache/DirCache;

    move-result-object v0

    return-object v0

    .line 416
    :cond_f
    invoke-static {}, Lorg/eclipse/jgit/dircache/DirCache;->newInCore()Lorg/eclipse/jgit/dircache/DirCache;

    move-result-object v0

    return-object v0
.end method

.method private newTreeWalk(Ljava/lang/String;)Lorg/eclipse/jgit/treewalk/TreeWalk;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 488
    iget-object v0, p0, Lorg/eclipse/jgit/transport/PushCertificateStore;->commit:Lorg/eclipse/jgit/revwalk/RevCommit;

    if-nez v0, :cond_6

    const/4 p1, 0x0

    return-object p1

    .line 491
    :cond_6
    iget-object v0, p0, Lorg/eclipse/jgit/transport/PushCertificateStore;->reader:Lorg/eclipse/jgit/lib/ObjectReader;

    invoke-static {p1}, Lorg/eclipse/jgit/transport/PushCertificateStore;->pathName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const/4 v1, 0x1

    new-array v1, v1, [Lorg/eclipse/jgit/lib/AnyObjectId;

    iget-object v2, p0, Lorg/eclipse/jgit/transport/PushCertificateStore;->commit:Lorg/eclipse/jgit/revwalk/RevCommit;

    invoke-virtual {v2}, Lorg/eclipse/jgit/revwalk/RevCommit;->getTree()Lorg/eclipse/jgit/revwalk/RevTree;

    move-result-object v2

    const/4 v3, 0x0

    aput-object v2, v1, v3

    invoke-static {v0, p1, v1}, Lorg/eclipse/jgit/treewalk/TreeWalk;->forPath(Lorg/eclipse/jgit/lib/ObjectReader;Ljava/lang/String;[Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/treewalk/TreeWalk;

    move-result-object p1

    return-object p1
.end method

.method static pathName(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 495
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string p0, "@{cert}"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static read(Lorg/eclipse/jgit/treewalk/TreeWalk;)Lorg/eclipse/jgit/transport/PushCertificate;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    if-eqz p0, :cond_58

    const/4 v1, 0x0

    .line 252
    invoke-virtual {p0, v1}, Lorg/eclipse/jgit/treewalk/TreeWalk;->getRawMode(I)I

    move-result v2

    const v3, 0x8000

    and-int/2addr v2, v3

    if-eq v2, v3, :cond_f

    goto :goto_58

    .line 256
    :cond_f
    invoke-virtual {p0}, Lorg/eclipse/jgit/treewalk/TreeWalk;->getObjectReader()Lorg/eclipse/jgit/lib/ObjectReader;

    move-result-object v2

    invoke-virtual {p0, v1}, Lorg/eclipse/jgit/treewalk/TreeWalk;->getObjectId(I)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p0

    const/4 v1, 0x3

    invoke-virtual {v2, p0, v1}, Lorg/eclipse/jgit/lib/ObjectReader;->open(Lorg/eclipse/jgit/lib/AnyObjectId;I)Lorg/eclipse/jgit/lib/ObjectLoader;

    move-result-object p0

    .line 257
    :try_start_1c
    invoke-virtual {p0}, Lorg/eclipse/jgit/lib/ObjectLoader;->openStream()Lorg/eclipse/jgit/lib/ObjectStream;

    move-result-object p0
    :try_end_20
    .catchall {:try_start_1c .. :try_end_20} :catchall_4e

    .line 258
    :try_start_20
    new-instance v1, Ljava/io/BufferedReader;

    .line 259
    new-instance v2, Ljava/io/InputStreamReader;

    sget-object v3, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v2, p0, v3}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/nio/charset/Charset;)V

    .line 258
    invoke-direct {v1, v2}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_2c
    .catchall {:try_start_20 .. :try_end_2c} :catchall_3e

    .line 260
    :try_start_2c
    invoke-static {v1}, Lorg/eclipse/jgit/transport/PushCertificateParser;->fromReader(Ljava/io/Reader;)Lorg/eclipse/jgit/transport/PushCertificate;

    move-result-object v2
    :try_end_30
    .catchall {:try_start_2c .. :try_end_30} :catchall_39

    .line 261
    :try_start_30
    invoke-virtual {v1}, Ljava/io/Reader;->close()V
    :try_end_33
    .catchall {:try_start_30 .. :try_end_33} :catchall_3e

    if-eqz p0, :cond_38

    :try_start_35
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_38
    .catchall {:try_start_35 .. :try_end_38} :catchall_4e

    :cond_38
    return-object v2

    :catchall_39
    move-exception v0

    :try_start_3a
    invoke-virtual {v1}, Ljava/io/Reader;->close()V

    throw v0
    :try_end_3e
    .catchall {:try_start_3a .. :try_end_3e} :catchall_3e

    :catchall_3e
    move-exception v1

    if-nez v0, :cond_43

    move-object v0, v1

    goto :goto_48

    :cond_43
    if-eq v0, v1, :cond_48

    :try_start_45
    invoke-virtual {v0, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_48
    :goto_48
    if-eqz p0, :cond_4d

    invoke-virtual {p0}, Ljava/io/InputStream;->close()V

    :cond_4d
    throw v0
    :try_end_4e
    .catchall {:try_start_45 .. :try_end_4e} :catchall_4e

    :catchall_4e
    move-exception p0

    if-eqz v0, :cond_57

    if-eq v0, p0, :cond_56

    invoke-virtual {v0, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_56
    move-object p0, v0

    :cond_57
    throw p0

    :cond_58
    :goto_58
    return-object v0
.end method

.method private saveCert(Lorg/eclipse/jgit/lib/ObjectInserter;Lorg/eclipse/jgit/dircache/DirCache;Lorg/eclipse/jgit/transport/PushCertificateStore$PendingCert;Lorg/eclipse/jgit/lib/ObjectId;)Lorg/eclipse/jgit/lib/ObjectId;
    .registers 13
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 422
    iget-object v0, p3, Lorg/eclipse/jgit/transport/PushCertificateStore$PendingCert;->matching:Ljava/util/Collection;

    if-eqz v0, :cond_2d

    .line 423
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 424
    iget-object v1, p3, Lorg/eclipse/jgit/transport/PushCertificateStore$PendingCert;->matching:Ljava/util/Collection;

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_f
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_16

    goto :goto_2e

    :cond_16
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/eclipse/jgit/transport/ReceiveCommand;

    .line 425
    invoke-virtual {v2}, Lorg/eclipse/jgit/transport/ReceiveCommand;->getRefName()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v0, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    if-nez v2, :cond_27

    goto :goto_f

    .line 426
    :cond_27
    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-direct {p1}, Ljava/lang/IllegalStateException;-><init>()V

    throw p1

    :cond_2d
    const/4 v0, 0x0

    .line 433
    :goto_2e
    invoke-virtual {p2}, Lorg/eclipse/jgit/dircache/DirCache;->editor()Lorg/eclipse/jgit/dircache/DirCacheEditor;

    move-result-object v1

    .line 434
    new-instance v2, Ljava/lang/StringBuilder;

    iget-object v3, p3, Lorg/eclipse/jgit/transport/PushCertificateStore$PendingCert;->cert:Lorg/eclipse/jgit/transport/PushCertificate;

    invoke-virtual {v3}, Lorg/eclipse/jgit/transport/PushCertificate;->toText()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p3, Lorg/eclipse/jgit/transport/PushCertificateStore$PendingCert;->cert:Lorg/eclipse/jgit/transport/PushCertificate;

    invoke-virtual {v3}, Lorg/eclipse/jgit/transport/PushCertificate;->getSignature()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 435
    sget-object v3, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v2, v3}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v2

    const/4 v3, 0x3

    invoke-virtual {p1, v3, v2}, Lorg/eclipse/jgit/lib/ObjectInserter;->insert(I[B)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v2

    .line 437
    iget-object v3, p3, Lorg/eclipse/jgit/transport/PushCertificateStore$PendingCert;->cert:Lorg/eclipse/jgit/transport/PushCertificate;

    invoke-virtual {v3}, Lorg/eclipse/jgit/transport/PushCertificate;->getCommands()Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    const/4 v4, 0x0

    :goto_65
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    const/4 v6, 0x1

    if-nez v5, :cond_a7

    if-nez v4, :cond_6f

    return-object p4

    .line 453
    :cond_6f
    invoke-virtual {v1}, Lorg/eclipse/jgit/dircache/DirCacheEditor;->finish()V

    .line 454
    new-instance v0, Lorg/eclipse/jgit/lib/CommitBuilder;

    invoke-direct {v0}, Lorg/eclipse/jgit/lib/CommitBuilder;-><init>()V

    .line 455
    iget-object v1, p3, Lorg/eclipse/jgit/transport/PushCertificateStore$PendingCert;->ident:Lorg/eclipse/jgit/lib/PersonIdent;

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/lib/CommitBuilder;->setAuthor(Lorg/eclipse/jgit/lib/PersonIdent;)V

    .line 456
    iget-object v1, p3, Lorg/eclipse/jgit/transport/PushCertificateStore$PendingCert;->ident:Lorg/eclipse/jgit/lib/PersonIdent;

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/lib/CommitBuilder;->setCommitter(Lorg/eclipse/jgit/lib/PersonIdent;)V

    .line 457
    invoke-virtual {p2, p1}, Lorg/eclipse/jgit/dircache/DirCache;->writeTree(Lorg/eclipse/jgit/lib/ObjectInserter;)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p2

    invoke-virtual {v0, p2}, Lorg/eclipse/jgit/lib/CommitBuilder;->setTreeId(Lorg/eclipse/jgit/lib/AnyObjectId;)V

    if-eqz p4, :cond_8e

    .line 459
    invoke-virtual {v0, p4}, Lorg/eclipse/jgit/lib/CommitBuilder;->setParentId(Lorg/eclipse/jgit/lib/AnyObjectId;)V

    goto :goto_95

    .line 461
    :cond_8e
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object p2

    invoke-virtual {v0, p2}, Lorg/eclipse/jgit/lib/CommitBuilder;->setParentIds(Ljava/util/List;)V

    .line 463
    :goto_95
    iget-object p2, p3, Lorg/eclipse/jgit/transport/PushCertificateStore$PendingCert;->cert:Lorg/eclipse/jgit/transport/PushCertificate;

    invoke-static {p2}, Lorg/eclipse/jgit/transport/PushCertificateStore;->buildMessage(Lorg/eclipse/jgit/transport/PushCertificate;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Lorg/eclipse/jgit/lib/CommitBuilder;->setMessage(Ljava/lang/String;)V

    .line 464
    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/CommitBuilder;->build()[B

    move-result-object p2

    invoke-virtual {p1, v6, p2}, Lorg/eclipse/jgit/lib/ObjectInserter;->insert(I[B)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p1

    return-object p1

    .line 437
    :cond_a7
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lorg/eclipse/jgit/transport/ReceiveCommand;

    if-eqz v0, :cond_c0

    .line 438
    invoke-virtual {v5}, Lorg/eclipse/jgit/transport/ReceiveCommand;->getRefName()Ljava/lang/String;

    move-result-object v7

    invoke-interface {v0, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lorg/eclipse/jgit/transport/ReceiveCommand;

    invoke-static {v5, v7}, Lorg/eclipse/jgit/transport/PushCertificateStore;->commandsEqual(Lorg/eclipse/jgit/transport/ReceiveCommand;Lorg/eclipse/jgit/transport/ReceiveCommand;)Z

    move-result v7

    if-nez v7, :cond_c0

    goto :goto_65

    .line 442
    :cond_c0
    new-instance v4, Lorg/eclipse/jgit/transport/PushCertificateStore$2;

    invoke-virtual {v5}, Lorg/eclipse/jgit/transport/ReceiveCommand;->getRefName()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lorg/eclipse/jgit/transport/PushCertificateStore;->pathName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, p0, v5, v2}, Lorg/eclipse/jgit/transport/PushCertificateStore$2;-><init>(Lorg/eclipse/jgit/transport/PushCertificateStore;Ljava/lang/String;Lorg/eclipse/jgit/lib/ObjectId;)V

    invoke-virtual {v1, v4}, Lorg/eclipse/jgit/dircache/DirCacheEditor;->add(Lorg/eclipse/jgit/dircache/DirCacheEditor$PathEdit;)V

    move v4, v6

    goto :goto_65
.end method

.method private static sortPending(Ljava/util/List;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/transport/PushCertificateStore$PendingCert;",
            ">;)V"
        }
    .end annotation

    .line 408
    new-instance v0, Lorg/eclipse/jgit/transport/PushCertificateStore$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lorg/eclipse/jgit/transport/PushCertificateStore$$ExternalSyntheticLambda0;-><init>()V

    invoke-static {p0, v0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    return-void
.end method

.method private updateRef(Lorg/eclipse/jgit/lib/ObjectId;)Lorg/eclipse/jgit/lib/RefUpdate$Result;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 477
    iget-object v0, p0, Lorg/eclipse/jgit/transport/PushCertificateStore;->db:Lorg/eclipse/jgit/lib/Repository;

    const-string v1, "refs/meta/push-certs"

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/lib/Repository;->updateRef(Ljava/lang/String;)Lorg/eclipse/jgit/lib/RefUpdate;

    move-result-object v0

    .line 478
    iget-object v1, p0, Lorg/eclipse/jgit/transport/PushCertificateStore;->commit:Lorg/eclipse/jgit/revwalk/RevCommit;

    if-eqz v1, :cond_d

    goto :goto_11

    :cond_d
    invoke-static {}, Lorg/eclipse/jgit/lib/ObjectId;->zeroId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v1

    :goto_11
    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/lib/RefUpdate;->setExpectedOldObjectId(Lorg/eclipse/jgit/lib/AnyObjectId;)V

    .line 479
    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/lib/RefUpdate;->setNewObjectId(Lorg/eclipse/jgit/lib/AnyObjectId;)V

    .line 480
    iget-object p1, p0, Lorg/eclipse/jgit/transport/PushCertificateStore;->pending:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/eclipse/jgit/transport/PushCertificateStore$PendingCert;

    iget-object p1, p1, Lorg/eclipse/jgit/transport/PushCertificateStore$PendingCert;->ident:Lorg/eclipse/jgit/lib/PersonIdent;

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/lib/RefUpdate;->setRefLogIdent(Lorg/eclipse/jgit/lib/PersonIdent;)V

    .line 481
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p1

    iget-object p1, p1, Lorg/eclipse/jgit/internal/JGitText;->storePushCertReflog:Ljava/lang/String;

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Lorg/eclipse/jgit/lib/RefUpdate;->setRefLogMessage(Ljava/lang/String;Z)V

    const/4 p1, 0x0

    .line 482
    :try_start_35
    new-instance v1, Lorg/eclipse/jgit/revwalk/RevWalk;

    iget-object v2, p0, Lorg/eclipse/jgit/transport/PushCertificateStore;->reader:Lorg/eclipse/jgit/lib/ObjectReader;

    invoke-direct {v1, v2}, Lorg/eclipse/jgit/revwalk/RevWalk;-><init>(Lorg/eclipse/jgit/lib/ObjectReader;)V
    :try_end_3c
    .catchall {:try_start_35 .. :try_end_3c} :catchall_49

    .line 483
    :try_start_3c
    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/lib/RefUpdate;->update(Lorg/eclipse/jgit/revwalk/RevWalk;)Lorg/eclipse/jgit/lib/RefUpdate$Result;

    move-result-object v0
    :try_end_40
    .catchall {:try_start_3c .. :try_end_40} :catchall_44

    .line 484
    :try_start_40
    invoke-virtual {v1}, Lorg/eclipse/jgit/revwalk/RevWalk;->close()V

    return-object v0

    :catchall_44
    move-exception p1

    invoke-virtual {v1}, Lorg/eclipse/jgit/revwalk/RevWalk;->close()V

    throw p1
    :try_end_49
    .catchall {:try_start_40 .. :try_end_49} :catchall_49

    :catchall_49
    move-exception v0

    if-eqz p1, :cond_52

    if-eq p1, v0, :cond_53

    invoke-virtual {p1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_53

    :cond_52
    move-object p1, v0

    :cond_53
    :goto_53
    throw p1
.end method

.method private write()Lorg/eclipse/jgit/lib/ObjectId;
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 388
    iget-object v0, p0, Lorg/eclipse/jgit/transport/PushCertificateStore;->pending:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_a

    return-object v1

    .line 391
    :cond_a
    iget-object v0, p0, Lorg/eclipse/jgit/transport/PushCertificateStore;->reader:Lorg/eclipse/jgit/lib/ObjectReader;

    if-nez v0, :cond_11

    .line 392
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/PushCertificateStore;->load()V

    .line 394
    :cond_11
    iget-object v0, p0, Lorg/eclipse/jgit/transport/PushCertificateStore;->pending:Ljava/util/List;

    invoke-static {v0}, Lorg/eclipse/jgit/transport/PushCertificateStore;->sortPending(Ljava/util/List;)V

    .line 396
    iget-object v0, p0, Lorg/eclipse/jgit/transport/PushCertificateStore;->commit:Lorg/eclipse/jgit/revwalk/RevCommit;

    .line 397
    invoke-direct {p0}, Lorg/eclipse/jgit/transport/PushCertificateStore;->newDirCache()Lorg/eclipse/jgit/dircache/DirCache;

    move-result-object v2

    .line 398
    :try_start_1c
    iget-object v3, p0, Lorg/eclipse/jgit/transport/PushCertificateStore;->db:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v3}, Lorg/eclipse/jgit/lib/Repository;->newObjectInserter()Lorg/eclipse/jgit/lib/ObjectInserter;

    move-result-object v3
    :try_end_22
    .catchall {:try_start_1c .. :try_end_22} :catchall_4a

    .line 399
    :try_start_22
    iget-object v4, p0, Lorg/eclipse/jgit/transport/PushCertificateStore;->pending:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_28
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-nez v5, :cond_37

    .line 402
    invoke-virtual {v3}, Lorg/eclipse/jgit/lib/ObjectInserter;->flush()V
    :try_end_31
    .catchall {:try_start_22 .. :try_end_31} :catchall_42

    if-eqz v3, :cond_36

    .line 404
    :try_start_33
    invoke-virtual {v3}, Lorg/eclipse/jgit/lib/ObjectInserter;->close()V
    :try_end_36
    .catchall {:try_start_33 .. :try_end_36} :catchall_4a

    :cond_36
    return-object v0

    .line 399
    :cond_37
    :try_start_37
    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lorg/eclipse/jgit/transport/PushCertificateStore$PendingCert;

    .line 400
    invoke-direct {p0, v3, v2, v5, v0}, Lorg/eclipse/jgit/transport/PushCertificateStore;->saveCert(Lorg/eclipse/jgit/lib/ObjectInserter;Lorg/eclipse/jgit/dircache/DirCache;Lorg/eclipse/jgit/transport/PushCertificateStore$PendingCert;Lorg/eclipse/jgit/lib/ObjectId;)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v0
    :try_end_41
    .catchall {:try_start_37 .. :try_end_41} :catchall_42

    goto :goto_28

    :catchall_42
    move-exception v0

    move-object v1, v0

    if-eqz v3, :cond_49

    .line 404
    :try_start_46
    invoke-virtual {v3}, Lorg/eclipse/jgit/lib/ObjectInserter;->close()V

    :cond_49
    throw v1
    :try_end_4a
    .catchall {:try_start_46 .. :try_end_4a} :catchall_4a

    :catchall_4a
    move-exception v0

    if-eqz v1, :cond_53

    if-eq v1, v0, :cond_52

    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_52
    move-object v0, v1

    :cond_53
    throw v0
.end method


# virtual methods
.method public clear()V
    .registers 2

    .line 384
    iget-object v0, p0, Lorg/eclipse/jgit/transport/PushCertificateStore;->pending:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    return-void
.end method

.method public close()V
    .registers 2

    .line 113
    iget-object v0, p0, Lorg/eclipse/jgit/transport/PushCertificateStore;->reader:Lorg/eclipse/jgit/lib/ObjectReader;

    if-eqz v0, :cond_c

    .line 114
    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/ObjectReader;->close()V

    const/4 v0, 0x0

    .line 115
    iput-object v0, p0, Lorg/eclipse/jgit/transport/PushCertificateStore;->reader:Lorg/eclipse/jgit/lib/ObjectReader;

    .line 116
    iput-object v0, p0, Lorg/eclipse/jgit/transport/PushCertificateStore;->commit:Lorg/eclipse/jgit/revwalk/RevCommit;

    :cond_c
    return-void
.end method

.method public get(Ljava/lang/String;)Lorg/eclipse/jgit/transport/PushCertificate;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 135
    iget-object v0, p0, Lorg/eclipse/jgit/transport/PushCertificateStore;->reader:Lorg/eclipse/jgit/lib/ObjectReader;

    if-nez v0, :cond_7

    .line 136
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/PushCertificateStore;->load()V

    :cond_7
    const/4 v0, 0x0

    .line 138
    :try_start_8
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/transport/PushCertificateStore;->newTreeWalk(Ljava/lang/String;)Lorg/eclipse/jgit/treewalk/TreeWalk;

    move-result-object p1
    :try_end_c
    .catchall {:try_start_8 .. :try_end_c} :catchall_1d

    .line 139
    :try_start_c
    invoke-static {p1}, Lorg/eclipse/jgit/transport/PushCertificateStore;->read(Lorg/eclipse/jgit/treewalk/TreeWalk;)Lorg/eclipse/jgit/transport/PushCertificate;

    move-result-object v1
    :try_end_10
    .catchall {:try_start_c .. :try_end_10} :catchall_16

    if-eqz p1, :cond_15

    .line 140
    :try_start_12
    invoke-virtual {p1}, Lorg/eclipse/jgit/treewalk/TreeWalk;->close()V

    :cond_15
    return-object v1

    :catchall_16
    move-exception v0

    if-eqz p1, :cond_1c

    invoke-virtual {p1}, Lorg/eclipse/jgit/treewalk/TreeWalk;->close()V

    :cond_1c
    throw v0
    :try_end_1d
    .catchall {:try_start_12 .. :try_end_1d} :catchall_1d

    :catchall_1d
    move-exception p1

    if-eqz v0, :cond_26

    if-eq v0, p1, :cond_25

    invoke-virtual {v0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_25
    move-object p1, v0

    :cond_26
    throw p1
.end method

.method public getAll(Ljava/lang/String;)Ljava/lang/Iterable;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/lang/Iterable<",
            "Lorg/eclipse/jgit/transport/PushCertificate;",
            ">;"
        }
    .end annotation

    .line 162
    new-instance v0, Lorg/eclipse/jgit/transport/PushCertificateStore$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0, p1}, Lorg/eclipse/jgit/transport/PushCertificateStore$$ExternalSyntheticLambda1;-><init>(Lorg/eclipse/jgit/transport/PushCertificateStore;Ljava/lang/String;)V

    return-object v0
.end method

.method synthetic lambda$0$org-eclipse-jgit-transport-PushCertificateStore(Ljava/lang/String;)Ljava/util/Iterator;
    .registers 3

    .line 162
    new-instance v0, Lorg/eclipse/jgit/transport/PushCertificateStore$1;

    invoke-direct {v0, p0, p1}, Lorg/eclipse/jgit/transport/PushCertificateStore$1;-><init>(Lorg/eclipse/jgit/transport/PushCertificateStore;Ljava/lang/String;)V

    return-object v0
.end method

.method load()V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 239
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/PushCertificateStore;->close()V

    .line 240
    iget-object v0, p0, Lorg/eclipse/jgit/transport/PushCertificateStore;->db:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/Repository;->newObjectReader()Lorg/eclipse/jgit/lib/ObjectReader;

    move-result-object v0

    iput-object v0, p0, Lorg/eclipse/jgit/transport/PushCertificateStore;->reader:Lorg/eclipse/jgit/lib/ObjectReader;

    .line 241
    iget-object v0, p0, Lorg/eclipse/jgit/transport/PushCertificateStore;->db:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/Repository;->getRefDatabase()Lorg/eclipse/jgit/lib/RefDatabase;

    move-result-object v0

    const-string v1, "refs/meta/push-certs"

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/lib/RefDatabase;->exactRef(Ljava/lang/String;)Lorg/eclipse/jgit/lib/Ref;

    move-result-object v0

    if-nez v0, :cond_1a

    return-void

    :cond_1a
    const/4 v1, 0x0

    .line 246
    :try_start_1b
    new-instance v2, Lorg/eclipse/jgit/revwalk/RevWalk;

    iget-object v3, p0, Lorg/eclipse/jgit/transport/PushCertificateStore;->reader:Lorg/eclipse/jgit/lib/ObjectReader;

    invoke-direct {v2, v3}, Lorg/eclipse/jgit/revwalk/RevWalk;-><init>(Lorg/eclipse/jgit/lib/ObjectReader;)V
    :try_end_22
    .catchall {:try_start_1b .. :try_end_22} :catchall_36

    .line 247
    :try_start_22
    invoke-interface {v0}, Lorg/eclipse/jgit/lib/Ref;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v0

    invoke-virtual {v2, v0}, Lorg/eclipse/jgit/revwalk/RevWalk;->parseCommit(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object v0

    iput-object v0, p0, Lorg/eclipse/jgit/transport/PushCertificateStore;->commit:Lorg/eclipse/jgit/revwalk/RevCommit;
    :try_end_2c
    .catchall {:try_start_22 .. :try_end_2c} :catchall_30

    .line 248
    :try_start_2c
    invoke-virtual {v2}, Lorg/eclipse/jgit/revwalk/RevWalk;->close()V

    return-void

    :catchall_30
    move-exception v0

    move-object v1, v0

    invoke-virtual {v2}, Lorg/eclipse/jgit/revwalk/RevWalk;->close()V

    throw v1
    :try_end_36
    .catchall {:try_start_2c .. :try_end_36} :catchall_36

    :catchall_36
    move-exception v0

    if-eqz v1, :cond_3f

    if-eq v1, v0, :cond_3e

    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_3e
    move-object v0, v1

    :cond_3f
    throw v0
.end method

.method public put(Lorg/eclipse/jgit/transport/PushCertificate;Lorg/eclipse/jgit/lib/PersonIdent;)V
    .registers 4

    const/4 v0, 0x0

    .line 283
    invoke-virtual {p0, p1, p2, v0}, Lorg/eclipse/jgit/transport/PushCertificateStore;->put(Lorg/eclipse/jgit/transport/PushCertificate;Lorg/eclipse/jgit/lib/PersonIdent;Ljava/util/Collection;)V

    return-void
.end method

.method public put(Lorg/eclipse/jgit/transport/PushCertificate;Lorg/eclipse/jgit/lib/PersonIdent;Ljava/util/Collection;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/transport/PushCertificate;",
            "Lorg/eclipse/jgit/lib/PersonIdent;",
            "Ljava/util/Collection<",
            "Lorg/eclipse/jgit/transport/ReceiveCommand;",
            ">;)V"
        }
    .end annotation

    .line 310
    iget-object v0, p0, Lorg/eclipse/jgit/transport/PushCertificateStore;->pending:Ljava/util/List;

    new-instance v1, Lorg/eclipse/jgit/transport/PushCertificateStore$PendingCert;

    invoke-direct {v1, p1, p2, p3}, Lorg/eclipse/jgit/transport/PushCertificateStore$PendingCert;-><init>(Lorg/eclipse/jgit/transport/PushCertificate;Lorg/eclipse/jgit/lib/PersonIdent;Ljava/util/Collection;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public save()Lorg/eclipse/jgit/lib/RefUpdate$Result;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 329
    invoke-direct {p0}, Lorg/eclipse/jgit/transport/PushCertificateStore;->write()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v0

    if-nez v0, :cond_9

    .line 331
    sget-object v0, Lorg/eclipse/jgit/lib/RefUpdate$Result;->NO_CHANGE:Lorg/eclipse/jgit/lib/RefUpdate$Result;

    return-object v0

    :cond_9
    const/4 v1, 0x0

    .line 333
    :try_start_a
    iget-object v2, p0, Lorg/eclipse/jgit/transport/PushCertificateStore;->db:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v2}, Lorg/eclipse/jgit/lib/Repository;->newObjectInserter()Lorg/eclipse/jgit/lib/ObjectInserter;

    move-result-object v2
    :try_end_10
    .catchall {:try_start_a .. :try_end_10} :catchall_3e

    .line 334
    :try_start_10
    invoke-direct {p0, v0}, Lorg/eclipse/jgit/transport/PushCertificateStore;->updateRef(Lorg/eclipse/jgit/lib/ObjectId;)Lorg/eclipse/jgit/lib/RefUpdate$Result;

    move-result-object v0

    .line 335
    invoke-static {}, Lorg/eclipse/jgit/transport/PushCertificateStore;->$SWITCH_TABLE$org$eclipse$jgit$lib$RefUpdate$Result()[I

    move-result-object v3

    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/RefUpdate$Result;->ordinal()I

    move-result v4

    aget v3, v3, v4

    const/4 v4, 0x3

    if-eq v3, v4, :cond_28

    const/4 v4, 0x4

    if-eq v3, v4, :cond_28

    const/4 v4, 0x6

    if-eq v3, v4, :cond_28

    goto :goto_2d

    .line 339
    :cond_28
    iget-object v3, p0, Lorg/eclipse/jgit/transport/PushCertificateStore;->pending:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->clear()V
    :try_end_2d
    .catchall {:try_start_10 .. :try_end_2d} :catchall_36

    :goto_2d
    if-eqz v2, :cond_32

    .line 345
    :try_start_2f
    invoke-virtual {v2}, Lorg/eclipse/jgit/lib/ObjectInserter;->close()V
    :try_end_32
    .catchall {:try_start_2f .. :try_end_32} :catchall_3e

    .line 346
    :cond_32
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/PushCertificateStore;->close()V

    return-object v0

    :catchall_36
    move-exception v0

    move-object v1, v0

    if-eqz v2, :cond_3d

    .line 345
    :try_start_3a
    invoke-virtual {v2}, Lorg/eclipse/jgit/lib/ObjectInserter;->close()V

    :cond_3d
    throw v1
    :try_end_3e
    .catchall {:try_start_3a .. :try_end_3e} :catchall_3e

    :catchall_3e
    move-exception v0

    if-eqz v1, :cond_47

    if-eq v1, v0, :cond_46

    :try_start_43
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_46
    move-object v0, v1

    :cond_47
    throw v0
    :try_end_48
    .catchall {:try_start_43 .. :try_end_48} :catchall_48

    :catchall_48
    move-exception v0

    .line 346
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/PushCertificateStore;->close()V

    .line 347
    throw v0
.end method

.method public save(Lorg/eclipse/jgit/lib/BatchRefUpdate;)Z
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 370
    invoke-direct {p0}, Lorg/eclipse/jgit/transport/PushCertificateStore;->write()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v0

    if-eqz v0, :cond_24

    .line 371
    iget-object v1, p0, Lorg/eclipse/jgit/transport/PushCertificateStore;->commit:Lorg/eclipse/jgit/revwalk/RevCommit;

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/lib/ObjectId;->equals(Lorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result v1

    if-eqz v1, :cond_f

    goto :goto_24

    .line 374
    :cond_f
    new-instance v1, Lorg/eclipse/jgit/transport/ReceiveCommand;

    .line 375
    iget-object v2, p0, Lorg/eclipse/jgit/transport/PushCertificateStore;->commit:Lorg/eclipse/jgit/revwalk/RevCommit;

    if-eqz v2, :cond_16

    goto :goto_1a

    :cond_16
    invoke-static {}, Lorg/eclipse/jgit/lib/ObjectId;->zeroId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v2

    :goto_1a
    const-string v3, "refs/meta/push-certs"

    invoke-direct {v1, v2, v0, v3}, Lorg/eclipse/jgit/transport/ReceiveCommand;-><init>(Lorg/eclipse/jgit/lib/ObjectId;Lorg/eclipse/jgit/lib/ObjectId;Ljava/lang/String;)V

    .line 374
    invoke-virtual {p1, v1}, Lorg/eclipse/jgit/lib/BatchRefUpdate;->addCommand(Lorg/eclipse/jgit/transport/ReceiveCommand;)Lorg/eclipse/jgit/lib/BatchRefUpdate;

    const/4 p1, 0x1

    return p1

    :cond_24
    :goto_24
    const/4 p1, 0x0

    return p1
.end method

###### Class org.eclipse.jgit.transport.PushCertificateStore.AnonymousClass1 (org.eclipse.jgit.transport.PushCertificateStore$1)
.class Lorg/eclipse/jgit/transport/PushCertificateStore$1;
.super Ljava/lang/Object;
.source "PushCertificateStore.java"

# interfaces
.implements Ljava/util/Iterator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/eclipse/jgit/transport/PushCertificateStore;->lambda$0$org-eclipse-jgit-transport-PushCertificateStore(Ljava/lang/String;)Ljava/util/Iterator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Iterator<",
        "Lorg/eclipse/jgit/transport/PushCertificate;",
        ">;"
    }
.end annotation


# instance fields
.field private next:Lorg/eclipse/jgit/transport/PushCertificate;

.field private final path:Ljava/lang/String;

.field private rw:Lorg/eclipse/jgit/revwalk/RevWalk;

.field final synthetic this$0:Lorg/eclipse/jgit/transport/PushCertificateStore;


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/transport/PushCertificateStore;Ljava/lang/String;)V
    .registers 5

    .line 162
    iput-object p1, p0, Lorg/eclipse/jgit/transport/PushCertificateStore$1;->this$0:Lorg/eclipse/jgit/transport/PushCertificateStore;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 163
    invoke-static {p2}, Lorg/eclipse/jgit/transport/PushCertificateStore;->pathName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lorg/eclipse/jgit/transport/PushCertificateStore$1;->path:Ljava/lang/String;

    .line 170
    :try_start_b
    iget-object v0, p1, Lorg/eclipse/jgit/transport/PushCertificateStore;->reader:Lorg/eclipse/jgit/lib/ObjectReader;

    if-nez v0, :cond_12

    .line 171
    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/PushCertificateStore;->load()V

    .line 173
    :cond_12
    iget-object v0, p1, Lorg/eclipse/jgit/transport/PushCertificateStore;->commit:Lorg/eclipse/jgit/revwalk/RevCommit;

    if-eqz v0, :cond_46

    .line 174
    new-instance v0, Lorg/eclipse/jgit/revwalk/RevWalk;

    iget-object v1, p1, Lorg/eclipse/jgit/transport/PushCertificateStore;->reader:Lorg/eclipse/jgit/lib/ObjectReader;

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/revwalk/RevWalk;-><init>(Lorg/eclipse/jgit/lib/ObjectReader;)V

    iput-object v0, p0, Lorg/eclipse/jgit/transport/PushCertificateStore$1;->rw:Lorg/eclipse/jgit/revwalk/RevWalk;

    .line 177
    invoke-static {p2}, Lorg/eclipse/jgit/treewalk/filter/PathFilter;->create(Ljava/lang/String;)Lorg/eclipse/jgit/treewalk/filter/PathFilter;

    move-result-object p2

    invoke-static {p2}, Ljava/util/Collections;->singleton(Ljava/lang/Object;)Ljava/util/Set;

    move-result-object p2

    .line 176
    invoke-static {p2}, Lorg/eclipse/jgit/treewalk/filter/PathFilterGroup;->create(Ljava/util/Collection;)Lorg/eclipse/jgit/treewalk/filter/TreeFilter;

    move-result-object p2

    .line 178
    sget-object v1, Lorg/eclipse/jgit/treewalk/filter/TreeFilter;->ANY_DIFF:Lorg/eclipse/jgit/treewalk/filter/TreeFilter;

    .line 175
    invoke-static {p2, v1}, Lorg/eclipse/jgit/treewalk/filter/AndTreeFilter;->create(Lorg/eclipse/jgit/treewalk/filter/TreeFilter;Lorg/eclipse/jgit/treewalk/filter/TreeFilter;)Lorg/eclipse/jgit/treewalk/filter/TreeFilter;

    move-result-object p2

    invoke-virtual {v0, p2}, Lorg/eclipse/jgit/revwalk/RevWalk;->setTreeFilter(Lorg/eclipse/jgit/treewalk/filter/TreeFilter;)V

    .line 179
    iget-object p2, p0, Lorg/eclipse/jgit/transport/PushCertificateStore$1;->rw:Lorg/eclipse/jgit/revwalk/RevWalk;

    const/4 v0, 0x0

    invoke-virtual {p2, v0}, Lorg/eclipse/jgit/revwalk/RevWalk;->setRewriteParents(Z)V

    .line 180
    iget-object p2, p0, Lorg/eclipse/jgit/transport/PushCertificateStore$1;->rw:Lorg/eclipse/jgit/revwalk/RevWalk;

    iget-object p1, p1, Lorg/eclipse/jgit/transport/PushCertificateStore;->commit:Lorg/eclipse/jgit/revwalk/RevCommit;

    invoke-virtual {p2, p1}, Lorg/eclipse/jgit/revwalk/RevWalk;->parseCommit(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object p1

    invoke-virtual {p2, p1}, Lorg/eclipse/jgit/revwalk/RevWalk;->markStart(Lorg/eclipse/jgit/revwalk/RevCommit;)V

    goto :goto_49

    :cond_46
    const/4 p1, 0x0

    .line 182
    iput-object p1, p0, Lorg/eclipse/jgit/transport/PushCertificateStore$1;->rw:Lorg/eclipse/jgit/revwalk/RevWalk;
    :try_end_49
    .catch Ljava/io/IOException; {:try_start_b .. :try_end_49} :catch_4a

    :goto_49
    return-void

    :catch_4a
    move-exception p1

    .line 185
    new-instance p2, Ljava/lang/RuntimeException;

    invoke-direct {p2, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw p2
.end method


# virtual methods
.method public hasNext()Z
    .registers 8

    const/4 v0, 0x0

    .line 192
    :try_start_1
    iget-object v1, p0, Lorg/eclipse/jgit/transport/PushCertificateStore$1;->next:Lorg/eclipse/jgit/transport/PushCertificate;

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-nez v1, :cond_59

    .line 193
    iget-object v4, p0, Lorg/eclipse/jgit/transport/PushCertificateStore$1;->rw:Lorg/eclipse/jgit/revwalk/RevWalk;
    :try_end_9
    .catchall {:try_start_1 .. :try_end_9} :catchall_6b

    if-nez v4, :cond_15

    if-nez v1, :cond_14

    if-eqz v4, :cond_14

    .line 214
    invoke-virtual {v4}, Lorg/eclipse/jgit/revwalk/RevWalk;->close()V

    .line 215
    iput-object v0, p0, Lorg/eclipse/jgit/transport/PushCertificateStore$1;->rw:Lorg/eclipse/jgit/revwalk/RevWalk;

    :cond_14
    return v3

    .line 197
    :cond_15
    :try_start_15
    invoke-virtual {v4}, Lorg/eclipse/jgit/revwalk/RevWalk;->next()Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object v1
    :try_end_19
    .catch Ljava/io/IOException; {:try_start_15 .. :try_end_19} :catch_52
    .catchall {:try_start_15 .. :try_end_19} :catchall_6b

    if-eqz v1, :cond_4f

    .line 200
    :try_start_1b
    iget-object v4, p0, Lorg/eclipse/jgit/transport/PushCertificateStore$1;->rw:Lorg/eclipse/jgit/revwalk/RevWalk;

    invoke-virtual {v4}, Lorg/eclipse/jgit/revwalk/RevWalk;->getObjectReader()Lorg/eclipse/jgit/lib/ObjectReader;

    move-result-object v4

    iget-object v5, p0, Lorg/eclipse/jgit/transport/PushCertificateStore$1;->path:Ljava/lang/String;

    new-array v6, v2, [Lorg/eclipse/jgit/lib/AnyObjectId;

    .line 201
    invoke-virtual {v1}, Lorg/eclipse/jgit/revwalk/RevCommit;->getTree()Lorg/eclipse/jgit/revwalk/RevTree;

    move-result-object v1

    aput-object v1, v6, v3

    .line 199
    invoke-static {v4, v5, v6}, Lorg/eclipse/jgit/treewalk/TreeWalk;->forPath(Lorg/eclipse/jgit/lib/ObjectReader;Ljava/lang/String;[Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/treewalk/TreeWalk;

    move-result-object v1
    :try_end_2f
    .catchall {:try_start_1b .. :try_end_2f} :catchall_44

    .line 202
    :try_start_2f
    invoke-static {v1}, Lorg/eclipse/jgit/transport/PushCertificateStore;->read(Lorg/eclipse/jgit/treewalk/TreeWalk;)Lorg/eclipse/jgit/transport/PushCertificate;

    move-result-object v4

    iput-object v4, p0, Lorg/eclipse/jgit/transport/PushCertificateStore$1;->next:Lorg/eclipse/jgit/transport/PushCertificate;
    :try_end_35
    .catchall {:try_start_2f .. :try_end_35} :catchall_3b

    if-eqz v1, :cond_59

    .line 203
    :try_start_37
    invoke-virtual {v1}, Lorg/eclipse/jgit/treewalk/TreeWalk;->close()V
    :try_end_3a
    .catchall {:try_start_37 .. :try_end_3a} :catchall_44

    goto :goto_59

    :catchall_3b
    move-exception v2

    if-eqz v1, :cond_41

    :try_start_3e
    invoke-virtual {v1}, Lorg/eclipse/jgit/treewalk/TreeWalk;->close()V

    :cond_41
    throw v2
    :try_end_42
    .catchall {:try_start_3e .. :try_end_42} :catchall_42

    :catchall_42
    move-exception v1

    goto :goto_46

    :catchall_44
    move-exception v1

    move-object v2, v0

    :goto_46
    if-eqz v2, :cond_4e

    if-eq v2, v1, :cond_4d

    :try_start_4a
    invoke-virtual {v2, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_4d
    move-object v1, v2

    :cond_4e
    throw v1

    .line 205
    :cond_4f
    iput-object v0, p0, Lorg/eclipse/jgit/transport/PushCertificateStore$1;->next:Lorg/eclipse/jgit/transport/PushCertificate;
    :try_end_51
    .catch Ljava/io/IOException; {:try_start_4a .. :try_end_51} :catch_52
    .catchall {:try_start_4a .. :try_end_51} :catchall_6b

    goto :goto_59

    :catch_52
    move-exception v1

    .line 208
    :try_start_53
    new-instance v2, Ljava/lang/RuntimeException;

    invoke-direct {v2, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v2

    .line 211
    :cond_59
    :goto_59
    iget-object v1, p0, Lorg/eclipse/jgit/transport/PushCertificateStore$1;->next:Lorg/eclipse/jgit/transport/PushCertificate;
    :try_end_5b
    .catchall {:try_start_53 .. :try_end_5b} :catchall_6b

    if-eqz v1, :cond_5e

    goto :goto_5f

    :cond_5e
    move v2, v3

    :goto_5f
    if-nez v1, :cond_6a

    .line 213
    iget-object v1, p0, Lorg/eclipse/jgit/transport/PushCertificateStore$1;->rw:Lorg/eclipse/jgit/revwalk/RevWalk;

    if-eqz v1, :cond_6a

    .line 214
    invoke-virtual {v1}, Lorg/eclipse/jgit/revwalk/RevWalk;->close()V

    .line 215
    iput-object v0, p0, Lorg/eclipse/jgit/transport/PushCertificateStore$1;->rw:Lorg/eclipse/jgit/revwalk/RevWalk;

    :cond_6a
    return v2

    :catchall_6b
    move-exception v1

    .line 213
    iget-object v2, p0, Lorg/eclipse/jgit/transport/PushCertificateStore$1;->next:Lorg/eclipse/jgit/transport/PushCertificate;

    if-nez v2, :cond_79

    iget-object v2, p0, Lorg/eclipse/jgit/transport/PushCertificateStore$1;->rw:Lorg/eclipse/jgit/revwalk/RevWalk;

    if-eqz v2, :cond_79

    .line 214
    invoke-virtual {v2}, Lorg/eclipse/jgit/revwalk/RevWalk;->close()V

    .line 215
    iput-object v0, p0, Lorg/eclipse/jgit/transport/PushCertificateStore$1;->rw:Lorg/eclipse/jgit/revwalk/RevWalk;

    .line 217
    :cond_79
    throw v1
.end method

.method public bridge synthetic next()Ljava/lang/Object;
    .registers 2

    .line 1
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/PushCertificateStore$1;->next()Lorg/eclipse/jgit/transport/PushCertificate;

    move-result-object v0

    return-object v0
.end method

.method public next()Lorg/eclipse/jgit/transport/PushCertificate;
    .registers 3

    .line 222
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/PushCertificateStore$1;->hasNext()Z

    .line 223
    iget-object v0, p0, Lorg/eclipse/jgit/transport/PushCertificateStore$1;->next:Lorg/eclipse/jgit/transport/PushCertificate;

    if-eqz v0, :cond_b

    const/4 v1, 0x0

    .line 227
    iput-object v1, p0, Lorg/eclipse/jgit/transport/PushCertificateStore$1;->next:Lorg/eclipse/jgit/transport/PushCertificate;

    return-object v0

    .line 225
    :cond_b
    new-instance v0, Ljava/util/NoSuchElementException;

    invoke-direct {v0}, Ljava/util/NoSuchElementException;-><init>()V

    throw v0
.end method

.method public remove()V
    .registers 2

    .line 233
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

###### Class org.eclipse.jgit.transport.PushCertificateStore.AnonymousClass2 (org.eclipse.jgit.transport.PushCertificateStore$2)
.class Lorg/eclipse/jgit/transport/PushCertificateStore$2;
.super Lorg/eclipse/jgit/dircache/DirCacheEditor$PathEdit;
.source "PushCertificateStore.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/eclipse/jgit/transport/PushCertificateStore;->saveCert(Lorg/eclipse/jgit/lib/ObjectInserter;Lorg/eclipse/jgit/dircache/DirCache;Lorg/eclipse/jgit/transport/PushCertificateStore$PendingCert;Lorg/eclipse/jgit/lib/ObjectId;)Lorg/eclipse/jgit/lib/ObjectId;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lorg/eclipse/jgit/transport/PushCertificateStore;

.field private final synthetic val$certId:Lorg/eclipse/jgit/lib/ObjectId;


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/transport/PushCertificateStore;Ljava/lang/String;Lorg/eclipse/jgit/lib/ObjectId;)V
    .registers 4

    .line 442
    iput-object p1, p0, Lorg/eclipse/jgit/transport/PushCertificateStore$2;->this$0:Lorg/eclipse/jgit/transport/PushCertificateStore;

    iput-object p3, p0, Lorg/eclipse/jgit/transport/PushCertificateStore$2;->val$certId:Lorg/eclipse/jgit/lib/ObjectId;

    invoke-direct {p0, p2}, Lorg/eclipse/jgit/dircache/DirCacheEditor$PathEdit;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public apply(Lorg/eclipse/jgit/dircache/DirCacheEntry;)V
    .registers 3

    .line 445
    sget-object v0, Lorg/eclipse/jgit/lib/FileMode;->REGULAR_FILE:Lorg/eclipse/jgit/lib/FileMode;

    invoke-virtual {p1, v0}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->setFileMode(Lorg/eclipse/jgit/lib/FileMode;)V

    .line 446
    iget-object v0, p0, Lorg/eclipse/jgit/transport/PushCertificateStore$2;->val$certId:Lorg/eclipse/jgit/lib/ObjectId;

    invoke-virtual {p1, v0}, Lorg/eclipse/jgit/dircache/DirCacheEntry;->setObjectId(Lorg/eclipse/jgit/lib/AnyObjectId;)V

    return-void
.end method

###### Class org.eclipse.jgit.transport.PushCertificateStore.PendingCert (org.eclipse.jgit.transport.PushCertificateStore$PendingCert)
.class Lorg/eclipse/jgit/transport/PushCertificateStore$PendingCert;
.super Ljava/lang/Object;
.source "PushCertificateStore.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/transport/PushCertificateStore;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "PendingCert"
.end annotation


# instance fields
.field cert:Lorg/eclipse/jgit/transport/PushCertificate;

.field ident:Lorg/eclipse/jgit/lib/PersonIdent;

.field matching:Ljava/util/Collection;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Collection<",
            "Lorg/eclipse/jgit/transport/ReceiveCommand;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/transport/PushCertificate;Lorg/eclipse/jgit/lib/PersonIdent;Ljava/util/Collection;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/transport/PushCertificate;",
            "Lorg/eclipse/jgit/lib/PersonIdent;",
            "Ljava/util/Collection<",
            "Lorg/eclipse/jgit/transport/ReceiveCommand;",
            ">;)V"
        }
    .end annotation

    .line 79
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 81
    iput-object p1, p0, Lorg/eclipse/jgit/transport/PushCertificateStore$PendingCert;->cert:Lorg/eclipse/jgit/transport/PushCertificate;

    .line 82
    iput-object p2, p0, Lorg/eclipse/jgit/transport/PushCertificateStore$PendingCert;->ident:Lorg/eclipse/jgit/lib/PersonIdent;

    .line 83
    iput-object p3, p0, Lorg/eclipse/jgit/transport/PushCertificateStore$PendingCert;->matching:Ljava/util/Collection;

    return-void
.end method

###### Class org.eclipse.jgit.transport.PushCertificateStore$$ExternalSyntheticLambda0 (org.eclipse.jgit.transport.PushCertificateStore$$ExternalSyntheticLambda0)
.class public final synthetic Lorg/eclipse/jgit/transport/PushCertificateStore$$ExternalSyntheticLambda0;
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

    check-cast p1, Lorg/eclipse/jgit/transport/PushCertificateStore$PendingCert;

    check-cast p2, Lorg/eclipse/jgit/transport/PushCertificateStore$PendingCert;

    invoke-static {p1, p2}, Lorg/eclipse/jgit/transport/PushCertificateStore;->lambda$1(Lorg/eclipse/jgit/transport/PushCertificateStore$PendingCert;Lorg/eclipse/jgit/transport/PushCertificateStore$PendingCert;)I

    move-result p1

    return p1
.end method

###### Class org.eclipse.jgit.transport.PushCertificateStore$$ExternalSyntheticLambda1 (org.eclipse.jgit.transport.PushCertificateStore$$ExternalSyntheticLambda1)
.class public final synthetic Lorg/eclipse/jgit/transport/PushCertificateStore$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Iterable;


# instance fields
.field public final synthetic f$0:Lorg/eclipse/jgit/transport/PushCertificateStore;

.field public final synthetic f$1:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lorg/eclipse/jgit/transport/PushCertificateStore;Ljava/lang/String;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/eclipse/jgit/transport/PushCertificateStore$$ExternalSyntheticLambda1;->f$0:Lorg/eclipse/jgit/transport/PushCertificateStore;

    iput-object p2, p0, Lorg/eclipse/jgit/transport/PushCertificateStore$$ExternalSyntheticLambda1;->f$1:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final iterator()Ljava/util/Iterator;
    .registers 3

    iget-object v0, p0, Lorg/eclipse/jgit/transport/PushCertificateStore$$ExternalSyntheticLambda1;->f$0:Lorg/eclipse/jgit/transport/PushCertificateStore;

    iget-object v1, p0, Lorg/eclipse/jgit/transport/PushCertificateStore$$ExternalSyntheticLambda1;->f$1:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/transport/PushCertificateStore;->lambda$0$org-eclipse-jgit-transport-PushCertificateStore(Ljava/lang/String;)Ljava/util/Iterator;

    move-result-object v0

    return-object v0
.end method
