###### Class org.eclipse.jgit.transport.BasePackFetchConnection (org.eclipse.jgit.transport.BasePackFetchConnection)
.class public abstract Lorg/eclipse/jgit/transport/BasePackFetchConnection;
.super Lorg/eclipse/jgit/transport/BasePackConnection;
.source "BasePackFetchConnection.java"

# interfaces
.implements Lorg/eclipse/jgit/transport/FetchConnection;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/transport/BasePackFetchConnection$CancelledException;,
        Lorg/eclipse/jgit/transport/BasePackFetchConnection$FetchConfig;,
        Lorg/eclipse/jgit/transport/BasePackFetchConnection$FetchStateV2;
    }
.end annotation


# static fields
.field private static volatile synthetic $SWITCH_TABLE$org$eclipse$jgit$transport$PacketLineIn$AckNackResult:[I = null

.field private static final MAX_HAVES:I = 0x100

.field protected static final MIN_CLIENT_BUFFER:I = 0xb88

.field public static final OPTION_ALLOW_REACHABLE_SHA1_IN_WANT:Ljava/lang/String; = "allow-reachable-sha1-in-want"

.field public static final OPTION_ALLOW_TIP_SHA1_IN_WANT:Ljava/lang/String; = "allow-tip-sha1-in-want"

.field public static final OPTION_FILTER:Ljava/lang/String; = "filter"

.field public static final OPTION_INCLUDE_TAG:Ljava/lang/String; = "include-tag"

.field public static final OPTION_MULTI_ACK:Ljava/lang/String; = "multi_ack"

.field public static final OPTION_MULTI_ACK_DETAILED:Ljava/lang/String; = "multi_ack_detailed"

.field public static final OPTION_NO_DONE:Ljava/lang/String; = "no-done"

.field public static final OPTION_NO_PROGRESS:Ljava/lang/String; = "no-progress"

.field public static final OPTION_OFS_DELTA:Ljava/lang/String; = "ofs-delta"

.field public static final OPTION_SHALLOW:Ljava/lang/String; = "shallow"

.field public static final OPTION_SIDE_BAND:Ljava/lang/String; = "side-band"

.field public static final OPTION_SIDE_BAND_64K:Ljava/lang/String; = "side-band-64k"

.field public static final OPTION_THIN_PACK:Ljava/lang/String; = "thin-pack"


# instance fields
.field final ADVERTISED:Lorg/eclipse/jgit/revwalk/RevFlag;

.field final COMMON:Lorg/eclipse/jgit/revwalk/RevFlag;

.field final REACHABLE:Lorg/eclipse/jgit/revwalk/RevFlag;

.field private final STATE:Lorg/eclipse/jgit/revwalk/RevFlag;

.field private allowOfsDelta:Z

.field private final filterSpec:Lorg/eclipse/jgit/transport/FilterSpec;

.field private includeTags:Z

.field private lockMessage:Ljava/lang/String;

.field private maxHaves:I

.field private multiAck:Lorg/eclipse/jgit/transport/GitProtocolConstants$MultiAck;

.field private noDone:Z

.field private noProgress:Z

.field private packLock:Lorg/eclipse/jgit/internal/storage/file/PackLock;

.field private pckState:Lorg/eclipse/jgit/transport/PacketLineOut;

.field private reachableCommits:Lorg/eclipse/jgit/revwalk/RevCommitList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/eclipse/jgit/revwalk/RevCommitList<",
            "Lorg/eclipse/jgit/revwalk/RevCommit;",
            ">;"
        }
    .end annotation
.end field

.field private sideband:Z

.field private state:Lorg/eclipse/jgit/util/TemporaryBuffer$Heap;

.field private thinPack:Z

.field private final walk:Lorg/eclipse/jgit/revwalk/RevWalk;


# direct methods
.method static synthetic $SWITCH_TABLE$org$eclipse$jgit$transport$PacketLineIn$AckNackResult()[I
    .registers 3

    .line 75
    sget-object v0, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->$SWITCH_TABLE$org$eclipse$jgit$transport$PacketLineIn$AckNackResult:[I

    if-eqz v0, :cond_5

    return-object v0

    :cond_5
    invoke-static {}, Lorg/eclipse/jgit/transport/PacketLineIn$AckNackResult;->values()[Lorg/eclipse/jgit/transport/PacketLineIn$AckNackResult;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    :try_start_c
    sget-object v1, Lorg/eclipse/jgit/transport/PacketLineIn$AckNackResult;->ACK:Lorg/eclipse/jgit/transport/PacketLineIn$AckNackResult;

    invoke-virtual {v1}, Lorg/eclipse/jgit/transport/PacketLineIn$AckNackResult;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_15
    .catch Ljava/lang/NoSuchFieldError; {:try_start_c .. :try_end_15} :catch_15

    :catch_15
    :try_start_15
    sget-object v1, Lorg/eclipse/jgit/transport/PacketLineIn$AckNackResult;->ACK_COMMON:Lorg/eclipse/jgit/transport/PacketLineIn$AckNackResult;

    invoke-virtual {v1}, Lorg/eclipse/jgit/transport/PacketLineIn$AckNackResult;->ordinal()I

    move-result v1

    const/4 v2, 0x4

    aput v2, v0, v1
    :try_end_1e
    .catch Ljava/lang/NoSuchFieldError; {:try_start_15 .. :try_end_1e} :catch_1e

    :catch_1e
    :try_start_1e
    sget-object v1, Lorg/eclipse/jgit/transport/PacketLineIn$AckNackResult;->ACK_CONTINUE:Lorg/eclipse/jgit/transport/PacketLineIn$AckNackResult;

    invoke-virtual {v1}, Lorg/eclipse/jgit/transport/PacketLineIn$AckNackResult;->ordinal()I

    move-result v1

    const/4 v2, 0x3

    aput v2, v0, v1
    :try_end_27
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1e .. :try_end_27} :catch_27

    :catch_27
    :try_start_27
    sget-object v1, Lorg/eclipse/jgit/transport/PacketLineIn$AckNackResult;->ACK_READY:Lorg/eclipse/jgit/transport/PacketLineIn$AckNackResult;

    invoke-virtual {v1}, Lorg/eclipse/jgit/transport/PacketLineIn$AckNackResult;->ordinal()I

    move-result v1

    const/4 v2, 0x5

    aput v2, v0, v1
    :try_end_30
    .catch Ljava/lang/NoSuchFieldError; {:try_start_27 .. :try_end_30} :catch_30

    :catch_30
    :try_start_30
    sget-object v1, Lorg/eclipse/jgit/transport/PacketLineIn$AckNackResult;->NAK:Lorg/eclipse/jgit/transport/PacketLineIn$AckNackResult;

    invoke-virtual {v1}, Lorg/eclipse/jgit/transport/PacketLineIn$AckNackResult;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_39
    .catch Ljava/lang/NoSuchFieldError; {:try_start_30 .. :try_end_39} :catch_39

    :catch_39
    sput-object v0, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->$SWITCH_TABLE$org$eclipse$jgit$transport$PacketLineIn$AckNackResult:[I

    return-object v0
.end method

.method public constructor <init>(Lorg/eclipse/jgit/transport/PackTransport;)V
    .registers 5

    .line 236
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/transport/BasePackConnection;-><init>(Lorg/eclipse/jgit/transport/PackTransport;)V

    .line 194
    sget-object p1, Lorg/eclipse/jgit/transport/GitProtocolConstants$MultiAck;->OFF:Lorg/eclipse/jgit/transport/GitProtocolConstants$MultiAck;

    iput-object p1, p0, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->multiAck:Lorg/eclipse/jgit/transport/GitProtocolConstants$MultiAck;

    .line 238
    iget-object p1, p0, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->local:Lorg/eclipse/jgit/lib/Repository;

    const/4 v0, 0x1

    if-eqz p1, :cond_19

    .line 239
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->getFetchConfig()Lorg/eclipse/jgit/transport/BasePackFetchConnection$FetchConfig;

    move-result-object p1

    .line 240
    iget-boolean v1, p1, Lorg/eclipse/jgit/transport/BasePackFetchConnection$FetchConfig;->allowOfsDelta:Z

    iput-boolean v1, p0, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->allowOfsDelta:Z

    .line 241
    iget p1, p1, Lorg/eclipse/jgit/transport/BasePackFetchConnection$FetchConfig;->maxHaves:I

    iput p1, p0, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->maxHaves:I

    goto :goto_20

    .line 243
    :cond_19
    iput-boolean v0, p0, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->allowOfsDelta:Z

    const p1, 0x7fffffff

    .line 244
    iput p1, p0, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->maxHaves:I

    .line 247
    :goto_20
    iget-object p1, p0, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->transport:Lorg/eclipse/jgit/transport/Transport;

    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/Transport;->getTagOpt()Lorg/eclipse/jgit/transport/TagOpt;

    move-result-object p1

    sget-object v1, Lorg/eclipse/jgit/transport/TagOpt;->NO_TAGS:Lorg/eclipse/jgit/transport/TagOpt;

    const/4 v2, 0x0

    if-eq p1, v1, :cond_2c

    goto :goto_2d

    :cond_2c
    move v0, v2

    :goto_2d
    iput-boolean v0, p0, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->includeTags:Z

    .line 248
    iget-object p1, p0, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->transport:Lorg/eclipse/jgit/transport/Transport;

    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/Transport;->isFetchThin()Z

    move-result p1

    iput-boolean p1, p0, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->thinPack:Z

    .line 249
    iget-object p1, p0, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->transport:Lorg/eclipse/jgit/transport/Transport;

    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/Transport;->getFilterSpec()Lorg/eclipse/jgit/transport/FilterSpec;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->filterSpec:Lorg/eclipse/jgit/transport/FilterSpec;

    .line 251
    iget-object p1, p0, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->local:Lorg/eclipse/jgit/lib/Repository;

    if-eqz p1, :cond_80

    .line 252
    new-instance p1, Lorg/eclipse/jgit/revwalk/RevWalk;

    iget-object v0, p0, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->local:Lorg/eclipse/jgit/lib/Repository;

    invoke-direct {p1, v0}, Lorg/eclipse/jgit/revwalk/RevWalk;-><init>(Lorg/eclipse/jgit/lib/Repository;)V

    iput-object p1, p0, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->walk:Lorg/eclipse/jgit/revwalk/RevWalk;

    .line 253
    invoke-virtual {p1, v2}, Lorg/eclipse/jgit/revwalk/RevWalk;->setRetainBody(Z)V

    .line 254
    new-instance v0, Lorg/eclipse/jgit/revwalk/RevCommitList;

    invoke-direct {v0}, Lorg/eclipse/jgit/revwalk/RevCommitList;-><init>()V

    iput-object v0, p0, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->reachableCommits:Lorg/eclipse/jgit/revwalk/RevCommitList;

    const-string v0, "REACHABLE"

    .line 255
    invoke-virtual {p1, v0}, Lorg/eclipse/jgit/revwalk/RevWalk;->newFlag(Ljava/lang/String;)Lorg/eclipse/jgit/revwalk/RevFlag;

    move-result-object v0

    iput-object v0, p0, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->REACHABLE:Lorg/eclipse/jgit/revwalk/RevFlag;

    const-string v1, "COMMON"

    .line 256
    invoke-virtual {p1, v1}, Lorg/eclipse/jgit/revwalk/RevWalk;->newFlag(Ljava/lang/String;)Lorg/eclipse/jgit/revwalk/RevFlag;

    move-result-object v1

    iput-object v1, p0, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->COMMON:Lorg/eclipse/jgit/revwalk/RevFlag;

    const-string v2, "STATE"

    .line 257
    invoke-virtual {p1, v2}, Lorg/eclipse/jgit/revwalk/RevWalk;->newFlag(Ljava/lang/String;)Lorg/eclipse/jgit/revwalk/RevFlag;

    move-result-object v2

    iput-object v2, p0, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->STATE:Lorg/eclipse/jgit/revwalk/RevFlag;

    const-string v2, "ADVERTISED"

    .line 258
    invoke-virtual {p1, v2}, Lorg/eclipse/jgit/revwalk/RevWalk;->newFlag(Ljava/lang/String;)Lorg/eclipse/jgit/revwalk/RevFlag;

    move-result-object v2

    iput-object v2, p0, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->ADVERTISED:Lorg/eclipse/jgit/revwalk/RevFlag;

    .line 260
    invoke-virtual {p1, v1}, Lorg/eclipse/jgit/revwalk/RevWalk;->carry(Lorg/eclipse/jgit/revwalk/RevFlag;)V

    .line 261
    invoke-virtual {p1, v0}, Lorg/eclipse/jgit/revwalk/RevWalk;->carry(Lorg/eclipse/jgit/revwalk/RevFlag;)V

    .line 262
    invoke-virtual {p1, v2}, Lorg/eclipse/jgit/revwalk/RevWalk;->carry(Lorg/eclipse/jgit/revwalk/RevFlag;)V

    goto :goto_8b

    :cond_80
    const/4 p1, 0x0

    .line 264
    iput-object p1, p0, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->walk:Lorg/eclipse/jgit/revwalk/RevWalk;

    .line 265
    iput-object p1, p0, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->REACHABLE:Lorg/eclipse/jgit/revwalk/RevFlag;

    .line 266
    iput-object p1, p0, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->COMMON:Lorg/eclipse/jgit/revwalk/RevFlag;

    .line 267
    iput-object p1, p0, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->STATE:Lorg/eclipse/jgit/revwalk/RevFlag;

    .line 268
    iput-object p1, p0, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->ADVERTISED:Lorg/eclipse/jgit/revwalk/RevFlag;

    :goto_8b
    return-void
.end method

.method private clearState()V
    .registers 2

    .line 332
    iget-object v0, p0, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->walk:Lorg/eclipse/jgit/revwalk/RevWalk;

    invoke-virtual {v0}, Lorg/eclipse/jgit/revwalk/RevWalk;->dispose()V

    const/4 v0, 0x0

    .line 333
    iput-object v0, p0, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->reachableCommits:Lorg/eclipse/jgit/revwalk/RevCommitList;

    .line 334
    iput-object v0, p0, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->state:Lorg/eclipse/jgit/util/TemporaryBuffer$Heap;

    .line 335
    iput-object v0, p0, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->pckState:Lorg/eclipse/jgit/transport/PacketLineOut;

    return-void
.end method

.method private doFetchV2(Lorg/eclipse/jgit/lib/ProgressMonitor;Ljava/util/Collection;Ljava/io/OutputStream;)V
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/lib/ProgressMonitor;",
            "Ljava/util/Collection<",
            "Lorg/eclipse/jgit/lib/Ref;",
            ">;",
            "Ljava/io/OutputStream;",
            ")V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/eclipse/jgit/transport/BasePackFetchConnection$CancelledException;
        }
    .end annotation

    const/4 v0, 0x1

    .line 408
    iput-boolean v0, p0, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->sideband:Z

    .line 409
    invoke-direct {p0}, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->negotiateBegin()V

    .line 411
    iget-object v1, p0, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->pckState:Lorg/eclipse/jgit/transport/PacketLineOut;

    const-string v2, "command=fetch"

    invoke-virtual {v1, v2}, Lorg/eclipse/jgit/transport/PacketLineOut;->writeString(Ljava/lang/String;)V

    .line 413
    invoke-static {}, Lorg/eclipse/jgit/transport/UserAgent;->get()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_2f

    const-string v2, "agent"

    .line 414
    invoke-virtual {p0, v2}, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->isCapableOf(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_2f

    .line 415
    iget-object v2, p0, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->pckState:Lorg/eclipse/jgit/transport/PacketLineOut;

    .line 416
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "agent="

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 415
    invoke-virtual {v2, v1}, Lorg/eclipse/jgit/transport/PacketLineOut;->writeString(Ljava/lang/String;)V

    .line 418
    :cond_2f
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    const-string v2, "fetch"

    .line 419
    invoke-virtual {p0, v2}, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->getCapability(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 420
    invoke-static {v2}, Lorg/eclipse/jgit/util/StringUtils;->isEmptyOrNull(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_4d

    const-string v3, "\\s+"

    .line 421
    invoke-virtual {v2, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 424
    :cond_4d
    iget-object v2, p0, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->pckState:Lorg/eclipse/jgit/transport/PacketLineOut;

    invoke-virtual {v2}, Lorg/eclipse/jgit/transport/PacketLineOut;->writeDelim()V

    .line 425
    invoke-direct {p0, v1}, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->getCapabilitiesV2(Ljava/util/Set;)Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_5a
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_ce

    .line 428
    iget-object v1, p0, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->pckState:Lorg/eclipse/jgit/transport/PacketLineOut;

    invoke-direct {p0, p2, v1}, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->sendWants(Ljava/util/Collection;Lorg/eclipse/jgit/transport/PacketLineOut;)Z

    move-result p2

    if-nez p2, :cond_69

    return-void

    :cond_69
    const/4 v2, 0x0

    .line 433
    iput-boolean v2, p0, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->outNeedsEnd:Z

    .line 435
    new-instance v3, Lorg/eclipse/jgit/transport/BasePackFetchConnection$FetchStateV2;

    const/4 p2, 0x0

    invoke-direct {v3, p2}, Lorg/eclipse/jgit/transport/BasePackFetchConnection$FetchStateV2;-><init>(Lorg/eclipse/jgit/transport/BasePackFetchConnection$FetchStateV2;)V

    .line 440
    :cond_72
    iget-object p2, p0, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->state:Lorg/eclipse/jgit/util/TemporaryBuffer$Heap;

    iget-object v1, p0, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->out:Ljava/io/OutputStream;

    invoke-virtual {p2, v1, p1}, Lorg/eclipse/jgit/util/TemporaryBuffer$Heap;->writeTo(Ljava/io/OutputStream;Lorg/eclipse/jgit/lib/ProgressMonitor;)V

    .line 441
    iget-object p2, p0, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->pckOut:Lorg/eclipse/jgit/transport/PacketLineOut;

    invoke-direct {p0, v3, p2, p1}, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->sendNextHaveBatch(Lorg/eclipse/jgit/transport/BasePackFetchConnection$FetchStateV2;Lorg/eclipse/jgit/transport/PacketLineOut;Lorg/eclipse/jgit/lib/ProgressMonitor;)Z

    move-result p2

    if-eqz p2, :cond_82

    goto :goto_8a

    .line 445
    :cond_82
    iget-object v1, p0, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->pckIn:Lorg/eclipse/jgit/transport/PacketLineIn;

    invoke-direct {p0, v3, v1, p1}, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->readAcknowledgments(Lorg/eclipse/jgit/transport/BasePackFetchConnection$FetchStateV2;Lorg/eclipse/jgit/transport/PacketLineIn;Lorg/eclipse/jgit/lib/ProgressMonitor;)Z

    move-result v1

    if-eqz v1, :cond_72

    .line 456
    :goto_8a
    invoke-direct {p0}, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->clearState()V

    .line 457
    iget-object v1, p0, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->pckIn:Lorg/eclipse/jgit/transport/PacketLineIn;

    invoke-virtual {v1}, Lorg/eclipse/jgit/transport/PacketLineIn;->readString()Ljava/lang/String;

    move-result-object v1

    if-eqz p2, :cond_ab

    const-string p2, "ERR "

    .line 459
    invoke-virtual {v1, p2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p2

    if-nez p2, :cond_9e

    goto :goto_ab

    .line 460
    :cond_9e
    new-instance p1, Lorg/eclipse/jgit/errors/RemoteRepositoryException;

    iget-object p2, p0, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->uri:Lorg/eclipse/jgit/transport/URIish;

    const/4 p3, 0x4

    invoke-virtual {v1, p3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p3

    invoke-direct {p1, p2, p3}, Lorg/eclipse/jgit/errors/RemoteRepositoryException;-><init>(Lorg/eclipse/jgit/transport/URIish;Ljava/lang/String;)V

    throw p1

    :cond_ab
    :goto_ab
    const-string p2, "packfile"

    .line 464
    invoke-virtual {p2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_b7

    .line 469
    invoke-direct {p0, p1, p3}, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->receivePack(Lorg/eclipse/jgit/lib/ProgressMonitor;Ljava/io/OutputStream;)V

    return-void

    .line 465
    :cond_b7
    new-instance p1, Lorg/eclipse/jgit/errors/PackProtocolException;

    .line 466
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p3

    iget-object p3, p3, Lorg/eclipse/jgit/internal/JGitText;->expectedGot:Ljava/lang/String;

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/Object;

    aput-object p2, v3, v2

    aput-object v1, v3, v0

    invoke-static {p3, v3}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    .line 465
    invoke-direct {p1, p2}, Lorg/eclipse/jgit/errors/PackProtocolException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 425
    :cond_ce
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 426
    iget-object v3, p0, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->pckState:Lorg/eclipse/jgit/transport/PacketLineOut;

    invoke-virtual {v3, v2}, Lorg/eclipse/jgit/transport/PacketLineOut;->writeString(Ljava/lang/String;)V

    goto :goto_5a
.end method

.method private enableCapabilities()Ljava/lang/String;
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/TransportException;
        }
    .end annotation

    .line 734
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 735
    iget-boolean v1, p0, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->noProgress:Z

    if-eqz v1, :cond_e

    const-string v1, "no-progress"

    .line 736
    invoke-virtual {p0, v0, v1}, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->wantCapability(Ljava/lang/StringBuilder;Ljava/lang/String;)Z

    .line 737
    :cond_e
    iget-boolean v1, p0, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->includeTags:Z

    if-eqz v1, :cond_1a

    const-string v1, "include-tag"

    .line 738
    invoke-virtual {p0, v0, v1}, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->wantCapability(Ljava/lang/StringBuilder;Ljava/lang/String;)Z

    move-result v1

    iput-boolean v1, p0, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->includeTags:Z

    .line 739
    :cond_1a
    iget-boolean v1, p0, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->allowOfsDelta:Z

    if-eqz v1, :cond_23

    const-string v1, "ofs-delta"

    .line 740
    invoke-virtual {p0, v0, v1}, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->wantCapability(Ljava/lang/StringBuilder;Ljava/lang/String;)Z

    :cond_23
    const-string v1, "multi_ack_detailed"

    .line 742
    invoke-virtual {p0, v0, v1}, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->wantCapability(Ljava/lang/StringBuilder;Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_3c

    .line 743
    sget-object v2, Lorg/eclipse/jgit/transport/GitProtocolConstants$MultiAck;->DETAILED:Lorg/eclipse/jgit/transport/GitProtocolConstants$MultiAck;

    iput-object v2, p0, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->multiAck:Lorg/eclipse/jgit/transport/GitProtocolConstants$MultiAck;

    .line 744
    iget-boolean v2, p0, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->statelessRPC:Z

    if-eqz v2, :cond_4d

    const-string v2, "no-done"

    .line 745
    invoke-virtual {p0, v0, v2}, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->wantCapability(Ljava/lang/StringBuilder;Ljava/lang/String;)Z

    move-result v2

    iput-boolean v2, p0, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->noDone:Z

    goto :goto_4d

    :cond_3c
    const-string v2, "multi_ack"

    .line 746
    invoke-virtual {p0, v0, v2}, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->wantCapability(Ljava/lang/StringBuilder;Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_49

    .line 747
    sget-object v2, Lorg/eclipse/jgit/transport/GitProtocolConstants$MultiAck;->CONTINUE:Lorg/eclipse/jgit/transport/GitProtocolConstants$MultiAck;

    iput-object v2, p0, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->multiAck:Lorg/eclipse/jgit/transport/GitProtocolConstants$MultiAck;

    goto :goto_4d

    .line 749
    :cond_49
    sget-object v2, Lorg/eclipse/jgit/transport/GitProtocolConstants$MultiAck;->OFF:Lorg/eclipse/jgit/transport/GitProtocolConstants$MultiAck;

    iput-object v2, p0, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->multiAck:Lorg/eclipse/jgit/transport/GitProtocolConstants$MultiAck;

    .line 751
    :cond_4d
    :goto_4d
    iget-boolean v2, p0, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->thinPack:Z

    if-eqz v2, :cond_59

    const-string v2, "thin-pack"

    .line 752
    invoke-virtual {p0, v0, v2}, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->wantCapability(Ljava/lang/StringBuilder;Ljava/lang/String;)Z

    move-result v2

    iput-boolean v2, p0, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->thinPack:Z

    :cond_59
    const-string v2, "side-band-64k"

    .line 753
    invoke-virtual {p0, v0, v2}, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->wantCapability(Ljava/lang/StringBuilder;Ljava/lang/String;)Z

    move-result v2

    const/4 v3, 0x1

    if-eqz v2, :cond_65

    .line 754
    iput-boolean v3, p0, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->sideband:Z

    goto :goto_6f

    :cond_65
    const-string v2, "side-band"

    .line 755
    invoke-virtual {p0, v0, v2}, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->wantCapability(Ljava/lang/StringBuilder;Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_6f

    .line 756
    iput-boolean v3, p0, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->sideband:Z

    .line 758
    :cond_6f
    :goto_6f
    iget-boolean v2, p0, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->statelessRPC:Z

    if-eqz v2, :cond_91

    iget-object v2, p0, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->multiAck:Lorg/eclipse/jgit/transport/GitProtocolConstants$MultiAck;

    sget-object v4, Lorg/eclipse/jgit/transport/GitProtocolConstants$MultiAck;->DETAILED:Lorg/eclipse/jgit/transport/GitProtocolConstants$MultiAck;

    if-ne v2, v4, :cond_7a

    goto :goto_91

    .line 763
    :cond_7a
    new-instance v0, Lorg/eclipse/jgit/errors/PackProtocolException;

    iget-object v2, p0, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->uri:Lorg/eclipse/jgit/transport/URIish;

    .line 764
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v4

    iget-object v4, v4, Lorg/eclipse/jgit/internal/JGitText;->statelessRPCRequiresOptionToBeEnabled:Ljava/lang/String;

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v5, 0x0

    aput-object v1, v3, v5

    .line 763
    invoke-static {v4, v3}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v2, v1}, Lorg/eclipse/jgit/errors/PackProtocolException;-><init>(Lorg/eclipse/jgit/transport/URIish;Ljava/lang/String;)V

    throw v0

    .line 768
    :cond_91
    :goto_91
    iget-object v1, p0, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->filterSpec:Lorg/eclipse/jgit/transport/FilterSpec;

    invoke-virtual {v1}, Lorg/eclipse/jgit/transport/FilterSpec;->isNoOp()Z

    move-result v1

    if-nez v1, :cond_b0

    const-string v1, "filter"

    invoke-virtual {p0, v0, v1}, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->wantCapability(Ljava/lang/StringBuilder;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_a2

    goto :goto_b0

    .line 769
    :cond_a2
    new-instance v0, Lorg/eclipse/jgit/errors/PackProtocolException;

    iget-object v1, p0, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->uri:Lorg/eclipse/jgit/transport/URIish;

    .line 770
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v2

    iget-object v2, v2, Lorg/eclipse/jgit/internal/JGitText;->filterRequiresCapability:Ljava/lang/String;

    .line 769
    invoke-direct {v0, v1, v2}, Lorg/eclipse/jgit/errors/PackProtocolException;-><init>(Lorg/eclipse/jgit/transport/URIish;Ljava/lang/String;)V

    throw v0

    .line 773
    :cond_b0
    :goto_b0
    invoke-virtual {p0, v0}, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->addUserAgentCapability(Ljava/lang/StringBuilder;)V

    .line 774
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private getCapabilitiesV2(Ljava/util/Set;)Ljava/util/Set;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/TransportException;
        }
    .end annotation

    .line 710
    new-instance v0, Ljava/util/LinkedHashSet;

    invoke-direct {v0}, Ljava/util/LinkedHashSet;-><init>()V

    .line 712
    iget-boolean v1, p0, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->noProgress:Z

    if-eqz v1, :cond_e

    const-string v1, "no-progress"

    .line 713
    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 715
    :cond_e
    iget-boolean v1, p0, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->includeTags:Z

    if-eqz v1, :cond_17

    const-string v1, "include-tag"

    .line 716
    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 718
    :cond_17
    iget-boolean v1, p0, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->allowOfsDelta:Z

    if-eqz v1, :cond_20

    const-string v1, "ofs-delta"

    .line 719
    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 721
    :cond_20
    iget-boolean v1, p0, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->thinPack:Z

    if-eqz v1, :cond_29

    const-string v1, "thin-pack"

    .line 722
    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 724
    :cond_29
    iget-object v1, p0, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->filterSpec:Lorg/eclipse/jgit/transport/FilterSpec;

    invoke-virtual {v1}, Lorg/eclipse/jgit/transport/FilterSpec;->isNoOp()Z

    move-result v1

    if-nez v1, :cond_48

    const-string v1, "filter"

    .line 725
    invoke-interface {p1, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3a

    goto :goto_48

    .line 726
    :cond_3a
    new-instance p1, Lorg/eclipse/jgit/errors/PackProtocolException;

    iget-object v0, p0, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->uri:Lorg/eclipse/jgit/transport/URIish;

    .line 727
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->filterRequiresCapability:Ljava/lang/String;

    .line 726
    invoke-direct {p1, v0, v1}, Lorg/eclipse/jgit/errors/PackProtocolException;-><init>(Lorg/eclipse/jgit/transport/URIish;Ljava/lang/String;)V

    throw p1

    :cond_48
    :goto_48
    return-object v0
.end method

.method private markAdvertised(Lorg/eclipse/jgit/lib/AnyObjectId;)V
    .registers 3

    .line 987
    :try_start_0
    iget-object v0, p0, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->walk:Lorg/eclipse/jgit/revwalk/RevWalk;

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/revwalk/RevWalk;->parseAny(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/revwalk/RevObject;

    move-result-object p1

    iget-object v0, p0, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->ADVERTISED:Lorg/eclipse/jgit/revwalk/RevFlag;

    invoke-virtual {p1, v0}, Lorg/eclipse/jgit/revwalk/RevObject;->add(Lorg/eclipse/jgit/revwalk/RevFlag;)V
    :try_end_b
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_b} :catch_b

    :catch_b
    return-void
.end method

.method private markCommon(Lorg/eclipse/jgit/revwalk/RevObject;Lorg/eclipse/jgit/transport/PacketLineIn$AckNackResult;Z)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    if-eqz p3, :cond_31

    .line 995
    sget-object p3, Lorg/eclipse/jgit/transport/PacketLineIn$AckNackResult;->ACK_COMMON:Lorg/eclipse/jgit/transport/PacketLineIn$AckNackResult;

    if-ne p2, p3, :cond_31

    iget-object p2, p0, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->STATE:Lorg/eclipse/jgit/revwalk/RevFlag;

    invoke-virtual {p1, p2}, Lorg/eclipse/jgit/revwalk/RevObject;->has(Lorg/eclipse/jgit/revwalk/RevFlag;)Z

    move-result p2

    if-nez p2, :cond_31

    .line 996
    iget-object p2, p0, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->pckState:Lorg/eclipse/jgit/transport/PacketLineOut;

    new-instance p3, Ljava/lang/StringBuilder;

    const-string v0, "have "

    invoke-direct {p3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lorg/eclipse/jgit/revwalk/RevObject;->name()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    const/16 v0, 0xa

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Lorg/eclipse/jgit/transport/PacketLineOut;->writeString(Ljava/lang/String;)V

    .line 997
    iget-object p2, p0, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->STATE:Lorg/eclipse/jgit/revwalk/RevFlag;

    invoke-virtual {p1, p2}, Lorg/eclipse/jgit/revwalk/RevObject;->add(Lorg/eclipse/jgit/revwalk/RevFlag;)V

    .line 999
    :cond_31
    iget-object p2, p0, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->COMMON:Lorg/eclipse/jgit/revwalk/RevFlag;

    invoke-virtual {p1, p2}, Lorg/eclipse/jgit/revwalk/RevObject;->add(Lorg/eclipse/jgit/revwalk/RevFlag;)V

    .line 1000
    instance-of p2, p1, Lorg/eclipse/jgit/revwalk/RevCommit;

    if-eqz p2, :cond_41

    .line 1001
    check-cast p1, Lorg/eclipse/jgit/revwalk/RevCommit;

    iget-object p2, p0, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->COMMON:Lorg/eclipse/jgit/revwalk/RevFlag;

    invoke-virtual {p1, p2}, Lorg/eclipse/jgit/revwalk/RevCommit;->carry(Lorg/eclipse/jgit/revwalk/RevFlag;)V

    :cond_41
    return-void
.end method

.method private markReachable(Ljava/util/Set;I)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Lorg/eclipse/jgit/lib/ObjectId;",
            ">;I)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 616
    iget-object v0, p0, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->local:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/Repository;->getRefDatabase()Lorg/eclipse/jgit/lib/RefDatabase;

    move-result-object v0

    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/RefDatabase;->getRefs()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_e
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_8e

    .line 625
    iget-object v0, p0, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->local:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/Repository;->getAdditionalHaves()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1e
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_84

    .line 628
    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_28
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-nez p1, :cond_7a

    if-lez p2, :cond_79

    .line 636
    new-instance p1, Ljava/util/Date;

    int-to-long v0, p2

    const-wide/16 v2, 0x3e8

    mul-long/2addr v0, v2

    invoke-direct {p1, v0, v1}, Ljava/util/Date;-><init>(J)V

    .line 637
    iget-object p2, p0, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->walk:Lorg/eclipse/jgit/revwalk/RevWalk;

    sget-object v0, Lorg/eclipse/jgit/revwalk/RevSort;->COMMIT_TIME_DESC:Lorg/eclipse/jgit/revwalk/RevSort;

    invoke-virtual {p2, v0}, Lorg/eclipse/jgit/revwalk/RevWalk;->sort(Lorg/eclipse/jgit/revwalk/RevSort;)V

    .line 638
    iget-object p2, p0, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->walk:Lorg/eclipse/jgit/revwalk/RevWalk;

    iget-object v0, p0, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->reachableCommits:Lorg/eclipse/jgit/revwalk/RevCommitList;

    invoke-virtual {p2, v0}, Lorg/eclipse/jgit/revwalk/RevWalk;->markStart(Ljava/util/Collection;)V

    .line 639
    iget-object p2, p0, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->walk:Lorg/eclipse/jgit/revwalk/RevWalk;

    invoke-static {p1}, Lorg/eclipse/jgit/revwalk/filter/CommitTimeRevFilter;->after(Ljava/util/Date;)Lorg/eclipse/jgit/revwalk/filter/RevFilter;

    move-result-object p1

    invoke-virtual {p2, p1}, Lorg/eclipse/jgit/revwalk/RevWalk;->setRevFilter(Lorg/eclipse/jgit/revwalk/filter/RevFilter;)V

    .line 641
    :cond_50
    :goto_50
    iget-object p1, p0, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->walk:Lorg/eclipse/jgit/revwalk/RevWalk;

    invoke-virtual {p1}, Lorg/eclipse/jgit/revwalk/RevWalk;->next()Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object p1

    if-nez p1, :cond_59

    goto :goto_79

    .line 644
    :cond_59
    iget-object p2, p0, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->ADVERTISED:Lorg/eclipse/jgit/revwalk/RevFlag;

    invoke-virtual {p1, p2}, Lorg/eclipse/jgit/revwalk/RevCommit;->has(Lorg/eclipse/jgit/revwalk/RevFlag;)Z

    move-result p2

    if-eqz p2, :cond_50

    iget-object p2, p0, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->COMMON:Lorg/eclipse/jgit/revwalk/RevFlag;

    invoke-virtual {p1, p2}, Lorg/eclipse/jgit/revwalk/RevCommit;->has(Lorg/eclipse/jgit/revwalk/RevFlag;)Z

    move-result p2

    if-nez p2, :cond_50

    .line 648
    iget-object p2, p0, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->COMMON:Lorg/eclipse/jgit/revwalk/RevFlag;

    invoke-virtual {p1, p2}, Lorg/eclipse/jgit/revwalk/RevCommit;->add(Lorg/eclipse/jgit/revwalk/RevFlag;)V

    .line 649
    iget-object p2, p0, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->COMMON:Lorg/eclipse/jgit/revwalk/RevFlag;

    invoke-virtual {p1, p2}, Lorg/eclipse/jgit/revwalk/RevCommit;->carry(Lorg/eclipse/jgit/revwalk/RevFlag;)V

    .line 650
    iget-object p2, p0, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->reachableCommits:Lorg/eclipse/jgit/revwalk/RevCommitList;

    invoke-virtual {p2, p1}, Lorg/eclipse/jgit/revwalk/RevCommitList;->add(Ljava/lang/Object;)Z

    goto :goto_50

    :cond_79
    :goto_79
    return-void

    .line 628
    :cond_7a
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/eclipse/jgit/lib/ObjectId;

    .line 629
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->parseReachable(Lorg/eclipse/jgit/lib/ObjectId;)V

    goto :goto_28

    .line 625
    :cond_84
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/lib/ObjectId;

    .line 626
    invoke-direct {p0, v0}, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->parseReachable(Lorg/eclipse/jgit/lib/ObjectId;)V

    goto :goto_1e

    .line 616
    :cond_8e
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/eclipse/jgit/lib/Ref;

    .line 617
    invoke-interface {v1}, Lorg/eclipse/jgit/lib/Ref;->getPeeledObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v2

    if-nez v2, :cond_9e

    .line 619
    invoke-interface {v1}, Lorg/eclipse/jgit/lib/Ref;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v2

    :cond_9e
    if-nez v2, :cond_a2

    goto/16 :goto_e

    .line 622
    :cond_a2
    invoke-direct {p0, v2}, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->parseReachable(Lorg/eclipse/jgit/lib/ObjectId;)V

    goto/16 :goto_e
.end method

.method private markRefsAdvertised()V
    .registers 4

    .line 978
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->getRefs()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_8
    :goto_8
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_f

    return-void

    :cond_f
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/eclipse/jgit/lib/Ref;

    .line 979
    invoke-interface {v1}, Lorg/eclipse/jgit/lib/Ref;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v2

    invoke-direct {p0, v2}, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->markAdvertised(Lorg/eclipse/jgit/lib/AnyObjectId;)V

    .line 980
    invoke-interface {v1}, Lorg/eclipse/jgit/lib/Ref;->getPeeledObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v2

    if-eqz v2, :cond_8

    .line 981
    invoke-interface {v1}, Lorg/eclipse/jgit/lib/Ref;->getPeeledObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v1

    invoke-direct {p0, v1}, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->markAdvertised(Lorg/eclipse/jgit/lib/AnyObjectId;)V

    goto :goto_8
.end method

.method private maxTimeWanted(Ljava/util/Collection;)I
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "Lorg/eclipse/jgit/lib/Ref;",
            ">;)I"
        }
    .end annotation

    .line 599
    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p1

    const/4 v0, 0x0

    :catch_5
    :cond_5
    :goto_5
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_c

    return v0

    :cond_c
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/eclipse/jgit/lib/Ref;

    .line 601
    :try_start_12
    iget-object v2, p0, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->walk:Lorg/eclipse/jgit/revwalk/RevWalk;

    invoke-interface {v1}, Lorg/eclipse/jgit/lib/Ref;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v1

    invoke-virtual {v2, v1}, Lorg/eclipse/jgit/revwalk/RevWalk;->parseAny(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/revwalk/RevObject;

    move-result-object v1

    .line 602
    instance-of v2, v1, Lorg/eclipse/jgit/revwalk/RevCommit;

    if-eqz v2, :cond_5

    .line 603
    check-cast v1, Lorg/eclipse/jgit/revwalk/RevCommit;

    invoke-virtual {v1}, Lorg/eclipse/jgit/revwalk/RevCommit;->getCommitTime()I

    move-result v1
    :try_end_26
    .catch Ljava/io/IOException; {:try_start_12 .. :try_end_26} :catch_5

    if-ge v0, v1, :cond_5

    move v0, v1

    goto :goto_5
.end method

.method private negotiate(Lorg/eclipse/jgit/lib/ProgressMonitor;)V
    .registers 18
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/eclipse/jgit/transport/BasePackFetchConnection$CancelledException;
        }
    .end annotation

    move-object/from16 v0, p0

    .line 779
    new-instance v1, Lorg/eclipse/jgit/lib/MutableObjectId;

    invoke-direct {v1}, Lorg/eclipse/jgit/lib/MutableObjectId;-><init>()V

    .line 787
    iget-boolean v2, v0, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->statelessRPC:Z

    const/4 v3, 0x0

    if-eqz v2, :cond_13

    .line 788
    iget-object v2, v0, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->state:Lorg/eclipse/jgit/util/TemporaryBuffer$Heap;

    iget-object v4, v0, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->out:Ljava/io/OutputStream;

    invoke-virtual {v2, v4, v3}, Lorg/eclipse/jgit/util/TemporaryBuffer$Heap;->writeTo(Ljava/io/OutputStream;Lorg/eclipse/jgit/lib/ProgressMonitor;)V

    .line 791
    :cond_13
    invoke-direct/range {p0 .. p0}, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->negotiateBegin()V

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    .line 793
    :goto_1c
    iget-object v10, v0, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->walk:Lorg/eclipse/jgit/revwalk/RevWalk;

    invoke-virtual {v10}, Lorg/eclipse/jgit/revwalk/RevWalk;->next()Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object v10

    const/4 v11, 0x5

    const/4 v12, 0x4

    const/4 v13, 0x3

    const/4 v14, 0x2

    if-nez v10, :cond_2b

    :cond_28
    :goto_28
    move v2, v6

    goto/16 :goto_de

    .line 798
    :cond_2b
    invoke-virtual {v10}, Lorg/eclipse/jgit/revwalk/RevCommit;->getId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v10

    .line 799
    iget-object v15, v0, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->pckOut:Lorg/eclipse/jgit/transport/PacketLineOut;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "have "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v10}, Lorg/eclipse/jgit/lib/ObjectId;->name()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "\n"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v15, v2}, Lorg/eclipse/jgit/transport/PacketLineOut;->writeString(Ljava/lang/String;)V

    const/4 v2, 0x1

    add-int/2addr v4, v2

    add-int/2addr v5, v2

    and-int/lit8 v3, v4, 0x1f

    if-eqz v3, :cond_56

    :cond_54
    :goto_54
    const/4 v3, 0x0

    goto :goto_1c

    .line 811
    :cond_56
    invoke-interface/range {p1 .. p1}, Lorg/eclipse/jgit/lib/ProgressMonitor;->isCancelled()Z

    move-result v3

    if-nez v3, :cond_13c

    .line 815
    iget-object v3, v0, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->pckOut:Lorg/eclipse/jgit/transport/PacketLineOut;

    invoke-virtual {v3}, Lorg/eclipse/jgit/transport/PacketLineOut;->end()V

    add-int/lit8 v6, v6, 0x1

    const/16 v3, 0x20

    if-ne v4, v3, :cond_6c

    .line 818
    iget-boolean v3, v0, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->statelessRPC:Z

    if-nez v3, :cond_6c

    goto :goto_54

    .line 828
    :cond_6c
    :goto_6c
    iget-object v3, v0, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->pckIn:Lorg/eclipse/jgit/transport/PacketLineIn;

    invoke-virtual {v3, v1}, Lorg/eclipse/jgit/transport/PacketLineIn;->readACK(Lorg/eclipse/jgit/lib/MutableObjectId;)Lorg/eclipse/jgit/transport/PacketLineIn$AckNackResult;

    move-result-object v3

    .line 829
    invoke-static {}, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->$SWITCH_TABLE$org$eclipse$jgit$transport$PacketLineIn$AckNackResult()[I

    move-result-object v10

    invoke-virtual {v3}, Lorg/eclipse/jgit/transport/PacketLineIn$AckNackResult;->ordinal()I

    move-result v15

    aget v10, v10, v15

    if-eq v10, v2, :cond_bd

    if-eq v10, v14, :cond_aa

    if-eq v10, v13, :cond_87

    if-eq v10, v12, :cond_87

    if-eq v10, v11, :cond_87

    goto :goto_9c

    .line 858
    :cond_87
    iget-object v5, v0, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->walk:Lorg/eclipse/jgit/revwalk/RevWalk;

    invoke-virtual {v5, v1}, Lorg/eclipse/jgit/revwalk/RevWalk;->parseAny(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/revwalk/RevObject;

    move-result-object v5

    iget-boolean v8, v0, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->statelessRPC:Z

    invoke-direct {v0, v5, v3, v8}, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->markCommon(Lorg/eclipse/jgit/revwalk/RevObject;Lorg/eclipse/jgit/transport/PacketLineIn$AckNackResult;Z)V

    .line 862
    sget-object v5, Lorg/eclipse/jgit/transport/PacketLineIn$AckNackResult;->ACK_READY:Lorg/eclipse/jgit/transport/PacketLineIn$AckNackResult;

    if-ne v3, v5, :cond_99

    move v7, v2

    move v8, v7

    goto :goto_9a

    :cond_99
    move v8, v2

    :goto_9a
    move v9, v8

    const/4 v5, 0x0

    .line 868
    :goto_9c
    invoke-interface/range {p1 .. p1}, Lorg/eclipse/jgit/lib/ProgressMonitor;->isCancelled()Z

    move-result v3

    if-nez v3, :cond_a3

    goto :goto_6c

    .line 869
    :cond_a3
    new-instance v1, Lorg/eclipse/jgit/transport/BasePackFetchConnection$CancelledException;

    const/4 v3, 0x0

    invoke-direct {v1, v3}, Lorg/eclipse/jgit/transport/BasePackFetchConnection$CancelledException;-><init>(Lorg/eclipse/jgit/transport/BasePackFetchConnection$CancelledException;)V

    throw v1

    :cond_aa
    const/4 v3, 0x0

    .line 842
    sget-object v4, Lorg/eclipse/jgit/transport/GitProtocolConstants$MultiAck;->OFF:Lorg/eclipse/jgit/transport/GitProtocolConstants$MultiAck;

    iput-object v4, v0, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->multiAck:Lorg/eclipse/jgit/transport/GitProtocolConstants$MultiAck;

    .line 845
    iget-boolean v4, v0, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->statelessRPC:Z

    if-eqz v4, :cond_ba

    .line 846
    iget-object v4, v0, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->state:Lorg/eclipse/jgit/util/TemporaryBuffer$Heap;

    iget-object v5, v0, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->out:Ljava/io/OutputStream;

    invoke-virtual {v4, v5, v3}, Lorg/eclipse/jgit/util/TemporaryBuffer$Heap;->writeTo(Ljava/io/OutputStream;Lorg/eclipse/jgit/lib/ProgressMonitor;)V

    :cond_ba
    move v9, v2

    const/4 v2, 0x0

    goto :goto_de

    :cond_bd
    add-int/lit8 v6, v6, -0x1

    .line 873
    iget-boolean v2, v0, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->noDone:Z

    if-eqz v2, :cond_c6

    if-eqz v7, :cond_c6

    goto :goto_dc

    .line 876
    :cond_c6
    iget-boolean v2, v0, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->statelessRPC:Z

    if-eqz v2, :cond_d2

    .line 877
    iget-object v2, v0, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->state:Lorg/eclipse/jgit/util/TemporaryBuffer$Heap;

    iget-object v3, v0, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->out:Ljava/io/OutputStream;

    const/4 v10, 0x0

    invoke-virtual {v2, v3, v10}, Lorg/eclipse/jgit/util/TemporaryBuffer$Heap;->writeTo(Ljava/io/OutputStream;Lorg/eclipse/jgit/lib/ProgressMonitor;)V

    :cond_d2
    if-eqz v8, :cond_d8

    const/16 v2, 0x100

    if-gt v5, v2, :cond_28

    .line 881
    :cond_d8
    iget v2, v0, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->maxHaves:I

    if-lt v4, v2, :cond_54

    :goto_dc
    goto/16 :goto_28

    .line 893
    :goto_de
    invoke-interface/range {p1 .. p1}, Lorg/eclipse/jgit/lib/ProgressMonitor;->isCancelled()Z

    move-result v3

    if-nez v3, :cond_135

    if-eqz v7, :cond_ea

    .line 897
    iget-boolean v3, v0, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->noDone:Z

    if-nez v3, :cond_f6

    .line 902
    :cond_ea
    iget-object v3, v0, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->pckOut:Lorg/eclipse/jgit/transport/PacketLineOut;

    const-string v4, "done\n"

    invoke-virtual {v3, v4}, Lorg/eclipse/jgit/transport/PacketLineOut;->writeString(Ljava/lang/String;)V

    .line 903
    iget-object v3, v0, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->pckOut:Lorg/eclipse/jgit/transport/PacketLineOut;

    invoke-virtual {v3}, Lorg/eclipse/jgit/transport/PacketLineOut;->flush()V

    :cond_f6
    if-nez v9, :cond_fe

    .line 911
    sget-object v3, Lorg/eclipse/jgit/transport/GitProtocolConstants$MultiAck;->OFF:Lorg/eclipse/jgit/transport/GitProtocolConstants$MultiAck;

    iput-object v3, v0, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->multiAck:Lorg/eclipse/jgit/transport/GitProtocolConstants$MultiAck;

    add-int/lit8 v2, v2, 0x1

    :cond_fe
    :goto_fe
    if-gtz v2, :cond_107

    .line 915
    iget-object v3, v0, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->multiAck:Lorg/eclipse/jgit/transport/GitProtocolConstants$MultiAck;

    sget-object v4, Lorg/eclipse/jgit/transport/GitProtocolConstants$MultiAck;->OFF:Lorg/eclipse/jgit/transport/GitProtocolConstants$MultiAck;

    if-ne v3, v4, :cond_107

    goto :goto_134

    .line 916
    :cond_107
    iget-object v3, v0, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->pckIn:Lorg/eclipse/jgit/transport/PacketLineIn;

    invoke-virtual {v3, v1}, Lorg/eclipse/jgit/transport/PacketLineIn;->readACK(Lorg/eclipse/jgit/lib/MutableObjectId;)Lorg/eclipse/jgit/transport/PacketLineIn$AckNackResult;

    move-result-object v3

    add-int/lit8 v2, v2, -0x1

    .line 918
    invoke-static {}, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->$SWITCH_TABLE$org$eclipse$jgit$transport$PacketLineIn$AckNackResult()[I

    move-result-object v4

    invoke-virtual {v3}, Lorg/eclipse/jgit/transport/PacketLineIn$AckNackResult;->ordinal()I

    move-result v3

    aget v3, v4, v3

    if-eq v3, v14, :cond_134

    if-eq v3, v13, :cond_122

    if-eq v3, v12, :cond_122

    if-eq v3, v11, :cond_122

    goto :goto_126

    .line 936
    :cond_122
    sget-object v3, Lorg/eclipse/jgit/transport/GitProtocolConstants$MultiAck;->CONTINUE:Lorg/eclipse/jgit/transport/GitProtocolConstants$MultiAck;

    iput-object v3, v0, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->multiAck:Lorg/eclipse/jgit/transport/GitProtocolConstants$MultiAck;

    .line 940
    :goto_126
    invoke-interface/range {p1 .. p1}, Lorg/eclipse/jgit/lib/ProgressMonitor;->isCancelled()Z

    move-result v3

    if-nez v3, :cond_12d

    goto :goto_fe

    .line 941
    :cond_12d
    new-instance v1, Lorg/eclipse/jgit/transport/BasePackFetchConnection$CancelledException;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Lorg/eclipse/jgit/transport/BasePackFetchConnection$CancelledException;-><init>(Lorg/eclipse/jgit/transport/BasePackFetchConnection$CancelledException;)V

    throw v1

    :cond_134
    :goto_134
    return-void

    :cond_135
    const/4 v2, 0x0

    .line 894
    new-instance v1, Lorg/eclipse/jgit/transport/BasePackFetchConnection$CancelledException;

    invoke-direct {v1, v2}, Lorg/eclipse/jgit/transport/BasePackFetchConnection$CancelledException;-><init>(Lorg/eclipse/jgit/transport/BasePackFetchConnection$CancelledException;)V

    throw v1

    :cond_13c
    const/4 v2, 0x0

    .line 812
    new-instance v1, Lorg/eclipse/jgit/transport/BasePackFetchConnection$CancelledException;

    invoke-direct {v1, v2}, Lorg/eclipse/jgit/transport/BasePackFetchConnection$CancelledException;-><init>(Lorg/eclipse/jgit/transport/BasePackFetchConnection$CancelledException;)V

    throw v1
.end method

.method private negotiateBegin()V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 947
    iget-object v0, p0, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->walk:Lorg/eclipse/jgit/revwalk/RevWalk;

    const/4 v1, 0x2

    new-array v1, v1, [Lorg/eclipse/jgit/revwalk/RevFlag;

    const/4 v2, 0x0

    iget-object v3, p0, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->REACHABLE:Lorg/eclipse/jgit/revwalk/RevFlag;

    aput-object v3, v1, v2

    const/4 v2, 0x1

    iget-object v3, p0, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->ADVERTISED:Lorg/eclipse/jgit/revwalk/RevFlag;

    aput-object v3, v1, v2

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/revwalk/RevWalk;->resetRetain([Lorg/eclipse/jgit/revwalk/RevFlag;)V

    .line 948
    iget-object v0, p0, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->walk:Lorg/eclipse/jgit/revwalk/RevWalk;

    iget-object v1, p0, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->reachableCommits:Lorg/eclipse/jgit/revwalk/RevCommitList;

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/revwalk/RevWalk;->markStart(Ljava/util/Collection;)V

    .line 949
    iget-object v0, p0, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->walk:Lorg/eclipse/jgit/revwalk/RevWalk;

    sget-object v1, Lorg/eclipse/jgit/revwalk/RevSort;->COMMIT_TIME_DESC:Lorg/eclipse/jgit/revwalk/RevSort;

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/revwalk/RevWalk;->sort(Lorg/eclipse/jgit/revwalk/RevSort;)V

    .line 950
    iget-object v0, p0, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->walk:Lorg/eclipse/jgit/revwalk/RevWalk;

    new-instance v1, Lorg/eclipse/jgit/transport/BasePackFetchConnection$1;

    invoke-direct {v1, p0}, Lorg/eclipse/jgit/transport/BasePackFetchConnection$1;-><init>(Lorg/eclipse/jgit/transport/BasePackFetchConnection;)V

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/revwalk/RevWalk;->setRevFilter(Lorg/eclipse/jgit/revwalk/filter/RevFilter;)V

    return-void
.end method

.method private parseReachable(Lorg/eclipse/jgit/lib/ObjectId;)V
    .registers 3

    .line 658
    :try_start_0
    iget-object v0, p0, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->walk:Lorg/eclipse/jgit/revwalk/RevWalk;

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/revwalk/RevWalk;->parseCommit(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object p1

    .line 659
    iget-object v0, p0, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->REACHABLE:Lorg/eclipse/jgit/revwalk/RevFlag;

    invoke-virtual {p1, v0}, Lorg/eclipse/jgit/revwalk/RevCommit;->has(Lorg/eclipse/jgit/revwalk/RevFlag;)Z

    move-result v0

    if-nez v0, :cond_18

    .line 660
    iget-object v0, p0, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->REACHABLE:Lorg/eclipse/jgit/revwalk/RevFlag;

    invoke-virtual {p1, v0}, Lorg/eclipse/jgit/revwalk/RevCommit;->add(Lorg/eclipse/jgit/revwalk/RevFlag;)V

    .line 661
    iget-object v0, p0, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->reachableCommits:Lorg/eclipse/jgit/revwalk/RevCommitList;

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/revwalk/RevCommitList;->add(Ljava/lang/Object;)Z
    :try_end_18
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_18} :catch_18

    :catch_18
    :cond_18
    return-void
.end method

.method private readAcknowledgments(Lorg/eclipse/jgit/transport/BasePackFetchConnection$FetchStateV2;Lorg/eclipse/jgit/transport/PacketLineIn;Lorg/eclipse/jgit/lib/ProgressMonitor;)Z
    .registers 16
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/eclipse/jgit/transport/BasePackFetchConnection$CancelledException;
        }
    .end annotation

    .line 542
    invoke-virtual {p2}, Lorg/eclipse/jgit/transport/PacketLineIn;->readString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "acknowledgments"

    .line 543
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    const/4 v3, 0x2

    const/4 v4, 0x0

    const/4 v5, 0x1

    if-eqz v2, :cond_a4

    .line 548
    new-instance v0, Lorg/eclipse/jgit/lib/MutableObjectId;

    invoke-direct {v0}, Lorg/eclipse/jgit/lib/MutableObjectId;-><init>()V

    .line 549
    invoke-virtual {p2}, Lorg/eclipse/jgit/transport/PacketLineIn;->readString()Ljava/lang/String;

    move-result-object v1

    const-wide/16 v6, 0x0

    move v2, v4

    move-wide v8, v6

    .line 552
    :goto_1c
    invoke-static {v1}, Lorg/eclipse/jgit/transport/PacketLineIn;->isEnd(Ljava/lang/String;)Z

    move-result v10

    if-nez v10, :cond_64

    invoke-static {v1}, Lorg/eclipse/jgit/transport/PacketLineIn;->isDelimiter(Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_29

    goto :goto_64

    .line 553
    :cond_29
    invoke-static {v1, v0}, Lorg/eclipse/jgit/transport/PacketLineIn;->parseACKv2(Ljava/lang/String;Lorg/eclipse/jgit/lib/MutableObjectId;)Lorg/eclipse/jgit/transport/PacketLineIn$AckNackResult;

    move-result-object v1

    if-nez v2, :cond_46

    .line 558
    sget-object v10, Lorg/eclipse/jgit/transport/PacketLineIn$AckNackResult;->ACK_COMMON:Lorg/eclipse/jgit/transport/PacketLineIn$AckNackResult;

    if-ne v1, v10, :cond_41

    .line 560
    iget-object v10, p0, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->walk:Lorg/eclipse/jgit/revwalk/RevWalk;

    invoke-virtual {v10, v0}, Lorg/eclipse/jgit/revwalk/RevWalk;->parseAny(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/revwalk/RevObject;

    move-result-object v10

    invoke-direct {p0, v10, v1, v5}, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->markCommon(Lorg/eclipse/jgit/revwalk/RevObject;Lorg/eclipse/jgit/transport/PacketLineIn$AckNackResult;Z)V

    .line 561
    iput-wide v6, p1, Lorg/eclipse/jgit/transport/BasePackFetchConnection$FetchStateV2;->havesWithoutAck:J

    .line 562
    iput-boolean v5, p1, Lorg/eclipse/jgit/transport/BasePackFetchConnection$FetchStateV2;->hadAcks:Z

    goto :goto_46

    .line 563
    :cond_41
    sget-object v10, Lorg/eclipse/jgit/transport/PacketLineIn$AckNackResult;->ACK_READY:Lorg/eclipse/jgit/transport/PacketLineIn$AckNackResult;

    if-ne v1, v10, :cond_46

    move v2, v5

    :cond_46
    :goto_46
    const-wide/16 v10, 0x1

    add-long/2addr v8, v10

    const-wide/16 v10, 0xa

    .line 568
    rem-long v10, v8, v10

    cmp-long v1, v10, v6

    if-nez v1, :cond_5f

    invoke-interface {p3}, Lorg/eclipse/jgit/lib/ProgressMonitor;->isCancelled()Z

    move-result v1

    if-nez v1, :cond_58

    goto :goto_5f

    .line 569
    :cond_58
    new-instance p1, Lorg/eclipse/jgit/transport/BasePackFetchConnection$CancelledException;

    const/4 p2, 0x0

    invoke-direct {p1, p2}, Lorg/eclipse/jgit/transport/BasePackFetchConnection$CancelledException;-><init>(Lorg/eclipse/jgit/transport/BasePackFetchConnection$CancelledException;)V

    throw p1

    .line 571
    :cond_5f
    :goto_5f
    invoke-virtual {p2}, Lorg/eclipse/jgit/transport/PacketLineIn;->readString()Ljava/lang/String;

    move-result-object v1

    goto :goto_1c

    :cond_64
    :goto_64
    if-eqz v2, :cond_85

    .line 574
    invoke-static {v1}, Lorg/eclipse/jgit/transport/PacketLineIn;->isDelimiter(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_6d

    goto :goto_8b

    .line 575
    :cond_6d
    new-instance p1, Lorg/eclipse/jgit/errors/PackProtocolException;

    .line 576
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p2

    iget-object p2, p2, Lorg/eclipse/jgit/internal/JGitText;->expectedGot:Ljava/lang/String;

    new-array p3, v3, [Ljava/lang/Object;

    const-string v0, "0001"

    aput-object v0, p3, v4

    aput-object v1, p3, v5

    invoke-static {p2, p3}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    .line 575
    invoke-direct {p1, p2}, Lorg/eclipse/jgit/errors/PackProtocolException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 578
    :cond_85
    invoke-static {v1}, Lorg/eclipse/jgit/transport/PacketLineIn;->isEnd(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_8c

    :goto_8b
    return v2

    .line 579
    :cond_8c
    new-instance p1, Lorg/eclipse/jgit/errors/PackProtocolException;

    .line 580
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p2

    iget-object p2, p2, Lorg/eclipse/jgit/internal/JGitText;->expectedGot:Ljava/lang/String;

    new-array p3, v3, [Ljava/lang/Object;

    const-string v0, "0000"

    aput-object v0, p3, v4

    aput-object v1, p3, v5

    invoke-static {p2, p3}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    .line 579
    invoke-direct {p1, p2}, Lorg/eclipse/jgit/errors/PackProtocolException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 544
    :cond_a4
    new-instance p1, Lorg/eclipse/jgit/errors/PackProtocolException;

    .line 545
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p2

    iget-object p2, p2, Lorg/eclipse/jgit/internal/JGitText;->expectedGot:Ljava/lang/String;

    new-array p3, v3, [Ljava/lang/Object;

    aput-object v1, p3, v4

    aput-object v0, p3, v5

    .line 544
    invoke-static {p2, p3}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Lorg/eclipse/jgit/errors/PackProtocolException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private receivePack(Lorg/eclipse/jgit/lib/ProgressMonitor;Ljava/io/OutputStream;)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1006
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->onReceivePack()V

    .line 1007
    iget-object v0, p0, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->in:Ljava/io/InputStream;

    .line 1008
    iget-boolean v1, p0, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->sideband:Z

    if-eqz v1, :cond_13

    .line 1009
    new-instance v1, Lorg/eclipse/jgit/transport/SideBandInputStream;

    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->getMessageWriter()Ljava/io/Writer;

    move-result-object v2

    invoke-direct {v1, v0, p1, v2, p2}, Lorg/eclipse/jgit/transport/SideBandInputStream;-><init>(Ljava/io/InputStream;Lorg/eclipse/jgit/lib/ProgressMonitor;Ljava/io/Writer;Ljava/io/OutputStream;)V

    move-object v0, v1

    :cond_13
    const/4 p2, 0x0

    .line 1012
    :try_start_14
    iget-object v1, p0, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->local:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/Repository;->newObjectInserter()Lorg/eclipse/jgit/lib/ObjectInserter;

    move-result-object v1
    :try_end_1a
    .catchall {:try_start_14 .. :try_end_1a} :catchall_48

    .line 1013
    :try_start_1a
    invoke-virtual {v1, v0}, Lorg/eclipse/jgit/lib/ObjectInserter;->newPackParser(Ljava/io/InputStream;)Lorg/eclipse/jgit/transport/PackParser;

    move-result-object v0

    .line 1014
    iget-boolean v2, p0, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->thinPack:Z

    invoke-virtual {v0, v2}, Lorg/eclipse/jgit/transport/PackParser;->setAllowThin(Z)V

    .line 1015
    iget-object v2, p0, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->transport:Lorg/eclipse/jgit/transport/Transport;

    invoke-virtual {v2}, Lorg/eclipse/jgit/transport/Transport;->getObjectChecker()Lorg/eclipse/jgit/lib/ObjectChecker;

    move-result-object v2

    invoke-virtual {v0, v2}, Lorg/eclipse/jgit/transport/PackParser;->setObjectChecker(Lorg/eclipse/jgit/lib/ObjectChecker;)V

    .line 1016
    iget-object v2, p0, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->lockMessage:Ljava/lang/String;

    invoke-virtual {v0, v2}, Lorg/eclipse/jgit/transport/PackParser;->setLockMessage(Ljava/lang/String;)V

    .line 1017
    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/transport/PackParser;->parse(Lorg/eclipse/jgit/lib/ProgressMonitor;)Lorg/eclipse/jgit/internal/storage/file/PackLock;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->packLock:Lorg/eclipse/jgit/internal/storage/file/PackLock;

    .line 1018
    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/ObjectInserter;->flush()V
    :try_end_3a
    .catchall {:try_start_1a .. :try_end_3a} :catchall_40

    if-eqz v1, :cond_3f

    .line 1019
    :try_start_3c
    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/ObjectInserter;->close()V

    :cond_3f
    return-void

    :catchall_40
    move-exception p1

    move-object p2, p1

    if-eqz v1, :cond_47

    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/ObjectInserter;->close()V

    :cond_47
    throw p2
    :try_end_48
    .catchall {:try_start_3c .. :try_end_48} :catchall_48

    :catchall_48
    move-exception p1

    if-eqz p2, :cond_51

    if-eq p2, p1, :cond_50

    invoke-virtual {p2, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_50
    move-object p1, p2

    :cond_51
    throw p1
.end method

.method private sendNextHaveBatch(Lorg/eclipse/jgit/transport/BasePackFetchConnection$FetchStateV2;Lorg/eclipse/jgit/transport/PacketLineOut;Lorg/eclipse/jgit/lib/ProgressMonitor;)Z
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/eclipse/jgit/transport/BasePackFetchConnection$CancelledException;
        }
    .end annotation

    const-wide/16 v0, 0x0

    move-wide v2, v0

    .line 493
    :cond_3
    :goto_3
    iget-wide v4, p1, Lorg/eclipse/jgit/transport/BasePackFetchConnection$FetchStateV2;->havesToSend:J

    cmp-long v4, v2, v4

    if-ltz v4, :cond_a

    goto :goto_12

    .line 494
    :cond_a
    iget-object v4, p0, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->walk:Lorg/eclipse/jgit/revwalk/RevWalk;

    invoke-virtual {v4}, Lorg/eclipse/jgit/revwalk/RevWalk;->next()Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object v4

    if-nez v4, :cond_4a

    .line 504
    :goto_12
    iget-wide v4, p1, Lorg/eclipse/jgit/transport/BasePackFetchConnection$FetchStateV2;->havesTotal:J

    add-long/2addr v4, v2

    iput-wide v4, p1, Lorg/eclipse/jgit/transport/BasePackFetchConnection$FetchStateV2;->havesTotal:J

    cmp-long p3, v2, v0

    if-eqz p3, :cond_40

    .line 506
    iget-boolean p3, p1, Lorg/eclipse/jgit/transport/BasePackFetchConnection$FetchStateV2;->hadAcks:Z

    if-eqz p3, :cond_27

    .line 507
    iget-wide v0, p1, Lorg/eclipse/jgit/transport/BasePackFetchConnection$FetchStateV2;->havesWithoutAck:J

    const-wide/16 v4, 0x100

    cmp-long p3, v0, v4

    if-gtz p3, :cond_40

    .line 508
    :cond_27
    iget-wide v0, p1, Lorg/eclipse/jgit/transport/BasePackFetchConnection$FetchStateV2;->havesTotal:J

    iget p3, p0, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->maxHaves:I

    int-to-long v4, p3

    cmp-long p3, v0, v4

    if-lez p3, :cond_31

    goto :goto_40

    .line 516
    :cond_31
    iget-wide v0, p1, Lorg/eclipse/jgit/transport/BasePackFetchConnection$FetchStateV2;->havesWithoutAck:J

    add-long/2addr v0, v2

    iput-wide v0, p1, Lorg/eclipse/jgit/transport/BasePackFetchConnection$FetchStateV2;->havesWithoutAck:J

    .line 517
    invoke-virtual {p2}, Lorg/eclipse/jgit/transport/PacketLineOut;->end()V

    .line 518
    iget-boolean p2, p0, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->statelessRPC:Z

    invoke-virtual {p1, p2}, Lorg/eclipse/jgit/transport/BasePackFetchConnection$FetchStateV2;->incHavesToSend(Z)V

    const/4 p1, 0x0

    return p1

    :cond_40
    :goto_40
    const-string p1, "done\n"

    .line 509
    invoke-virtual {p2, p1}, Lorg/eclipse/jgit/transport/PacketLineOut;->writeString(Ljava/lang/String;)V

    .line 510
    invoke-virtual {p2}, Lorg/eclipse/jgit/transport/PacketLineOut;->end()V

    const/4 p1, 0x1

    return p1

    .line 498
    :cond_4a
    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "have "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4}, Lorg/eclipse/jgit/revwalk/RevCommit;->getId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v4

    invoke-virtual {v4}, Lorg/eclipse/jgit/lib/ObjectId;->name()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const/16 v5, 0xa

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p2, v4}, Lorg/eclipse/jgit/transport/PacketLineOut;->writeString(Ljava/lang/String;)V

    const-wide/16 v4, 0x1

    add-long/2addr v2, v4

    const-wide/16 v4, 0xa

    .line 500
    rem-long v4, v2, v4

    cmp-long v4, v4, v0

    if-nez v4, :cond_3

    invoke-interface {p3}, Lorg/eclipse/jgit/lib/ProgressMonitor;->isCancelled()Z

    move-result v4

    if-nez v4, :cond_7c

    goto :goto_3

    .line 501
    :cond_7c
    new-instance p1, Lorg/eclipse/jgit/transport/BasePackFetchConnection$CancelledException;

    const/4 p2, 0x0

    invoke-direct {p1, p2}, Lorg/eclipse/jgit/transport/BasePackFetchConnection$CancelledException;-><init>(Lorg/eclipse/jgit/transport/BasePackFetchConnection$CancelledException;)V

    throw p1
.end method

.method private sendWants(Ljava/util/Collection;Lorg/eclipse/jgit/transport/PacketLineOut;)Z
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "Lorg/eclipse/jgit/lib/Ref;",
            ">;",
            "Lorg/eclipse/jgit/transport/PacketLineOut;",
            ")Z"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 671
    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p1

    const/4 v0, 0x1

    move v1, v0

    :goto_6
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    const/4 v3, 0x0

    if-nez v2, :cond_22

    if-eqz v1, :cond_10

    return v3

    .line 702
    :cond_10
    iget-object p1, p0, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->filterSpec:Lorg/eclipse/jgit/transport/FilterSpec;

    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/FilterSpec;->isNoOp()Z

    move-result p1

    if-nez p1, :cond_21

    .line 703
    iget-object p1, p0, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->filterSpec:Lorg/eclipse/jgit/transport/FilterSpec;

    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/FilterSpec;->filterLine()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Lorg/eclipse/jgit/transport/PacketLineOut;->writeString(Ljava/lang/String;)V

    :cond_21
    return v0

    .line 671
    :cond_22
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/eclipse/jgit/lib/Ref;

    .line 672
    invoke-interface {v2}, Lorg/eclipse/jgit/lib/Ref;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v2

    if-nez v2, :cond_2f

    goto :goto_6

    .line 677
    :cond_2f
    :try_start_2f
    iget-object v4, p0, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->walk:Lorg/eclipse/jgit/revwalk/RevWalk;

    invoke-virtual {v4, v2}, Lorg/eclipse/jgit/revwalk/RevWalk;->parseAny(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/revwalk/RevObject;

    move-result-object v4

    iget-object v5, p0, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->REACHABLE:Lorg/eclipse/jgit/revwalk/RevFlag;

    invoke-virtual {v4, v5}, Lorg/eclipse/jgit/revwalk/RevObject;->has(Lorg/eclipse/jgit/revwalk/RevFlag;)Z

    move-result v4
    :try_end_3b
    .catch Ljava/io/IOException; {:try_start_2f .. :try_end_3b} :catch_3e

    if-eqz v4, :cond_3e

    goto :goto_6

    .line 688
    :catch_3e
    :cond_3e
    new-instance v4, Ljava/lang/StringBuilder;

    const/16 v5, 0x2e

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(I)V

    const-string v5, "want "

    .line 689
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 690
    invoke-virtual {v2}, Lorg/eclipse/jgit/lib/ObjectId;->name()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz v1, :cond_66

    .line 691
    sget-object v1, Lorg/eclipse/jgit/transport/TransferConfig$ProtocolVersion;->V0:Lorg/eclipse/jgit/transport/TransferConfig$ProtocolVersion;

    .line 692
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->getProtocolVersion()Lorg/eclipse/jgit/transport/TransferConfig$ProtocolVersion;

    move-result-object v2

    invoke-virtual {v1, v2}, Lorg/eclipse/jgit/transport/TransferConfig$ProtocolVersion;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_66

    .line 693
    invoke-direct {p0}, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->enableCapabilities()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_66
    const/16 v1, 0xa

    .line 696
    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 697
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Lorg/eclipse/jgit/transport/PacketLineOut;->writeString(Ljava/lang/String;)V

    move v1, v3

    goto :goto_6
.end method


# virtual methods
.method public close()V
    .registers 2

    .line 588
    iget-object v0, p0, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->walk:Lorg/eclipse/jgit/revwalk/RevWalk;

    if-eqz v0, :cond_7

    .line 589
    invoke-virtual {v0}, Lorg/eclipse/jgit/revwalk/RevWalk;->close()V

    .line 590
    :cond_7
    invoke-super {p0}, Lorg/eclipse/jgit/transport/BasePackConnection;->close()V

    return-void
.end method

.method public didFetchIncludeTags()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public didFetchTestConnectivity()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method protected doFetch(Lorg/eclipse/jgit/lib/ProgressMonitor;Ljava/util/Collection;Ljava/util/Set;Ljava/io/OutputStream;)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/lib/ProgressMonitor;",
            "Ljava/util/Collection<",
            "Lorg/eclipse/jgit/lib/Ref;",
            ">;",
            "Ljava/util/Set<",
            "Lorg/eclipse/jgit/lib/ObjectId;",
            ">;",
            "Ljava/io/OutputStream;",
            ")V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/TransportException;
        }
    .end annotation

    .line 361
    :try_start_0
    sget-object v0, Lorg/eclipse/jgit/lib/NullProgressMonitor;->INSTANCE:Lorg/eclipse/jgit/lib/NullProgressMonitor;

    const/4 v1, 0x0

    if-ne p1, v0, :cond_7

    const/4 v0, 0x1

    goto :goto_8

    :cond_7
    move v0, v1

    :goto_8
    iput-boolean v0, p0, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->noProgress:Z

    .line 363
    invoke-direct {p0}, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->markRefsAdvertised()V

    .line 364
    invoke-direct {p0, p2}, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->maxTimeWanted(Ljava/util/Collection;)I

    move-result v0

    invoke-direct {p0, p3, v0}, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->markReachable(Ljava/util/Set;I)V

    .line 366
    sget-object p3, Lorg/eclipse/jgit/transport/TransferConfig$ProtocolVersion;->V2:Lorg/eclipse/jgit/transport/TransferConfig$ProtocolVersion;

    .line 367
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->getProtocolVersion()Lorg/eclipse/jgit/transport/TransferConfig$ProtocolVersion;

    move-result-object v0

    invoke-virtual {p3, v0}, Lorg/eclipse/jgit/transport/TransferConfig$ProtocolVersion;->equals(Ljava/lang/Object;)Z

    move-result p3

    const v0, 0x7fffffff

    if-eqz p3, :cond_3f

    .line 373
    new-instance p3, Lorg/eclipse/jgit/util/TemporaryBuffer$Heap;

    invoke-direct {p3, v0}, Lorg/eclipse/jgit/util/TemporaryBuffer$Heap;-><init>(I)V

    iput-object p3, p0, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->state:Lorg/eclipse/jgit/util/TemporaryBuffer$Heap;

    .line 374
    new-instance p3, Lorg/eclipse/jgit/transport/PacketLineOut;

    iget-object v0, p0, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->state:Lorg/eclipse/jgit/util/TemporaryBuffer$Heap;

    invoke-direct {p3, v0}, Lorg/eclipse/jgit/transport/PacketLineOut;-><init>(Ljava/io/OutputStream;)V

    iput-object p3, p0, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->pckState:Lorg/eclipse/jgit/transport/PacketLineOut;
    :try_end_33
    .catch Lorg/eclipse/jgit/transport/BasePackFetchConnection$CancelledException; {:try_start_0 .. :try_end_33} :catch_81
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_33} :catch_73
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_33} :catch_71

    .line 376
    :try_start_33
    invoke-direct {p0, p1, p2, p4}, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->doFetchV2(Lorg/eclipse/jgit/lib/ProgressMonitor;Ljava/util/Collection;Ljava/io/OutputStream;)V
    :try_end_36
    .catchall {:try_start_33 .. :try_end_36} :catchall_3a

    .line 378
    :try_start_36
    invoke-direct {p0}, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->clearState()V

    return-void

    :catchall_3a
    move-exception p1

    invoke-direct {p0}, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->clearState()V

    .line 379
    throw p1

    .line 383
    :cond_3f
    iget-boolean p3, p0, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->statelessRPC:Z

    if-eqz p3, :cond_53

    .line 384
    new-instance p3, Lorg/eclipse/jgit/util/TemporaryBuffer$Heap;

    invoke-direct {p3, v0}, Lorg/eclipse/jgit/util/TemporaryBuffer$Heap;-><init>(I)V

    iput-object p3, p0, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->state:Lorg/eclipse/jgit/util/TemporaryBuffer$Heap;

    .line 385
    new-instance p3, Lorg/eclipse/jgit/transport/PacketLineOut;

    iget-object v0, p0, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->state:Lorg/eclipse/jgit/util/TemporaryBuffer$Heap;

    invoke-direct {p3, v0}, Lorg/eclipse/jgit/transport/PacketLineOut;-><init>(Ljava/io/OutputStream;)V

    iput-object p3, p0, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->pckState:Lorg/eclipse/jgit/transport/PacketLineOut;

    .line 387
    :cond_53
    iget-boolean p3, p0, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->statelessRPC:Z

    if-eqz p3, :cond_5a

    iget-object p3, p0, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->pckState:Lorg/eclipse/jgit/transport/PacketLineOut;

    goto :goto_5c

    :cond_5a
    iget-object p3, p0, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->pckOut:Lorg/eclipse/jgit/transport/PacketLineOut;

    .line 388
    :goto_5c
    invoke-direct {p0, p2, p3}, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->sendWants(Ljava/util/Collection;Lorg/eclipse/jgit/transport/PacketLineOut;)Z

    move-result p2

    if-eqz p2, :cond_70

    .line 389
    invoke-virtual {p3}, Lorg/eclipse/jgit/transport/PacketLineOut;->end()V

    .line 390
    iput-boolean v1, p0, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->outNeedsEnd:Z

    .line 391
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->negotiate(Lorg/eclipse/jgit/lib/ProgressMonitor;)V

    .line 393
    invoke-direct {p0}, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->clearState()V

    .line 395
    invoke-direct {p0, p1, p4}, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->receivePack(Lorg/eclipse/jgit/lib/ProgressMonitor;Ljava/io/OutputStream;)V
    :try_end_70
    .catch Lorg/eclipse/jgit/transport/BasePackFetchConnection$CancelledException; {:try_start_36 .. :try_end_70} :catch_81
    .catch Ljava/io/IOException; {:try_start_36 .. :try_end_70} :catch_73
    .catch Ljava/lang/RuntimeException; {:try_start_36 .. :try_end_70} :catch_71

    :cond_70
    return-void

    :catch_71
    move-exception p1

    goto :goto_74

    :catch_73
    move-exception p1

    .line 401
    :goto_74
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->close()V

    .line 402
    new-instance p2, Lorg/eclipse/jgit/errors/TransportException;

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p3

    invoke-direct {p2, p3, p1}, Lorg/eclipse/jgit/errors/TransportException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p2

    .line 398
    :catch_81
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->close()V

    return-void
.end method

.method public final fetch(Lorg/eclipse/jgit/lib/ProgressMonitor;Ljava/util/Collection;Ljava/util/Set;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/lib/ProgressMonitor;",
            "Ljava/util/Collection<",
            "Lorg/eclipse/jgit/lib/Ref;",
            ">;",
            "Ljava/util/Set<",
            "Lorg/eclipse/jgit/lib/ObjectId;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/TransportException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 293
    invoke-virtual {p0, p1, p2, p3, v0}, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->fetch(Lorg/eclipse/jgit/lib/ProgressMonitor;Ljava/util/Collection;Ljava/util/Set;Ljava/io/OutputStream;)V

    return-void
.end method

.method public final fetch(Lorg/eclipse/jgit/lib/ProgressMonitor;Ljava/util/Collection;Ljava/util/Set;Ljava/io/OutputStream;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/lib/ProgressMonitor;",
            "Ljava/util/Collection<",
            "Lorg/eclipse/jgit/lib/Ref;",
            ">;",
            "Ljava/util/Set<",
            "Lorg/eclipse/jgit/lib/ObjectId;",
            ">;",
            "Ljava/io/OutputStream;",
            ")V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/TransportException;
        }
    .end annotation

    .line 301
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->markStartedOperation()V

    .line 302
    invoke-virtual {p0, p1, p2, p3, p4}, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->doFetch(Lorg/eclipse/jgit/lib/ProgressMonitor;Ljava/util/Collection;Ljava/util/Set;Ljava/io/OutputStream;)V

    return-void
.end method

.method getFetchConfig()Lorg/eclipse/jgit/transport/BasePackFetchConnection$FetchConfig;
    .registers 3

    .line 594
    iget-object v0, p0, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->local:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/Repository;->getConfig()Lorg/eclipse/jgit/lib/StoredConfig;

    move-result-object v0

    new-instance v1, Lorg/eclipse/jgit/transport/BasePackFetchConnection$$ExternalSyntheticLambda0;

    invoke-direct {v1}, Lorg/eclipse/jgit/transport/BasePackFetchConnection$$ExternalSyntheticLambda0;-><init>()V

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/lib/StoredConfig;->get(Lorg/eclipse/jgit/lib/Config$SectionParser;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/transport/BasePackFetchConnection$FetchConfig;

    return-object v0
.end method

.method public getPackLocks()Ljava/util/Collection;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Collection<",
            "Lorg/eclipse/jgit/internal/storage/file/PackLock;",
            ">;"
        }
    .end annotation

    .line 326
    iget-object v0, p0, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->packLock:Lorg/eclipse/jgit/internal/storage/file/PackLock;

    if-eqz v0, :cond_9

    .line 327
    invoke-static {v0}, Ljava/util/Collections;->singleton(Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v0

    return-object v0

    .line 328
    :cond_9
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic getPeerUserAgent()Ljava/lang/String;
    .registers 2

    .line 1
    invoke-super {p0}, Lorg/eclipse/jgit/transport/BasePackConnection;->getPeerUserAgent()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method protected onReceivePack()V
    .registers 1

    return-void
.end method

.method public setPackLockMessage(Ljava/lang/String;)V
    .registers 2

    .line 320
    iput-object p1, p0, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->lockMessage:Ljava/lang/String;

    return-void
.end method

###### Class org.eclipse.jgit.transport.BasePackFetchConnection.AnonymousClass1 (org.eclipse.jgit.transport.BasePackFetchConnection$1)
.class Lorg/eclipse/jgit/transport/BasePackFetchConnection$1;
.super Lorg/eclipse/jgit/revwalk/filter/RevFilter;
.source "BasePackFetchConnection.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/eclipse/jgit/transport/BasePackFetchConnection;->negotiateBegin()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lorg/eclipse/jgit/transport/BasePackFetchConnection;


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/transport/BasePackFetchConnection;)V
    .registers 2

    .line 950
    iput-object p1, p0, Lorg/eclipse/jgit/transport/BasePackFetchConnection$1;->this$0:Lorg/eclipse/jgit/transport/BasePackFetchConnection;

    invoke-direct {p0}, Lorg/eclipse/jgit/revwalk/filter/RevFilter;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic clone()Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/CloneNotSupportedException;
        }
    .end annotation

    .line 1
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/BasePackFetchConnection$1;->clone()Lorg/eclipse/jgit/revwalk/filter/RevFilter;

    move-result-object v0

    return-object v0
.end method

.method public clone()Lorg/eclipse/jgit/revwalk/filter/RevFilter;
    .registers 1

    return-object p0
.end method

.method public include(Lorg/eclipse/jgit/revwalk/RevWalk;Lorg/eclipse/jgit/revwalk/RevCommit;)Z
    .registers 4

    .line 958
    iget-object p1, p0, Lorg/eclipse/jgit/transport/BasePackFetchConnection$1;->this$0:Lorg/eclipse/jgit/transport/BasePackFetchConnection;

    iget-object p1, p1, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->COMMON:Lorg/eclipse/jgit/revwalk/RevFlag;

    invoke-virtual {p2, p1}, Lorg/eclipse/jgit/revwalk/RevCommit;->has(Lorg/eclipse/jgit/revwalk/RevFlag;)Z

    move-result p1

    .line 959
    iget-object v0, p0, Lorg/eclipse/jgit/transport/BasePackFetchConnection$1;->this$0:Lorg/eclipse/jgit/transport/BasePackFetchConnection;

    iget-object v0, v0, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->ADVERTISED:Lorg/eclipse/jgit/revwalk/RevFlag;

    invoke-virtual {p2, v0}, Lorg/eclipse/jgit/revwalk/RevCommit;->has(Lorg/eclipse/jgit/revwalk/RevFlag;)Z

    move-result v0

    if-eqz v0, :cond_19

    .line 965
    iget-object v0, p0, Lorg/eclipse/jgit/transport/BasePackFetchConnection$1;->this$0:Lorg/eclipse/jgit/transport/BasePackFetchConnection;

    iget-object v0, v0, Lorg/eclipse/jgit/transport/BasePackFetchConnection;->COMMON:Lorg/eclipse/jgit/revwalk/RevFlag;

    invoke-virtual {p2, v0}, Lorg/eclipse/jgit/revwalk/RevCommit;->add(Lorg/eclipse/jgit/revwalk/RevFlag;)V

    :cond_19
    xor-int/lit8 p1, p1, 0x1

    return p1
.end method

.method public requiresCommitBody()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

###### Class org.eclipse.jgit.transport.BasePackFetchConnection.CancelledException (org.eclipse.jgit.transport.BasePackFetchConnection$CancelledException)
.class Lorg/eclipse/jgit/transport/BasePackFetchConnection$CancelledException;
.super Ljava/lang/Exception;
.source "BasePackFetchConnection.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/transport/BasePackFetchConnection;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "CancelledException"
.end annotation


# static fields
.field private static final serialVersionUID:J = 0x1L


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 1033
    invoke-direct {p0}, Ljava/lang/Exception;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lorg/eclipse/jgit/transport/BasePackFetchConnection$CancelledException;)V
    .registers 2

    .line 1033
    invoke-direct {p0}, Lorg/eclipse/jgit/transport/BasePackFetchConnection$CancelledException;-><init>()V

    return-void
.end method

###### Class org.eclipse.jgit.transport.BasePackFetchConnection.FetchConfig (org.eclipse.jgit.transport.BasePackFetchConnection$FetchConfig)
.class Lorg/eclipse/jgit/transport/BasePackFetchConnection$FetchConfig;
.super Ljava/lang/Object;
.source "BasePackFetchConnection.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/transport/BasePackFetchConnection;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "FetchConfig"
.end annotation


# instance fields
.field final allowOfsDelta:Z

.field final maxHaves:I


# direct methods
.method constructor <init>(Lorg/eclipse/jgit/lib/Config;)V
    .registers 5

    .line 277
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "usedeltabaseoffset"

    const/4 v1, 0x1

    const-string v2, "repack"

    .line 278
    invoke-virtual {p1, v2, v0, v1}, Lorg/eclipse/jgit/lib/Config;->getBoolean(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Lorg/eclipse/jgit/transport/BasePackFetchConnection$FetchConfig;->allowOfsDelta:Z

    const-string v0, "maxhaves"

    const v1, 0x7fffffff

    const-string v2, "fetch"

    .line 279
    invoke-virtual {p1, v2, v0, v1}, Lorg/eclipse/jgit/lib/Config;->getInt(Ljava/lang/String;Ljava/lang/String;I)I

    move-result p1

    iput p1, p0, Lorg/eclipse/jgit/transport/BasePackFetchConnection$FetchConfig;->maxHaves:I

    return-void
.end method

.method constructor <init>(ZI)V
    .registers 3

    .line 282
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 283
    iput-boolean p1, p0, Lorg/eclipse/jgit/transport/BasePackFetchConnection$FetchConfig;->allowOfsDelta:Z

    .line 284
    iput p2, p0, Lorg/eclipse/jgit/transport/BasePackFetchConnection$FetchConfig;->maxHaves:I

    return-void
.end method

###### Class org.eclipse.jgit.transport.BasePackFetchConnection.FetchStateV2 (org.eclipse.jgit.transport.BasePackFetchConnection$FetchStateV2)
.class Lorg/eclipse/jgit/transport/BasePackFetchConnection$FetchStateV2;
.super Ljava/lang/Object;
.source "BasePackFetchConnection.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/transport/BasePackFetchConnection;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "FetchStateV2"
.end annotation


# instance fields
.field hadAcks:Z

.field havesToSend:J

.field havesTotal:J

.field havesWithoutAck:J


# direct methods
.method private constructor <init>()V
    .registers 3

    .line 1037
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, 0x20

    .line 1039
    iput-wide v0, p0, Lorg/eclipse/jgit/transport/BasePackFetchConnection$FetchStateV2;->havesToSend:J

    return-void
.end method

.method synthetic constructor <init>(Lorg/eclipse/jgit/transport/BasePackFetchConnection$FetchStateV2;)V
    .registers 2

    .line 1037
    invoke-direct {p0}, Lorg/eclipse/jgit/transport/BasePackFetchConnection$FetchStateV2;-><init>()V

    return-void
.end method


# virtual methods
.method incHavesToSend(Z)V
    .registers 6

    if-eqz p1, :cond_19

    .line 1053
    iget-wide v0, p0, Lorg/eclipse/jgit/transport/BasePackFetchConnection$FetchStateV2;->havesToSend:J

    const-wide/16 v2, 0x4000

    cmp-long p1, v0, v2

    if-gez p1, :cond_10

    const-wide/16 v2, 0x2

    mul-long/2addr v0, v2

    .line 1054
    iput-wide v0, p0, Lorg/eclipse/jgit/transport/BasePackFetchConnection$FetchStateV2;->havesToSend:J

    goto :goto_20

    :cond_10
    const-wide/16 v2, 0xb

    mul-long/2addr v0, v2

    const-wide/16 v2, 0xa

    .line 1056
    div-long/2addr v0, v2

    iput-wide v0, p0, Lorg/eclipse/jgit/transport/BasePackFetchConnection$FetchStateV2;->havesToSend:J

    goto :goto_20

    .line 1059
    :cond_19
    iget-wide v0, p0, Lorg/eclipse/jgit/transport/BasePackFetchConnection$FetchStateV2;->havesToSend:J

    const-wide/16 v2, 0x20

    add-long/2addr v0, v2

    iput-wide v0, p0, Lorg/eclipse/jgit/transport/BasePackFetchConnection$FetchStateV2;->havesToSend:J

    :goto_20
    return-void
.end method

###### Class org.eclipse.jgit.transport.BasePackFetchConnection$$ExternalSyntheticLambda0 (org.eclipse.jgit.transport.BasePackFetchConnection$$ExternalSyntheticLambda0)
.class public final synthetic Lorg/eclipse/jgit/transport/BasePackFetchConnection$$ExternalSyntheticLambda0;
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

    new-instance v0, Lorg/eclipse/jgit/transport/BasePackFetchConnection$FetchConfig;

    invoke-direct {v0, p1}, Lorg/eclipse/jgit/transport/BasePackFetchConnection$FetchConfig;-><init>(Lorg/eclipse/jgit/lib/Config;)V

    return-object v0
.end method
