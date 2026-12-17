###### Class org.eclipse.jgit.transport.ReceivePack (org.eclipse.jgit.transport.ReceivePack)
.class public Lorg/eclipse/jgit/transport/ReceivePack;
.super Ljava/lang/Object;
.source "ReceivePack.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/transport/ReceivePack$DefaultUnpackErrorHandler;,
        Lorg/eclipse/jgit/transport/ReceivePack$FirstLine;,
        Lorg/eclipse/jgit/transport/ReceivePack$MessageOutputWrapper;,
        Lorg/eclipse/jgit/transport/ReceivePack$PostReceiveExecutor;,
        Lorg/eclipse/jgit/transport/ReceivePack$ReceiveConfig;,
        Lorg/eclipse/jgit/transport/ReceivePack$Reporter;
    }
.end annotation


# static fields
.field private static volatile synthetic $SWITCH_TABLE$org$eclipse$jgit$transport$ReceiveCommand$Result:[I


# instance fields
.field private advertiseError:Ljava/lang/StringBuilder;

.field private advertiseRefsHook:Lorg/eclipse/jgit/transport/AdvertiseRefsHook;

.field private advertisedHaves:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lorg/eclipse/jgit/lib/ObjectId;",
            ">;"
        }
    .end annotation
.end field

.field private allowAnyDeletes:Z

.field private allowBranchDeletes:Z

.field private allowCreates:Z

.field private allowNonFastForwards:Z

.field private allowOfsDelta:Z

.field private allowPushOptions:Z

.field private allowQuiet:Z

.field private atomic:Z

.field private biDirectionalPipe:Z

.field private checkReferencedAreReachable:Z

.field private clientShallowCommits:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lorg/eclipse/jgit/lib/ObjectId;",
            ">;"
        }
    .end annotation
.end field

.field private commands:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/transport/ReceiveCommand;",
            ">;"
        }
    .end annotation
.end field

.field protected connectivityChecker:Lorg/eclipse/jgit/transport/ConnectivityChecker;

.field private final db:Lorg/eclipse/jgit/lib/Repository;

.field private enabledCapabilities:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private errOut:Lorg/eclipse/jgit/transport/SideBandOutputStream;

.field private expectDataAfterPackFooter:Z

.field private maxCommandBytes:J

.field private maxDiscardBytes:J

.field private maxObjectSizeLimit:J

.field private maxPackSizeLimit:J

.field private msgOut:Ljava/io/OutputStream;

.field private final msgOutWrapper:Lorg/eclipse/jgit/transport/ReceivePack$MessageOutputWrapper;

.field private objectChecker:Lorg/eclipse/jgit/lib/ObjectChecker;

.field private origOut:Ljava/io/OutputStream;

.field private packLock:Lorg/eclipse/jgit/internal/storage/file/PackLock;

.field private packSize:Ljava/lang/Long;

.field private parser:Lorg/eclipse/jgit/transport/PackParser;

.field private pckIn:Lorg/eclipse/jgit/transport/PacketLineIn;

.field private pckOut:Lorg/eclipse/jgit/transport/PacketLineOut;

.field private postReceive:Lorg/eclipse/jgit/transport/PostReceiveHook;

.field private preReceive:Lorg/eclipse/jgit/transport/PreReceiveHook;

.field private pushCert:Lorg/eclipse/jgit/transport/PushCertificate;

.field private pushCertificateParser:Lorg/eclipse/jgit/transport/PushCertificateParser;

.field private pushOptions:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private quiet:Z

.field private rawIn:Ljava/io/InputStream;

.field private rawOut:Ljava/io/OutputStream;

.field private receiveCommandErrorHandler:Lorg/eclipse/jgit/transport/ReceiveCommandErrorHandler;

.field private refFilter:Lorg/eclipse/jgit/transport/RefFilter;

.field private refLogIdent:Lorg/eclipse/jgit/lib/PersonIdent;

.field private refs:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/eclipse/jgit/lib/Ref;",
            ">;"
        }
    .end annotation
.end field

.field private reportStatus:Z

.field private sideBand:Z

.field private signedPushConfig:Lorg/eclipse/jgit/transport/SignedPushConfig;

.field private stats:Lorg/eclipse/jgit/transport/ReceivedPackStatistics;

.field private timeout:I

.field private timeoutIn:Lorg/eclipse/jgit/util/io/TimeoutInputStream;

.field private timer:Lorg/eclipse/jgit/util/io/InterruptTimer;

.field private unpackErrorHandler:Lorg/eclipse/jgit/transport/UnpackErrorHandler;

.field private usePushOptions:Z

.field userAgent:Ljava/lang/String;

.field private final walk:Lorg/eclipse/jgit/revwalk/RevWalk;


# direct methods
.method static synthetic $SWITCH_TABLE$org$eclipse$jgit$transport$ReceiveCommand$Result()[I
    .registers 3

    .line 87
    sget-object v0, Lorg/eclipse/jgit/transport/ReceivePack;->$SWITCH_TABLE$org$eclipse$jgit$transport$ReceiveCommand$Result:[I

    if-eqz v0, :cond_5

    return-object v0

    :cond_5
    invoke-static {}, Lorg/eclipse/jgit/transport/ReceiveCommand$Result;->values()[Lorg/eclipse/jgit/transport/ReceiveCommand$Result;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    :try_start_c
    sget-object v1, Lorg/eclipse/jgit/transport/ReceiveCommand$Result;->LOCK_FAILURE:Lorg/eclipse/jgit/transport/ReceiveCommand$Result;

    invoke-virtual {v1}, Lorg/eclipse/jgit/transport/ReceiveCommand$Result;->ordinal()I

    move-result v1

    const/16 v2, 0x8

    aput v2, v0, v1
    :try_end_16
    .catch Ljava/lang/NoSuchFieldError; {:try_start_c .. :try_end_16} :catch_16

    :catch_16
    :try_start_16
    sget-object v1, Lorg/eclipse/jgit/transport/ReceiveCommand$Result;->NOT_ATTEMPTED:Lorg/eclipse/jgit/transport/ReceiveCommand$Result;

    invoke-virtual {v1}, Lorg/eclipse/jgit/transport/ReceiveCommand$Result;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_1f
    .catch Ljava/lang/NoSuchFieldError; {:try_start_16 .. :try_end_1f} :catch_1f

    :catch_1f
    :try_start_1f
    sget-object v1, Lorg/eclipse/jgit/transport/ReceiveCommand$Result;->OK:Lorg/eclipse/jgit/transport/ReceiveCommand$Result;

    invoke-virtual {v1}, Lorg/eclipse/jgit/transport/ReceiveCommand$Result;->ordinal()I

    move-result v1

    const/16 v2, 0x9

    aput v2, v0, v1
    :try_end_29
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1f .. :try_end_29} :catch_29

    :catch_29
    :try_start_29
    sget-object v1, Lorg/eclipse/jgit/transport/ReceiveCommand$Result;->REJECTED_CURRENT_BRANCH:Lorg/eclipse/jgit/transport/ReceiveCommand$Result;

    invoke-virtual {v1}, Lorg/eclipse/jgit/transport/ReceiveCommand$Result;->ordinal()I

    move-result v1

    const/4 v2, 0x5

    aput v2, v0, v1
    :try_end_32
    .catch Ljava/lang/NoSuchFieldError; {:try_start_29 .. :try_end_32} :catch_32

    :catch_32
    :try_start_32
    sget-object v1, Lorg/eclipse/jgit/transport/ReceiveCommand$Result;->REJECTED_MISSING_OBJECT:Lorg/eclipse/jgit/transport/ReceiveCommand$Result;

    invoke-virtual {v1}, Lorg/eclipse/jgit/transport/ReceiveCommand$Result;->ordinal()I

    move-result v1

    const/4 v2, 0x6

    aput v2, v0, v1
    :try_end_3b
    .catch Ljava/lang/NoSuchFieldError; {:try_start_32 .. :try_end_3b} :catch_3b

    :catch_3b
    :try_start_3b
    sget-object v1, Lorg/eclipse/jgit/transport/ReceiveCommand$Result;->REJECTED_NOCREATE:Lorg/eclipse/jgit/transport/ReceiveCommand$Result;

    invoke-virtual {v1}, Lorg/eclipse/jgit/transport/ReceiveCommand$Result;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_44
    .catch Ljava/lang/NoSuchFieldError; {:try_start_3b .. :try_end_44} :catch_44

    :catch_44
    :try_start_44
    sget-object v1, Lorg/eclipse/jgit/transport/ReceiveCommand$Result;->REJECTED_NODELETE:Lorg/eclipse/jgit/transport/ReceiveCommand$Result;

    invoke-virtual {v1}, Lorg/eclipse/jgit/transport/ReceiveCommand$Result;->ordinal()I

    move-result v1

    const/4 v2, 0x3

    aput v2, v0, v1
    :try_end_4d
    .catch Ljava/lang/NoSuchFieldError; {:try_start_44 .. :try_end_4d} :catch_4d

    :catch_4d
    :try_start_4d
    sget-object v1, Lorg/eclipse/jgit/transport/ReceiveCommand$Result;->REJECTED_NONFASTFORWARD:Lorg/eclipse/jgit/transport/ReceiveCommand$Result;

    invoke-virtual {v1}, Lorg/eclipse/jgit/transport/ReceiveCommand$Result;->ordinal()I

    move-result v1

    const/4 v2, 0x4

    aput v2, v0, v1
    :try_end_56
    .catch Ljava/lang/NoSuchFieldError; {:try_start_4d .. :try_end_56} :catch_56

    :catch_56
    :try_start_56
    sget-object v1, Lorg/eclipse/jgit/transport/ReceiveCommand$Result;->REJECTED_OTHER_REASON:Lorg/eclipse/jgit/transport/ReceiveCommand$Result;

    invoke-virtual {v1}, Lorg/eclipse/jgit/transport/ReceiveCommand$Result;->ordinal()I

    move-result v1

    const/4 v2, 0x7

    aput v2, v0, v1
    :try_end_5f
    .catch Ljava/lang/NoSuchFieldError; {:try_start_56 .. :try_end_5f} :catch_5f

    :catch_5f
    sput-object v0, Lorg/eclipse/jgit/transport/ReceivePack;->$SWITCH_TABLE$org$eclipse$jgit$transport$ReceiveCommand$Result:[I

    return-object v0
.end method

.method public constructor <init>(Lorg/eclipse/jgit/lib/Repository;)V
    .registers 5

    .line 291
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    .line 136
    iput-boolean v0, p0, Lorg/eclipse/jgit/transport/ReceivePack;->biDirectionalPipe:Z

    .line 166
    iput-boolean v0, p0, Lorg/eclipse/jgit/transport/ReceivePack;->allowQuiet:Z

    .line 206
    new-instance v1, Lorg/eclipse/jgit/transport/ReceivePack$MessageOutputWrapper;

    invoke-direct {v1, p0}, Lorg/eclipse/jgit/transport/ReceivePack$MessageOutputWrapper;-><init>(Lorg/eclipse/jgit/transport/ReceivePack;)V

    iput-object v1, p0, Lorg/eclipse/jgit/transport/ReceivePack;->msgOutWrapper:Lorg/eclipse/jgit/transport/ReceivePack$MessageOutputWrapper;

    const-wide/16 v1, -0x1

    .line 247
    iput-wide v1, p0, Lorg/eclipse/jgit/transport/ReceivePack;->maxPackSizeLimit:J

    .line 264
    new-instance v1, Lorg/eclipse/jgit/internal/transport/connectivity/FullConnectivityChecker;

    invoke-direct {v1}, Lorg/eclipse/jgit/internal/transport/connectivity/FullConnectivityChecker;-><init>()V

    iput-object v1, p0, Lorg/eclipse/jgit/transport/ReceivePack;->connectivityChecker:Lorg/eclipse/jgit/transport/ConnectivityChecker;

    .line 269
    new-instance v1, Lorg/eclipse/jgit/transport/ReceivePack$1;

    invoke-direct {v1, p0}, Lorg/eclipse/jgit/transport/ReceivePack$1;-><init>(Lorg/eclipse/jgit/transport/ReceivePack;)V

    iput-object v1, p0, Lorg/eclipse/jgit/transport/ReceivePack;->receiveCommandErrorHandler:Lorg/eclipse/jgit/transport/ReceiveCommandErrorHandler;

    .line 273
    new-instance v1, Lorg/eclipse/jgit/transport/ReceivePack$DefaultUnpackErrorHandler;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Lorg/eclipse/jgit/transport/ReceivePack$DefaultUnpackErrorHandler;-><init>(Lorg/eclipse/jgit/transport/ReceivePack;Lorg/eclipse/jgit/transport/ReceivePack$DefaultUnpackErrorHandler;)V

    iput-object v1, p0, Lorg/eclipse/jgit/transport/ReceivePack;->unpackErrorHandler:Lorg/eclipse/jgit/transport/UnpackErrorHandler;

    .line 292
    iput-object p1, p0, Lorg/eclipse/jgit/transport/ReceivePack;->db:Lorg/eclipse/jgit/lib/Repository;

    .line 293
    new-instance v1, Lorg/eclipse/jgit/revwalk/RevWalk;

    invoke-direct {v1, p1}, Lorg/eclipse/jgit/revwalk/RevWalk;-><init>(Lorg/eclipse/jgit/lib/Repository;)V

    iput-object v1, p0, Lorg/eclipse/jgit/transport/ReceivePack;->walk:Lorg/eclipse/jgit/revwalk/RevWalk;

    const/4 v2, 0x0

    .line 294
    invoke-virtual {v1, v2}, Lorg/eclipse/jgit/revwalk/RevWalk;->setRetainBody(Z)V

    .line 296
    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/Repository;->getConfig()Lorg/eclipse/jgit/lib/StoredConfig;

    move-result-object v1

    sget-object v2, Lorg/eclipse/jgit/transport/TransferConfig;->KEY:Lorg/eclipse/jgit/lib/Config$SectionParser;

    invoke-virtual {v1, v2}, Lorg/eclipse/jgit/lib/StoredConfig;->get(Lorg/eclipse/jgit/lib/Config$SectionParser;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/eclipse/jgit/transport/TransferConfig;

    .line 297
    invoke-virtual {v1}, Lorg/eclipse/jgit/transport/TransferConfig;->newReceiveObjectChecker()Lorg/eclipse/jgit/lib/ObjectChecker;

    move-result-object v1

    iput-object v1, p0, Lorg/eclipse/jgit/transport/ReceivePack;->objectChecker:Lorg/eclipse/jgit/lib/ObjectChecker;

    .line 299
    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/Repository;->getConfig()Lorg/eclipse/jgit/lib/StoredConfig;

    move-result-object p1

    new-instance v1, Lorg/eclipse/jgit/transport/ReceivePack$$ExternalSyntheticLambda0;

    invoke-direct {v1}, Lorg/eclipse/jgit/transport/ReceivePack$$ExternalSyntheticLambda0;-><init>()V

    invoke-virtual {p1, v1}, Lorg/eclipse/jgit/lib/StoredConfig;->get(Lorg/eclipse/jgit/lib/Config$SectionParser;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/eclipse/jgit/transport/ReceivePack$ReceiveConfig;

    .line 300
    iget-boolean v1, p1, Lorg/eclipse/jgit/transport/ReceivePack$ReceiveConfig;->allowCreates:Z

    iput-boolean v1, p0, Lorg/eclipse/jgit/transport/ReceivePack;->allowCreates:Z

    .line 301
    iput-boolean v0, p0, Lorg/eclipse/jgit/transport/ReceivePack;->allowAnyDeletes:Z

    .line 302
    iget-boolean v0, p1, Lorg/eclipse/jgit/transport/ReceivePack$ReceiveConfig;->allowDeletes:Z

    iput-boolean v0, p0, Lorg/eclipse/jgit/transport/ReceivePack;->allowBranchDeletes:Z

    .line 303
    iget-boolean v0, p1, Lorg/eclipse/jgit/transport/ReceivePack$ReceiveConfig;->allowNonFastForwards:Z

    iput-boolean v0, p0, Lorg/eclipse/jgit/transport/ReceivePack;->allowNonFastForwards:Z

    .line 304
    iget-boolean v0, p1, Lorg/eclipse/jgit/transport/ReceivePack$ReceiveConfig;->allowOfsDelta:Z

    iput-boolean v0, p0, Lorg/eclipse/jgit/transport/ReceivePack;->allowOfsDelta:Z

    .line 305
    iget-boolean v0, p1, Lorg/eclipse/jgit/transport/ReceivePack$ReceiveConfig;->allowPushOptions:Z

    iput-boolean v0, p0, Lorg/eclipse/jgit/transport/ReceivePack;->allowPushOptions:Z

    .line 306
    iget-wide v0, p1, Lorg/eclipse/jgit/transport/ReceivePack$ReceiveConfig;->maxCommandBytes:J

    iput-wide v0, p0, Lorg/eclipse/jgit/transport/ReceivePack;->maxCommandBytes:J

    .line 307
    iget-wide v0, p1, Lorg/eclipse/jgit/transport/ReceivePack$ReceiveConfig;->maxDiscardBytes:J

    iput-wide v0, p0, Lorg/eclipse/jgit/transport/ReceivePack;->maxDiscardBytes:J

    .line 308
    sget-object v0, Lorg/eclipse/jgit/transport/AdvertiseRefsHook;->DEFAULT:Lorg/eclipse/jgit/transport/AdvertiseRefsHook;

    iput-object v0, p0, Lorg/eclipse/jgit/transport/ReceivePack;->advertiseRefsHook:Lorg/eclipse/jgit/transport/AdvertiseRefsHook;

    .line 309
    sget-object v0, Lorg/eclipse/jgit/transport/RefFilter;->DEFAULT:Lorg/eclipse/jgit/transport/RefFilter;

    iput-object v0, p0, Lorg/eclipse/jgit/transport/ReceivePack;->refFilter:Lorg/eclipse/jgit/transport/RefFilter;

    .line 310
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lorg/eclipse/jgit/transport/ReceivePack;->advertisedHaves:Ljava/util/Set;

    .line 311
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lorg/eclipse/jgit/transport/ReceivePack;->clientShallowCommits:Ljava/util/Set;

    .line 312
    iget-object p1, p1, Lorg/eclipse/jgit/transport/ReceivePack$ReceiveConfig;->signedPush:Lorg/eclipse/jgit/transport/SignedPushConfig;

    iput-object p1, p0, Lorg/eclipse/jgit/transport/ReceivePack;->signedPushConfig:Lorg/eclipse/jgit/transport/SignedPushConfig;

    .line 313
    sget-object p1, Lorg/eclipse/jgit/transport/PreReceiveHook;->NULL:Lorg/eclipse/jgit/transport/PreReceiveHook;

    iput-object p1, p0, Lorg/eclipse/jgit/transport/ReceivePack;->preReceive:Lorg/eclipse/jgit/transport/PreReceiveHook;

    .line 314
    sget-object p1, Lorg/eclipse/jgit/transport/PostReceiveHook;->NULL:Lorg/eclipse/jgit/transport/PostReceiveHook;

    iput-object p1, p0, Lorg/eclipse/jgit/transport/ReceivePack;->postReceive:Lorg/eclipse/jgit/transport/PostReceiveHook;

    return-void
.end method

.method static synthetic access$0(Lorg/eclipse/jgit/transport/ReceivePack;)Ljava/io/OutputStream;
    .registers 1

    .line 196
    iget-object p0, p0, Lorg/eclipse/jgit/transport/ReceivePack;->msgOut:Ljava/io/OutputStream;

    return-object p0
.end method

.method static synthetic access$1(Lorg/eclipse/jgit/transport/ReceivePack;)Lorg/eclipse/jgit/transport/PostReceiveHook;
    .registers 1

    .line 276
    iget-object p0, p0, Lorg/eclipse/jgit/transport/ReceivePack;->postReceive:Lorg/eclipse/jgit/transport/PostReceiveHook;

    return-object p0
.end method

.method static synthetic access$2(Lorg/eclipse/jgit/transport/ReceivePack;Ljava/lang/Throwable;)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1792
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/transport/ReceivePack;->sendStatusReport(Ljava/lang/Throwable;)V

    return-void
.end method

.method static synthetic access$3(Lorg/eclipse/jgit/transport/ReceivePack;)Z
    .registers 1

    .line 279
    iget-boolean p0, p0, Lorg/eclipse/jgit/transport/ReceivePack;->reportStatus:Z

    return p0
.end method

.method static synthetic access$4(Lorg/eclipse/jgit/transport/ReceivePack;)Lorg/eclipse/jgit/transport/PacketLineOut;
    .registers 1

    .line 204
    iget-object p0, p0, Lorg/eclipse/jgit/transport/ReceivePack;->pckOut:Lorg/eclipse/jgit/transport/PacketLineOut;

    return-object p0
.end method

.method private anyRejects()Z
    .registers 5

    .line 1723
    iget-object v0, p0, Lorg/eclipse/jgit/transport/ReceivePack;->commands:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_e

    const/4 v0, 0x0

    return v0

    :cond_e
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/eclipse/jgit/transport/ReceiveCommand;

    .line 1724
    invoke-virtual {v1}, Lorg/eclipse/jgit/transport/ReceiveCommand;->getResult()Lorg/eclipse/jgit/transport/ReceiveCommand$Result;

    move-result-object v2

    sget-object v3, Lorg/eclipse/jgit/transport/ReceiveCommand$Result;->NOT_ATTEMPTED:Lorg/eclipse/jgit/transport/ReceiveCommand$Result;

    if-eq v2, v3, :cond_6

    .line 1725
    invoke-virtual {v1}, Lorg/eclipse/jgit/transport/ReceiveCommand;->getResult()Lorg/eclipse/jgit/transport/ReceiveCommand$Result;

    move-result-object v1

    sget-object v2, Lorg/eclipse/jgit/transport/ReceiveCommand$Result;->OK:Lorg/eclipse/jgit/transport/ReceiveCommand$Result;

    if-eq v1, v2, :cond_6

    const/4 v0, 0x1

    return v0
.end method

.method private autoGc()V
    .registers 6

    .line 2241
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/ReceivePack;->getRepository()Lorg/eclipse/jgit/lib/Repository;

    move-result-object v0

    .line 2242
    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/Repository;->getConfig()Lorg/eclipse/jgit/lib/StoredConfig;

    move-result-object v1

    const-string v2, "autogc"

    const/4 v3, 0x1

    const-string v4, "receive"

    invoke-virtual {v1, v4, v2, v3}, Lorg/eclipse/jgit/lib/StoredConfig;->getBoolean(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v1

    if-nez v1, :cond_14

    return-void

    .line 2246
    :cond_14
    sget-object v1, Lorg/eclipse/jgit/lib/NullProgressMonitor;->INSTANCE:Lorg/eclipse/jgit/lib/NullProgressMonitor;

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/lib/Repository;->autoGC(Lorg/eclipse/jgit/lib/ProgressMonitor;)V

    return-void
.end method

.method private checkConnectivity()V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1556
    sget-object v0, Lorg/eclipse/jgit/lib/NullProgressMonitor;->INSTANCE:Lorg/eclipse/jgit/lib/NullProgressMonitor;

    .line 1557
    iget-boolean v1, p0, Lorg/eclipse/jgit/transport/ReceivePack;->sideBand:Z

    if-eqz v1, :cond_18

    iget-boolean v1, p0, Lorg/eclipse/jgit/transport/ReceivePack;->quiet:Z

    if-nez v1, :cond_18

    .line 1558
    new-instance v0, Lorg/eclipse/jgit/transport/SideBandProgressMonitor;

    iget-object v1, p0, Lorg/eclipse/jgit/transport/ReceivePack;->msgOut:Ljava/io/OutputStream;

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/transport/SideBandProgressMonitor;-><init>(Ljava/io/OutputStream;)V

    const-wide/16 v1, 0x2ee

    .line 1559
    sget-object v3, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v0, v1, v2, v3}, Lorg/eclipse/jgit/transport/SideBandProgressMonitor;->setDelayStart(JLjava/util/concurrent/TimeUnit;)V

    .line 1563
    :cond_18
    iget-object v1, p0, Lorg/eclipse/jgit/transport/ReceivePack;->connectivityChecker:Lorg/eclipse/jgit/transport/ConnectivityChecker;

    invoke-direct {p0}, Lorg/eclipse/jgit/transport/ReceivePack;->createConnectivityCheckInfo()Lorg/eclipse/jgit/transport/ConnectivityChecker$ConnectivityCheckInfo;

    move-result-object v2

    .line 1564
    iget-object v3, p0, Lorg/eclipse/jgit/transport/ReceivePack;->advertisedHaves:Ljava/util/Set;

    .line 1563
    invoke-interface {v1, v2, v3, v0}, Lorg/eclipse/jgit/transport/ConnectivityChecker;->checkConnectivity(Lorg/eclipse/jgit/transport/ConnectivityChecker$ConnectivityCheckInfo;Ljava/util/Set;Lorg/eclipse/jgit/lib/ProgressMonitor;)V

    return-void
.end method

.method private checkRequestWasRead()V
    .registers 2

    .line 1460
    iget-object v0, p0, Lorg/eclipse/jgit/transport/ReceivePack;->enabledCapabilities:Ljava/util/Set;

    if-eqz v0, :cond_5

    return-void

    .line 1461
    :cond_5
    new-instance v0, Lorg/eclipse/jgit/transport/RequestNotYetReadException;

    invoke-direct {v0}, Lorg/eclipse/jgit/transport/RequestNotYetReadException;-><init>()V

    throw v0
.end method

.method private checkSubmodules()V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/eclipse/jgit/errors/LargeObjectException;,
            Lorg/eclipse/jgit/internal/submodule/SubmoduleValidator$SubmoduleValidationException;
        }
    .end annotation

    .line 1542
    iget-object v0, p0, Lorg/eclipse/jgit/transport/ReceivePack;->db:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/Repository;->getObjectDatabase()Lorg/eclipse/jgit/lib/ObjectDatabase;

    move-result-object v0

    .line 1543
    iget-object v1, p0, Lorg/eclipse/jgit/transport/ReceivePack;->objectChecker:Lorg/eclipse/jgit/lib/ObjectChecker;

    if-nez v1, :cond_b

    return-void

    .line 1546
    :cond_b
    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/ObjectChecker;->getGitsubmodules()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_13
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_1a

    return-void

    :cond_1a
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/eclipse/jgit/lib/GitmoduleEntry;

    .line 1547
    invoke-virtual {v2}, Lorg/eclipse/jgit/lib/GitmoduleEntry;->getBlobId()Lorg/eclipse/jgit/lib/AnyObjectId;

    move-result-object v2

    const/4 v3, 0x3

    .line 1548
    invoke-virtual {v0, v2, v3}, Lorg/eclipse/jgit/lib/ObjectDatabase;->open(Lorg/eclipse/jgit/lib/AnyObjectId;I)Lorg/eclipse/jgit/lib/ObjectLoader;

    move-result-object v2

    .line 1551
    new-instance v3, Ljava/lang/String;

    invoke-virtual {v2}, Lorg/eclipse/jgit/lib/ObjectLoader;->getBytes()[B

    move-result-object v2

    sget-object v4, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v3, v2, v4}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    .line 1550
    invoke-static {v3}, Lorg/eclipse/jgit/internal/submodule/SubmoduleValidator;->assertValidGitModulesFile(Ljava/lang/String;)V

    goto :goto_13
.end method

.method private close()V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1906
    iget-boolean v0, p0, Lorg/eclipse/jgit/transport/ReceivePack;->sideBand:Z

    if-eqz v0, :cond_20

    .line 1913
    iget-object v0, p0, Lorg/eclipse/jgit/transport/ReceivePack;->msgOut:Ljava/io/OutputStream;

    check-cast v0, Lorg/eclipse/jgit/transport/SideBandOutputStream;

    invoke-virtual {v0}, Lorg/eclipse/jgit/transport/SideBandOutputStream;->flushBuffer()V

    .line 1914
    iget-object v0, p0, Lorg/eclipse/jgit/transport/ReceivePack;->rawOut:Ljava/io/OutputStream;

    check-cast v0, Lorg/eclipse/jgit/transport/SideBandOutputStream;

    invoke-virtual {v0}, Lorg/eclipse/jgit/transport/SideBandOutputStream;->flushBuffer()V

    .line 1916
    new-instance v0, Lorg/eclipse/jgit/transport/PacketLineOut;

    iget-object v1, p0, Lorg/eclipse/jgit/transport/ReceivePack;->origOut:Ljava/io/OutputStream;

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/transport/PacketLineOut;-><init>(Ljava/io/OutputStream;)V

    const/4 v1, 0x0

    .line 1917
    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/transport/PacketLineOut;->setFlushOnEnd(Z)V

    .line 1918
    invoke-virtual {v0}, Lorg/eclipse/jgit/transport/PacketLineOut;->end()V

    .line 1921
    :cond_20
    iget-boolean v0, p0, Lorg/eclipse/jgit/transport/ReceivePack;->biDirectionalPipe:Z

    if-eqz v0, :cond_34

    .line 1926
    iget-boolean v0, p0, Lorg/eclipse/jgit/transport/ReceivePack;->sideBand:Z

    if-nez v0, :cond_2f

    iget-object v0, p0, Lorg/eclipse/jgit/transport/ReceivePack;->msgOut:Ljava/io/OutputStream;

    if-eqz v0, :cond_2f

    .line 1927
    invoke-virtual {v0}, Ljava/io/OutputStream;->flush()V

    .line 1928
    :cond_2f
    iget-object v0, p0, Lorg/eclipse/jgit/transport/ReceivePack;->rawOut:Ljava/io/OutputStream;

    invoke-virtual {v0}, Ljava/io/OutputStream;->flush()V

    :cond_34
    return-void
.end method

.method private createConnectivityCheckInfo()Lorg/eclipse/jgit/transport/ConnectivityChecker$ConnectivityCheckInfo;
    .registers 3

    .line 1568
    new-instance v0, Lorg/eclipse/jgit/transport/ConnectivityChecker$ConnectivityCheckInfo;

    invoke-direct {v0}, Lorg/eclipse/jgit/transport/ConnectivityChecker$ConnectivityCheckInfo;-><init>()V

    .line 1569
    iget-boolean v1, p0, Lorg/eclipse/jgit/transport/ReceivePack;->checkReferencedAreReachable:Z

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/transport/ConnectivityChecker$ConnectivityCheckInfo;->setCheckObjects(Z)V

    .line 1570
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/ReceivePack;->getAllCommands()Ljava/util/List;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/transport/ConnectivityChecker$ConnectivityCheckInfo;->setCommands(Ljava/util/List;)V

    .line 1571
    iget-object v1, p0, Lorg/eclipse/jgit/transport/ReceivePack;->db:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/transport/ConnectivityChecker$ConnectivityCheckInfo;->setRepository(Lorg/eclipse/jgit/lib/Repository;)V

    .line 1572
    iget-object v1, p0, Lorg/eclipse/jgit/transport/ReceivePack;->parser:Lorg/eclipse/jgit/transport/PackParser;

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/transport/ConnectivityChecker$ConnectivityCheckInfo;->setParser(Lorg/eclipse/jgit/transport/PackParser;)V

    .line 1573
    iget-object v1, p0, Lorg/eclipse/jgit/transport/ReceivePack;->walk:Lorg/eclipse/jgit/revwalk/RevWalk;

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/transport/ConnectivityChecker$ConnectivityCheckInfo;->setWalk(Lorg/eclipse/jgit/revwalk/RevWalk;)V

    return-object v0
.end method

.method private discardCommands()V
    .registers 5

    .line 1386
    iget-boolean v0, p0, Lorg/eclipse/jgit/transport/ReceivePack;->sideBand:Z

    if-eqz v0, :cond_22

    .line 1387
    iget-wide v0, p0, Lorg/eclipse/jgit/transport/ReceivePack;->maxDiscardBytes:J

    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    if-gez v2, :cond_18

    const-wide/16 v0, 0x3

    .line 1389
    iget-wide v2, p0, Lorg/eclipse/jgit/transport/ReceivePack;->maxCommandBytes:J

    mul-long/2addr v2, v0

    const-wide/32 v0, 0x300000

    invoke-static {v2, v3, v0, v1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    .line 1392
    :cond_18
    :try_start_18
    new-instance v2, Lorg/eclipse/jgit/transport/PacketLineIn;

    iget-object v3, p0, Lorg/eclipse/jgit/transport/ReceivePack;->rawIn:Ljava/io/InputStream;

    invoke-direct {v2, v3, v0, v1}, Lorg/eclipse/jgit/transport/PacketLineIn;-><init>(Ljava/io/InputStream;J)V

    invoke-virtual {v2}, Lorg/eclipse/jgit/transport/PacketLineIn;->discardUntilEnd()V
    :try_end_22
    .catch Ljava/io/IOException; {:try_start_18 .. :try_end_22} :catch_22

    :catch_22
    :cond_22
    return-void
.end method

.method private enableCapabilities()V
    .registers 6

    const-string v0, "report-status"

    .line 1432
    invoke-direct {p0, v0}, Lorg/eclipse/jgit/transport/ReceivePack;->isCapabilityEnabled(Ljava/lang/String;)Z

    move-result v0

    iput-boolean v0, p0, Lorg/eclipse/jgit/transport/ReceivePack;->reportStatus:Z

    const-string v0, "push-options"

    .line 1433
    invoke-direct {p0, v0}, Lorg/eclipse/jgit/transport/ReceivePack;->isCapabilityEnabled(Ljava/lang/String;)Z

    move-result v0

    iput-boolean v0, p0, Lorg/eclipse/jgit/transport/ReceivePack;->usePushOptions:Z

    const-string v0, "side-band-64k"

    .line 1434
    invoke-direct {p0, v0}, Lorg/eclipse/jgit/transport/ReceivePack;->isCapabilityEnabled(Ljava/lang/String;)Z

    move-result v0

    iput-boolean v0, p0, Lorg/eclipse/jgit/transport/ReceivePack;->sideBand:Z

    .line 1435
    iget-boolean v0, p0, Lorg/eclipse/jgit/transport/ReceivePack;->allowQuiet:Z

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_28

    const-string v0, "quiet"

    invoke-direct {p0, v0}, Lorg/eclipse/jgit/transport/ReceivePack;->isCapabilityEnabled(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_28

    move v0, v1

    goto :goto_29

    :cond_28
    move v0, v2

    :goto_29
    iput-boolean v0, p0, Lorg/eclipse/jgit/transport/ReceivePack;->quiet:Z

    .line 1436
    iget-boolean v0, p0, Lorg/eclipse/jgit/transport/ReceivePack;->sideBand:Z

    if-eqz v0, :cond_57

    .line 1437
    iget-object v0, p0, Lorg/eclipse/jgit/transport/ReceivePack;->rawOut:Ljava/io/OutputStream;

    .line 1439
    new-instance v3, Lorg/eclipse/jgit/transport/SideBandOutputStream;

    const v4, 0xfff0

    invoke-direct {v3, v1, v4, v0}, Lorg/eclipse/jgit/transport/SideBandOutputStream;-><init>(IILjava/io/OutputStream;)V

    iput-object v3, p0, Lorg/eclipse/jgit/transport/ReceivePack;->rawOut:Ljava/io/OutputStream;

    .line 1440
    new-instance v1, Lorg/eclipse/jgit/transport/SideBandOutputStream;

    const/4 v3, 0x2

    invoke-direct {v1, v3, v4, v0}, Lorg/eclipse/jgit/transport/SideBandOutputStream;-><init>(IILjava/io/OutputStream;)V

    iput-object v1, p0, Lorg/eclipse/jgit/transport/ReceivePack;->msgOut:Ljava/io/OutputStream;

    .line 1441
    new-instance v1, Lorg/eclipse/jgit/transport/SideBandOutputStream;

    const/4 v3, 0x3

    invoke-direct {v1, v3, v4, v0}, Lorg/eclipse/jgit/transport/SideBandOutputStream;-><init>(IILjava/io/OutputStream;)V

    iput-object v1, p0, Lorg/eclipse/jgit/transport/ReceivePack;->errOut:Lorg/eclipse/jgit/transport/SideBandOutputStream;

    .line 1443
    new-instance v0, Lorg/eclipse/jgit/transport/PacketLineOut;

    iget-object v1, p0, Lorg/eclipse/jgit/transport/ReceivePack;->rawOut:Ljava/io/OutputStream;

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/transport/PacketLineOut;-><init>(Ljava/io/OutputStream;)V

    iput-object v0, p0, Lorg/eclipse/jgit/transport/ReceivePack;->pckOut:Lorg/eclipse/jgit/transport/PacketLineOut;

    .line 1444
    invoke-virtual {v0, v2}, Lorg/eclipse/jgit/transport/PacketLineOut;->setFlushOnEnd(Z)V

    :cond_57
    return-void
.end method

.method private failPendingCommands()V
    .registers 2

    .line 1736
    iget-object v0, p0, Lorg/eclipse/jgit/transport/ReceivePack;->commands:Ljava/util/List;

    invoke-static {v0}, Lorg/eclipse/jgit/transport/ReceiveCommand;->abort(Ljava/lang/Iterable;)V

    return-void
.end method

.method private fatalError(Ljava/lang/String;)V
    .registers 3

    .line 1047
    iget-object v0, p0, Lorg/eclipse/jgit/transport/ReceivePack;->errOut:Lorg/eclipse/jgit/transport/SideBandOutputStream;

    if-eqz v0, :cond_11

    .line 1049
    :try_start_4
    invoke-static {p1}, Lorg/eclipse/jgit/lib/Constants;->encode(Ljava/lang/String;)[B

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/transport/SideBandOutputStream;->write([B)V

    .line 1050
    iget-object p1, p0, Lorg/eclipse/jgit/transport/ReceivePack;->errOut:Lorg/eclipse/jgit/transport/SideBandOutputStream;

    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/SideBandOutputStream;->flush()V
    :try_end_10
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_10} :catch_14

    goto :goto_14

    .line 1055
    :cond_11
    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/transport/ReceivePack;->sendError(Ljava/lang/String;)V

    :catch_14
    :goto_14
    return-void
.end method

.method private getAdvertisedOrDefaultRefs()Ljava/util/Map;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/eclipse/jgit/lib/Ref;",
            ">;"
        }
    .end annotation

    .line 1193
    iget-object v0, p0, Lorg/eclipse/jgit/transport/ReceivePack;->refs:Ljava/util/Map;

    if-nez v0, :cond_8

    const/4 v0, 0x0

    .line 1194
    invoke-virtual {p0, v0, v0}, Lorg/eclipse/jgit/transport/ReceivePack;->setAdvertisedRefs(Ljava/util/Map;Ljava/util/Set;)V

    .line 1195
    :cond_8
    iget-object v0, p0, Lorg/eclipse/jgit/transport/ReceivePack;->refs:Ljava/util/Map;

    return-object v0
.end method

.method private getAllRefs()Ljava/util/Map;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/eclipse/jgit/lib/Ref;",
            ">;"
        }
    .end annotation

    .line 1308
    :try_start_0
    iget-object v0, p0, Lorg/eclipse/jgit/transport/ReceivePack;->db:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/Repository;->getRefDatabase()Lorg/eclipse/jgit/lib/RefDatabase;

    move-result-object v0

    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/RefDatabase;->getRefs()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object v0

    .line 1309
    new-instance v1, Lorg/eclipse/jgit/internal/storage/file/FileRepository$$ExternalSyntheticLambda0;

    invoke-direct {v1}, Lorg/eclipse/jgit/internal/storage/file/FileRepository$$ExternalSyntheticLambda0;-><init>()V

    .line 1310
    invoke-static {}, Ljava/util/function/Function;->identity()Ljava/util/function/Function;

    move-result-object v2

    .line 1309
    invoke-static {v1, v2}, Ljava/util/stream/Collectors;->toMap(Ljava/util/function/Function;Ljava/util/function/Function;)Ljava/util/stream/Collector;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map;
    :try_end_21
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_21} :catch_22

    return-object v0

    :catch_22
    move-exception v0

    .line 1312
    new-instance v1, Ljava/io/UncheckedIOException;

    invoke-direct {v1, v0}, Ljava/io/UncheckedIOException;-><init>(Ljava/io/IOException;)V

    throw v1
.end method

.method private getClientShallowCommits()Ljava/util/Set;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Lorg/eclipse/jgit/lib/ObjectId;",
            ">;"
        }
    .end annotation

    .line 1120
    iget-object v0, p0, Lorg/eclipse/jgit/transport/ReceivePack;->clientShallowCommits:Ljava/util/Set;

    return-object v0
.end method

.method private getPushCertificateParser()Lorg/eclipse/jgit/transport/PushCertificateParser;
    .registers 4

    .line 965
    iget-object v0, p0, Lorg/eclipse/jgit/transport/ReceivePack;->pushCertificateParser:Lorg/eclipse/jgit/transport/PushCertificateParser;

    if-nez v0, :cond_f

    .line 966
    new-instance v0, Lorg/eclipse/jgit/transport/PushCertificateParser;

    iget-object v1, p0, Lorg/eclipse/jgit/transport/ReceivePack;->db:Lorg/eclipse/jgit/lib/Repository;

    .line 967
    iget-object v2, p0, Lorg/eclipse/jgit/transport/ReceivePack;->signedPushConfig:Lorg/eclipse/jgit/transport/SignedPushConfig;

    invoke-direct {v0, v1, v2}, Lorg/eclipse/jgit/transport/PushCertificateParser;-><init>(Lorg/eclipse/jgit/lib/Repository;Lorg/eclipse/jgit/transport/SignedPushConfig;)V

    .line 966
    iput-object v0, p0, Lorg/eclipse/jgit/transport/ReceivePack;->pushCertificateParser:Lorg/eclipse/jgit/transport/PushCertificateParser;

    .line 969
    :cond_f
    iget-object v0, p0, Lorg/eclipse/jgit/transport/ReceivePack;->pushCertificateParser:Lorg/eclipse/jgit/transport/PushCertificateParser;

    return-object v0
.end method

.method private hasCommands()Z
    .registers 2

    .line 1129
    iget-object v0, p0, Lorg/eclipse/jgit/transport/ReceivePack;->commands:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method

.method private hasError()Z
    .registers 2

    .line 1138
    iget-object v0, p0, Lorg/eclipse/jgit/transport/ReceivePack;->advertiseError:Ljava/lang/StringBuilder;

    if-eqz v0, :cond_6

    const/4 v0, 0x1

    return v0

    :cond_6
    const/4 v0, 0x0

    return v0
.end method

.method private isCapabilityEnabled(Ljava/lang/String;)Z
    .registers 3

    .line 1456
    iget-object v0, p0, Lorg/eclipse/jgit/transport/ReceivePack;->enabledCapabilities:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method private needCheckConnectivity()Z
    .registers 2

    .line 1535
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/ReceivePack;->isCheckReceivedObjects()Z

    move-result v0

    if-nez v0, :cond_18

    .line 1536
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/ReceivePack;->isCheckReferencedObjectsAreReachable()Z

    move-result v0

    if-nez v0, :cond_18

    .line 1537
    invoke-direct {p0}, Lorg/eclipse/jgit/transport/ReceivePack;->getClientShallowCommits()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_18

    const/4 v0, 0x0

    return v0

    :cond_18
    const/4 v0, 0x1

    return v0
.end method

.method private needPack()Z
    .registers 4

    .line 1470
    iget-object v0, p0, Lorg/eclipse/jgit/transport/ReceivePack;->commands:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_e

    const/4 v0, 0x0

    return v0

    :cond_e
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/eclipse/jgit/transport/ReceiveCommand;

    .line 1471
    invoke-virtual {v1}, Lorg/eclipse/jgit/transport/ReceiveCommand;->getType()Lorg/eclipse/jgit/transport/ReceiveCommand$Type;

    move-result-object v1

    sget-object v2, Lorg/eclipse/jgit/transport/ReceiveCommand$Type;->DELETE:Lorg/eclipse/jgit/transport/ReceiveCommand$Type;

    if-eq v1, v2, :cond_6

    const/4 v0, 0x1

    return v0
.end method

.method private packInputStream()Ljava/io/InputStream;
    .registers 6

    .line 1522
    iget-object v0, p0, Lorg/eclipse/jgit/transport/ReceivePack;->rawIn:Ljava/io/InputStream;

    .line 1523
    iget-wide v1, p0, Lorg/eclipse/jgit/transport/ReceivePack;->maxPackSizeLimit:J

    const-wide/16 v3, 0x0

    cmp-long v1, v1, v3

    if-ltz v1, :cond_12

    .line 1524
    new-instance v1, Lorg/eclipse/jgit/transport/ReceivePack$2;

    iget-wide v2, p0, Lorg/eclipse/jgit/transport/ReceivePack;->maxPackSizeLimit:J

    invoke-direct {v1, p0, v0, v2, v3}, Lorg/eclipse/jgit/transport/ReceivePack$2;-><init>(Lorg/eclipse/jgit/transport/ReceivePack;Ljava/io/InputStream;J)V

    move-object v0, v1

    :cond_12
    return-object v0
.end method

.method static parseCommand(Ljava/lang/String;)Lorg/eclipse/jgit/transport/ReceiveCommand;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/PackProtocolException;
        }
    .end annotation

    if-eqz p0, :cond_4c

    .line 2251
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0x53

    if-lt v0, v1, :cond_4c

    const/4 v0, 0x0

    const/16 v1, 0x28

    .line 2255
    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x29

    const/16 v2, 0x51

    .line 2256
    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    .line 2259
    :try_start_19
    invoke-static {v0}, Lorg/eclipse/jgit/lib/ObjectId;->fromString(Ljava/lang/String;)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v0

    .line 2260
    invoke-static {v1}, Lorg/eclipse/jgit/lib/ObjectId;->fromString(Ljava/lang/String;)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v1
    :try_end_21
    .catch Lorg/eclipse/jgit/errors/InvalidObjectIdException; {:try_start_19 .. :try_end_21} :catch_3f

    const/16 v2, 0x52

    .line 2265
    invoke-virtual {p0, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    .line 2266
    invoke-static {p0}, Lorg/eclipse/jgit/lib/Repository;->isValidRefName(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_33

    .line 2270
    new-instance v2, Lorg/eclipse/jgit/transport/ReceiveCommand;

    invoke-direct {v2, v0, v1, p0}, Lorg/eclipse/jgit/transport/ReceiveCommand;-><init>(Lorg/eclipse/jgit/lib/ObjectId;Lorg/eclipse/jgit/lib/ObjectId;Ljava/lang/String;)V

    return-object v2

    .line 2267
    :cond_33
    new-instance p0, Lorg/eclipse/jgit/errors/PackProtocolException;

    .line 2268
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->errorInvalidProtocolWantedOldNewRef:Ljava/lang/String;

    .line 2267
    invoke-direct {p0, v0}, Lorg/eclipse/jgit/errors/PackProtocolException;-><init>(Ljava/lang/String;)V

    throw p0

    :catch_3f
    move-exception p0

    .line 2262
    new-instance v0, Lorg/eclipse/jgit/errors/PackProtocolException;

    .line 2263
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->errorInvalidProtocolWantedOldNewRef:Ljava/lang/String;

    .line 2262
    invoke-direct {v0, v1, p0}, Lorg/eclipse/jgit/errors/PackProtocolException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0

    .line 2252
    :cond_4c
    new-instance p0, Lorg/eclipse/jgit/errors/PackProtocolException;

    .line 2253
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->errorInvalidProtocolWantedOldNewRef:Ljava/lang/String;

    .line 2252
    invoke-direct {p0, v0}, Lorg/eclipse/jgit/errors/PackProtocolException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private parseShallow(Ljava/lang/String;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/PackProtocolException;
        }
    .end annotation

    .line 1402
    :try_start_0
    invoke-static {p1}, Lorg/eclipse/jgit/lib/ObjectId;->fromString(Ljava/lang/String;)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p1
    :try_end_4
    .catch Lorg/eclipse/jgit/errors/InvalidObjectIdException; {:try_start_0 .. :try_end_4} :catch_a

    .line 1406
    iget-object v0, p0, Lorg/eclipse/jgit/transport/ReceivePack;->clientShallowCommits:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    return-void

    :catch_a
    move-exception p1

    .line 1404
    new-instance v0, Lorg/eclipse/jgit/errors/PackProtocolException;

    invoke-virtual {p1}, Lorg/eclipse/jgit/errors/InvalidObjectIdException;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1, p1}, Lorg/eclipse/jgit/errors/PackProtocolException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0
.end method

.method private receivePack()V
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-string v0, "jgit receive-pack from "

    .line 1488
    iget-object v1, p0, Lorg/eclipse/jgit/transport/ReceivePack;->timeoutIn:Lorg/eclipse/jgit/util/io/TimeoutInputStream;

    if-eqz v1, :cond_f

    .line 1489
    iget v2, p0, Lorg/eclipse/jgit/transport/ReceivePack;->timeout:I

    mul-int/lit8 v2, v2, 0xa

    mul-int/lit16 v2, v2, 0x3e8

    invoke-virtual {v1, v2}, Lorg/eclipse/jgit/util/io/TimeoutInputStream;->setTimeout(I)V

    .line 1491
    :cond_f
    sget-object v1, Lorg/eclipse/jgit/lib/NullProgressMonitor;->INSTANCE:Lorg/eclipse/jgit/lib/NullProgressMonitor;

    .line 1492
    sget-object v2, Lorg/eclipse/jgit/lib/NullProgressMonitor;->INSTANCE:Lorg/eclipse/jgit/lib/NullProgressMonitor;

    .line 1493
    iget-boolean v3, p0, Lorg/eclipse/jgit/transport/ReceivePack;->sideBand:Z

    if-eqz v3, :cond_22

    iget-boolean v3, p0, Lorg/eclipse/jgit/transport/ReceivePack;->quiet:Z

    if-nez v3, :cond_22

    .line 1494
    new-instance v2, Lorg/eclipse/jgit/transport/SideBandProgressMonitor;

    iget-object v3, p0, Lorg/eclipse/jgit/transport/ReceivePack;->msgOut:Ljava/io/OutputStream;

    invoke-direct {v2, v3}, Lorg/eclipse/jgit/transport/SideBandProgressMonitor;-><init>(Ljava/io/OutputStream;)V

    :cond_22
    const/4 v3, 0x0

    .line 1496
    :try_start_23
    iget-object v4, p0, Lorg/eclipse/jgit/transport/ReceivePack;->db:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v4}, Lorg/eclipse/jgit/lib/Repository;->newObjectInserter()Lorg/eclipse/jgit/lib/ObjectInserter;

    move-result-object v4
    :try_end_29
    .catchall {:try_start_23 .. :try_end_29} :catchall_c7

    :try_start_29
    const-string v5, "jgit receive-pack"

    .line 1498
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/ReceivePack;->getRefLogIdent()Lorg/eclipse/jgit/lib/PersonIdent;

    move-result-object v6

    if-eqz v6, :cond_46

    .line 1499
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/ReceivePack;->getRefLogIdent()Lorg/eclipse/jgit/lib/PersonIdent;

    move-result-object v0

    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/PersonIdent;->toExternalString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 1501
    :cond_46
    invoke-direct {p0}, Lorg/eclipse/jgit/transport/ReceivePack;->packInputStream()Ljava/io/InputStream;

    move-result-object v0

    invoke-virtual {v4, v0}, Lorg/eclipse/jgit/lib/ObjectInserter;->newPackParser(Ljava/io/InputStream;)Lorg/eclipse/jgit/transport/PackParser;

    move-result-object v0

    iput-object v0, p0, Lorg/eclipse/jgit/transport/ReceivePack;->parser:Lorg/eclipse/jgit/transport/PackParser;

    const/4 v6, 0x1

    .line 1502
    invoke-virtual {v0, v6}, Lorg/eclipse/jgit/transport/PackParser;->setAllowThin(Z)V

    .line 1503
    iget-object v0, p0, Lorg/eclipse/jgit/transport/ReceivePack;->parser:Lorg/eclipse/jgit/transport/PackParser;

    iget-boolean v7, p0, Lorg/eclipse/jgit/transport/ReceivePack;->checkReferencedAreReachable:Z

    invoke-virtual {v0, v7}, Lorg/eclipse/jgit/transport/PackParser;->setNeedNewObjectIds(Z)V

    .line 1504
    iget-object v0, p0, Lorg/eclipse/jgit/transport/ReceivePack;->parser:Lorg/eclipse/jgit/transport/PackParser;

    iget-boolean v7, p0, Lorg/eclipse/jgit/transport/ReceivePack;->checkReferencedAreReachable:Z

    invoke-virtual {v0, v7}, Lorg/eclipse/jgit/transport/PackParser;->setNeedBaseObjectIds(Z)V

    .line 1505
    iget-object v0, p0, Lorg/eclipse/jgit/transport/ReceivePack;->parser:Lorg/eclipse/jgit/transport/PackParser;

    iget-boolean v7, p0, Lorg/eclipse/jgit/transport/ReceivePack;->biDirectionalPipe:Z

    if-nez v7, :cond_6f

    .line 1506
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/ReceivePack;->isExpectDataAfterPackFooter()Z

    move-result v7

    if-nez v7, :cond_6f

    goto :goto_70

    :cond_6f
    const/4 v6, 0x0

    .line 1505
    :goto_70
    invoke-virtual {v0, v6}, Lorg/eclipse/jgit/transport/PackParser;->setCheckEofAfterPackFooter(Z)V

    .line 1507
    iget-object v0, p0, Lorg/eclipse/jgit/transport/ReceivePack;->parser:Lorg/eclipse/jgit/transport/PackParser;

    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/ReceivePack;->isExpectDataAfterPackFooter()Z

    move-result v6

    invoke-virtual {v0, v6}, Lorg/eclipse/jgit/transport/PackParser;->setExpectDataAfterPackFooter(Z)V

    .line 1508
    iget-object v0, p0, Lorg/eclipse/jgit/transport/ReceivePack;->parser:Lorg/eclipse/jgit/transport/PackParser;

    iget-object v6, p0, Lorg/eclipse/jgit/transport/ReceivePack;->objectChecker:Lorg/eclipse/jgit/lib/ObjectChecker;

    invoke-virtual {v0, v6}, Lorg/eclipse/jgit/transport/PackParser;->setObjectChecker(Lorg/eclipse/jgit/lib/ObjectChecker;)V

    .line 1509
    iget-object v0, p0, Lorg/eclipse/jgit/transport/ReceivePack;->parser:Lorg/eclipse/jgit/transport/PackParser;

    invoke-virtual {v0, v5}, Lorg/eclipse/jgit/transport/PackParser;->setLockMessage(Ljava/lang/String;)V

    .line 1510
    iget-object v0, p0, Lorg/eclipse/jgit/transport/ReceivePack;->parser:Lorg/eclipse/jgit/transport/PackParser;

    iget-wide v5, p0, Lorg/eclipse/jgit/transport/ReceivePack;->maxObjectSizeLimit:J

    invoke-virtual {v0, v5, v6}, Lorg/eclipse/jgit/transport/PackParser;->setMaxObjectSizeLimit(J)V

    .line 1511
    iget-object v0, p0, Lorg/eclipse/jgit/transport/ReceivePack;->parser:Lorg/eclipse/jgit/transport/PackParser;

    invoke-virtual {v0, v1, v2}, Lorg/eclipse/jgit/transport/PackParser;->parse(Lorg/eclipse/jgit/lib/ProgressMonitor;Lorg/eclipse/jgit/lib/ProgressMonitor;)Lorg/eclipse/jgit/internal/storage/file/PackLock;

    move-result-object v0

    iput-object v0, p0, Lorg/eclipse/jgit/transport/ReceivePack;->packLock:Lorg/eclipse/jgit/internal/storage/file/PackLock;

    .line 1512
    iget-object v0, p0, Lorg/eclipse/jgit/transport/ReceivePack;->parser:Lorg/eclipse/jgit/transport/PackParser;

    invoke-virtual {v0}, Lorg/eclipse/jgit/transport/PackParser;->getPackSize()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    iput-object v0, p0, Lorg/eclipse/jgit/transport/ReceivePack;->packSize:Ljava/lang/Long;

    .line 1513
    iget-object v0, p0, Lorg/eclipse/jgit/transport/ReceivePack;->parser:Lorg/eclipse/jgit/transport/PackParser;

    invoke-virtual {v0}, Lorg/eclipse/jgit/transport/PackParser;->getReceivedPackStatistics()Lorg/eclipse/jgit/transport/ReceivedPackStatistics;

    move-result-object v0

    iput-object v0, p0, Lorg/eclipse/jgit/transport/ReceivePack;->stats:Lorg/eclipse/jgit/transport/ReceivedPackStatistics;

    .line 1514
    invoke-virtual {v4}, Lorg/eclipse/jgit/lib/ObjectInserter;->flush()V
    :try_end_ae
    .catchall {:try_start_29 .. :try_end_ae} :catchall_bf

    if-eqz v4, :cond_b3

    .line 1515
    :try_start_b0
    invoke-virtual {v4}, Lorg/eclipse/jgit/lib/ObjectInserter;->close()V
    :try_end_b3
    .catchall {:try_start_b0 .. :try_end_b3} :catchall_c7

    .line 1517
    :cond_b3
    iget-object v0, p0, Lorg/eclipse/jgit/transport/ReceivePack;->timeoutIn:Lorg/eclipse/jgit/util/io/TimeoutInputStream;

    if-eqz v0, :cond_be

    .line 1518
    iget v1, p0, Lorg/eclipse/jgit/transport/ReceivePack;->timeout:I

    mul-int/lit16 v1, v1, 0x3e8

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/util/io/TimeoutInputStream;->setTimeout(I)V

    :cond_be
    return-void

    :catchall_bf
    move-exception v0

    move-object v3, v0

    if-eqz v4, :cond_c6

    .line 1515
    :try_start_c3
    invoke-virtual {v4}, Lorg/eclipse/jgit/lib/ObjectInserter;->close()V

    :cond_c6
    throw v3
    :try_end_c7
    .catchall {:try_start_c3 .. :try_end_c7} :catchall_c7

    :catchall_c7
    move-exception v0

    if-eqz v3, :cond_d0

    if-eq v3, v0, :cond_cf

    invoke-virtual {v3, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_cf
    move-object v0, v3

    :cond_d0
    throw v0
.end method

.method private recvCommands()V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1322
    iget-wide v0, p0, Lorg/eclipse/jgit/transport/ReceivePack;->maxCommandBytes:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-lez v0, :cond_12

    .line 1323
    new-instance v0, Lorg/eclipse/jgit/transport/PacketLineIn;

    iget-object v1, p0, Lorg/eclipse/jgit/transport/ReceivePack;->rawIn:Ljava/io/InputStream;

    iget-wide v2, p0, Lorg/eclipse/jgit/transport/ReceivePack;->maxCommandBytes:J

    invoke-direct {v0, v1, v2, v3}, Lorg/eclipse/jgit/transport/PacketLineIn;-><init>(Ljava/io/InputStream;J)V

    goto :goto_14

    .line 1324
    :cond_12
    iget-object v0, p0, Lorg/eclipse/jgit/transport/ReceivePack;->pckIn:Lorg/eclipse/jgit/transport/PacketLineIn;

    .line 1325
    :goto_14
    invoke-direct {p0}, Lorg/eclipse/jgit/transport/ReceivePack;->getPushCertificateParser()Lorg/eclipse/jgit/transport/PushCertificateParser;

    move-result-object v1

    const/4 v2, 0x1

    move v3, v2

    .line 1331
    :cond_1a
    :goto_1a
    :try_start_1a
    invoke-virtual {v0}, Lorg/eclipse/jgit/transport/PacketLineIn;->readString()Ljava/lang/String;

    move-result-object v4
    :try_end_1e
    .catch Ljava/io/EOFException; {:try_start_1a .. :try_end_1e} :catch_bc
    .catchall {:try_start_1a .. :try_end_1e} :catchall_ba

    .line 1337
    :try_start_1e
    invoke-static {v4}, Lorg/eclipse/jgit/transport/PacketLineIn;->isEnd(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_34

    .line 1375
    invoke-virtual {v1}, Lorg/eclipse/jgit/transport/PushCertificateParser;->build()Lorg/eclipse/jgit/transport/PushCertificate;

    move-result-object v1

    iput-object v1, p0, Lorg/eclipse/jgit/transport/ReceivePack;->pushCert:Lorg/eclipse/jgit/transport/PushCertificate;

    .line 1376
    invoke-direct {p0}, Lorg/eclipse/jgit/transport/ReceivePack;->hasCommands()Z

    move-result v1

    if-eqz v1, :cond_33

    .line 1377
    invoke-virtual {p0, v0}, Lorg/eclipse/jgit/transport/ReceivePack;->readPostCommands(Lorg/eclipse/jgit/transport/PacketLineIn;)V

    :cond_33
    return-void

    .line 1341
    :cond_34
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v5

    const/16 v6, 0x30

    if-lt v5, v6, :cond_4e

    const-string v5, "shallow "

    invoke-virtual {v4, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_4e

    const/16 v5, 0x8

    .line 1342
    invoke-virtual {v4, v5, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    invoke-direct {p0, v4}, Lorg/eclipse/jgit/transport/ReceivePack;->parseShallow(Ljava/lang/String;)V

    goto :goto_1a

    :cond_4e
    if-eqz v3, :cond_79

    .line 1348
    invoke-static {v4}, Lorg/eclipse/jgit/internal/transport/parser/FirstCommand;->fromLine(Ljava/lang/String;)Lorg/eclipse/jgit/internal/transport/parser/FirstCommand;

    move-result-object v3

    .line 1349
    invoke-virtual {v3}, Lorg/eclipse/jgit/internal/transport/parser/FirstCommand;->getCapabilities()Ljava/util/Set;

    move-result-object v4

    iput-object v4, p0, Lorg/eclipse/jgit/transport/ReceivePack;->enabledCapabilities:Ljava/util/Set;

    .line 1350
    invoke-virtual {v3}, Lorg/eclipse/jgit/internal/transport/parser/FirstCommand;->getLine()Ljava/lang/String;

    move-result-object v4

    .line 1351
    invoke-direct {p0}, Lorg/eclipse/jgit/transport/ReceivePack;->enableCapabilities()V

    const-string v3, "push-cert"

    .line 1353
    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    const/4 v5, 0x0

    if-eqz v3, :cond_78

    .line 1354
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/ReceivePack;->isBiDirectionalPipe()Z

    move-result v3

    if-eqz v3, :cond_72

    move v3, v5

    goto :goto_73

    :cond_72
    move v3, v2

    :goto_73
    invoke-virtual {v1, v0, v3}, Lorg/eclipse/jgit/transport/PushCertificateParser;->receiveHeader(Lorg/eclipse/jgit/transport/PacketLineIn;Z)V

    move v3, v5

    goto :goto_1a

    :cond_78
    move v3, v5

    :cond_79
    const-string v5, "-----BEGIN PGP SIGNATURE-----"

    .line 1359
    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_85

    .line 1360
    invoke-virtual {v1, v0}, Lorg/eclipse/jgit/transport/PushCertificateParser;->receiveSignature(Lorg/eclipse/jgit/transport/PacketLineIn;)V

    goto :goto_1a

    .line 1364
    :cond_85
    invoke-static {v4}, Lorg/eclipse/jgit/transport/ReceivePack;->parseCommand(Ljava/lang/String;)Lorg/eclipse/jgit/transport/ReceiveCommand;

    move-result-object v4

    .line 1365
    invoke-virtual {v4}, Lorg/eclipse/jgit/transport/ReceiveCommand;->getRefName()Ljava/lang/String;

    move-result-object v5

    const-string v6, "HEAD"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_9b

    .line 1366
    sget-object v5, Lorg/eclipse/jgit/transport/ReceiveCommand$Result;->REJECTED_CURRENT_BRANCH:Lorg/eclipse/jgit/transport/ReceiveCommand$Result;

    invoke-virtual {v4, v5}, Lorg/eclipse/jgit/transport/ReceiveCommand;->setResult(Lorg/eclipse/jgit/transport/ReceiveCommand$Result;)V

    goto :goto_aa

    .line 1368
    :cond_9b
    iget-object v5, p0, Lorg/eclipse/jgit/transport/ReceivePack;->refs:Ljava/util/Map;

    invoke-virtual {v4}, Lorg/eclipse/jgit/transport/ReceiveCommand;->getRefName()Ljava/lang/String;

    move-result-object v6

    invoke-interface {v5, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lorg/eclipse/jgit/lib/Ref;

    invoke-virtual {v4, v5}, Lorg/eclipse/jgit/transport/ReceiveCommand;->setRef(Lorg/eclipse/jgit/lib/Ref;)V

    .line 1370
    :goto_aa
    iget-object v5, p0, Lorg/eclipse/jgit/transport/ReceivePack;->commands:Ljava/util/List;

    invoke-interface {v5, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1371
    invoke-virtual {v1}, Lorg/eclipse/jgit/transport/PushCertificateParser;->enabled()Z

    move-result v5

    if-eqz v5, :cond_1a

    .line 1372
    invoke-virtual {v1, v4}, Lorg/eclipse/jgit/transport/PushCertificateParser;->addCommand(Lorg/eclipse/jgit/transport/ReceiveCommand;)V

    goto/16 :goto_1a

    :catchall_ba
    move-exception v0

    goto :goto_c7

    :catch_bc
    move-exception v0

    .line 1333
    iget-object v1, p0, Lorg/eclipse/jgit/transport/ReceivePack;->commands:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_c6

    return-void

    .line 1335
    :cond_c6
    throw v0
    :try_end_c7
    .catchall {:try_start_1e .. :try_end_c7} :catchall_ba

    .line 1380
    :goto_c7
    invoke-direct {p0}, Lorg/eclipse/jgit/transport/ReceivePack;->discardCommands()V

    .line 1381
    throw v0
.end method

.method private release()V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1939
    iget-object v0, p0, Lorg/eclipse/jgit/transport/ReceivePack;->walk:Lorg/eclipse/jgit/revwalk/RevWalk;

    invoke-virtual {v0}, Lorg/eclipse/jgit/revwalk/RevWalk;->close()V

    .line 1940
    invoke-direct {p0}, Lorg/eclipse/jgit/transport/ReceivePack;->unlockPack()V

    const/4 v0, 0x0

    .line 1941
    iput-object v0, p0, Lorg/eclipse/jgit/transport/ReceivePack;->timeoutIn:Lorg/eclipse/jgit/util/io/TimeoutInputStream;

    .line 1942
    iput-object v0, p0, Lorg/eclipse/jgit/transport/ReceivePack;->rawIn:Ljava/io/InputStream;

    .line 1943
    iput-object v0, p0, Lorg/eclipse/jgit/transport/ReceivePack;->rawOut:Ljava/io/OutputStream;

    .line 1944
    iput-object v0, p0, Lorg/eclipse/jgit/transport/ReceivePack;->msgOut:Ljava/io/OutputStream;

    .line 1945
    iput-object v0, p0, Lorg/eclipse/jgit/transport/ReceivePack;->pckIn:Lorg/eclipse/jgit/transport/PacketLineIn;

    .line 1946
    iput-object v0, p0, Lorg/eclipse/jgit/transport/ReceivePack;->pckOut:Lorg/eclipse/jgit/transport/PacketLineOut;

    .line 1947
    iput-object v0, p0, Lorg/eclipse/jgit/transport/ReceivePack;->refs:Ljava/util/Map;

    .line 1951
    iput-object v0, p0, Lorg/eclipse/jgit/transport/ReceivePack;->commands:Ljava/util/List;

    .line 1952
    iget-object v1, p0, Lorg/eclipse/jgit/transport/ReceivePack;->timer:Lorg/eclipse/jgit/util/io/InterruptTimer;

    if-eqz v1, :cond_27

    .line 1954
    :try_start_1d
    invoke-virtual {v1}, Lorg/eclipse/jgit/util/io/InterruptTimer;->terminate()V
    :try_end_20
    .catchall {:try_start_1d .. :try_end_20} :catchall_23

    .line 1956
    iput-object v0, p0, Lorg/eclipse/jgit/transport/ReceivePack;->timer:Lorg/eclipse/jgit/util/io/InterruptTimer;

    goto :goto_27

    :catchall_23
    move-exception v1

    iput-object v0, p0, Lorg/eclipse/jgit/transport/ReceivePack;->timer:Lorg/eclipse/jgit/util/io/InterruptTimer;

    .line 1957
    throw v1

    :cond_27
    :goto_27
    return-void
.end method

.method private sendStatusReport(Ljava/lang/Throwable;)V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1793
    new-instance v0, Lorg/eclipse/jgit/transport/ReceivePack$3;

    invoke-direct {v0, p0}, Lorg/eclipse/jgit/transport/ReceivePack$3;-><init>(Lorg/eclipse/jgit/transport/ReceivePack;)V

    const-string v1, "ng "

    if-eqz p1, :cond_5b

    .line 1806
    :try_start_9
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "unpack error "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/transport/ReceivePack$Reporter;->sendString(Ljava/lang/String;)V

    .line 1807
    iget-boolean p1, p0, Lorg/eclipse/jgit/transport/ReceivePack;->reportStatus:Z

    if-eqz p1, :cond_51

    .line 1808
    iget-object p1, p0, Lorg/eclipse/jgit/transport/ReceivePack;->commands:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_29
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_30

    goto :goto_51

    :cond_30
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/eclipse/jgit/transport/ReceiveCommand;

    .line 1809
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Lorg/eclipse/jgit/transport/ReceiveCommand;->getRefName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " n/a (unpacker error)"

    .line 1810
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 1809
    invoke-virtual {v0, v2}, Lorg/eclipse/jgit/transport/ReceivePack$Reporter;->sendString(Ljava/lang/String;)V
    :try_end_50
    .catchall {:try_start_9 .. :try_end_50} :catchall_16d

    goto :goto_29

    .line 1894
    :cond_51
    :goto_51
    iget-boolean p1, p0, Lorg/eclipse/jgit/transport/ReceivePack;->reportStatus:Z

    if-eqz p1, :cond_5a

    .line 1895
    iget-object p1, p0, Lorg/eclipse/jgit/transport/ReceivePack;->pckOut:Lorg/eclipse/jgit/transport/PacketLineOut;

    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/PacketLineOut;->end()V

    :cond_5a
    return-void

    .line 1816
    :cond_5b
    :try_start_5b
    iget-boolean p1, p0, Lorg/eclipse/jgit/transport/ReceivePack;->reportStatus:Z

    if-eqz p1, :cond_64

    const-string p1, "unpack ok"

    .line 1817
    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/transport/ReceivePack$Reporter;->sendString(Ljava/lang/String;)V

    .line 1819
    :cond_64
    iget-object p1, p0, Lorg/eclipse/jgit/transport/ReceivePack;->commands:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_6a
    :goto_6a
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2
    :try_end_6e
    .catchall {:try_start_5b .. :try_end_6e} :catchall_16d

    if-nez v2, :cond_7a

    .line 1894
    iget-boolean p1, p0, Lorg/eclipse/jgit/transport/ReceivePack;->reportStatus:Z

    if-eqz p1, :cond_79

    .line 1895
    iget-object p1, p0, Lorg/eclipse/jgit/transport/ReceivePack;->pckOut:Lorg/eclipse/jgit/transport/PacketLineOut;

    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/PacketLineOut;->end()V

    :cond_79
    return-void

    .line 1819
    :cond_7a
    :try_start_7a
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/eclipse/jgit/transport/ReceiveCommand;

    .line 1820
    invoke-virtual {v2}, Lorg/eclipse/jgit/transport/ReceiveCommand;->getResult()Lorg/eclipse/jgit/transport/ReceiveCommand$Result;

    move-result-object v3

    sget-object v4, Lorg/eclipse/jgit/transport/ReceiveCommand$Result;->OK:Lorg/eclipse/jgit/transport/ReceiveCommand$Result;

    if-ne v3, v4, :cond_a3

    .line 1821
    iget-boolean v3, p0, Lorg/eclipse/jgit/transport/ReceivePack;->reportStatus:Z

    if-eqz v3, :cond_6a

    .line 1822
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "ok "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Lorg/eclipse/jgit/transport/ReceiveCommand;->getRefName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lorg/eclipse/jgit/transport/ReceivePack$Reporter;->sendString(Ljava/lang/String;)V

    goto :goto_6a

    .line 1827
    :cond_a3
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    .line 1828
    iget-boolean v4, p0, Lorg/eclipse/jgit/transport/ReceivePack;->reportStatus:Z

    if-eqz v4, :cond_be

    .line 1829
    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v2}, Lorg/eclipse/jgit/transport/ReceiveCommand;->getRefName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_d1

    :cond_be
    const-string v4, " ! [rejected] "

    .line 1831
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v2}, Lorg/eclipse/jgit/transport/ReceiveCommand;->getRefName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " ("

    .line 1832
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1835
    :goto_d1
    invoke-virtual {v2}, Lorg/eclipse/jgit/transport/ReceiveCommand;->getResult()Lorg/eclipse/jgit/transport/ReceiveCommand$Result;

    move-result-object v4

    sget-object v5, Lorg/eclipse/jgit/transport/ReceiveCommand$Result;->REJECTED_MISSING_OBJECT:Lorg/eclipse/jgit/transport/ReceiveCommand$Result;

    if-ne v4, v5, :cond_10c

    .line 1836
    invoke-virtual {v2}, Lorg/eclipse/jgit/transport/ReceiveCommand;->getMessage()Ljava/lang/String;

    move-result-object v4

    if-nez v4, :cond_e6

    const-string v2, "missing object(s)"

    .line 1837
    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto/16 :goto_15b

    .line 1838
    :cond_e6
    invoke-virtual {v2}, Lorg/eclipse/jgit/transport/ReceiveCommand;->getMessage()Ljava/lang/String;

    move-result-object v4

    .line 1839
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    const/16 v5, 0x28

    if-ne v4, v5, :cond_104

    const-string v4, "object "

    .line 1842
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1843
    invoke-virtual {v2}, Lorg/eclipse/jgit/transport/ReceiveCommand;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " missing"

    .line 1844
    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_15b

    .line 1846
    :cond_104
    invoke-virtual {v2}, Lorg/eclipse/jgit/transport/ReceiveCommand;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_15b

    .line 1848
    :cond_10c
    invoke-virtual {v2}, Lorg/eclipse/jgit/transport/ReceiveCommand;->getMessage()Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_11a

    .line 1849
    invoke-virtual {v2}, Lorg/eclipse/jgit/transport/ReceiveCommand;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_15b

    .line 1851
    :cond_11a
    invoke-static {}, Lorg/eclipse/jgit/transport/ReceivePack;->$SWITCH_TABLE$org$eclipse$jgit$transport$ReceiveCommand$Result()[I

    move-result-object v4

    invoke-virtual {v2}, Lorg/eclipse/jgit/transport/ReceiveCommand;->getResult()Lorg/eclipse/jgit/transport/ReceiveCommand$Result;

    move-result-object v2

    invoke-virtual {v2}, Lorg/eclipse/jgit/transport/ReceiveCommand$Result;->ordinal()I

    move-result v2

    aget v2, v4, v2

    packed-switch v2, :pswitch_data_178

    goto :goto_15b

    :pswitch_12c
    const-string v2, "failed to lock"

    .line 1877
    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_15b

    :pswitch_132
    const-string v2, "unspecified reason"

    .line 1873
    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_15b

    .line 1884
    :pswitch_138
    new-instance p1, Ljava/lang/AssertionError;

    invoke-direct {p1}, Ljava/lang/AssertionError;-><init>()V

    throw p1

    :pswitch_13e
    const-string v2, "branch is currently checked out"

    .line 1869
    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_15b

    :pswitch_144
    const-string v2, "non-fast forward"

    .line 1865
    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_15b

    :pswitch_14a
    const-string v2, "deletion prohibited"

    .line 1861
    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_15b

    :pswitch_150
    const-string v2, "creation prohibited"

    .line 1857
    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_15b

    :pswitch_156
    const-string v2, "server bug; ref not processed"

    .line 1853
    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1888
    :goto_15b
    iget-boolean v2, p0, Lorg/eclipse/jgit/transport/ReceivePack;->reportStatus:Z

    if-nez v2, :cond_164

    const-string v2, ")"

    .line 1889
    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1891
    :cond_164
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lorg/eclipse/jgit/transport/ReceivePack$Reporter;->sendString(Ljava/lang/String;)V
    :try_end_16b
    .catchall {:try_start_7a .. :try_end_16b} :catchall_16d

    goto/16 :goto_6a

    :catchall_16d
    move-exception p1

    .line 1894
    iget-boolean v0, p0, Lorg/eclipse/jgit/transport/ReceivePack;->reportStatus:Z

    if-eqz v0, :cond_177

    .line 1895
    iget-object v0, p0, Lorg/eclipse/jgit/transport/ReceivePack;->pckOut:Lorg/eclipse/jgit/transport/PacketLineOut;

    invoke-virtual {v0}, Lorg/eclipse/jgit/transport/PacketLineOut;->end()V

    .line 1897
    :cond_177
    throw p1

    :pswitch_data_178
    .packed-switch 0x1
        :pswitch_156
        :pswitch_150
        :pswitch_14a
        :pswitch_144
        :pswitch_13e
        :pswitch_138
        :pswitch_132
        :pswitch_12c
        :pswitch_138
    .end packed-switch
.end method

.method private service()V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2193
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/ReceivePack;->isBiDirectionalPipe()Z

    move-result v0

    if-eqz v0, :cond_16

    .line 2194
    new-instance v0, Lorg/eclipse/jgit/transport/RefAdvertiser$PacketLineOutRefAdvertiser;

    iget-object v1, p0, Lorg/eclipse/jgit/transport/ReceivePack;->pckOut:Lorg/eclipse/jgit/transport/PacketLineOut;

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/transport/RefAdvertiser$PacketLineOutRefAdvertiser;-><init>(Lorg/eclipse/jgit/transport/PacketLineOut;)V

    invoke-virtual {p0, v0}, Lorg/eclipse/jgit/transport/ReceivePack;->sendAdvertisedRefs(Lorg/eclipse/jgit/transport/RefAdvertiser;)V

    .line 2195
    iget-object v0, p0, Lorg/eclipse/jgit/transport/ReceivePack;->pckOut:Lorg/eclipse/jgit/transport/PacketLineOut;

    invoke-virtual {v0}, Lorg/eclipse/jgit/transport/PacketLineOut;->flush()V

    goto :goto_19

    .line 2197
    :cond_16
    invoke-direct {p0}, Lorg/eclipse/jgit/transport/ReceivePack;->getAdvertisedOrDefaultRefs()Ljava/util/Map;

    .line 2198
    :goto_19
    invoke-direct {p0}, Lorg/eclipse/jgit/transport/ReceivePack;->hasError()Z

    move-result v0

    if-eqz v0, :cond_20

    return-void

    .line 2201
    :cond_20
    invoke-direct {p0}, Lorg/eclipse/jgit/transport/ReceivePack;->recvCommands()V

    .line 2203
    invoke-direct {p0}, Lorg/eclipse/jgit/transport/ReceivePack;->hasCommands()Z

    move-result v0

    if-eqz v0, :cond_a4

    const/4 v0, 0x0

    .line 2204
    :try_start_2a
    new-instance v1, Lorg/eclipse/jgit/transport/ReceivePack$PostReceiveExecutor;

    invoke-direct {v1, p0, v0}, Lorg/eclipse/jgit/transport/ReceivePack$PostReceiveExecutor;-><init>(Lorg/eclipse/jgit/transport/ReceivePack;Lorg/eclipse/jgit/transport/ReceivePack$PostReceiveExecutor;)V
    :try_end_2f
    .catchall {:try_start_2a .. :try_end_2f} :catchall_99

    .line 2205
    :try_start_2f
    invoke-direct {p0}, Lorg/eclipse/jgit/transport/ReceivePack;->needPack()Z

    move-result v2
    :try_end_33
    .catchall {:try_start_2f .. :try_end_33} :catchall_94

    if-eqz v2, :cond_4e

    .line 2207
    :try_start_35
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/ReceivePack;->receivePackAndCheckConnectivity()V
    :try_end_38
    .catch Ljava/io/IOException; {:try_start_35 .. :try_end_38} :catch_3f
    .catch Ljava/lang/RuntimeException; {:try_start_35 .. :try_end_38} :catch_3d
    .catch Lorg/eclipse/jgit/internal/submodule/SubmoduleValidator$SubmoduleValidationException; {:try_start_35 .. :try_end_38} :catch_3b
    .catch Ljava/lang/Error; {:try_start_35 .. :try_end_38} :catch_39
    .catchall {:try_start_35 .. :try_end_38} :catchall_94

    goto :goto_4e

    :catch_39
    move-exception v0

    goto :goto_40

    :catch_3b
    move-exception v0

    goto :goto_40

    :catch_3d
    move-exception v0

    goto :goto_40

    :catch_3f
    move-exception v0

    .line 2210
    :goto_40
    :try_start_40
    invoke-direct {p0}, Lorg/eclipse/jgit/transport/ReceivePack;->unlockPack()V

    .line 2211
    iget-object v2, p0, Lorg/eclipse/jgit/transport/ReceivePack;->unpackErrorHandler:Lorg/eclipse/jgit/transport/UnpackErrorHandler;

    invoke-interface {v2, v0}, Lorg/eclipse/jgit/transport/UnpackErrorHandler;->handleUnpackException(Ljava/lang/Throwable;)V

    .line 2212
    new-instance v2, Lorg/eclipse/jgit/errors/UnpackException;

    invoke-direct {v2, v0}, Lorg/eclipse/jgit/errors/UnpackException;-><init>(Ljava/lang/Throwable;)V

    throw v2
    :try_end_4e
    .catchall {:try_start_40 .. :try_end_4e} :catchall_94

    :cond_4e
    :goto_4e
    :try_start_4e
    const-string v2, "atomic"

    .line 2217
    invoke-direct {p0, v2}, Lorg/eclipse/jgit/transport/ReceivePack;->isCapabilityEnabled(Ljava/lang/String;)Z

    move-result v2

    invoke-virtual {p0, v2}, Lorg/eclipse/jgit/transport/ReceivePack;->setAtomic(Z)V

    .line 2219
    invoke-direct {p0}, Lorg/eclipse/jgit/transport/ReceivePack;->validateCommands()V

    .line 2220
    iget-boolean v2, p0, Lorg/eclipse/jgit/transport/ReceivePack;->atomic:Z

    if-eqz v2, :cond_67

    invoke-direct {p0}, Lorg/eclipse/jgit/transport/ReceivePack;->anyRejects()Z

    move-result v2

    if-eqz v2, :cond_67

    .line 2221
    invoke-direct {p0}, Lorg/eclipse/jgit/transport/ReceivePack;->failPendingCommands()V

    .line 2224
    :cond_67
    iget-object v2, p0, Lorg/eclipse/jgit/transport/ReceivePack;->preReceive:Lorg/eclipse/jgit/transport/PreReceiveHook;

    .line 2225
    sget-object v3, Lorg/eclipse/jgit/transport/ReceiveCommand$Result;->NOT_ATTEMPTED:Lorg/eclipse/jgit/transport/ReceiveCommand$Result;

    invoke-virtual {p0, v3}, Lorg/eclipse/jgit/transport/ReceivePack;->filterCommands(Lorg/eclipse/jgit/transport/ReceiveCommand$Result;)Ljava/util/List;

    move-result-object v3

    .line 2224
    invoke-interface {v2, p0, v3}, Lorg/eclipse/jgit/transport/PreReceiveHook;->onPreReceive(Lorg/eclipse/jgit/transport/ReceivePack;Ljava/util/Collection;)V

    .line 2226
    iget-boolean v2, p0, Lorg/eclipse/jgit/transport/ReceivePack;->atomic:Z

    if-eqz v2, :cond_7f

    invoke-direct {p0}, Lorg/eclipse/jgit/transport/ReceivePack;->anyRejects()Z

    move-result v2

    if-eqz v2, :cond_7f

    .line 2227
    invoke-direct {p0}, Lorg/eclipse/jgit/transport/ReceivePack;->failPendingCommands()V

    .line 2229
    :cond_7f
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/ReceivePack;->executeCommands()V
    :try_end_82
    .catchall {:try_start_4e .. :try_end_82} :catchall_8f

    .line 2231
    :try_start_82
    invoke-direct {p0}, Lorg/eclipse/jgit/transport/ReceivePack;->unlockPack()V

    .line 2234
    invoke-direct {p0, v0}, Lorg/eclipse/jgit/transport/ReceivePack;->sendStatusReport(Ljava/lang/Throwable;)V
    :try_end_88
    .catchall {:try_start_82 .. :try_end_88} :catchall_94

    .line 2235
    :try_start_88
    invoke-virtual {v1}, Lorg/eclipse/jgit/transport/ReceivePack$PostReceiveExecutor;->close()V
    :try_end_8b
    .catchall {:try_start_88 .. :try_end_8b} :catchall_99

    .line 2236
    invoke-direct {p0}, Lorg/eclipse/jgit/transport/ReceivePack;->autoGc()V

    goto :goto_a4

    :catchall_8f
    move-exception v0

    .line 2231
    :try_start_90
    invoke-direct {p0}, Lorg/eclipse/jgit/transport/ReceivePack;->unlockPack()V

    .line 2232
    throw v0
    :try_end_94
    .catchall {:try_start_90 .. :try_end_94} :catchall_94

    :catchall_94
    move-exception v0

    .line 2235
    :try_start_95
    invoke-virtual {v1}, Lorg/eclipse/jgit/transport/ReceivePack$PostReceiveExecutor;->close()V

    throw v0
    :try_end_99
    .catchall {:try_start_95 .. :try_end_99} :catchall_99

    :catchall_99
    move-exception v1

    if-eqz v0, :cond_a2

    if-eq v0, v1, :cond_a3

    invoke-virtual {v0, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_a3

    :cond_a2
    move-object v0, v1

    :cond_a3
    :goto_a3
    throw v0

    :cond_a4
    :goto_a4
    return-void
.end method

.method private unlockPack()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1230
    iget-object v0, p0, Lorg/eclipse/jgit/transport/ReceivePack;->packLock:Lorg/eclipse/jgit/internal/storage/file/PackLock;

    if-eqz v0, :cond_a

    .line 1231
    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/file/PackLock;->unlock()V

    const/4 v0, 0x0

    .line 1232
    iput-object v0, p0, Lorg/eclipse/jgit/transport/ReceivePack;->packLock:Lorg/eclipse/jgit/internal/storage/file/PackLock;

    :cond_a
    return-void
.end method

.method private validateCommands()V
    .registers 7

    .line 1581
    iget-object v0, p0, Lorg/eclipse/jgit/transport/ReceivePack;->commands:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_6
    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_d

    return-void

    :cond_d
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/eclipse/jgit/transport/ReceiveCommand;

    .line 1582
    invoke-virtual {v1}, Lorg/eclipse/jgit/transport/ReceiveCommand;->getRef()Lorg/eclipse/jgit/lib/Ref;

    move-result-object v2

    .line 1583
    invoke-virtual {v1}, Lorg/eclipse/jgit/transport/ReceiveCommand;->getResult()Lorg/eclipse/jgit/transport/ReceiveCommand$Result;

    move-result-object v3

    sget-object v4, Lorg/eclipse/jgit/transport/ReceiveCommand$Result;->NOT_ATTEMPTED:Lorg/eclipse/jgit/transport/ReceiveCommand$Result;

    if-eq v3, v4, :cond_20

    goto :goto_6

    .line 1586
    :cond_20
    invoke-virtual {v1}, Lorg/eclipse/jgit/transport/ReceiveCommand;->getType()Lorg/eclipse/jgit/transport/ReceiveCommand$Type;

    move-result-object v3

    sget-object v4, Lorg/eclipse/jgit/transport/ReceiveCommand$Type;->DELETE:Lorg/eclipse/jgit/transport/ReceiveCommand$Type;

    if-ne v3, v4, :cond_4c

    .line 1587
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/ReceivePack;->isAllowDeletes()Z

    move-result v3

    if-nez v3, :cond_34

    .line 1589
    sget-object v2, Lorg/eclipse/jgit/transport/ReceiveCommand$Result;->REJECTED_NODELETE:Lorg/eclipse/jgit/transport/ReceiveCommand$Result;

    invoke-virtual {v1, v2}, Lorg/eclipse/jgit/transport/ReceiveCommand;->setResult(Lorg/eclipse/jgit/transport/ReceiveCommand$Result;)V

    goto :goto_6

    .line 1592
    :cond_34
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/ReceivePack;->isAllowBranchDeletes()Z

    move-result v3

    if-nez v3, :cond_4c

    .line 1593
    invoke-interface {v2}, Lorg/eclipse/jgit/lib/Ref;->getName()Ljava/lang/String;

    move-result-object v3

    const-string v4, "refs/heads/"

    invoke-virtual {v3, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_4c

    .line 1595
    sget-object v2, Lorg/eclipse/jgit/transport/ReceiveCommand$Result;->REJECTED_NODELETE:Lorg/eclipse/jgit/transport/ReceiveCommand$Result;

    invoke-virtual {v1, v2}, Lorg/eclipse/jgit/transport/ReceiveCommand;->setResult(Lorg/eclipse/jgit/transport/ReceiveCommand$Result;)V

    goto :goto_6

    .line 1600
    :cond_4c
    invoke-virtual {v1}, Lorg/eclipse/jgit/transport/ReceiveCommand;->getType()Lorg/eclipse/jgit/transport/ReceiveCommand$Type;

    move-result-object v3

    sget-object v4, Lorg/eclipse/jgit/transport/ReceiveCommand$Type;->CREATE:Lorg/eclipse/jgit/transport/ReceiveCommand$Type;

    if-ne v3, v4, :cond_7c

    .line 1601
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/ReceivePack;->isAllowCreates()Z

    move-result v3

    if-nez v3, :cond_60

    .line 1602
    sget-object v2, Lorg/eclipse/jgit/transport/ReceiveCommand$Result;->REJECTED_NOCREATE:Lorg/eclipse/jgit/transport/ReceiveCommand$Result;

    invoke-virtual {v1, v2}, Lorg/eclipse/jgit/transport/ReceiveCommand;->setResult(Lorg/eclipse/jgit/transport/ReceiveCommand$Result;)V

    goto :goto_6

    :cond_60
    if-eqz v2, :cond_6e

    .line 1606
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/ReceivePack;->isAllowNonFastForwards()Z

    move-result v3

    if-nez v3, :cond_6e

    .line 1610
    sget-object v2, Lorg/eclipse/jgit/transport/ReceiveCommand$Result;->REJECTED_NONFASTFORWARD:Lorg/eclipse/jgit/transport/ReceiveCommand$Result;

    invoke-virtual {v1, v2}, Lorg/eclipse/jgit/transport/ReceiveCommand;->setResult(Lorg/eclipse/jgit/transport/ReceiveCommand$Result;)V

    goto :goto_6

    :cond_6e
    if-eqz v2, :cond_7c

    .line 1618
    sget-object v2, Lorg/eclipse/jgit/transport/ReceiveCommand$Result;->REJECTED_OTHER_REASON:Lorg/eclipse/jgit/transport/ReceiveCommand$Result;

    .line 1619
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v3

    iget-object v3, v3, Lorg/eclipse/jgit/internal/JGitText;->refAlreadyExists:Ljava/lang/String;

    .line 1618
    invoke-virtual {v1, v2, v3}, Lorg/eclipse/jgit/transport/ReceiveCommand;->setResult(Lorg/eclipse/jgit/transport/ReceiveCommand$Result;Ljava/lang/String;)V

    goto :goto_6

    .line 1624
    :cond_7c
    invoke-virtual {v1}, Lorg/eclipse/jgit/transport/ReceiveCommand;->getType()Lorg/eclipse/jgit/transport/ReceiveCommand$Type;

    move-result-object v3

    sget-object v4, Lorg/eclipse/jgit/transport/ReceiveCommand$Type;->DELETE:Lorg/eclipse/jgit/transport/ReceiveCommand$Type;

    if-ne v3, v4, :cond_b5

    if-eqz v2, :cond_b5

    .line 1625
    invoke-interface {v2}, Lorg/eclipse/jgit/lib/Ref;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v3

    if-nez v3, :cond_90

    .line 1627
    invoke-static {}, Lorg/eclipse/jgit/lib/ObjectId;->zeroId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v3

    .line 1629
    :cond_90
    invoke-static {}, Lorg/eclipse/jgit/lib/ObjectId;->zeroId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v4

    invoke-virtual {v1}, Lorg/eclipse/jgit/transport/ReceiveCommand;->getOldId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v5

    invoke-virtual {v4, v5}, Lorg/eclipse/jgit/lib/ObjectId;->equals(Lorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result v4

    if-nez v4, :cond_b5

    .line 1630
    invoke-virtual {v1}, Lorg/eclipse/jgit/transport/ReceiveCommand;->getOldId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v4

    invoke-virtual {v3, v4}, Lorg/eclipse/jgit/lib/ObjectId;->equals(Lorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result v3

    if-nez v3, :cond_b5

    .line 1635
    sget-object v2, Lorg/eclipse/jgit/transport/ReceiveCommand$Result;->REJECTED_OTHER_REASON:Lorg/eclipse/jgit/transport/ReceiveCommand$Result;

    .line 1636
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v3

    iget-object v3, v3, Lorg/eclipse/jgit/internal/JGitText;->invalidOldIdSent:Ljava/lang/String;

    .line 1635
    invoke-virtual {v1, v2, v3}, Lorg/eclipse/jgit/transport/ReceiveCommand;->setResult(Lorg/eclipse/jgit/transport/ReceiveCommand$Result;Ljava/lang/String;)V

    goto/16 :goto_6

    .line 1641
    :cond_b5
    invoke-virtual {v1}, Lorg/eclipse/jgit/transport/ReceiveCommand;->getType()Lorg/eclipse/jgit/transport/ReceiveCommand$Type;

    move-result-object v3

    sget-object v4, Lorg/eclipse/jgit/transport/ReceiveCommand$Type;->UPDATE:Lorg/eclipse/jgit/transport/ReceiveCommand$Type;

    if-ne v3, v4, :cond_159

    if-nez v2, :cond_cc

    .line 1645
    sget-object v2, Lorg/eclipse/jgit/transport/ReceiveCommand$Result;->REJECTED_OTHER_REASON:Lorg/eclipse/jgit/transport/ReceiveCommand$Result;

    .line 1646
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v3

    iget-object v3, v3, Lorg/eclipse/jgit/internal/JGitText;->noSuchRef:Ljava/lang/String;

    .line 1645
    invoke-virtual {v1, v2, v3}, Lorg/eclipse/jgit/transport/ReceiveCommand;->setResult(Lorg/eclipse/jgit/transport/ReceiveCommand$Result;Ljava/lang/String;)V

    goto/16 :goto_6

    .line 1649
    :cond_cc
    invoke-interface {v2}, Lorg/eclipse/jgit/lib/Ref;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v2

    if-nez v2, :cond_df

    .line 1652
    sget-object v2, Lorg/eclipse/jgit/transport/ReceiveCommand$Result;->REJECTED_OTHER_REASON:Lorg/eclipse/jgit/transport/ReceiveCommand$Result;

    .line 1653
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v3

    iget-object v3, v3, Lorg/eclipse/jgit/internal/JGitText;->cannotUpdateUnbornBranch:Ljava/lang/String;

    .line 1652
    invoke-virtual {v1, v2, v3}, Lorg/eclipse/jgit/transport/ReceiveCommand;->setResult(Lorg/eclipse/jgit/transport/ReceiveCommand$Result;Ljava/lang/String;)V

    goto/16 :goto_6

    .line 1657
    :cond_df
    invoke-virtual {v1}, Lorg/eclipse/jgit/transport/ReceiveCommand;->getOldId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v3

    invoke-virtual {v2, v3}, Lorg/eclipse/jgit/lib/ObjectId;->equals(Lorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result v2

    if-nez v2, :cond_f6

    .line 1661
    sget-object v2, Lorg/eclipse/jgit/transport/ReceiveCommand$Result;->REJECTED_OTHER_REASON:Lorg/eclipse/jgit/transport/ReceiveCommand$Result;

    .line 1662
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v3

    iget-object v3, v3, Lorg/eclipse/jgit/internal/JGitText;->invalidOldIdSent:Ljava/lang/String;

    .line 1661
    invoke-virtual {v1, v2, v3}, Lorg/eclipse/jgit/transport/ReceiveCommand;->setResult(Lorg/eclipse/jgit/transport/ReceiveCommand$Result;Ljava/lang/String;)V

    goto/16 :goto_6

    .line 1670
    :cond_f6
    :try_start_f6
    iget-object v2, p0, Lorg/eclipse/jgit/transport/ReceivePack;->walk:Lorg/eclipse/jgit/revwalk/RevWalk;

    invoke-virtual {v1}, Lorg/eclipse/jgit/transport/ReceiveCommand;->getOldId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v3

    invoke-virtual {v2, v3}, Lorg/eclipse/jgit/revwalk/RevWalk;->parseAny(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/revwalk/RevObject;

    move-result-object v2
    :try_end_100
    .catch Ljava/io/IOException; {:try_start_f6 .. :try_end_100} :catch_151

    .line 1678
    :try_start_100
    iget-object v3, p0, Lorg/eclipse/jgit/transport/ReceivePack;->walk:Lorg/eclipse/jgit/revwalk/RevWalk;

    invoke-virtual {v1}, Lorg/eclipse/jgit/transport/ReceiveCommand;->getNewId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v4

    invoke-virtual {v3, v4}, Lorg/eclipse/jgit/revwalk/RevWalk;->parseAny(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/revwalk/RevObject;

    move-result-object v3
    :try_end_10a
    .catch Ljava/io/IOException; {:try_start_100 .. :try_end_10a} :catch_149

    .line 1685
    instance-of v4, v2, Lorg/eclipse/jgit/revwalk/RevCommit;

    if-eqz v4, :cond_12f

    .line 1686
    instance-of v4, v3, Lorg/eclipse/jgit/revwalk/RevCommit;

    if-eqz v4, :cond_12f

    .line 1688
    :try_start_112
    iget-object v4, p0, Lorg/eclipse/jgit/transport/ReceivePack;->walk:Lorg/eclipse/jgit/revwalk/RevWalk;

    check-cast v2, Lorg/eclipse/jgit/revwalk/RevCommit;

    .line 1689
    check-cast v3, Lorg/eclipse/jgit/revwalk/RevCommit;

    .line 1688
    invoke-virtual {v4, v2, v3}, Lorg/eclipse/jgit/revwalk/RevWalk;->isMergedInto(Lorg/eclipse/jgit/revwalk/RevCommit;Lorg/eclipse/jgit/revwalk/RevCommit;)Z

    move-result v2

    if-eqz v2, :cond_122

    .line 1690
    invoke-virtual {v1}, Lorg/eclipse/jgit/transport/ReceiveCommand;->setTypeFastForwardUpdate()V

    goto :goto_134

    .line 1692
    :cond_122
    sget-object v2, Lorg/eclipse/jgit/transport/ReceiveCommand$Type;->UPDATE_NONFASTFORWARD:Lorg/eclipse/jgit/transport/ReceiveCommand$Type;

    invoke-virtual {v1, v2}, Lorg/eclipse/jgit/transport/ReceiveCommand;->setType(Lorg/eclipse/jgit/transport/ReceiveCommand$Type;)V
    :try_end_127
    .catch Ljava/io/IOException; {:try_start_112 .. :try_end_127} :catch_128

    goto :goto_134

    :catch_128
    move-exception v2

    .line 1695
    iget-object v3, p0, Lorg/eclipse/jgit/transport/ReceivePack;->receiveCommandErrorHandler:Lorg/eclipse/jgit/transport/ReceiveCommandErrorHandler;

    .line 1696
    invoke-interface {v3, v1, v2}, Lorg/eclipse/jgit/transport/ReceiveCommandErrorHandler;->handleFastForwardCheckException(Lorg/eclipse/jgit/transport/ReceiveCommand;Ljava/io/IOException;)V

    goto :goto_134

    .line 1699
    :cond_12f
    sget-object v2, Lorg/eclipse/jgit/transport/ReceiveCommand$Type;->UPDATE_NONFASTFORWARD:Lorg/eclipse/jgit/transport/ReceiveCommand$Type;

    invoke-virtual {v1, v2}, Lorg/eclipse/jgit/transport/ReceiveCommand;->setType(Lorg/eclipse/jgit/transport/ReceiveCommand$Type;)V

    .line 1702
    :goto_134
    invoke-virtual {v1}, Lorg/eclipse/jgit/transport/ReceiveCommand;->getType()Lorg/eclipse/jgit/transport/ReceiveCommand$Type;

    move-result-object v2

    sget-object v3, Lorg/eclipse/jgit/transport/ReceiveCommand$Type;->UPDATE_NONFASTFORWARD:Lorg/eclipse/jgit/transport/ReceiveCommand$Type;

    if-ne v2, v3, :cond_159

    .line 1703
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/ReceivePack;->isAllowNonFastForwards()Z

    move-result v2

    if-nez v2, :cond_159

    .line 1704
    sget-object v2, Lorg/eclipse/jgit/transport/ReceiveCommand$Result;->REJECTED_NONFASTFORWARD:Lorg/eclipse/jgit/transport/ReceiveCommand$Result;

    invoke-virtual {v1, v2}, Lorg/eclipse/jgit/transport/ReceiveCommand;->setResult(Lorg/eclipse/jgit/transport/ReceiveCommand$Result;)V

    goto/16 :goto_6

    :catch_149
    move-exception v2

    .line 1680
    iget-object v3, p0, Lorg/eclipse/jgit/transport/ReceivePack;->receiveCommandErrorHandler:Lorg/eclipse/jgit/transport/ReceiveCommandErrorHandler;

    .line 1681
    invoke-interface {v3, v1, v2}, Lorg/eclipse/jgit/transport/ReceiveCommandErrorHandler;->handleNewIdValidationException(Lorg/eclipse/jgit/transport/ReceiveCommand;Ljava/io/IOException;)V

    goto/16 :goto_6

    :catch_151
    move-exception v2

    .line 1672
    iget-object v3, p0, Lorg/eclipse/jgit/transport/ReceivePack;->receiveCommandErrorHandler:Lorg/eclipse/jgit/transport/ReceiveCommandErrorHandler;

    .line 1673
    invoke-interface {v3, v1, v2}, Lorg/eclipse/jgit/transport/ReceiveCommandErrorHandler;->handleOldIdValidationException(Lorg/eclipse/jgit/transport/ReceiveCommand;Ljava/io/IOException;)V

    goto/16 :goto_6

    .line 1709
    :cond_159
    invoke-virtual {v1}, Lorg/eclipse/jgit/transport/ReceiveCommand;->getRefName()Ljava/lang/String;

    move-result-object v2

    const-string v3, "refs/"

    invoke-virtual {v2, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_16f

    .line 1710
    invoke-virtual {v1}, Lorg/eclipse/jgit/transport/ReceiveCommand;->getRefName()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lorg/eclipse/jgit/lib/Repository;->isValidRefName(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_6

    .line 1711
    :cond_16f
    sget-object v2, Lorg/eclipse/jgit/transport/ReceiveCommand$Result;->REJECTED_OTHER_REASON:Lorg/eclipse/jgit/transport/ReceiveCommand$Result;

    .line 1712
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v3

    iget-object v3, v3, Lorg/eclipse/jgit/internal/JGitText;->funnyRefname:Ljava/lang/String;

    .line 1711
    invoke-virtual {v1, v2, v3}, Lorg/eclipse/jgit/transport/ReceiveCommand;->setResult(Lorg/eclipse/jgit/transport/ReceiveCommand$Result;Ljava/lang/String;)V

    goto/16 :goto_6
.end method


# virtual methods
.method protected executeCommands()V
    .registers 6

    .line 1757
    sget-object v0, Lorg/eclipse/jgit/transport/ReceiveCommand$Result;->NOT_ATTEMPTED:Lorg/eclipse/jgit/transport/ReceiveCommand$Result;

    invoke-virtual {p0, v0}, Lorg/eclipse/jgit/transport/ReceivePack;->filterCommands(Lorg/eclipse/jgit/transport/ReceiveCommand$Result;)Ljava/util/List;

    move-result-object v0

    .line 1758
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_d

    return-void

    .line 1761
    :cond_d
    sget-object v1, Lorg/eclipse/jgit/lib/NullProgressMonitor;->INSTANCE:Lorg/eclipse/jgit/lib/NullProgressMonitor;

    .line 1762
    iget-boolean v2, p0, Lorg/eclipse/jgit/transport/ReceivePack;->sideBand:Z

    if-eqz v2, :cond_21

    .line 1763
    new-instance v1, Lorg/eclipse/jgit/transport/SideBandProgressMonitor;

    iget-object v2, p0, Lorg/eclipse/jgit/transport/ReceivePack;->msgOut:Ljava/io/OutputStream;

    invoke-direct {v1, v2}, Lorg/eclipse/jgit/transport/SideBandProgressMonitor;-><init>(Ljava/io/OutputStream;)V

    const-wide/16 v2, 0xfa

    .line 1764
    sget-object v4, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v1, v2, v3, v4}, Lorg/eclipse/jgit/transport/SideBandProgressMonitor;->setDelayStart(JLjava/util/concurrent/TimeUnit;)V

    .line 1768
    :cond_21
    iget-object v2, p0, Lorg/eclipse/jgit/transport/ReceivePack;->db:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v2}, Lorg/eclipse/jgit/lib/Repository;->getRefDatabase()Lorg/eclipse/jgit/lib/RefDatabase;

    move-result-object v2

    invoke-virtual {v2}, Lorg/eclipse/jgit/lib/RefDatabase;->newBatchUpdate()Lorg/eclipse/jgit/lib/BatchRefUpdate;

    move-result-object v2

    .line 1769
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/ReceivePack;->isAllowNonFastForwards()Z

    move-result v3

    invoke-virtual {v2, v3}, Lorg/eclipse/jgit/lib/BatchRefUpdate;->setAllowNonFastForwards(Z)Lorg/eclipse/jgit/lib/BatchRefUpdate;

    .line 1770
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/ReceivePack;->isAtomic()Z

    move-result v3

    invoke-virtual {v2, v3}, Lorg/eclipse/jgit/lib/BatchRefUpdate;->setAtomic(Z)Lorg/eclipse/jgit/lib/BatchRefUpdate;

    .line 1771
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/ReceivePack;->getRefLogIdent()Lorg/eclipse/jgit/lib/PersonIdent;

    move-result-object v3

    invoke-virtual {v2, v3}, Lorg/eclipse/jgit/lib/BatchRefUpdate;->setRefLogIdent(Lorg/eclipse/jgit/lib/PersonIdent;)Lorg/eclipse/jgit/lib/BatchRefUpdate;

    const-string v3, "push"

    const/4 v4, 0x1

    .line 1772
    invoke-virtual {v2, v3, v4}, Lorg/eclipse/jgit/lib/BatchRefUpdate;->setRefLogMessage(Ljava/lang/String;Z)Lorg/eclipse/jgit/lib/BatchRefUpdate;

    .line 1773
    invoke-virtual {v2, v0}, Lorg/eclipse/jgit/lib/BatchRefUpdate;->addCommand(Ljava/util/Collection;)Lorg/eclipse/jgit/lib/BatchRefUpdate;

    .line 1775
    :try_start_49
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/ReceivePack;->getPushCertificate()Lorg/eclipse/jgit/transport/PushCertificate;

    move-result-object v3

    invoke-virtual {v2, v3}, Lorg/eclipse/jgit/lib/BatchRefUpdate;->setPushCertificate(Lorg/eclipse/jgit/transport/PushCertificate;)V

    .line 1776
    iget-object v3, p0, Lorg/eclipse/jgit/transport/ReceivePack;->walk:Lorg/eclipse/jgit/revwalk/RevWalk;

    invoke-virtual {v2, v3, v1}, Lorg/eclipse/jgit/lib/BatchRefUpdate;->execute(Lorg/eclipse/jgit/revwalk/RevWalk;Lorg/eclipse/jgit/lib/ProgressMonitor;)V
    :try_end_55
    .catch Ljava/io/IOException; {:try_start_49 .. :try_end_55} :catch_56

    goto :goto_5c

    :catch_56
    move-exception v1

    .line 1778
    iget-object v2, p0, Lorg/eclipse/jgit/transport/ReceivePack;->receiveCommandErrorHandler:Lorg/eclipse/jgit/transport/ReceiveCommandErrorHandler;

    invoke-interface {v2, v0, v1}, Lorg/eclipse/jgit/transport/ReceiveCommandErrorHandler;->handleBatchRefUpdateException(Ljava/util/List;Ljava/io/IOException;)V

    :goto_5c
    return-void
.end method

.method protected filterCommands(Lorg/eclipse/jgit/transport/ReceiveCommand$Result;)Ljava/util/List;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/transport/ReceiveCommand$Result;",
            ")",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/transport/ReceiveCommand;",
            ">;"
        }
    .end annotation

    .line 1749
    iget-object v0, p0, Lorg/eclipse/jgit/transport/ReceivePack;->commands:Ljava/util/List;

    invoke-static {v0, p1}, Lorg/eclipse/jgit/transport/ReceiveCommand;->filter(Ljava/util/List;Lorg/eclipse/jgit/transport/ReceiveCommand$Result;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public getAdvertiseRefsHook()Lorg/eclipse/jgit/transport/AdvertiseRefsHook;
    .registers 2

    .line 743
    iget-object v0, p0, Lorg/eclipse/jgit/transport/ReceivePack;->advertiseRefsHook:Lorg/eclipse/jgit/transport/AdvertiseRefsHook;

    return-object v0
.end method

.method public final getAdvertisedObjects()Ljava/util/Set;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Lorg/eclipse/jgit/lib/ObjectId;",
            ">;"
        }
    .end annotation

    .line 476
    iget-object v0, p0, Lorg/eclipse/jgit/transport/ReceivePack;->advertisedHaves:Ljava/util/Set;

    return-object v0
.end method

.method public getAdvertisedRefs()Ljava/util/Map;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/eclipse/jgit/lib/Ref;",
            ">;"
        }
    .end annotation

    .line 425
    iget-object v0, p0, Lorg/eclipse/jgit/transport/ReceivePack;->refs:Ljava/util/Map;

    return-object v0
.end method

.method public getAllCommands()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/transport/ReceiveCommand;",
            ">;"
        }
    .end annotation

    .line 997
    iget-object v0, p0, Lorg/eclipse/jgit/transport/ReceivePack;->commands:Ljava/util/List;

    invoke-static {v0}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public getMessageOutputStream()Ljava/io/OutputStream;
    .registers 2

    .line 1079
    iget-object v0, p0, Lorg/eclipse/jgit/transport/ReceivePack;->msgOutWrapper:Lorg/eclipse/jgit/transport/ReceivePack$MessageOutputWrapper;

    return-object v0
.end method

.method public getPackSize()J
    .registers 3

    .line 1107
    iget-object v0, p0, Lorg/eclipse/jgit/transport/ReceivePack;->packSize:Ljava/lang/Long;

    if-eqz v0, :cond_9

    .line 1108
    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    return-wide v0

    .line 1109
    :cond_9
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->packSizeNotSetYet:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public getPeerUserAgent()Ljava/lang/String;
    .registers 3

    .line 988
    iget-object v0, p0, Lorg/eclipse/jgit/transport/ReceivePack;->enabledCapabilities:Ljava/util/Set;

    iget-object v1, p0, Lorg/eclipse/jgit/transport/ReceivePack;->userAgent:Ljava/lang/String;

    invoke-static {v0, v1}, Lorg/eclipse/jgit/transport/UserAgent;->getAgent(Ljava/util/Set;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getPostReceiveHook()Lorg/eclipse/jgit/transport/PostReceiveHook;
    .registers 2

    .line 2063
    iget-object v0, p0, Lorg/eclipse/jgit/transport/ReceivePack;->postReceive:Lorg/eclipse/jgit/transport/PostReceiveHook;

    return-object v0
.end method

.method public getPreReceiveHook()Lorg/eclipse/jgit/transport/PreReceiveHook;
    .registers 2

    .line 2035
    iget-object v0, p0, Lorg/eclipse/jgit/transport/ReceivePack;->preReceive:Lorg/eclipse/jgit/transport/PreReceiveHook;

    return-object v0
.end method

.method public getPushCertificate()Lorg/eclipse/jgit/transport/PushCertificate;
    .registers 2

    .line 1976
    iget-object v0, p0, Lorg/eclipse/jgit/transport/ReceivePack;->pushCert:Lorg/eclipse/jgit/transport/PushCertificate;

    return-object v0
.end method

.method public getPushOptions()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .annotation runtime Lorg/eclipse/jgit/annotations/Nullable;
    .end annotation

    .line 2001
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/ReceivePack;->isAllowPushOptions()Z

    move-result v0

    if-eqz v0, :cond_11

    iget-boolean v0, p0, Lorg/eclipse/jgit/transport/ReceivePack;->usePushOptions:Z

    if-eqz v0, :cond_11

    .line 2002
    iget-object v0, p0, Lorg/eclipse/jgit/transport/ReceivePack;->pushOptions:Ljava/util/List;

    invoke-static {v0}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    return-object v0

    :cond_11
    const/4 v0, 0x0

    return-object v0
.end method

.method public getReceivedPackStatistics()Lorg/eclipse/jgit/transport/ReceivedPackStatistics;
    .registers 2
    .annotation runtime Lorg/eclipse/jgit/annotations/Nullable;
    .end annotation

    .line 1298
    iget-object v0, p0, Lorg/eclipse/jgit/transport/ReceivePack;->stats:Lorg/eclipse/jgit/transport/ReceivedPackStatistics;

    return-object v0
.end method

.method public getRefFilter()Lorg/eclipse/jgit/transport/RefFilter;
    .registers 2

    .line 752
    iget-object v0, p0, Lorg/eclipse/jgit/transport/ReceivePack;->refFilter:Lorg/eclipse/jgit/transport/RefFilter;

    return-object v0
.end method

.method public getRefLogIdent()Lorg/eclipse/jgit/lib/PersonIdent;
    .registers 2

    .line 718
    iget-object v0, p0, Lorg/eclipse/jgit/transport/ReceivePack;->refLogIdent:Lorg/eclipse/jgit/lib/PersonIdent;

    return-object v0
.end method

.method public getRepository()Lorg/eclipse/jgit/lib/Repository;
    .registers 2

    .line 406
    iget-object v0, p0, Lorg/eclipse/jgit/transport/ReceivePack;->db:Lorg/eclipse/jgit/lib/Repository;

    return-object v0
.end method

.method public getRevWalk()Lorg/eclipse/jgit/revwalk/RevWalk;
    .registers 2

    .line 415
    iget-object v0, p0, Lorg/eclipse/jgit/transport/ReceivePack;->walk:Lorg/eclipse/jgit/revwalk/RevWalk;

    return-object v0
.end method

.method public getTimeout()I
    .registers 2

    .line 797
    iget v0, p0, Lorg/eclipse/jgit/transport/ReceivePack;->timeout:I

    return v0
.end method

.method public getUnpackErrorHandler()Lorg/eclipse/jgit/transport/UnpackErrorHandler;
    .registers 2

    .line 2088
    iget-object v0, p0, Lorg/eclipse/jgit/transport/ReceivePack;->unpackErrorHandler:Lorg/eclipse/jgit/transport/UnpackErrorHandler;

    return-object v0
.end method

.method public hasReceivedPack()Z
    .registers 2

    .line 1093
    iget-object v0, p0, Lorg/eclipse/jgit/transport/ReceivePack;->packSize:Ljava/lang/Long;

    if-eqz v0, :cond_6

    const/4 v0, 0x1

    return v0

    :cond_6
    const/4 v0, 0x0

    return v0
.end method

.method protected init(Ljava/io/InputStream;Ljava/io/OutputStream;Ljava/io/OutputStream;)V
    .registers 4

    .line 1163
    iput-object p2, p0, Lorg/eclipse/jgit/transport/ReceivePack;->origOut:Ljava/io/OutputStream;

    .line 1164
    iput-object p1, p0, Lorg/eclipse/jgit/transport/ReceivePack;->rawIn:Ljava/io/InputStream;

    .line 1165
    iput-object p2, p0, Lorg/eclipse/jgit/transport/ReceivePack;->rawOut:Ljava/io/OutputStream;

    .line 1166
    iput-object p3, p0, Lorg/eclipse/jgit/transport/ReceivePack;->msgOut:Ljava/io/OutputStream;

    .line 1168
    iget p1, p0, Lorg/eclipse/jgit/transport/ReceivePack;->timeout:I

    if-lez p1, :cond_58

    .line 1169
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p1

    .line 1170
    new-instance p2, Lorg/eclipse/jgit/util/io/InterruptTimer;

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/Thread;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p3, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string p1, "-Timer"

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Lorg/eclipse/jgit/util/io/InterruptTimer;-><init>(Ljava/lang/String;)V

    iput-object p2, p0, Lorg/eclipse/jgit/transport/ReceivePack;->timer:Lorg/eclipse/jgit/util/io/InterruptTimer;

    .line 1171
    new-instance p1, Lorg/eclipse/jgit/util/io/TimeoutInputStream;

    iget-object p2, p0, Lorg/eclipse/jgit/transport/ReceivePack;->rawIn:Ljava/io/InputStream;

    iget-object p3, p0, Lorg/eclipse/jgit/transport/ReceivePack;->timer:Lorg/eclipse/jgit/util/io/InterruptTimer;

    invoke-direct {p1, p2, p3}, Lorg/eclipse/jgit/util/io/TimeoutInputStream;-><init>(Ljava/io/InputStream;Lorg/eclipse/jgit/util/io/InterruptTimer;)V

    iput-object p1, p0, Lorg/eclipse/jgit/transport/ReceivePack;->timeoutIn:Lorg/eclipse/jgit/util/io/TimeoutInputStream;

    .line 1172
    new-instance p1, Lorg/eclipse/jgit/util/io/TimeoutOutputStream;

    iget-object p2, p0, Lorg/eclipse/jgit/transport/ReceivePack;->rawOut:Ljava/io/OutputStream;

    iget-object p3, p0, Lorg/eclipse/jgit/transport/ReceivePack;->timer:Lorg/eclipse/jgit/util/io/InterruptTimer;

    invoke-direct {p1, p2, p3}, Lorg/eclipse/jgit/util/io/TimeoutOutputStream;-><init>(Ljava/io/OutputStream;Lorg/eclipse/jgit/util/io/InterruptTimer;)V

    .line 1173
    iget-object p2, p0, Lorg/eclipse/jgit/transport/ReceivePack;->timeoutIn:Lorg/eclipse/jgit/util/io/TimeoutInputStream;

    iget p3, p0, Lorg/eclipse/jgit/transport/ReceivePack;->timeout:I

    mul-int/lit16 p3, p3, 0x3e8

    invoke-virtual {p2, p3}, Lorg/eclipse/jgit/util/io/TimeoutInputStream;->setTimeout(I)V

    .line 1174
    iget p2, p0, Lorg/eclipse/jgit/transport/ReceivePack;->timeout:I

    mul-int/lit16 p2, p2, 0x3e8

    invoke-virtual {p1, p2}, Lorg/eclipse/jgit/util/io/TimeoutOutputStream;->setTimeout(I)V

    .line 1175
    iget-object p2, p0, Lorg/eclipse/jgit/transport/ReceivePack;->timeoutIn:Lorg/eclipse/jgit/util/io/TimeoutInputStream;

    iput-object p2, p0, Lorg/eclipse/jgit/transport/ReceivePack;->rawIn:Ljava/io/InputStream;

    .line 1176
    iput-object p1, p0, Lorg/eclipse/jgit/transport/ReceivePack;->rawOut:Ljava/io/OutputStream;

    .line 1179
    :cond_58
    new-instance p1, Lorg/eclipse/jgit/transport/PacketLineIn;

    iget-object p2, p0, Lorg/eclipse/jgit/transport/ReceivePack;->rawIn:Ljava/io/InputStream;

    invoke-direct {p1, p2}, Lorg/eclipse/jgit/transport/PacketLineIn;-><init>(Ljava/io/InputStream;)V

    iput-object p1, p0, Lorg/eclipse/jgit/transport/ReceivePack;->pckIn:Lorg/eclipse/jgit/transport/PacketLineIn;

    .line 1180
    new-instance p1, Lorg/eclipse/jgit/transport/PacketLineOut;

    iget-object p2, p0, Lorg/eclipse/jgit/transport/ReceivePack;->rawOut:Ljava/io/OutputStream;

    invoke-direct {p1, p2}, Lorg/eclipse/jgit/transport/PacketLineOut;-><init>(Ljava/io/OutputStream;)V

    iput-object p1, p0, Lorg/eclipse/jgit/transport/ReceivePack;->pckOut:Lorg/eclipse/jgit/transport/PacketLineOut;

    const/4 p2, 0x0

    .line 1181
    invoke-virtual {p1, p2}, Lorg/eclipse/jgit/transport/PacketLineOut;->setFlushOnEnd(Z)V

    .line 1183
    new-instance p1, Ljava/util/HashSet;

    invoke-direct {p1}, Ljava/util/HashSet;-><init>()V

    iput-object p1, p0, Lorg/eclipse/jgit/transport/ReceivePack;->enabledCapabilities:Ljava/util/Set;

    .line 1184
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lorg/eclipse/jgit/transport/ReceivePack;->commands:Ljava/util/List;

    return-void
.end method

.method public isAllowBranchDeletes()Z
    .registers 2

    .line 648
    iget-boolean v0, p0, Lorg/eclipse/jgit/transport/ReceivePack;->allowBranchDeletes:Z

    return v0
.end method

.method public isAllowCreates()Z
    .registers 2

    .line 609
    iget-boolean v0, p0, Lorg/eclipse/jgit/transport/ReceivePack;->allowCreates:Z

    return v0
.end method

.method public isAllowDeletes()Z
    .registers 2

    .line 628
    iget-boolean v0, p0, Lorg/eclipse/jgit/transport/ReceivePack;->allowAnyDeletes:Z

    return v0
.end method

.method public isAllowNonFastForwards()Z
    .registers 2

    .line 672
    iget-boolean v0, p0, Lorg/eclipse/jgit/transport/ReceivePack;->allowNonFastForwards:Z

    return v0
.end method

.method public isAllowPushOptions()Z
    .registers 2

    .line 921
    iget-boolean v0, p0, Lorg/eclipse/jgit/transport/ReceivePack;->allowPushOptions:Z

    return v0
.end method

.method public isAllowQuiet()Z
    .registers 2

    .line 897
    iget-boolean v0, p0, Lorg/eclipse/jgit/transport/ReceivePack;->allowQuiet:Z

    return v0
.end method

.method public isAtomic()Z
    .registers 2

    .line 696
    iget-boolean v0, p0, Lorg/eclipse/jgit/transport/ReceivePack;->atomic:Z

    return v0
.end method

.method public isBiDirectionalPipe()Z
    .registers 2

    .line 524
    iget-boolean v0, p0, Lorg/eclipse/jgit/transport/ReceivePack;->biDirectionalPipe:Z

    return v0
.end method

.method public isCheckReceivedObjects()Z
    .registers 2

    .line 573
    iget-object v0, p0, Lorg/eclipse/jgit/transport/ReceivePack;->objectChecker:Lorg/eclipse/jgit/lib/ObjectChecker;

    if-eqz v0, :cond_6

    const/4 v0, 0x1

    return v0

    :cond_6
    const/4 v0, 0x0

    return v0
.end method

.method public isCheckReferencedObjectsAreReachable()Z
    .registers 2

    .line 488
    iget-boolean v0, p0, Lorg/eclipse/jgit/transport/ReceivePack;->checkReferencedAreReachable:Z

    return v0
.end method

.method public isExpectDataAfterPackFooter()Z
    .registers 2

    .line 550
    iget-boolean v0, p0, Lorg/eclipse/jgit/transport/ReceivePack;->expectDataAfterPackFooter:Z

    return v0
.end method

.method public isQuiet()Z
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/transport/RequestNotYetReadException;
        }
    .end annotation

    .line 947
    invoke-direct {p0}, Lorg/eclipse/jgit/transport/ReceivePack;->checkRequestWasRead()V

    .line 948
    iget-boolean v0, p0, Lorg/eclipse/jgit/transport/ReceivePack;->quiet:Z

    return v0
.end method

.method public isSideBand()Z
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/transport/RequestNotYetReadException;
        }
    .end annotation

    .line 886
    invoke-direct {p0}, Lorg/eclipse/jgit/transport/ReceivePack;->checkRequestWasRead()V

    .line 887
    iget-object v0, p0, Lorg/eclipse/jgit/transport/ReceivePack;->enabledCapabilities:Ljava/util/Set;

    const-string v1, "side-band-64k"

    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method readPostCommands(Lorg/eclipse/jgit/transport/PacketLineIn;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1416
    iget-boolean v0, p0, Lorg/eclipse/jgit/transport/ReceivePack;->usePushOptions:Z

    if-eqz v0, :cond_1d

    .line 1417
    new-instance v0, Ljava/util/ArrayList;

    const/4 v1, 0x4

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    iput-object v0, p0, Lorg/eclipse/jgit/transport/ReceivePack;->pushOptions:Ljava/util/List;

    .line 1419
    :goto_c
    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/PacketLineIn;->readString()Ljava/lang/String;

    move-result-object v0

    .line 1420
    invoke-static {v0}, Lorg/eclipse/jgit/transport/PacketLineIn;->isEnd(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_17

    goto :goto_1d

    .line 1423
    :cond_17
    iget-object v1, p0, Lorg/eclipse/jgit/transport/ReceivePack;->pushOptions:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_c

    :cond_1d
    :goto_1d
    return-void
.end method

.method public receive(Ljava/io/InputStream;Ljava/io/OutputStream;Ljava/io/OutputStream;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2136
    invoke-virtual {p0, p1, p2, p3}, Lorg/eclipse/jgit/transport/ReceivePack;->init(Ljava/io/InputStream;Ljava/io/OutputStream;Ljava/io/OutputStream;)V

    .line 2138
    :try_start_3
    invoke-direct {p0}, Lorg/eclipse/jgit/transport/ReceivePack;->service()V
    :try_end_6
    .catch Lorg/eclipse/jgit/errors/PackProtocolException; {:try_start_3 .. :try_end_6} :catch_24
    .catch Lorg/eclipse/jgit/transport/PacketLineIn$InputOverLimitIOException; {:try_start_3 .. :try_end_6} :catch_14
    .catchall {:try_start_3 .. :try_end_6} :catchall_12

    .line 2148
    :try_start_6
    invoke-direct {p0}, Lorg/eclipse/jgit/transport/ReceivePack;->close()V
    :try_end_9
    .catchall {:try_start_6 .. :try_end_9} :catchall_d

    .line 2150
    invoke-direct {p0}, Lorg/eclipse/jgit/transport/ReceivePack;->release()V

    return-void

    :catchall_d
    move-exception p1

    invoke-direct {p0}, Lorg/eclipse/jgit/transport/ReceivePack;->release()V

    .line 2151
    throw p1

    :catchall_12
    move-exception p1

    goto :goto_2d

    :catch_14
    move-exception p1

    .line 2143
    :try_start_15
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p2

    iget-object p2, p2, Lorg/eclipse/jgit/internal/JGitText;->tooManyCommands:Ljava/lang/String;

    .line 2144
    invoke-direct {p0, p2}, Lorg/eclipse/jgit/transport/ReceivePack;->fatalError(Ljava/lang/String;)V

    .line 2145
    new-instance p3, Lorg/eclipse/jgit/errors/PackProtocolException;

    invoke-direct {p3, p2, p1}, Lorg/eclipse/jgit/errors/PackProtocolException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p3

    :catch_24
    move-exception p1

    .line 2140
    invoke-virtual {p1}, Lorg/eclipse/jgit/errors/PackProtocolException;->getMessage()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p0, p2}, Lorg/eclipse/jgit/transport/ReceivePack;->fatalError(Ljava/lang/String;)V

    .line 2141
    throw p1
    :try_end_2d
    .catchall {:try_start_15 .. :try_end_2d} :catchall_12

    .line 2148
    :goto_2d
    :try_start_2d
    invoke-direct {p0}, Lorg/eclipse/jgit/transport/ReceivePack;->close()V
    :try_end_30
    .catchall {:try_start_2d .. :try_end_30} :catchall_34

    .line 2150
    invoke-direct {p0}, Lorg/eclipse/jgit/transport/ReceivePack;->release()V

    .line 2152
    throw p1

    :catchall_34
    move-exception p1

    .line 2150
    invoke-direct {p0}, Lorg/eclipse/jgit/transport/ReceivePack;->release()V

    .line 2151
    throw p1
.end method

.method protected receivePackAndCheckConnectivity()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/eclipse/jgit/errors/LargeObjectException;,
            Lorg/eclipse/jgit/internal/submodule/SubmoduleValidator$SubmoduleValidationException;
        }
    .end annotation

    .line 1215
    invoke-direct {p0}, Lorg/eclipse/jgit/transport/ReceivePack;->receivePack()V

    .line 1216
    invoke-direct {p0}, Lorg/eclipse/jgit/transport/ReceivePack;->needCheckConnectivity()Z

    move-result v0

    if-eqz v0, :cond_f

    .line 1217
    invoke-direct {p0}, Lorg/eclipse/jgit/transport/ReceivePack;->checkSubmodules()V

    .line 1218
    invoke-direct {p0}, Lorg/eclipse/jgit/transport/ReceivePack;->checkConnectivity()V

    :cond_f
    const/4 v0, 0x0

    .line 1220
    iput-object v0, p0, Lorg/eclipse/jgit/transport/ReceivePack;->parser:Lorg/eclipse/jgit/transport/PackParser;

    return-void
.end method

.method public receiveWithExceptionPropagation(Ljava/io/InputStream;Ljava/io/OutputStream;Ljava/io/OutputStream;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2180
    invoke-virtual {p0, p1, p2, p3}, Lorg/eclipse/jgit/transport/ReceivePack;->init(Ljava/io/InputStream;Ljava/io/OutputStream;Ljava/io/OutputStream;)V

    .line 2182
    :try_start_3
    invoke-direct {p0}, Lorg/eclipse/jgit/transport/ReceivePack;->service()V
    :try_end_6
    .catchall {:try_start_3 .. :try_end_6} :catchall_12

    .line 2185
    :try_start_6
    invoke-direct {p0}, Lorg/eclipse/jgit/transport/ReceivePack;->close()V
    :try_end_9
    .catchall {:try_start_6 .. :try_end_9} :catchall_d

    .line 2187
    invoke-direct {p0}, Lorg/eclipse/jgit/transport/ReceivePack;->release()V

    return-void

    :catchall_d
    move-exception p1

    invoke-direct {p0}, Lorg/eclipse/jgit/transport/ReceivePack;->release()V

    .line 2188
    throw p1

    :catchall_12
    move-exception p1

    .line 2185
    :try_start_13
    invoke-direct {p0}, Lorg/eclipse/jgit/transport/ReceivePack;->close()V
    :try_end_16
    .catchall {:try_start_13 .. :try_end_16} :catchall_1a

    .line 2187
    invoke-direct {p0}, Lorg/eclipse/jgit/transport/ReceivePack;->release()V

    .line 2189
    throw p1

    :catchall_1a
    move-exception p1

    .line 2187
    invoke-direct {p0}, Lorg/eclipse/jgit/transport/ReceivePack;->release()V

    .line 2188
    throw p1
.end method

.method public sendAdvertisedRefs(Lorg/eclipse/jgit/transport/RefAdvertiser;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/eclipse/jgit/transport/ServiceMayNotContinueException;
        }
    .end annotation

    .line 1248
    iget-object v0, p0, Lorg/eclipse/jgit/transport/ReceivePack;->advertiseError:Ljava/lang/StringBuilder;

    const-string v1, "ERR "

    if-eqz v0, :cond_19

    .line 1249
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lorg/eclipse/jgit/transport/ReceivePack;->advertiseError:Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lorg/eclipse/jgit/transport/RefAdvertiser;->writeOne(Ljava/lang/CharSequence;)V

    return-void

    .line 1254
    :cond_19
    :try_start_19
    iget-object v0, p0, Lorg/eclipse/jgit/transport/ReceivePack;->advertiseRefsHook:Lorg/eclipse/jgit/transport/AdvertiseRefsHook;

    invoke-interface {v0, p0}, Lorg/eclipse/jgit/transport/AdvertiseRefsHook;->advertiseRefs(Lorg/eclipse/jgit/transport/ReceivePack;)V
    :try_end_1e
    .catch Lorg/eclipse/jgit/transport/ServiceMayNotContinueException; {:try_start_19 .. :try_end_1e} :catch_a8

    .line 1263
    iget-object v0, p0, Lorg/eclipse/jgit/transport/ReceivePack;->db:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {p1, v0}, Lorg/eclipse/jgit/transport/RefAdvertiser;->init(Lorg/eclipse/jgit/lib/Repository;)V

    const-string v0, "side-band-64k"

    .line 1264
    invoke-virtual {p1, v0}, Lorg/eclipse/jgit/transport/RefAdvertiser;->advertiseCapability(Ljava/lang/String;)V

    const-string v0, "delete-refs"

    .line 1265
    invoke-virtual {p1, v0}, Lorg/eclipse/jgit/transport/RefAdvertiser;->advertiseCapability(Ljava/lang/String;)V

    const-string v0, "report-status"

    .line 1266
    invoke-virtual {p1, v0}, Lorg/eclipse/jgit/transport/RefAdvertiser;->advertiseCapability(Ljava/lang/String;)V

    .line 1267
    iget-boolean v0, p0, Lorg/eclipse/jgit/transport/ReceivePack;->allowQuiet:Z

    if-eqz v0, :cond_3b

    const-string v0, "quiet"

    .line 1268
    invoke-virtual {p1, v0}, Lorg/eclipse/jgit/transport/RefAdvertiser;->advertiseCapability(Ljava/lang/String;)V

    .line 1269
    :cond_3b
    invoke-direct {p0}, Lorg/eclipse/jgit/transport/ReceivePack;->getPushCertificateParser()Lorg/eclipse/jgit/transport/PushCertificateParser;

    move-result-object v0

    invoke-virtual {v0}, Lorg/eclipse/jgit/transport/PushCertificateParser;->getAdvertiseNonce()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_48

    .line 1271
    invoke-virtual {p1, v0}, Lorg/eclipse/jgit/transport/RefAdvertiser;->advertiseCapability(Ljava/lang/String;)V

    .line 1273
    :cond_48
    iget-object v0, p0, Lorg/eclipse/jgit/transport/ReceivePack;->db:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/Repository;->getRefDatabase()Lorg/eclipse/jgit/lib/RefDatabase;

    move-result-object v0

    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/RefDatabase;->performsAtomicTransactions()Z

    move-result v0

    if-eqz v0, :cond_59

    const-string v0, "atomic"

    .line 1274
    invoke-virtual {p1, v0}, Lorg/eclipse/jgit/transport/RefAdvertiser;->advertiseCapability(Ljava/lang/String;)V

    .line 1275
    :cond_59
    iget-boolean v0, p0, Lorg/eclipse/jgit/transport/ReceivePack;->allowOfsDelta:Z

    if-eqz v0, :cond_62

    const-string v0, "ofs-delta"

    .line 1276
    invoke-virtual {p1, v0}, Lorg/eclipse/jgit/transport/RefAdvertiser;->advertiseCapability(Ljava/lang/String;)V

    .line 1277
    :cond_62
    iget-boolean v0, p0, Lorg/eclipse/jgit/transport/ReceivePack;->allowPushOptions:Z

    if-eqz v0, :cond_6b

    const-string v0, "push-options"

    .line 1278
    invoke-virtual {p1, v0}, Lorg/eclipse/jgit/transport/RefAdvertiser;->advertiseCapability(Ljava/lang/String;)V

    :cond_6b
    const-string v0, "agent"

    .line 1280
    invoke-static {}, Lorg/eclipse/jgit/transport/UserAgent;->get()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Lorg/eclipse/jgit/transport/RefAdvertiser;->advertiseCapability(Ljava/lang/String;Ljava/lang/String;)V

    .line 1281
    invoke-direct {p0}, Lorg/eclipse/jgit/transport/ReceivePack;->getAdvertisedOrDefaultRefs()Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-virtual {p1, v0}, Lorg/eclipse/jgit/transport/RefAdvertiser;->send(Ljava/util/Collection;)Ljava/util/Set;

    .line 1282
    iget-object v0, p0, Lorg/eclipse/jgit/transport/ReceivePack;->advertisedHaves:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_85
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_9e

    .line 1284
    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/RefAdvertiser;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_9a

    .line 1285
    invoke-static {}, Lorg/eclipse/jgit/lib/ObjectId;->zeroId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v0

    const-string v1, "capabilities^{}"

    invoke-virtual {p1, v0, v1}, Lorg/eclipse/jgit/transport/RefAdvertiser;->advertiseId(Lorg/eclipse/jgit/lib/AnyObjectId;Ljava/lang/String;)V

    .line 1286
    :cond_9a
    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/RefAdvertiser;->end()V

    return-void

    .line 1282
    :cond_9e
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/eclipse/jgit/lib/ObjectId;

    .line 1283
    invoke-virtual {p1, v1}, Lorg/eclipse/jgit/transport/RefAdvertiser;->advertiseHave(Lorg/eclipse/jgit/lib/AnyObjectId;)V

    goto :goto_85

    :catch_a8
    move-exception v0

    .line 1256
    invoke-virtual {v0}, Lorg/eclipse/jgit/transport/ServiceMayNotContinueException;->getMessage()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_c6

    .line 1257
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Lorg/eclipse/jgit/transport/ServiceMayNotContinueException;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Lorg/eclipse/jgit/transport/RefAdvertiser;->writeOne(Ljava/lang/CharSequence;)V

    .line 1258
    invoke-virtual {v0}, Lorg/eclipse/jgit/transport/ServiceMayNotContinueException;->setOutput()V

    .line 1260
    :cond_c6
    throw v0
.end method

.method public sendError(Ljava/lang/String;)V
    .registers 5

    .line 1037
    iget-object v0, p0, Lorg/eclipse/jgit/transport/ReceivePack;->refs:Ljava/util/Map;

    if-nez v0, :cond_1b

    .line 1038
    iget-object v0, p0, Lorg/eclipse/jgit/transport/ReceivePack;->advertiseError:Ljava/lang/StringBuilder;

    if-nez v0, :cond_f

    .line 1039
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iput-object v0, p0, Lorg/eclipse/jgit/transport/ReceivePack;->advertiseError:Ljava/lang/StringBuilder;

    .line 1040
    :cond_f
    iget-object v0, p0, Lorg/eclipse/jgit/transport/ReceivePack;->advertiseError:Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const/16 v0, 0xa

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_39

    .line 1042
    :cond_1b
    iget-object v0, p0, Lorg/eclipse/jgit/transport/ReceivePack;->msgOutWrapper:Lorg/eclipse/jgit/transport/ReceivePack$MessageOutputWrapper;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "error: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, "\n"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lorg/eclipse/jgit/lib/Constants;->encode(Ljava/lang/String;)[B

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/transport/ReceivePack$MessageOutputWrapper;->write([B)V

    :goto_39
    return-void
.end method

.method public sendMessage(Ljava/lang/String;)V
    .registers 4

    .line 1070
    iget-object v0, p0, Lorg/eclipse/jgit/transport/ReceivePack;->msgOutWrapper:Lorg/eclipse/jgit/transport/ReceivePack$MessageOutputWrapper;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v1, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string p1, "\n"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lorg/eclipse/jgit/lib/Constants;->encode(Ljava/lang/String;)[B

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/transport/ReceivePack$MessageOutputWrapper;->write([B)V

    return-void
.end method

.method public setAdvertiseRefsHook(Lorg/eclipse/jgit/transport/AdvertiseRefsHook;)V
    .registers 2

    if-eqz p1, :cond_5

    .line 772
    iput-object p1, p0, Lorg/eclipse/jgit/transport/ReceivePack;->advertiseRefsHook:Lorg/eclipse/jgit/transport/AdvertiseRefsHook;

    goto :goto_9

    .line 774
    :cond_5
    sget-object p1, Lorg/eclipse/jgit/transport/AdvertiseRefsHook;->DEFAULT:Lorg/eclipse/jgit/transport/AdvertiseRefsHook;

    iput-object p1, p0, Lorg/eclipse/jgit/transport/ReceivePack;->advertiseRefsHook:Lorg/eclipse/jgit/transport/AdvertiseRefsHook;

    :goto_9
    return-void
.end method

.method public setAdvertisedRefs(Ljava/util/Map;Ljava/util/Set;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/eclipse/jgit/lib/Ref;",
            ">;",
            "Ljava/util/Set<",
            "Lorg/eclipse/jgit/lib/ObjectId;",
            ">;)V"
        }
    .end annotation

    if-eqz p1, :cond_3

    goto :goto_7

    .line 447
    :cond_3
    invoke-direct {p0}, Lorg/eclipse/jgit/transport/ReceivePack;->getAllRefs()Ljava/util/Map;

    move-result-object p1

    :goto_7
    iput-object p1, p0, Lorg/eclipse/jgit/transport/ReceivePack;->refs:Ljava/util/Map;

    .line 448
    iget-object v0, p0, Lorg/eclipse/jgit/transport/ReceivePack;->refFilter:Lorg/eclipse/jgit/transport/RefFilter;

    invoke-interface {v0, p1}, Lorg/eclipse/jgit/transport/RefFilter;->filter(Ljava/util/Map;)Ljava/util/Map;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/transport/ReceivePack;->refs:Ljava/util/Map;

    .line 449
    iget-object p1, p0, Lorg/eclipse/jgit/transport/ReceivePack;->advertisedHaves:Ljava/util/Set;

    invoke-interface {p1}, Ljava/util/Set;->clear()V

    .line 451
    iget-object p1, p0, Lorg/eclipse/jgit/transport/ReceivePack;->refs:Ljava/util/Map;

    const-string v0, "HEAD"

    invoke-interface {p1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/eclipse/jgit/lib/Ref;

    if-eqz p1, :cond_2d

    .line 452
    invoke-interface {p1}, Lorg/eclipse/jgit/lib/Ref;->isSymbolic()Z

    move-result p1

    if-eqz p1, :cond_2d

    .line 453
    iget-object p1, p0, Lorg/eclipse/jgit/transport/ReceivePack;->refs:Ljava/util/Map;

    invoke-interface {p1, v0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 456
    :cond_2d
    iget-object p1, p0, Lorg/eclipse/jgit/transport/ReceivePack;->refs:Ljava/util/Map;

    invoke-interface {p1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_37
    :goto_37
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_51

    if-eqz p2, :cond_45

    .line 462
    iget-object p1, p0, Lorg/eclipse/jgit/transport/ReceivePack;->advertisedHaves:Ljava/util/Set;

    invoke-interface {p1, p2}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    goto :goto_50

    .line 464
    :cond_45
    iget-object p1, p0, Lorg/eclipse/jgit/transport/ReceivePack;->advertisedHaves:Ljava/util/Set;

    iget-object p2, p0, Lorg/eclipse/jgit/transport/ReceivePack;->db:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {p2}, Lorg/eclipse/jgit/lib/Repository;->getAdditionalHaves()Ljava/util/Set;

    move-result-object p2

    invoke-interface {p1, p2}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    :goto_50
    return-void

    .line 456
    :cond_51
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/lib/Ref;

    .line 457
    invoke-interface {v0}, Lorg/eclipse/jgit/lib/Ref;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v1

    if-eqz v1, :cond_37

    .line 458
    iget-object v1, p0, Lorg/eclipse/jgit/transport/ReceivePack;->advertisedHaves:Ljava/util/Set;

    invoke-interface {v0}, Lorg/eclipse/jgit/lib/Ref;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v0

    invoke-interface {v1, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_37
.end method

.method public setAllowBranchDeletes(Z)V
    .registers 2

    .line 661
    iput-boolean p1, p0, Lorg/eclipse/jgit/transport/ReceivePack;->allowBranchDeletes:Z

    return-void
.end method

.method public setAllowCreates(Z)V
    .registers 2

    .line 619
    iput-boolean p1, p0, Lorg/eclipse/jgit/transport/ReceivePack;->allowCreates:Z

    return-void
.end method

.method public setAllowDeletes(Z)V
    .registers 2

    .line 638
    iput-boolean p1, p0, Lorg/eclipse/jgit/transport/ReceivePack;->allowAnyDeletes:Z

    return-void
.end method

.method public setAllowNonFastForwards(Z)V
    .registers 2

    .line 684
    iput-boolean p1, p0, Lorg/eclipse/jgit/transport/ReceivePack;->allowNonFastForwards:Z

    return-void
.end method

.method public setAllowPushOptions(Z)V
    .registers 2

    .line 932
    iput-boolean p1, p0, Lorg/eclipse/jgit/transport/ReceivePack;->allowPushOptions:Z

    return-void
.end method

.method public setAllowQuiet(Z)V
    .registers 2

    .line 911
    iput-boolean p1, p0, Lorg/eclipse/jgit/transport/ReceivePack;->allowQuiet:Z

    return-void
.end method

.method public setAtomic(Z)V
    .registers 2

    .line 709
    iput-boolean p1, p0, Lorg/eclipse/jgit/transport/ReceivePack;->atomic:Z

    return-void
.end method

.method public setBiDirectionalPipe(Z)V
    .registers 2

    .line 541
    iput-boolean p1, p0, Lorg/eclipse/jgit/transport/ReceivePack;->biDirectionalPipe:Z

    return-void
.end method

.method public setCheckReceivedObjects(Z)V
    .registers 3

    if-eqz p1, :cond_f

    .line 585
    iget-object v0, p0, Lorg/eclipse/jgit/transport/ReceivePack;->objectChecker:Lorg/eclipse/jgit/lib/ObjectChecker;

    if-nez v0, :cond_f

    .line 586
    new-instance p1, Lorg/eclipse/jgit/lib/ObjectChecker;

    invoke-direct {p1}, Lorg/eclipse/jgit/lib/ObjectChecker;-><init>()V

    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/transport/ReceivePack;->setObjectChecker(Lorg/eclipse/jgit/lib/ObjectChecker;)V

    goto :goto_19

    :cond_f
    if-nez p1, :cond_19

    .line 587
    iget-object p1, p0, Lorg/eclipse/jgit/transport/ReceivePack;->objectChecker:Lorg/eclipse/jgit/lib/ObjectChecker;

    if-eqz p1, :cond_19

    const/4 p1, 0x0

    .line 588
    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/transport/ReceivePack;->setObjectChecker(Lorg/eclipse/jgit/lib/ObjectChecker;)V

    :cond_19
    :goto_19
    return-void
.end method

.method public setCheckReferencedObjectsAreReachable(Z)V
    .registers 2

    .line 513
    iput-boolean p1, p0, Lorg/eclipse/jgit/transport/ReceivePack;->checkReferencedAreReachable:Z

    return-void
.end method

.method public setEchoCommandFailures(Z)V
    .registers 2
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    return-void
.end method

.method public setExpectDataAfterPackFooter(Z)V
    .registers 2

    .line 561
    iput-boolean p1, p0, Lorg/eclipse/jgit/transport/ReceivePack;->expectDataAfterPackFooter:Z

    return-void
.end method

.method public setMaxCommandBytes(J)V
    .registers 3

    .line 820
    iput-wide p1, p0, Lorg/eclipse/jgit/transport/ReceivePack;->maxCommandBytes:J

    return-void
.end method

.method public setMaxCommandDiscardBytes(J)V
    .registers 3

    .line 841
    iput-wide p1, p0, Lorg/eclipse/jgit/transport/ReceivePack;->maxDiscardBytes:J

    return-void
.end method

.method public setMaxObjectSizeLimit(J)V
    .registers 3

    .line 854
    iput-wide p1, p0, Lorg/eclipse/jgit/transport/ReceivePack;->maxObjectSizeLimit:J

    return-void
.end method

.method public setMaxPackSizeLimit(J)V
    .registers 7

    const-wide/16 v0, 0x0

    cmp-long v0, p1, v0

    if-ltz v0, :cond_9

    .line 871
    iput-wide p1, p0, Lorg/eclipse/jgit/transport/ReceivePack;->maxPackSizeLimit:J

    return-void

    .line 868
    :cond_9
    new-instance v0, Ljava/lang/IllegalArgumentException;

    .line 869
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->receivePackInvalidLimit:Ljava/lang/String;

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    .line 870
    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    aput-object p1, v2, v3

    .line 869
    invoke-static {v1, v2}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 868
    invoke-direct {v0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public setObjectChecker(Lorg/eclipse/jgit/lib/ObjectChecker;)V
    .registers 2

    .line 600
    iput-object p1, p0, Lorg/eclipse/jgit/transport/ReceivePack;->objectChecker:Lorg/eclipse/jgit/lib/ObjectChecker;

    return-void
.end method

.method public setPostReceiveHook(Lorg/eclipse/jgit/transport/PostReceiveHook;)V
    .registers 2

    if-eqz p1, :cond_3

    goto :goto_5

    .line 2078
    :cond_3
    sget-object p1, Lorg/eclipse/jgit/transport/PostReceiveHook;->NULL:Lorg/eclipse/jgit/transport/PostReceiveHook;

    :goto_5
    iput-object p1, p0, Lorg/eclipse/jgit/transport/ReceivePack;->postReceive:Lorg/eclipse/jgit/transport/PostReceiveHook;

    return-void
.end method

.method public setPreReceiveHook(Lorg/eclipse/jgit/transport/PreReceiveHook;)V
    .registers 2

    if-eqz p1, :cond_3

    goto :goto_5

    .line 2054
    :cond_3
    sget-object p1, Lorg/eclipse/jgit/transport/PreReceiveHook;->NULL:Lorg/eclipse/jgit/transport/PreReceiveHook;

    :goto_5
    iput-object p1, p0, Lorg/eclipse/jgit/transport/ReceivePack;->preReceive:Lorg/eclipse/jgit/transport/PreReceiveHook;

    return-void
.end method

.method public setPushCertificate(Lorg/eclipse/jgit/transport/PushCertificate;)V
    .registers 2

    .line 1990
    iput-object p1, p0, Lorg/eclipse/jgit/transport/ReceivePack;->pushCert:Lorg/eclipse/jgit/transport/PushCertificate;

    return-void
.end method

.method public setPushOptions(Ljava/util/List;)V
    .registers 3
    .param p1    # Ljava/util/List;
        .annotation runtime Lorg/eclipse/jgit/annotations/Nullable;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    if-eqz p1, :cond_4

    const/4 v0, 0x1

    goto :goto_5

    :cond_4
    const/4 v0, 0x0

    .line 2025
    :goto_5
    iput-boolean v0, p0, Lorg/eclipse/jgit/transport/ReceivePack;->usePushOptions:Z

    .line 2026
    iput-object p1, p0, Lorg/eclipse/jgit/transport/ReceivePack;->pushOptions:Ljava/util/List;

    return-void
.end method

.method public setReceiveCommandErrorHandler(Lorg/eclipse/jgit/transport/ReceiveCommandErrorHandler;)V
    .registers 2

    .line 1008
    iput-object p1, p0, Lorg/eclipse/jgit/transport/ReceivePack;->receiveCommandErrorHandler:Lorg/eclipse/jgit/transport/ReceiveCommandErrorHandler;

    return-void
.end method

.method public setRefFilter(Lorg/eclipse/jgit/transport/RefFilter;)V
    .registers 2

    if-eqz p1, :cond_3

    goto :goto_5

    .line 788
    :cond_3
    sget-object p1, Lorg/eclipse/jgit/transport/RefFilter;->DEFAULT:Lorg/eclipse/jgit/transport/RefFilter;

    :goto_5
    iput-object p1, p0, Lorg/eclipse/jgit/transport/ReceivePack;->refFilter:Lorg/eclipse/jgit/transport/RefFilter;

    return-void
.end method

.method public setRefLogIdent(Lorg/eclipse/jgit/lib/PersonIdent;)V
    .registers 2

    .line 734
    iput-object p1, p0, Lorg/eclipse/jgit/transport/ReceivePack;->refLogIdent:Lorg/eclipse/jgit/lib/PersonIdent;

    return-void
.end method

.method public setSignedPushConfig(Lorg/eclipse/jgit/transport/SignedPushConfig;)V
    .registers 2

    .line 961
    iput-object p1, p0, Lorg/eclipse/jgit/transport/ReceivePack;->signedPushConfig:Lorg/eclipse/jgit/transport/SignedPushConfig;

    return-void
.end method

.method public setTimeout(I)V
    .registers 2

    .line 809
    iput p1, p0, Lorg/eclipse/jgit/transport/ReceivePack;->timeout:I

    return-void
.end method

.method public setUnpackErrorHandler(Lorg/eclipse/jgit/transport/UnpackErrorHandler;)V
    .registers 2

    .line 2097
    iput-object p1, p0, Lorg/eclipse/jgit/transport/ReceivePack;->unpackErrorHandler:Lorg/eclipse/jgit/transport/UnpackErrorHandler;

    return-void
.end method

###### Class org.eclipse.jgit.transport.ReceivePack.AnonymousClass1 (org.eclipse.jgit.transport.ReceivePack$1)
.class Lorg/eclipse/jgit/transport/ReceivePack$1;
.super Ljava/lang/Object;
.source "ReceivePack.java"

# interfaces
.implements Lorg/eclipse/jgit/transport/ReceiveCommandErrorHandler;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/transport/ReceivePack;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lorg/eclipse/jgit/transport/ReceivePack;


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/transport/ReceivePack;)V
    .registers 2

    .line 269
    iput-object p1, p0, Lorg/eclipse/jgit/transport/ReceivePack$1;->this$0:Lorg/eclipse/jgit/transport/ReceivePack;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

###### Class org.eclipse.jgit.transport.ReceivePack.AnonymousClass2 (org.eclipse.jgit.transport.ReceivePack$2)
.class Lorg/eclipse/jgit/transport/ReceivePack$2;
.super Lorg/eclipse/jgit/util/io/LimitedInputStream;
.source "ReceivePack.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/eclipse/jgit/transport/ReceivePack;->packInputStream()Ljava/io/InputStream;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lorg/eclipse/jgit/transport/ReceivePack;


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/transport/ReceivePack;Ljava/io/InputStream;J)V
    .registers 5

    .line 1524
    iput-object p1, p0, Lorg/eclipse/jgit/transport/ReceivePack$2;->this$0:Lorg/eclipse/jgit/transport/ReceivePack;

    invoke-direct {p0, p2, p3, p4}, Lorg/eclipse/jgit/util/io/LimitedInputStream;-><init>(Ljava/io/InputStream;J)V

    return-void
.end method


# virtual methods
.method protected limitExceeded()V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/TooLargePackException;
        }
    .end annotation

    .line 1527
    new-instance v0, Lorg/eclipse/jgit/errors/TooLargePackException;

    iget-wide v1, p0, Lorg/eclipse/jgit/transport/ReceivePack$2;->limit:J

    invoke-direct {v0, v1, v2}, Lorg/eclipse/jgit/errors/TooLargePackException;-><init>(J)V

    throw v0
.end method

###### Class org.eclipse.jgit.transport.ReceivePack.AnonymousClass3 (org.eclipse.jgit.transport.ReceivePack$3)
.class Lorg/eclipse/jgit/transport/ReceivePack$3;
.super Lorg/eclipse/jgit/transport/ReceivePack$Reporter;
.source "ReceivePack.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/eclipse/jgit/transport/ReceivePack;->sendStatusReport(Ljava/lang/Throwable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lorg/eclipse/jgit/transport/ReceivePack;


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/transport/ReceivePack;)V
    .registers 2

    .line 1793
    iput-object p1, p0, Lorg/eclipse/jgit/transport/ReceivePack$3;->this$0:Lorg/eclipse/jgit/transport/ReceivePack;

    invoke-direct {p0}, Lorg/eclipse/jgit/transport/ReceivePack$Reporter;-><init>()V

    return-void
.end method


# virtual methods
.method sendString(Ljava/lang/String;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1796
    iget-object v0, p0, Lorg/eclipse/jgit/transport/ReceivePack$3;->this$0:Lorg/eclipse/jgit/transport/ReceivePack;

    invoke-static {v0}, Lorg/eclipse/jgit/transport/ReceivePack;->access$3(Lorg/eclipse/jgit/transport/ReceivePack;)Z

    move-result v0

    const-string v1, "\n"

    if-eqz v0, :cond_25

    .line 1797
    iget-object v0, p0, Lorg/eclipse/jgit/transport/ReceivePack$3;->this$0:Lorg/eclipse/jgit/transport/ReceivePack;

    invoke-static {v0}, Lorg/eclipse/jgit/transport/ReceivePack;->access$4(Lorg/eclipse/jgit/transport/ReceivePack;)Lorg/eclipse/jgit/transport/PacketLineOut;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v2, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/transport/PacketLineOut;->writeString(Ljava/lang/String;)V

    goto :goto_4b

    .line 1798
    :cond_25
    iget-object v0, p0, Lorg/eclipse/jgit/transport/ReceivePack$3;->this$0:Lorg/eclipse/jgit/transport/ReceivePack;

    invoke-static {v0}, Lorg/eclipse/jgit/transport/ReceivePack;->access$0(Lorg/eclipse/jgit/transport/ReceivePack;)Ljava/io/OutputStream;

    move-result-object v0

    if-eqz v0, :cond_4b

    .line 1799
    iget-object v0, p0, Lorg/eclipse/jgit/transport/ReceivePack$3;->this$0:Lorg/eclipse/jgit/transport/ReceivePack;

    invoke-static {v0}, Lorg/eclipse/jgit/transport/ReceivePack;->access$0(Lorg/eclipse/jgit/transport/ReceivePack;)Ljava/io/OutputStream;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v2, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lorg/eclipse/jgit/lib/Constants;->encode(Ljava/lang/String;)[B

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/io/OutputStream;->write([B)V

    :cond_4b
    :goto_4b
    return-void
.end method

###### Class org.eclipse.jgit.transport.ReceivePack.DefaultUnpackErrorHandler (org.eclipse.jgit.transport.ReceivePack$DefaultUnpackErrorHandler)
.class Lorg/eclipse/jgit/transport/ReceivePack$DefaultUnpackErrorHandler;
.super Ljava/lang/Object;
.source "ReceivePack.java"

# interfaces
.implements Lorg/eclipse/jgit/transport/UnpackErrorHandler;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/transport/ReceivePack;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "DefaultUnpackErrorHandler"
.end annotation


# instance fields
.field final synthetic this$0:Lorg/eclipse/jgit/transport/ReceivePack;


# direct methods
.method private constructor <init>(Lorg/eclipse/jgit/transport/ReceivePack;)V
    .registers 2

    .line 2281
    iput-object p1, p0, Lorg/eclipse/jgit/transport/ReceivePack$DefaultUnpackErrorHandler;->this$0:Lorg/eclipse/jgit/transport/ReceivePack;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lorg/eclipse/jgit/transport/ReceivePack;Lorg/eclipse/jgit/transport/ReceivePack$DefaultUnpackErrorHandler;)V
    .registers 3

    .line 2281
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/transport/ReceivePack$DefaultUnpackErrorHandler;-><init>(Lorg/eclipse/jgit/transport/ReceivePack;)V

    return-void
.end method


# virtual methods
.method public handleUnpackException(Ljava/lang/Throwable;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2284
    iget-object v0, p0, Lorg/eclipse/jgit/transport/ReceivePack$DefaultUnpackErrorHandler;->this$0:Lorg/eclipse/jgit/transport/ReceivePack;

    invoke-static {v0, p1}, Lorg/eclipse/jgit/transport/ReceivePack;->access$2(Lorg/eclipse/jgit/transport/ReceivePack;Ljava/lang/Throwable;)V

    return-void
.end method

###### Class org.eclipse.jgit.transport.ReceivePack.FirstLine (org.eclipse.jgit.transport.ReceivePack$FirstLine)
.class public Lorg/eclipse/jgit/transport/ReceivePack$FirstLine;
.super Ljava/lang/Object;
.source "ReceivePack.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/transport/ReceivePack;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "FirstLine"
.end annotation

.annotation runtime Ljava/lang/Deprecated;
.end annotation


# instance fields
.field private final command:Lorg/eclipse/jgit/internal/transport/parser/FirstCommand;


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .registers 2

    .line 104
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 105
    invoke-static {p1}, Lorg/eclipse/jgit/internal/transport/parser/FirstCommand;->fromLine(Ljava/lang/String;)Lorg/eclipse/jgit/internal/transport/parser/FirstCommand;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/transport/ReceivePack$FirstLine;->command:Lorg/eclipse/jgit/internal/transport/parser/FirstCommand;

    return-void
.end method


# virtual methods
.method public getCapabilities()Ljava/util/Set;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 115
    iget-object v0, p0, Lorg/eclipse/jgit/transport/ReceivePack$FirstLine;->command:Lorg/eclipse/jgit/internal/transport/parser/FirstCommand;

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/transport/parser/FirstCommand;->getCapabilities()Ljava/util/Set;

    move-result-object v0

    return-object v0
.end method

.method public getLine()Ljava/lang/String;
    .registers 2

    .line 110
    iget-object v0, p0, Lorg/eclipse/jgit/transport/ReceivePack$FirstLine;->command:Lorg/eclipse/jgit/internal/transport/parser/FirstCommand;

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/transport/parser/FirstCommand;->getLine()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class org.eclipse.jgit.transport.ReceivePack.MessageOutputWrapper (org.eclipse.jgit.transport.ReceivePack$MessageOutputWrapper)
.class Lorg/eclipse/jgit/transport/ReceivePack$MessageOutputWrapper;
.super Ljava/io/OutputStream;
.source "ReceivePack.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/transport/ReceivePack;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "MessageOutputWrapper"
.end annotation


# instance fields
.field final synthetic this$0:Lorg/eclipse/jgit/transport/ReceivePack;


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/transport/ReceivePack;)V
    .registers 2

    .line 360
    iput-object p1, p0, Lorg/eclipse/jgit/transport/ReceivePack$MessageOutputWrapper;->this$0:Lorg/eclipse/jgit/transport/ReceivePack;

    invoke-direct {p0}, Ljava/io/OutputStream;-><init>()V

    return-void
.end method


# virtual methods
.method public flush()V
    .registers 2

    .line 390
    iget-object v0, p0, Lorg/eclipse/jgit/transport/ReceivePack$MessageOutputWrapper;->this$0:Lorg/eclipse/jgit/transport/ReceivePack;

    invoke-static {v0}, Lorg/eclipse/jgit/transport/ReceivePack;->access$0(Lorg/eclipse/jgit/transport/ReceivePack;)Ljava/io/OutputStream;

    move-result-object v0

    if-eqz v0, :cond_11

    .line 392
    :try_start_8
    iget-object v0, p0, Lorg/eclipse/jgit/transport/ReceivePack$MessageOutputWrapper;->this$0:Lorg/eclipse/jgit/transport/ReceivePack;

    invoke-static {v0}, Lorg/eclipse/jgit/transport/ReceivePack;->access$0(Lorg/eclipse/jgit/transport/ReceivePack;)Ljava/io/OutputStream;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/OutputStream;->flush()V
    :try_end_11
    .catch Ljava/io/IOException; {:try_start_8 .. :try_end_11} :catch_11

    :catch_11
    :cond_11
    return-void
.end method

.method public write(I)V
    .registers 3

    .line 363
    iget-object v0, p0, Lorg/eclipse/jgit/transport/ReceivePack$MessageOutputWrapper;->this$0:Lorg/eclipse/jgit/transport/ReceivePack;

    invoke-static {v0}, Lorg/eclipse/jgit/transport/ReceivePack;->access$0(Lorg/eclipse/jgit/transport/ReceivePack;)Ljava/io/OutputStream;

    move-result-object v0

    if-eqz v0, :cond_11

    .line 365
    :try_start_8
    iget-object v0, p0, Lorg/eclipse/jgit/transport/ReceivePack$MessageOutputWrapper;->this$0:Lorg/eclipse/jgit/transport/ReceivePack;

    invoke-static {v0}, Lorg/eclipse/jgit/transport/ReceivePack;->access$0(Lorg/eclipse/jgit/transport/ReceivePack;)Ljava/io/OutputStream;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/io/OutputStream;->write(I)V
    :try_end_11
    .catch Ljava/io/IOException; {:try_start_8 .. :try_end_11} :catch_11

    :catch_11
    :cond_11
    return-void
.end method

.method public write([B)V
    .registers 4

    const/4 v0, 0x0

    .line 385
    array-length v1, p1

    invoke-virtual {p0, p1, v0, v1}, Lorg/eclipse/jgit/transport/ReceivePack$MessageOutputWrapper;->write([BII)V

    return-void
.end method

.method public write([BII)V
    .registers 5

    .line 374
    iget-object v0, p0, Lorg/eclipse/jgit/transport/ReceivePack$MessageOutputWrapper;->this$0:Lorg/eclipse/jgit/transport/ReceivePack;

    invoke-static {v0}, Lorg/eclipse/jgit/transport/ReceivePack;->access$0(Lorg/eclipse/jgit/transport/ReceivePack;)Ljava/io/OutputStream;

    move-result-object v0

    if-eqz v0, :cond_11

    .line 376
    :try_start_8
    iget-object v0, p0, Lorg/eclipse/jgit/transport/ReceivePack$MessageOutputWrapper;->this$0:Lorg/eclipse/jgit/transport/ReceivePack;

    invoke-static {v0}, Lorg/eclipse/jgit/transport/ReceivePack;->access$0(Lorg/eclipse/jgit/transport/ReceivePack;)Ljava/io/OutputStream;

    move-result-object v0

    invoke-virtual {v0, p1, p2, p3}, Ljava/io/OutputStream;->write([BII)V
    :try_end_11
    .catch Ljava/io/IOException; {:try_start_8 .. :try_end_11} :catch_11

    :catch_11
    :cond_11
    return-void
.end method

###### Class org.eclipse.jgit.transport.ReceivePack.PostReceiveExecutor (org.eclipse.jgit.transport.ReceivePack$PostReceiveExecutor)
.class Lorg/eclipse/jgit/transport/ReceivePack$PostReceiveExecutor;
.super Ljava/lang/Object;
.source "ReceivePack.java"

# interfaces
.implements Ljava/lang/AutoCloseable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/transport/ReceivePack;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "PostReceiveExecutor"
.end annotation


# instance fields
.field final synthetic this$0:Lorg/eclipse/jgit/transport/ReceivePack;


# direct methods
.method private constructor <init>(Lorg/eclipse/jgit/transport/ReceivePack;)V
    .registers 2

    .line 2273
    iput-object p1, p0, Lorg/eclipse/jgit/transport/ReceivePack$PostReceiveExecutor;->this$0:Lorg/eclipse/jgit/transport/ReceivePack;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lorg/eclipse/jgit/transport/ReceivePack;Lorg/eclipse/jgit/transport/ReceivePack$PostReceiveExecutor;)V
    .registers 3

    .line 2273
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/transport/ReceivePack$PostReceiveExecutor;-><init>(Lorg/eclipse/jgit/transport/ReceivePack;)V

    return-void
.end method


# virtual methods
.method public close()V
    .registers 4

    .line 2276
    iget-object v0, p0, Lorg/eclipse/jgit/transport/ReceivePack$PostReceiveExecutor;->this$0:Lorg/eclipse/jgit/transport/ReceivePack;

    invoke-static {v0}, Lorg/eclipse/jgit/transport/ReceivePack;->access$1(Lorg/eclipse/jgit/transport/ReceivePack;)Lorg/eclipse/jgit/transport/PostReceiveHook;

    move-result-object v0

    iget-object v1, p0, Lorg/eclipse/jgit/transport/ReceivePack$PostReceiveExecutor;->this$0:Lorg/eclipse/jgit/transport/ReceivePack;

    .line 2277
    sget-object v2, Lorg/eclipse/jgit/transport/ReceiveCommand$Result;->OK:Lorg/eclipse/jgit/transport/ReceiveCommand$Result;

    invoke-virtual {v1, v2}, Lorg/eclipse/jgit/transport/ReceivePack;->filterCommands(Lorg/eclipse/jgit/transport/ReceiveCommand$Result;)Ljava/util/List;

    move-result-object v2

    .line 2276
    invoke-interface {v0, v1, v2}, Lorg/eclipse/jgit/transport/PostReceiveHook;->onPostReceive(Lorg/eclipse/jgit/transport/ReceivePack;Ljava/util/Collection;)V

    return-void
.end method

###### Class org.eclipse.jgit.transport.ReceivePack.ReceiveConfig (org.eclipse.jgit.transport.ReceivePack$ReceiveConfig)
.class Lorg/eclipse/jgit/transport/ReceivePack$ReceiveConfig;
.super Ljava/lang/Object;
.source "ReceivePack.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/transport/ReceivePack;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "ReceiveConfig"
.end annotation


# instance fields
.field final allowCreates:Z

.field final allowDeletes:Z

.field final allowNonFastForwards:Z

.field final allowOfsDelta:Z

.field final allowPushOptions:Z

.field final maxCommandBytes:J

.field final maxDiscardBytes:J

.field final signedPush:Lorg/eclipse/jgit/transport/SignedPushConfig;


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/lib/Config;)V
    .registers 7

    .line 335
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    .line 336
    iput-boolean v0, p0, Lorg/eclipse/jgit/transport/ReceivePack$ReceiveConfig;->allowCreates:Z

    const-string v1, "receive"

    const-string v2, "denydeletes"

    const/4 v3, 0x0

    .line 337
    invoke-virtual {p1, v1, v2, v3}, Lorg/eclipse/jgit/lib/Config;->getBoolean(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v2

    xor-int/2addr v2, v0

    iput-boolean v2, p0, Lorg/eclipse/jgit/transport/ReceivePack$ReceiveConfig;->allowDeletes:Z

    const-string v2, "denynonfastforwards"

    .line 338
    invoke-virtual {p1, v1, v2, v3}, Lorg/eclipse/jgit/lib/Config;->getBoolean(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v2

    xor-int/2addr v2, v0

    iput-boolean v2, p0, Lorg/eclipse/jgit/transport/ReceivePack$ReceiveConfig;->allowNonFastForwards:Z

    const-string v2, "repack"

    const-string v4, "usedeltabaseoffset"

    .line 340
    invoke-virtual {p1, v2, v4, v0}, Lorg/eclipse/jgit/lib/Config;->getBoolean(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Lorg/eclipse/jgit/transport/ReceivePack$ReceiveConfig;->allowOfsDelta:Z

    const-string v0, "pushoptions"

    .line 342
    invoke-virtual {p1, v1, v0, v3}, Lorg/eclipse/jgit/lib/Config;->getBoolean(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Lorg/eclipse/jgit/transport/ReceivePack$ReceiveConfig;->allowPushOptions:Z

    const-string v0, "maxCommandBytes"

    const-wide/32 v2, 0x300000

    .line 344
    invoke-virtual {p1, v1, v0, v2, v3}, Lorg/eclipse/jgit/lib/Config;->getLong(Ljava/lang/String;Ljava/lang/String;J)J

    move-result-wide v2

    iput-wide v2, p0, Lorg/eclipse/jgit/transport/ReceivePack$ReceiveConfig;->maxCommandBytes:J

    const-string v0, "maxCommandDiscardBytes"

    const-wide/16 v2, -0x1

    .line 347
    invoke-virtual {p1, v1, v0, v2, v3}, Lorg/eclipse/jgit/lib/Config;->getLong(Ljava/lang/String;Ljava/lang/String;J)J

    move-result-wide v0

    iput-wide v0, p0, Lorg/eclipse/jgit/transport/ReceivePack$ReceiveConfig;->maxDiscardBytes:J

    .line 350
    sget-object v0, Lorg/eclipse/jgit/transport/SignedPushConfig;->KEY:Lorg/eclipse/jgit/lib/Config$SectionParser;

    invoke-interface {v0, p1}, Lorg/eclipse/jgit/lib/Config$SectionParser;->parse(Lorg/eclipse/jgit/lib/Config;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/eclipse/jgit/transport/SignedPushConfig;

    iput-object p1, p0, Lorg/eclipse/jgit/transport/ReceivePack$ReceiveConfig;->signedPush:Lorg/eclipse/jgit/transport/SignedPushConfig;

    return-void
.end method

###### Class org.eclipse.jgit.transport.ReceivePack.Reporter (org.eclipse.jgit.transport.ReceivePack$Reporter)
.class abstract Lorg/eclipse/jgit/transport/ReceivePack$Reporter;
.super Ljava/lang/Object;
.source "ReceivePack.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/transport/ReceivePack;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x408
    name = "Reporter"
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 1962
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method abstract sendString(Ljava/lang/String;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

###### Class org.eclipse.jgit.transport.ReceivePack$$ExternalSyntheticLambda0 (org.eclipse.jgit.transport.ReceivePack$$ExternalSyntheticLambda0)
.class public final synthetic Lorg/eclipse/jgit/transport/ReceivePack$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lorg/eclipse/jgit/lib/Config$SectionParser;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final parse(Lorg/eclipse/jgit/lib/Config;)Ljava/lang/Object;
    .registers 3

    new-instance v0, Lorg/eclipse/jgit/transport/ReceivePack$ReceiveConfig;

    invoke-direct {v0, p1}, Lorg/eclipse/jgit/transport/ReceivePack$ReceiveConfig;-><init>(Lorg/eclipse/jgit/lib/Config;)V

    return-object v0
.end method
