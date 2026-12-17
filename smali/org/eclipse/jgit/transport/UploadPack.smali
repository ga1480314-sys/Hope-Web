###### Class org.eclipse.jgit.transport.UploadPack (org.eclipse.jgit.transport.UploadPack)
.class public Lorg/eclipse/jgit/transport/UploadPack;
.super Ljava/lang/Object;
.source "UploadPack.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/transport/UploadPack$AdvertisedRequestValidator;,
        Lorg/eclipse/jgit/transport/UploadPack$AnyRequestValidator;,
        Lorg/eclipse/jgit/transport/UploadPack$ErrorWriter;,
        Lorg/eclipse/jgit/transport/UploadPack$FirstLine;,
        Lorg/eclipse/jgit/transport/UploadPack$IOConsumer;,
        Lorg/eclipse/jgit/transport/UploadPack$Option;,
        Lorg/eclipse/jgit/transport/UploadPack$PackProtocolErrorWriter;,
        Lorg/eclipse/jgit/transport/UploadPack$ReachableCommitRequestValidator;,
        Lorg/eclipse/jgit/transport/UploadPack$ReachableCommitTipRequestValidator;,
        Lorg/eclipse/jgit/transport/UploadPack$RequestPolicy;,
        Lorg/eclipse/jgit/transport/UploadPack$RequestValidator;,
        Lorg/eclipse/jgit/transport/UploadPack$ResponseBufferedOutputStream;,
        Lorg/eclipse/jgit/transport/UploadPack$SideBandErrorWriter;,
        Lorg/eclipse/jgit/transport/UploadPack$TipRequestValidator;
    }
.end annotation


# static fields
.field private static volatile synthetic $SWITCH_TABLE$org$eclipse$jgit$transport$GitProtocolConstants$MultiAck:[I

.field private static volatile synthetic $SWITCH_TABLE$org$eclipse$jgit$transport$UploadPack$RequestPolicy:[I


# instance fields
.field private final COMMON:Lorg/eclipse/jgit/revwalk/RevFlag;

.field private final PEER_HAS:Lorg/eclipse/jgit/revwalk/RevFlag;

.field private final SATISFIED:Lorg/eclipse/jgit/revwalk/RevFlag;

.field private final SAVE:Lorg/eclipse/jgit/revwalk/RevFlagSet;

.field private final WANT:Lorg/eclipse/jgit/revwalk/RevFlag;

.field private advertiseRefsHook:Lorg/eclipse/jgit/transport/AdvertiseRefsHook;

.field private advertiseRefsHookCalled:Z

.field private advertised:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lorg/eclipse/jgit/lib/ObjectId;",
            ">;"
        }
    .end annotation
.end field

.field private biDirectionalPipe:Z

.field private cachedPackUriProvider:Lorg/eclipse/jgit/internal/storage/pack/CachedPackUriProvider;

.field private clientRequestedV2:Z

.field private final commonBase:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lorg/eclipse/jgit/revwalk/RevObject;",
            ">;"
        }
    .end annotation
.end field

.field private currentRequest:Lorg/eclipse/jgit/transport/FetchRequest;

.field private final db:Lorg/eclipse/jgit/lib/Repository;

.field private errOut:Lorg/eclipse/jgit/transport/UploadPack$ErrorWriter;

.field private msgOut:Ljava/io/OutputStream;

.field private multiAck:Lorg/eclipse/jgit/transport/GitProtocolConstants$MultiAck;

.field private noDone:Z

.field private okToGiveUp:Ljava/lang/Boolean;

.field private oldestTime:I

.field private packConfig:Lorg/eclipse/jgit/storage/pack/PackConfig;

.field private pckIn:Lorg/eclipse/jgit/transport/PacketLineIn;

.field private postUploadHook:Lorg/eclipse/jgit/transport/PostUploadHook;

.field private preUploadHook:Lorg/eclipse/jgit/transport/PreUploadHook;

.field private protocolV2Hook:Lorg/eclipse/jgit/transport/ProtocolV2Hook;

.field private rawIn:Ljava/io/InputStream;

.field private rawOut:Lorg/eclipse/jgit/transport/UploadPack$ResponseBufferedOutputStream;

.field private refFilter:Lorg/eclipse/jgit/transport/RefFilter;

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

.field private requestValidator:Lorg/eclipse/jgit/transport/UploadPack$RequestValidator;

.field private sentReady:Z

.field private statistics:Lorg/eclipse/jgit/storage/pack/PackStatistics;

.field private timeout:I

.field private timer:Lorg/eclipse/jgit/util/io/InterruptTimer;

.field private transferConfig:Lorg/eclipse/jgit/transport/TransferConfig;

.field userAgent:Ljava/lang/String;

.field private final walk:Lorg/eclipse/jgit/revwalk/RevWalk;

.field private final wantAll:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lorg/eclipse/jgit/revwalk/RevObject;",
            ">;"
        }
    .end annotation
.end field

.field private wantIds:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lorg/eclipse/jgit/lib/ObjectId;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static synthetic $SWITCH_TABLE$org$eclipse$jgit$transport$GitProtocolConstants$MultiAck()[I
    .registers 3

    .line 107
    sget-object v0, Lorg/eclipse/jgit/transport/UploadPack;->$SWITCH_TABLE$org$eclipse$jgit$transport$GitProtocolConstants$MultiAck:[I

    if-eqz v0, :cond_5

    return-object v0

    :cond_5
    invoke-static {}, Lorg/eclipse/jgit/transport/GitProtocolConstants$MultiAck;->values()[Lorg/eclipse/jgit/transport/GitProtocolConstants$MultiAck;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    :try_start_c
    sget-object v1, Lorg/eclipse/jgit/transport/GitProtocolConstants$MultiAck;->CONTINUE:Lorg/eclipse/jgit/transport/GitProtocolConstants$MultiAck;

    invoke-virtual {v1}, Lorg/eclipse/jgit/transport/GitProtocolConstants$MultiAck;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_15
    .catch Ljava/lang/NoSuchFieldError; {:try_start_c .. :try_end_15} :catch_15

    :catch_15
    :try_start_15
    sget-object v1, Lorg/eclipse/jgit/transport/GitProtocolConstants$MultiAck;->DETAILED:Lorg/eclipse/jgit/transport/GitProtocolConstants$MultiAck;

    invoke-virtual {v1}, Lorg/eclipse/jgit/transport/GitProtocolConstants$MultiAck;->ordinal()I

    move-result v1

    const/4 v2, 0x3

    aput v2, v0, v1
    :try_end_1e
    .catch Ljava/lang/NoSuchFieldError; {:try_start_15 .. :try_end_1e} :catch_1e

    :catch_1e
    :try_start_1e
    sget-object v1, Lorg/eclipse/jgit/transport/GitProtocolConstants$MultiAck;->OFF:Lorg/eclipse/jgit/transport/GitProtocolConstants$MultiAck;

    invoke-virtual {v1}, Lorg/eclipse/jgit/transport/GitProtocolConstants$MultiAck;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_27
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1e .. :try_end_27} :catch_27

    :catch_27
    sput-object v0, Lorg/eclipse/jgit/transport/UploadPack;->$SWITCH_TABLE$org$eclipse$jgit$transport$GitProtocolConstants$MultiAck:[I

    return-object v0
.end method

.method static synthetic $SWITCH_TABLE$org$eclipse$jgit$transport$UploadPack$RequestPolicy()[I
    .registers 3

    .line 107
    sget-object v0, Lorg/eclipse/jgit/transport/UploadPack;->$SWITCH_TABLE$org$eclipse$jgit$transport$UploadPack$RequestPolicy:[I

    if-eqz v0, :cond_5

    return-object v0

    :cond_5
    invoke-static {}, Lorg/eclipse/jgit/transport/UploadPack$RequestPolicy;->values()[Lorg/eclipse/jgit/transport/UploadPack$RequestPolicy;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    :try_start_c
    sget-object v1, Lorg/eclipse/jgit/transport/UploadPack$RequestPolicy;->ADVERTISED:Lorg/eclipse/jgit/transport/UploadPack$RequestPolicy;

    invoke-virtual {v1}, Lorg/eclipse/jgit/transport/UploadPack$RequestPolicy;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_15
    .catch Ljava/lang/NoSuchFieldError; {:try_start_c .. :try_end_15} :catch_15

    :catch_15
    :try_start_15
    sget-object v1, Lorg/eclipse/jgit/transport/UploadPack$RequestPolicy;->ANY:Lorg/eclipse/jgit/transport/UploadPack$RequestPolicy;

    invoke-virtual {v1}, Lorg/eclipse/jgit/transport/UploadPack$RequestPolicy;->ordinal()I

    move-result v1

    const/4 v2, 0x5

    aput v2, v0, v1
    :try_end_1e
    .catch Ljava/lang/NoSuchFieldError; {:try_start_15 .. :try_end_1e} :catch_1e

    :catch_1e
    :try_start_1e
    sget-object v1, Lorg/eclipse/jgit/transport/UploadPack$RequestPolicy;->REACHABLE_COMMIT:Lorg/eclipse/jgit/transport/UploadPack$RequestPolicy;

    invoke-virtual {v1}, Lorg/eclipse/jgit/transport/UploadPack$RequestPolicy;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_27
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1e .. :try_end_27} :catch_27

    :catch_27
    :try_start_27
    sget-object v1, Lorg/eclipse/jgit/transport/UploadPack$RequestPolicy;->REACHABLE_COMMIT_TIP:Lorg/eclipse/jgit/transport/UploadPack$RequestPolicy;

    invoke-virtual {v1}, Lorg/eclipse/jgit/transport/UploadPack$RequestPolicy;->ordinal()I

    move-result v1

    const/4 v2, 0x4

    aput v2, v0, v1
    :try_end_30
    .catch Ljava/lang/NoSuchFieldError; {:try_start_27 .. :try_end_30} :catch_30

    :catch_30
    :try_start_30
    sget-object v1, Lorg/eclipse/jgit/transport/UploadPack$RequestPolicy;->TIP:Lorg/eclipse/jgit/transport/UploadPack$RequestPolicy;

    invoke-virtual {v1}, Lorg/eclipse/jgit/transport/UploadPack$RequestPolicy;->ordinal()I

    move-result v1

    const/4 v2, 0x3

    aput v2, v0, v1
    :try_end_39
    .catch Ljava/lang/NoSuchFieldError; {:try_start_30 .. :try_end_39} :catch_39

    :catch_39
    sput-object v0, Lorg/eclipse/jgit/transport/UploadPack;->$SWITCH_TABLE$org$eclipse$jgit$transport$UploadPack$RequestPolicy:[I

    return-object v0
.end method

.method public static synthetic $r8$lambda$WTthiaQ1YzCMI_U09bZDeZPf5e8(Lorg/eclipse/jgit/lib/Ref;)Lorg/eclipse/jgit/lib/ObjectId;
    .registers 1

    invoke-static {p0}, Lorg/eclipse/jgit/transport/UploadPack;->refToObjectId(Lorg/eclipse/jgit/lib/Ref;)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$Y5aNI0Rko-TJKu2e9-Hg5X9B824(Ljava/lang/Object;)Z
    .registers 1

    invoke-static {p0}, Ljava/util/Objects;->nonNull(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$Yr7UuikDfJNHXBpIeZlSuPZtS38(Ljava/lang/Object;)Z
    .registers 1

    invoke-static {p0}, Ljava/util/Objects;->nonNull(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$uRcxAunDRzHn9zp3qcdHQYB6XNA(Ljava/lang/Object;)Z
    .registers 1

    invoke-static {p0}, Ljava/util/Objects;->nonNull(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$zg0G0oEcFMkKKCozwrUwVwcgQbQ(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 2

    invoke-virtual {p0, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public constructor <init>(Lorg/eclipse/jgit/lib/Repository;)V
    .registers 7

    .line 345
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    .line 238
    iput-boolean v0, p0, Lorg/eclipse/jgit/transport/UploadPack;->biDirectionalPipe:Z

    .line 255
    sget-object v0, Lorg/eclipse/jgit/util/io/NullOutputStream;->INSTANCE:Lorg/eclipse/jgit/util/io/NullOutputStream;

    iput-object v0, p0, Lorg/eclipse/jgit/transport/UploadPack;->msgOut:Ljava/io/OutputStream;

    .line 257
    new-instance v0, Lorg/eclipse/jgit/transport/UploadPack$PackProtocolErrorWriter;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lorg/eclipse/jgit/transport/UploadPack$PackProtocolErrorWriter;-><init>(Lorg/eclipse/jgit/transport/UploadPack;Lorg/eclipse/jgit/transport/UploadPack$PackProtocolErrorWriter;)V

    iput-object v0, p0, Lorg/eclipse/jgit/transport/UploadPack;->errOut:Lorg/eclipse/jgit/transport/UploadPack$ErrorWriter;

    .line 266
    sget-object v0, Lorg/eclipse/jgit/transport/ProtocolV2Hook;->DEFAULT:Lorg/eclipse/jgit/transport/ProtocolV2Hook;

    iput-object v0, p0, Lorg/eclipse/jgit/transport/UploadPack;->protocolV2Hook:Lorg/eclipse/jgit/transport/ProtocolV2Hook;

    .line 269
    sget-object v0, Lorg/eclipse/jgit/transport/AdvertiseRefsHook;->DEFAULT:Lorg/eclipse/jgit/transport/AdvertiseRefsHook;

    iput-object v0, p0, Lorg/eclipse/jgit/transport/UploadPack;->advertiseRefsHook:Lorg/eclipse/jgit/transport/AdvertiseRefsHook;

    .line 275
    sget-object v0, Lorg/eclipse/jgit/transport/RefFilter;->DEFAULT:Lorg/eclipse/jgit/transport/RefFilter;

    iput-object v0, p0, Lorg/eclipse/jgit/transport/UploadPack;->refFilter:Lorg/eclipse/jgit/transport/RefFilter;

    .line 278
    sget-object v0, Lorg/eclipse/jgit/transport/PreUploadHook;->NULL:Lorg/eclipse/jgit/transport/PreUploadHook;

    iput-object v0, p0, Lorg/eclipse/jgit/transport/UploadPack;->preUploadHook:Lorg/eclipse/jgit/transport/PreUploadHook;

    .line 281
    sget-object v0, Lorg/eclipse/jgit/transport/PostUploadHook;->NULL:Lorg/eclipse/jgit/transport/PostUploadHook;

    iput-object v0, p0, Lorg/eclipse/jgit/transport/UploadPack;->postUploadHook:Lorg/eclipse/jgit/transport/PostUploadHook;

    .line 287
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lorg/eclipse/jgit/transport/UploadPack;->wantIds:Ljava/util/Set;

    .line 290
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lorg/eclipse/jgit/transport/UploadPack;->wantAll:Ljava/util/Set;

    .line 293
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lorg/eclipse/jgit/transport/UploadPack;->commonBase:Ljava/util/Set;

    .line 320
    new-instance v0, Lorg/eclipse/jgit/transport/UploadPack$AdvertisedRequestValidator;

    invoke-direct {v0}, Lorg/eclipse/jgit/transport/UploadPack$AdvertisedRequestValidator;-><init>()V

    iput-object v0, p0, Lorg/eclipse/jgit/transport/UploadPack;->requestValidator:Lorg/eclipse/jgit/transport/UploadPack$RequestValidator;

    .line 322
    sget-object v0, Lorg/eclipse/jgit/transport/GitProtocolConstants$MultiAck;->OFF:Lorg/eclipse/jgit/transport/GitProtocolConstants$MultiAck;

    iput-object v0, p0, Lorg/eclipse/jgit/transport/UploadPack;->multiAck:Lorg/eclipse/jgit/transport/GitProtocolConstants$MultiAck;

    .line 346
    iput-object p1, p0, Lorg/eclipse/jgit/transport/UploadPack;->db:Lorg/eclipse/jgit/lib/Repository;

    .line 347
    new-instance v0, Lorg/eclipse/jgit/revwalk/RevWalk;

    invoke-direct {v0, p1}, Lorg/eclipse/jgit/revwalk/RevWalk;-><init>(Lorg/eclipse/jgit/lib/Repository;)V

    iput-object v0, p0, Lorg/eclipse/jgit/transport/UploadPack;->walk:Lorg/eclipse/jgit/revwalk/RevWalk;

    const/4 p1, 0x0

    .line 348
    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/revwalk/RevWalk;->setRetainBody(Z)V

    const-string p1, "WANT"

    .line 350
    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/revwalk/RevWalk;->newFlag(Ljava/lang/String;)Lorg/eclipse/jgit/revwalk/RevFlag;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/transport/UploadPack;->WANT:Lorg/eclipse/jgit/revwalk/RevFlag;

    const-string v2, "PEER_HAS"

    .line 351
    invoke-virtual {v0, v2}, Lorg/eclipse/jgit/revwalk/RevWalk;->newFlag(Ljava/lang/String;)Lorg/eclipse/jgit/revwalk/RevFlag;

    move-result-object v2

    iput-object v2, p0, Lorg/eclipse/jgit/transport/UploadPack;->PEER_HAS:Lorg/eclipse/jgit/revwalk/RevFlag;

    const-string v3, "COMMON"

    .line 352
    invoke-virtual {v0, v3}, Lorg/eclipse/jgit/revwalk/RevWalk;->newFlag(Ljava/lang/String;)Lorg/eclipse/jgit/revwalk/RevFlag;

    move-result-object v3

    iput-object v3, p0, Lorg/eclipse/jgit/transport/UploadPack;->COMMON:Lorg/eclipse/jgit/revwalk/RevFlag;

    const-string v4, "SATISFIED"

    .line 353
    invoke-virtual {v0, v4}, Lorg/eclipse/jgit/revwalk/RevWalk;->newFlag(Ljava/lang/String;)Lorg/eclipse/jgit/revwalk/RevFlag;

    move-result-object v4

    iput-object v4, p0, Lorg/eclipse/jgit/transport/UploadPack;->SATISFIED:Lorg/eclipse/jgit/revwalk/RevFlag;

    .line 354
    invoke-virtual {v0, v2}, Lorg/eclipse/jgit/revwalk/RevWalk;->carry(Lorg/eclipse/jgit/revwalk/RevFlag;)V

    .line 356
    new-instance v0, Lorg/eclipse/jgit/revwalk/RevFlagSet;

    invoke-direct {v0}, Lorg/eclipse/jgit/revwalk/RevFlagSet;-><init>()V

    iput-object v0, p0, Lorg/eclipse/jgit/transport/UploadPack;->SAVE:Lorg/eclipse/jgit/revwalk/RevFlagSet;

    .line 357
    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/revwalk/RevFlagSet;->add(Lorg/eclipse/jgit/revwalk/RevFlag;)Z

    .line 358
    invoke-virtual {v0, v2}, Lorg/eclipse/jgit/revwalk/RevFlagSet;->add(Lorg/eclipse/jgit/revwalk/RevFlag;)Z

    .line 359
    invoke-virtual {v0, v3}, Lorg/eclipse/jgit/revwalk/RevFlagSet;->add(Lorg/eclipse/jgit/revwalk/RevFlag;)Z

    .line 360
    invoke-virtual {v0, v4}, Lorg/eclipse/jgit/revwalk/RevFlagSet;->add(Lorg/eclipse/jgit/revwalk/RevFlag;)Z

    .line 362
    invoke-virtual {p0, v1}, Lorg/eclipse/jgit/transport/UploadPack;->setTransferConfig(Lorg/eclipse/jgit/transport/TransferConfig;)V

    return-void
.end method

.method static synthetic access$0(Lorg/eclipse/jgit/transport/UploadPack;Ljava/util/List;Ljava/util/Collection;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1979
    invoke-static {p0, p1, p2}, Lorg/eclipse/jgit/transport/UploadPack;->checkNotAdvertisedWants(Lorg/eclipse/jgit/transport/UploadPack;Ljava/util/List;Ljava/util/Collection;)V

    return-void
.end method

.method static synthetic access$1(Ljava/util/Collection;)Ljava/util/Set;
    .registers 1

    .line 1386
    invoke-static {p0}, Lorg/eclipse/jgit/transport/UploadPack;->refIdSet(Ljava/util/Collection;)Ljava/util/Set;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$2(Lorg/eclipse/jgit/transport/UploadPack;)Lorg/eclipse/jgit/transport/UploadPack$ResponseBufferedOutputStream;
    .registers 1

    .line 251
    iget-object p0, p0, Lorg/eclipse/jgit/transport/UploadPack;->rawOut:Lorg/eclipse/jgit/transport/UploadPack$ResponseBufferedOutputStream;

    return-object p0
.end method

.method private addCommonBase(Lorg/eclipse/jgit/revwalk/RevObject;)V
    .registers 3

    .line 2129
    iget-object v0, p0, Lorg/eclipse/jgit/transport/UploadPack;->COMMON:Lorg/eclipse/jgit/revwalk/RevFlag;

    invoke-virtual {p1, v0}, Lorg/eclipse/jgit/revwalk/RevObject;->has(Lorg/eclipse/jgit/revwalk/RevFlag;)Z

    move-result v0

    if-nez v0, :cond_15

    .line 2130
    iget-object v0, p0, Lorg/eclipse/jgit/transport/UploadPack;->COMMON:Lorg/eclipse/jgit/revwalk/RevFlag;

    invoke-virtual {p1, v0}, Lorg/eclipse/jgit/revwalk/RevObject;->add(Lorg/eclipse/jgit/revwalk/RevFlag;)V

    .line 2131
    iget-object v0, p0, Lorg/eclipse/jgit/transport/UploadPack;->commonBase:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    const/4 p1, 0x0

    .line 2132
    iput-object p1, p0, Lorg/eclipse/jgit/transport/UploadPack;->okToGiveUp:Ljava/lang/Boolean;

    :cond_15
    return-void
.end method

.method private addTagChain(Lorg/eclipse/jgit/revwalk/RevObject;Lorg/eclipse/jgit/internal/storage/pack/PackWriter;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2427
    :cond_0
    :goto_0
    invoke-virtual {p1}, Lorg/eclipse/jgit/revwalk/RevObject;->getType()I

    move-result v0

    const/4 v1, 0x4

    if-eq v1, v0, :cond_8

    return-void

    .line 2428
    :cond_8
    check-cast p1, Lorg/eclipse/jgit/revwalk/RevTag;

    .line 2429
    invoke-virtual {p1}, Lorg/eclipse/jgit/revwalk/RevTag;->getObject()Lorg/eclipse/jgit/revwalk/RevObject;

    move-result-object p1

    .line 2430
    invoke-virtual {p1}, Lorg/eclipse/jgit/revwalk/RevObject;->getType()I

    move-result v0

    if-ne v0, v1, :cond_0

    invoke-virtual {p1}, Lorg/eclipse/jgit/revwalk/RevObject;->getId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v0

    invoke-virtual {p2, v0}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->willInclude(Lorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 2431
    iget-object v0, p0, Lorg/eclipse/jgit/transport/UploadPack;->walk:Lorg/eclipse/jgit/revwalk/RevWalk;

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/revwalk/RevWalk;->parseBody(Lorg/eclipse/jgit/revwalk/RevObject;)V

    .line 2432
    invoke-virtual {p2, p1}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->addObject(Lorg/eclipse/jgit/revwalk/RevObject;)V

    goto :goto_0
.end method

.method private static checkNotAdvertisedWants(Lorg/eclipse/jgit/transport/UploadPack;Ljava/util/List;Ljava/util/Collection;)V
    .registers 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/transport/UploadPack;",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/lib/ObjectId;",
            ">;",
            "Ljava/util/Collection<",
            "Lorg/eclipse/jgit/lib/Ref;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1983
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/UploadPack;->getRevWalk()Lorg/eclipse/jgit/revwalk/RevWalk;

    move-result-object v0

    invoke-virtual {v0}, Lorg/eclipse/jgit/revwalk/RevWalk;->getObjectReader()Lorg/eclipse/jgit/lib/ObjectReader;

    move-result-object v0

    const/4 v1, 0x0

    .line 1985
    :try_start_9
    new-instance v2, Lorg/eclipse/jgit/revwalk/RevWalk;

    invoke-direct {v2, v0}, Lorg/eclipse/jgit/revwalk/RevWalk;-><init>(Lorg/eclipse/jgit/lib/ObjectReader;)V
    :try_end_e
    .catchall {:try_start_9 .. :try_end_e} :catchall_11d

    const/4 v3, 0x0

    .line 1986
    :try_start_f
    invoke-virtual {v2, v3}, Lorg/eclipse/jgit/revwalk/RevWalk;->setRetainBody(Z)V

    .line 1988
    invoke-static {v2, p1}, Lorg/eclipse/jgit/transport/UploadPack;->objectIdsToRevObjects(Lorg/eclipse/jgit/revwalk/RevWalk;Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object p1

    .line 1990
    invoke-interface {p1}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object v4

    .line 1991
    new-instance v5, Lorg/eclipse/jgit/transport/UploadPack$$ExternalSyntheticLambda18;

    invoke-direct {v5}, Lorg/eclipse/jgit/transport/UploadPack$$ExternalSyntheticLambda18;-><init>()V

    invoke-interface {v4, v5}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object v4

    .line 1992
    new-instance v5, Lorg/eclipse/jgit/transport/UploadPack$$ExternalSyntheticLambda19;

    invoke-direct {v5}, Lorg/eclipse/jgit/transport/UploadPack$$ExternalSyntheticLambda19;-><init>()V

    invoke-interface {v4, v5}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object v4

    .line 1993
    invoke-static {}, Ljava/util/stream/Collectors;->toList()Ljava/util/stream/Collector;

    move-result-object v5

    invoke-interface {v4, v5}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/List;

    .line 1994
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v5

    .line 1995
    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v6

    const/4 v7, 0x1

    if-ne v5, v6, :cond_43

    move v5, v7

    goto :goto_44

    :cond_43
    move v5, v3

    .line 1996
    :goto_44
    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/ObjectReader;->getBitmapIndex()Lorg/eclipse/jgit/lib/BitmapIndex;

    move-result-object v6

    if-eqz v6, :cond_4b

    goto :goto_4c

    :cond_4b
    move v7, v3

    :goto_4c
    if-nez v5, :cond_da

    if-nez v7, :cond_82

    .line 1999
    iget-object p0, p0, Lorg/eclipse/jgit/transport/UploadPack;->transferConfig:Lorg/eclipse/jgit/transport/TransferConfig;

    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/TransferConfig;->isAllowFilter()Z

    move-result p0

    if-eqz p0, :cond_59

    goto :goto_82

    .line 2005
    :cond_59
    invoke-interface {p1}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object p0

    .line 2006
    new-instance p1, Lorg/eclipse/jgit/transport/UploadPack$$ExternalSyntheticLambda20;

    invoke-direct {p1}, Lorg/eclipse/jgit/transport/UploadPack$$ExternalSyntheticLambda20;-><init>()V

    invoke-interface {p0, p1}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object p0

    const-wide/16 p1, 0x1

    .line 2007
    invoke-interface {p0, p1, p2}, Ljava/util/stream/Stream;->limit(J)Ljava/util/stream/Stream;

    move-result-object p0

    .line 2008
    invoke-static {}, Ljava/util/stream/Collectors;->toList()Ljava/util/stream/Collector;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    invoke-interface {p0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lorg/eclipse/jgit/revwalk/RevObject;

    .line 2009
    new-instance p1, Lorg/eclipse/jgit/transport/WantNotValidException;

    invoke-direct {p1, p0}, Lorg/eclipse/jgit/transport/WantNotValidException;-><init>(Lorg/eclipse/jgit/lib/AnyObjectId;)V

    throw p1
    :try_end_82
    .catchall {:try_start_f .. :try_end_82} :catchall_117

    .line 2012
    :cond_82
    :goto_82
    :try_start_82
    invoke-virtual {v2}, Lorg/eclipse/jgit/revwalk/RevWalk;->toObjectWalkWithSameObjects()Lorg/eclipse/jgit/revwalk/ObjectWalk;

    move-result-object p0
    :try_end_86
    .catchall {:try_start_82 .. :try_end_86} :catchall_d0

    .line 2013
    :try_start_86
    invoke-static {p2}, Lorg/eclipse/jgit/transport/UploadPack;->importantRefsFirst(Ljava/util/Collection;)Ljava/util/stream/Stream;

    move-result-object p2

    .line 2014
    new-instance v3, Lorg/eclipse/jgit/transport/UploadPack$$ExternalSyntheticLambda21;

    invoke-direct {v3}, Lorg/eclipse/jgit/transport/UploadPack$$ExternalSyntheticLambda21;-><init>()V

    invoke-interface {p2, v3}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object p2

    .line 2015
    new-instance v3, Lorg/eclipse/jgit/transport/UploadPack$$ExternalSyntheticLambda22;

    invoke-direct {v3, p0}, Lorg/eclipse/jgit/transport/UploadPack$$ExternalSyntheticLambda22;-><init>(Lorg/eclipse/jgit/revwalk/ObjectWalk;)V

    invoke-interface {p2, v3}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object p2

    .line 2016
    new-instance v3, Lorg/eclipse/jgit/transport/UploadPack$$ExternalSyntheticLambda1;

    invoke-direct {v3}, Lorg/eclipse/jgit/transport/UploadPack$$ExternalSyntheticLambda1;-><init>()V

    invoke-interface {p2, v3}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object p2

    .line 2019
    invoke-virtual {v0, p0}, Lorg/eclipse/jgit/lib/ObjectReader;->createObjectReachabilityChecker(Lorg/eclipse/jgit/revwalk/ObjectWalk;)Lorg/eclipse/jgit/revwalk/ObjectReachabilityChecker;

    move-result-object v0

    .line 2021
    invoke-interface {v0, p1, p2}, Lorg/eclipse/jgit/revwalk/ObjectReachabilityChecker;->areAllReachable(Ljava/util/Collection;Ljava/util/stream/Stream;)Ljava/util/Optional;

    move-result-object p1

    .line 2022
    invoke-virtual {p1}, Ljava/util/Optional;->isPresent()Z

    move-result p2
    :try_end_b1
    .catchall {:try_start_86 .. :try_end_b1} :catchall_c8

    if-nez p2, :cond_bc

    if-eqz p0, :cond_b8

    .line 2025
    :try_start_b5
    invoke-virtual {p0}, Lorg/eclipse/jgit/revwalk/ObjectWalk;->close()V
    :try_end_b8
    .catchall {:try_start_b5 .. :try_end_b8} :catchall_d0

    .line 2044
    :cond_b8
    :try_start_b8
    invoke-virtual {v2}, Lorg/eclipse/jgit/revwalk/RevWalk;->close()V
    :try_end_bb
    .catchall {:try_start_b8 .. :try_end_bb} :catchall_11d

    return-void

    .line 2023
    :cond_bc
    :try_start_bc
    new-instance p2, Lorg/eclipse/jgit/transport/WantNotValidException;

    invoke-virtual {p1}, Ljava/util/Optional;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/eclipse/jgit/lib/AnyObjectId;

    invoke-direct {p2, p1}, Lorg/eclipse/jgit/transport/WantNotValidException;-><init>(Lorg/eclipse/jgit/lib/AnyObjectId;)V

    throw p2
    :try_end_c8
    .catchall {:try_start_bc .. :try_end_c8} :catchall_c8

    :catchall_c8
    move-exception p1

    move-object v1, p1

    if-eqz p0, :cond_cf

    .line 2025
    :try_start_cc
    invoke-virtual {p0}, Lorg/eclipse/jgit/revwalk/ObjectWalk;->close()V

    :cond_cf
    throw v1
    :try_end_d0
    .catchall {:try_start_cc .. :try_end_d0} :catchall_d0

    :catchall_d0
    move-exception p0

    if-eqz v1, :cond_d9

    if-eq v1, p0, :cond_d8

    :try_start_d5
    invoke-virtual {v1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_d8
    move-object p0, v1

    :cond_d9
    throw p0

    .line 2031
    :cond_da
    invoke-virtual {v0, v2}, Lorg/eclipse/jgit/lib/ObjectReader;->createReachabilityChecker(Lorg/eclipse/jgit/revwalk/RevWalk;)Lorg/eclipse/jgit/revwalk/ReachabilityChecker;

    move-result-object p0

    .line 2033
    invoke-static {p2}, Lorg/eclipse/jgit/transport/UploadPack;->importantRefsFirst(Ljava/util/Collection;)Ljava/util/stream/Stream;

    move-result-object p1

    .line 2034
    new-instance p2, Lorg/eclipse/jgit/transport/UploadPack$$ExternalSyntheticLambda21;

    invoke-direct {p2}, Lorg/eclipse/jgit/transport/UploadPack$$ExternalSyntheticLambda21;-><init>()V

    invoke-interface {p1, p2}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object p1

    .line 2035
    new-instance p2, Lorg/eclipse/jgit/transport/UploadPack$$ExternalSyntheticLambda2;

    invoke-direct {p2, v2}, Lorg/eclipse/jgit/transport/UploadPack$$ExternalSyntheticLambda2;-><init>(Lorg/eclipse/jgit/revwalk/RevWalk;)V

    invoke-interface {p1, p2}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object p1

    .line 2036
    new-instance p2, Lorg/eclipse/jgit/transport/UploadPack$$ExternalSyntheticLambda3;

    invoke-direct {p2}, Lorg/eclipse/jgit/transport/UploadPack$$ExternalSyntheticLambda3;-><init>()V

    invoke-interface {p1, p2}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object p1

    .line 2039
    invoke-interface {p0, v4, p1}, Lorg/eclipse/jgit/revwalk/ReachabilityChecker;->areAllReachable(Ljava/util/Collection;Ljava/util/stream/Stream;)Ljava/util/Optional;

    move-result-object p0

    .line 2040
    invoke-virtual {p0}, Ljava/util/Optional;->isPresent()Z

    move-result p1
    :try_end_105
    .catchall {:try_start_d5 .. :try_end_105} :catchall_117

    if-nez p1, :cond_10b

    .line 2044
    :try_start_107
    invoke-virtual {v2}, Lorg/eclipse/jgit/revwalk/RevWalk;->close()V
    :try_end_10a
    .catchall {:try_start_107 .. :try_end_10a} :catchall_11d

    return-void

    .line 2041
    :cond_10b
    :try_start_10b
    new-instance p1, Lorg/eclipse/jgit/transport/WantNotValidException;

    invoke-virtual {p0}, Ljava/util/Optional;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lorg/eclipse/jgit/lib/AnyObjectId;

    invoke-direct {p1, p0}, Lorg/eclipse/jgit/transport/WantNotValidException;-><init>(Lorg/eclipse/jgit/lib/AnyObjectId;)V

    throw p1
    :try_end_117
    .catchall {:try_start_10b .. :try_end_117} :catchall_117

    :catchall_117
    move-exception p0

    move-object v1, p0

    .line 2044
    :try_start_119
    invoke-virtual {v2}, Lorg/eclipse/jgit/revwalk/RevWalk;->close()V

    throw v1
    :try_end_11d
    .catchall {:try_start_119 .. :try_end_11d} :catchall_11d

    :catchall_11d
    move-exception p0

    if-eqz v1, :cond_126

    if-eq v1, p0, :cond_125

    :try_start_122
    invoke-virtual {v1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_125
    move-object p0, v1

    :cond_126
    throw p0
    :try_end_127
    .catch Lorg/eclipse/jgit/errors/MissingObjectException; {:try_start_122 .. :try_end_127} :catch_127

    :catch_127
    move-exception p0

    .line 2045
    new-instance p1, Lorg/eclipse/jgit/transport/WantNotValidException;

    invoke-virtual {p0}, Lorg/eclipse/jgit/errors/MissingObjectException;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p2

    invoke-direct {p1, p2, p0}, Lorg/eclipse/jgit/transport/WantNotValidException;-><init>(Lorg/eclipse/jgit/lib/AnyObjectId;Ljava/lang/Throwable;)V

    throw p1
.end method

.method private computeShallowsAndUnshallows(Lorg/eclipse/jgit/transport/FetchRequest;Lorg/eclipse/jgit/transport/UploadPack$IOConsumer;Lorg/eclipse/jgit/transport/UploadPack$IOConsumer;Ljava/util/List;)V
    .registers 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/transport/FetchRequest;",
            "Lorg/eclipse/jgit/transport/UploadPack$IOConsumer<",
            "Lorg/eclipse/jgit/lib/ObjectId;",
            ">;",
            "Lorg/eclipse/jgit/transport/UploadPack$IOConsumer<",
            "Lorg/eclipse/jgit/lib/ObjectId;",
            ">;",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/lib/ObjectId;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1410
    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/FetchRequest;->getClientCapabilities()Ljava/util/Set;

    move-result-object v0

    const-string v1, "deepen-relative"

    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_b1

    .line 1415
    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/FetchRequest;->getDepth()I

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_17

    const v0, 0x7fffffff

    goto :goto_1c

    .line 1416
    :cond_17
    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/FetchRequest;->getDepth()I

    move-result v0

    sub-int/2addr v0, v1

    :goto_1c
    const/4 v2, 0x0

    .line 1417
    :try_start_1d
    new-instance v3, Lorg/eclipse/jgit/revwalk/DepthWalk$RevWalk;

    .line 1418
    iget-object v4, p0, Lorg/eclipse/jgit/transport/UploadPack;->walk:Lorg/eclipse/jgit/revwalk/RevWalk;

    invoke-virtual {v4}, Lorg/eclipse/jgit/revwalk/RevWalk;->getObjectReader()Lorg/eclipse/jgit/lib/ObjectReader;

    move-result-object v4

    .line 1417
    invoke-direct {v3, v4, v0}, Lorg/eclipse/jgit/revwalk/DepthWalk$RevWalk;-><init>(Lorg/eclipse/jgit/lib/ObjectReader;I)V
    :try_end_28
    .catchall {:try_start_1d .. :try_end_28} :catchall_a7

    .line 1420
    :try_start_28
    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/FetchRequest;->getDeepenSince()I

    move-result v4

    invoke-virtual {v3, v4}, Lorg/eclipse/jgit/revwalk/DepthWalk$RevWalk;->setDeepenSince(I)V

    .line 1423
    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/FetchRequest;->getWantIds()Ljava/util/Set;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :catch_37
    :goto_37
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-nez v5, :cond_93

    .line 1431
    invoke-virtual {v3, p4}, Lorg/eclipse/jgit/revwalk/DepthWalk$RevWalk;->setDeepenNots(Ljava/util/List;)V

    const/4 p4, 0x0

    move v4, p4

    .line 1435
    :goto_42
    invoke-virtual {v3}, Lorg/eclipse/jgit/revwalk/DepthWalk$RevWalk;->next()Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object v5
    :try_end_46
    .catchall {:try_start_28 .. :try_end_46} :catchall_a1

    if-nez v5, :cond_5a

    if-eqz v4, :cond_4e

    .line 1457
    :try_start_4a
    invoke-virtual {v3}, Lorg/eclipse/jgit/revwalk/DepthWalk$RevWalk;->close()V
    :try_end_4d
    .catchall {:try_start_4a .. :try_end_4d} :catchall_a7

    return-void

    .line 1454
    :cond_4e
    :try_start_4e
    new-instance p1, Lorg/eclipse/jgit/errors/PackProtocolException;

    .line 1455
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p2

    iget-object p2, p2, Lorg/eclipse/jgit/internal/JGitText;->noCommitsSelectedForShallow:Ljava/lang/String;

    .line 1454
    invoke-direct {p1, p2}, Lorg/eclipse/jgit/errors/PackProtocolException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 1436
    :cond_5a
    check-cast v5, Lorg/eclipse/jgit/revwalk/DepthWalk$Commit;

    .line 1439
    invoke-virtual {v5}, Lorg/eclipse/jgit/revwalk/DepthWalk$Commit;->getDepth()I

    move-result v4

    if-eq v4, v0, :cond_6a

    invoke-virtual {v5}, Lorg/eclipse/jgit/revwalk/DepthWalk$Commit;->isBoundary()Z

    move-result v4

    if-nez v4, :cond_6a

    move v4, p4

    goto :goto_6b

    :cond_6a
    move v4, v1

    :goto_6b
    if-eqz v4, :cond_7e

    .line 1443
    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/FetchRequest;->getClientShallowCommits()Ljava/util/Set;

    move-result-object v6

    invoke-interface {v6, v5}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_7e

    .line 1444
    invoke-virtual {v5}, Lorg/eclipse/jgit/revwalk/DepthWalk$Commit;->copy()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v6

    invoke-interface {p2, v6}, Lorg/eclipse/jgit/transport/UploadPack$IOConsumer;->accept(Ljava/lang/Object;)V

    :cond_7e
    if-nez v4, :cond_91

    .line 1449
    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/FetchRequest;->getClientShallowCommits()Ljava/util/Set;

    move-result-object v4

    invoke-interface {v4, v5}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_91

    .line 1450
    invoke-virtual {v5}, Lorg/eclipse/jgit/revwalk/DepthWalk$Commit;->copy()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v4

    invoke-interface {p3, v4}, Lorg/eclipse/jgit/transport/UploadPack$IOConsumer;->accept(Ljava/lang/Object;)V

    :cond_91
    move v4, v1

    goto :goto_42

    .line 1423
    :cond_93
    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lorg/eclipse/jgit/lib/ObjectId;
    :try_end_99
    .catchall {:try_start_4e .. :try_end_99} :catchall_a1

    .line 1425
    :try_start_99
    invoke-virtual {v3, v5}, Lorg/eclipse/jgit/revwalk/DepthWalk$RevWalk;->parseCommit(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object v5

    invoke-virtual {v3, v5}, Lorg/eclipse/jgit/revwalk/DepthWalk$RevWalk;->markRoot(Lorg/eclipse/jgit/revwalk/RevCommit;)V
    :try_end_a0
    .catch Lorg/eclipse/jgit/errors/IncorrectObjectTypeException; {:try_start_99 .. :try_end_a0} :catch_37
    .catchall {:try_start_99 .. :try_end_a0} :catchall_a1

    goto :goto_37

    :catchall_a1
    move-exception p1

    move-object v2, p1

    .line 1457
    :try_start_a3
    invoke-virtual {v3}, Lorg/eclipse/jgit/revwalk/DepthWalk$RevWalk;->close()V

    throw v2
    :try_end_a7
    .catchall {:try_start_a3 .. :try_end_a7} :catchall_a7

    :catchall_a7
    move-exception p1

    if-eqz v2, :cond_b0

    if-eq v2, p1, :cond_af

    invoke-virtual {v2, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_af
    move-object p1, v2

    :cond_b0
    throw p1

    .line 1412
    :cond_b1
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p1}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p1
.end method

.method private exactRefs(Ljava/util/List;)Ljava/util/Map;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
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

    .line 953
    iget-object v0, p0, Lorg/eclipse/jgit/transport/UploadPack;->refs:Ljava/util/Map;

    if-eqz v0, :cond_9

    .line 954
    invoke-static {v0, p1}, Lorg/eclipse/jgit/transport/UploadPack;->mapRefs(Ljava/util/Map;Ljava/util/List;)Ljava/util/Map;

    move-result-object p1

    return-object p1

    .line 956
    :cond_9
    iget-boolean v0, p0, Lorg/eclipse/jgit/transport/UploadPack;->advertiseRefsHookCalled:Z

    if-nez v0, :cond_15

    .line 957
    iget-object v0, p0, Lorg/eclipse/jgit/transport/UploadPack;->advertiseRefsHook:Lorg/eclipse/jgit/transport/AdvertiseRefsHook;

    invoke-interface {v0, p0}, Lorg/eclipse/jgit/transport/AdvertiseRefsHook;->advertiseRefs(Lorg/eclipse/jgit/transport/UploadPack;)V

    const/4 v0, 0x1

    .line 958
    iput-boolean v0, p0, Lorg/eclipse/jgit/transport/UploadPack;->advertiseRefsHookCalled:Z

    .line 960
    :cond_15
    iget-object v0, p0, Lorg/eclipse/jgit/transport/UploadPack;->refs:Ljava/util/Map;

    if-nez v0, :cond_3f

    .line 961
    iget-object v0, p0, Lorg/eclipse/jgit/transport/UploadPack;->refFilter:Lorg/eclipse/jgit/transport/RefFilter;

    sget-object v1, Lorg/eclipse/jgit/transport/RefFilter;->DEFAULT:Lorg/eclipse/jgit/transport/RefFilter;

    if-ne v0, v1, :cond_3f

    .line 962
    iget-object v0, p0, Lorg/eclipse/jgit/transport/UploadPack;->transferConfig:Lorg/eclipse/jgit/transport/TransferConfig;

    invoke-virtual {v0}, Lorg/eclipse/jgit/transport/TransferConfig;->hasDefaultRefFilter()Z

    move-result v0

    if-eqz v0, :cond_3f

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/String;

    .line 964
    invoke-interface {p1, v0}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Ljava/lang/String;

    .line 965
    iget-object v0, p0, Lorg/eclipse/jgit/transport/UploadPack;->db:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/Repository;->getRefDatabase()Lorg/eclipse/jgit/lib/RefDatabase;

    move-result-object v0

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/lib/RefDatabase;->exactRef([Ljava/lang/String;)Ljava/util/Map;

    move-result-object p1

    invoke-static {p1}, Ljava/util/Collections;->unmodifiableMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object p1

    return-object p1

    .line 967
    :cond_3f
    invoke-direct {p0}, Lorg/eclipse/jgit/transport/UploadPack;->getAdvertisedOrDefaultRefs()Ljava/util/Map;

    move-result-object v0

    invoke-static {v0, p1}, Lorg/eclipse/jgit/transport/UploadPack;->mapRefs(Ljava/util/Map;Ljava/util/List;)Ljava/util/Map;

    move-result-object p1

    return-object p1
.end method

.method private fetchV2(Lorg/eclipse/jgit/transport/PacketLineOut;)V
    .registers 21
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v7, p0

    move-object/from16 v6, p1

    .line 1139
    iget-object v0, v7, Lorg/eclipse/jgit/transport/UploadPack;->requestValidator:Lorg/eclipse/jgit/transport/UploadPack$RequestValidator;

    instance-of v1, v0, Lorg/eclipse/jgit/transport/UploadPack$TipRequestValidator;

    if-nez v1, :cond_22

    .line 1140
    instance-of v1, v0, Lorg/eclipse/jgit/transport/UploadPack$ReachableCommitTipRequestValidator;

    if-nez v1, :cond_22

    .line 1141
    instance-of v0, v0, Lorg/eclipse/jgit/transport/UploadPack$AnyRequestValidator;

    if-eqz v0, :cond_13

    goto :goto_22

    .line 1144
    :cond_13
    invoke-direct/range {p0 .. p0}, Lorg/eclipse/jgit/transport/UploadPack;->getAdvertisedOrDefaultRefs()Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-static {v0}, Lorg/eclipse/jgit/transport/UploadPack;->refIdSet(Ljava/util/Collection;)Ljava/util/Set;

    move-result-object v0

    iput-object v0, v7, Lorg/eclipse/jgit/transport/UploadPack;->advertised:Ljava/util/Set;

    goto :goto_28

    .line 1142
    :cond_22
    :goto_22
    invoke-static {}, Ljava/util/Collections;->emptySet()Ljava/util/Set;

    move-result-object v0

    iput-object v0, v7, Lorg/eclipse/jgit/transport/UploadPack;->advertised:Ljava/util/Set;

    .line 1147
    :goto_28
    new-instance v8, Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;

    invoke-direct {v8}, Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;-><init>()V

    .line 1148
    invoke-static {}, Ljava/time/Instant;->now()Ljava/time/Instant;

    move-result-object v9

    .line 1150
    new-instance v0, Lorg/eclipse/jgit/transport/ProtocolV2Parser;

    iget-object v1, v7, Lorg/eclipse/jgit/transport/UploadPack;->transferConfig:Lorg/eclipse/jgit/transport/TransferConfig;

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/transport/ProtocolV2Parser;-><init>(Lorg/eclipse/jgit/transport/TransferConfig;)V

    .line 1151
    iget-object v1, v7, Lorg/eclipse/jgit/transport/UploadPack;->pckIn:Lorg/eclipse/jgit/transport/PacketLineIn;

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/transport/ProtocolV2Parser;->parseFetchRequest(Lorg/eclipse/jgit/transport/PacketLineIn;)Lorg/eclipse/jgit/transport/FetchV2Request;

    move-result-object v10

    .line 1152
    iput-object v10, v7, Lorg/eclipse/jgit/transport/UploadPack;->currentRequest:Lorg/eclipse/jgit/transport/FetchRequest;

    .line 1153
    iget-object v0, v7, Lorg/eclipse/jgit/transport/UploadPack;->rawOut:Lorg/eclipse/jgit/transport/UploadPack$ResponseBufferedOutputStream;

    invoke-virtual {v0}, Lorg/eclipse/jgit/transport/UploadPack$ResponseBufferedOutputStream;->stopBuffering()V

    .line 1155
    iget-object v0, v7, Lorg/eclipse/jgit/transport/UploadPack;->protocolV2Hook:Lorg/eclipse/jgit/transport/ProtocolV2Hook;

    invoke-interface {v0, v10}, Lorg/eclipse/jgit/transport/ProtocolV2Hook;->onFetch(Lorg/eclipse/jgit/transport/FetchV2Request;)V

    .line 1157
    invoke-virtual {v10}, Lorg/eclipse/jgit/transport/FetchV2Request;->getSidebandAll()Z

    move-result v0

    const/4 v11, 0x1

    if-eqz v0, :cond_54

    .line 1158
    invoke-virtual {v6, v11}, Lorg/eclipse/jgit/transport/PacketLineOut;->setUsingSideband(Z)V

    .line 1163
    :cond_54
    new-instance v12, Ljava/util/ArrayList;

    invoke-direct {v12}, Ljava/util/ArrayList;-><init>()V

    .line 1164
    invoke-virtual {v10}, Lorg/eclipse/jgit/transport/FetchV2Request;->getDeepenNotRefs()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_61
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const/4 v13, 0x0

    if-nez v1, :cond_299

    .line 1173
    invoke-direct {v7, v10}, Lorg/eclipse/jgit/transport/UploadPack;->wantedRefs(Lorg/eclipse/jgit/transport/FetchV2Request;)Ljava/util/Map;

    move-result-object v14

    .line 1175
    invoke-virtual {v10}, Lorg/eclipse/jgit/transport/FetchV2Request;->getWantIds()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v14}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 1176
    invoke-virtual {v10}, Lorg/eclipse/jgit/transport/FetchV2Request;->getWantIds()Ljava/util/Set;

    move-result-object v0

    iput-object v0, v7, Lorg/eclipse/jgit/transport/UploadPack;->wantIds:Ljava/util/Set;

    .line 1179
    invoke-virtual {v10}, Lorg/eclipse/jgit/transport/FetchV2Request;->getDepth()I

    move-result v0

    if-nez v0, :cond_95

    .line 1180
    invoke-virtual {v10}, Lorg/eclipse/jgit/transport/FetchV2Request;->getDeepenSince()I

    move-result v0

    if-nez v0, :cond_95

    .line 1181
    invoke-virtual {v10}, Lorg/eclipse/jgit/transport/FetchV2Request;->getDeepenNotRefs()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_95

    move v15, v13

    goto :goto_96

    :cond_95
    move v15, v11

    .line 1182
    :goto_96
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 1183
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 1185
    invoke-virtual {v10}, Lorg/eclipse/jgit/transport/FetchV2Request;->getClientShallowCommits()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_b1

    .line 1186
    invoke-virtual {v10}, Lorg/eclipse/jgit/transport/FetchV2Request;->getClientShallowCommits()Ljava/util/Set;

    move-result-object v0

    invoke-direct {v7, v0}, Lorg/eclipse/jgit/transport/UploadPack;->verifyClientShallow(Ljava/util/Set;)V

    :cond_b1
    if-eqz v15, :cond_c0

    .line 1190
    new-instance v0, Lorg/eclipse/jgit/transport/UploadPack$$ExternalSyntheticLambda13;

    invoke-direct {v0, v5}, Lorg/eclipse/jgit/transport/UploadPack$$ExternalSyntheticLambda13;-><init>(Ljava/util/List;)V

    .line 1191
    new-instance v1, Lorg/eclipse/jgit/transport/UploadPack$$ExternalSyntheticLambda14;

    invoke-direct {v1, v4}, Lorg/eclipse/jgit/transport/UploadPack$$ExternalSyntheticLambda14;-><init>(Ljava/util/List;)V

    .line 1189
    invoke-direct {v7, v10, v0, v1, v12}, Lorg/eclipse/jgit/transport/UploadPack;->computeShallowsAndUnshallows(Lorg/eclipse/jgit/transport/FetchRequest;Lorg/eclipse/jgit/transport/UploadPack$IOConsumer;Lorg/eclipse/jgit/transport/UploadPack$IOConsumer;Ljava/util/List;)V

    .line 1194
    :cond_c0
    invoke-virtual {v10}, Lorg/eclipse/jgit/transport/FetchV2Request;->getClientShallowCommits()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_d3

    .line 1195
    iget-object v0, v7, Lorg/eclipse/jgit/transport/UploadPack;->walk:Lorg/eclipse/jgit/revwalk/RevWalk;

    invoke-virtual {v10}, Lorg/eclipse/jgit/transport/FetchV2Request;->getClientShallowCommits()Ljava/util/Set;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/revwalk/RevWalk;->assumeShallow(Ljava/util/Collection;)V

    .line 1197
    :cond_d3
    invoke-virtual {v10}, Lorg/eclipse/jgit/transport/FetchV2Request;->wasDoneReceived()Z

    move-result v0

    if-eqz v0, :cond_102

    .line 1199
    invoke-virtual {v10}, Lorg/eclipse/jgit/transport/FetchV2Request;->getPeerHas()Ljava/util/List;

    move-result-object v1

    invoke-static {}, Lorg/eclipse/jgit/lib/ObjectId;->zeroId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v2

    .line 1200
    new-instance v3, Lorg/eclipse/jgit/transport/PacketLineOut;

    sget-object v0, Lorg/eclipse/jgit/util/io/NullOutputStream;->INSTANCE:Lorg/eclipse/jgit/util/io/NullOutputStream;

    invoke-direct {v3, v0, v13}, Lorg/eclipse/jgit/transport/PacketLineOut;-><init>(Ljava/io/OutputStream;Z)V

    .line 1201
    invoke-virtual {v10}, Lorg/eclipse/jgit/transport/FetchV2Request;->wasWaitForDoneReceived()Z

    move-result v0

    if-eqz v0, :cond_f1

    sget-object v0, Lorg/eclipse/jgit/transport/UploadPack$Option;->WAIT_FOR_DONE:Lorg/eclipse/jgit/transport/UploadPack$Option;

    goto :goto_f3

    :cond_f1
    sget-object v0, Lorg/eclipse/jgit/transport/UploadPack$Option;->NONE:Lorg/eclipse/jgit/transport/UploadPack$Option;

    :goto_f3
    move-object/from16 v16, v0

    move-object/from16 v0, p0

    move-object/from16 v17, v4

    move-object v4, v8

    move-object/from16 v18, v5

    move-object/from16 v5, v16

    .line 1198
    invoke-direct/range {v0 .. v5}, Lorg/eclipse/jgit/transport/UploadPack;->processHaveLines(Ljava/util/List;Lorg/eclipse/jgit/lib/ObjectId;Lorg/eclipse/jgit/transport/PacketLineOut;Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;Lorg/eclipse/jgit/transport/UploadPack$Option;)Lorg/eclipse/jgit/lib/ObjectId;

    goto :goto_150

    :cond_102
    move-object/from16 v17, v4

    move-object/from16 v18, v5

    const-string v0, "acknowledgments\n"

    .line 1203
    invoke-virtual {v6, v0}, Lorg/eclipse/jgit/transport/PacketLineOut;->writeString(Ljava/lang/String;)V

    .line 1205
    invoke-virtual {v10}, Lorg/eclipse/jgit/transport/FetchV2Request;->getPeerHas()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_113
    :goto_113
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_269

    .line 1210
    invoke-virtual {v10}, Lorg/eclipse/jgit/transport/FetchV2Request;->getPeerHas()Ljava/util/List;

    move-result-object v1

    invoke-static {}, Lorg/eclipse/jgit/lib/ObjectId;->zeroId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v2

    .line 1211
    new-instance v3, Lorg/eclipse/jgit/transport/PacketLineOut;

    sget-object v0, Lorg/eclipse/jgit/util/io/NullOutputStream;->INSTANCE:Lorg/eclipse/jgit/util/io/NullOutputStream;

    invoke-direct {v3, v0, v13}, Lorg/eclipse/jgit/transport/PacketLineOut;-><init>(Ljava/io/OutputStream;Z)V

    .line 1212
    sget-object v5, Lorg/eclipse/jgit/transport/UploadPack$Option;->NONE:Lorg/eclipse/jgit/transport/UploadPack$Option;

    move-object/from16 v0, p0

    move-object v4, v8

    .line 1210
    invoke-direct/range {v0 .. v5}, Lorg/eclipse/jgit/transport/UploadPack;->processHaveLines(Ljava/util/List;Lorg/eclipse/jgit/lib/ObjectId;Lorg/eclipse/jgit/transport/PacketLineOut;Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;Lorg/eclipse/jgit/transport/UploadPack$Option;)Lorg/eclipse/jgit/lib/ObjectId;

    .line 1213
    invoke-virtual {v10}, Lorg/eclipse/jgit/transport/FetchV2Request;->wasWaitForDoneReceived()Z

    move-result v0

    if-nez v0, :cond_142

    invoke-direct/range {p0 .. p0}, Lorg/eclipse/jgit/transport/UploadPack;->okToGiveUp()Z

    move-result v0

    if-eqz v0, :cond_142

    const-string v0, "ready\n"

    .line 1214
    invoke-virtual {v6, v0}, Lorg/eclipse/jgit/transport/PacketLineOut;->writeString(Ljava/lang/String;)V

    goto :goto_14f

    .line 1215
    :cond_142
    iget-object v0, v7, Lorg/eclipse/jgit/transport/UploadPack;->commonBase:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_14f

    const-string v0, "NAK\n"

    .line 1216
    invoke-virtual {v6, v0}, Lorg/eclipse/jgit/transport/PacketLineOut;->writeString(Ljava/lang/String;)V

    :cond_14f
    :goto_14f
    move v13, v11

    .line 1221
    :goto_150
    invoke-virtual {v10}, Lorg/eclipse/jgit/transport/FetchV2Request;->wasDoneReceived()Z

    move-result v0

    if-nez v0, :cond_168

    invoke-virtual {v10}, Lorg/eclipse/jgit/transport/FetchV2Request;->wasWaitForDoneReceived()Z

    move-result v0

    if-nez v0, :cond_163

    invoke-direct/range {p0 .. p0}, Lorg/eclipse/jgit/transport/UploadPack;->okToGiveUp()Z

    move-result v0

    if-eqz v0, :cond_163

    goto :goto_168

    .line 1270
    :cond_163
    invoke-virtual/range {p1 .. p1}, Lorg/eclipse/jgit/transport/PacketLineOut;->end()V

    goto/16 :goto_268

    :cond_168
    :goto_168
    const/16 v0, 0xa

    if-eqz v15, :cond_1ce

    if-eqz v13, :cond_171

    .line 1224
    invoke-virtual/range {p1 .. p1}, Lorg/eclipse/jgit/transport/PacketLineOut;->writeDelim()V

    :cond_171
    const-string v1, "shallow-info\n"

    .line 1225
    invoke-virtual {v6, v1}, Lorg/eclipse/jgit/transport/PacketLineOut;->writeString(Ljava/lang/String;)V

    .line 1226
    invoke-interface/range {v18 .. v18}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_17a
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_1ad

    .line 1229
    invoke-interface/range {v17 .. v17}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_184
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_18c

    move v13, v11

    goto :goto_1ce

    :cond_18c
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/eclipse/jgit/lib/ObjectId;

    .line 1230
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "unshallow "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/ObjectId;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v6, v1}, Lorg/eclipse/jgit/transport/PacketLineOut;->writeString(Ljava/lang/String;)V

    goto :goto_184

    .line 1226
    :cond_1ad
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/eclipse/jgit/lib/ObjectId;

    .line 1227
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "shallow "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Lorg/eclipse/jgit/lib/ObjectId;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v6, v2}, Lorg/eclipse/jgit/transport/PacketLineOut;->writeString(Ljava/lang/String;)V

    goto :goto_17a

    .line 1235
    :cond_1ce
    :goto_1ce
    invoke-interface {v14}, Ljava/util/Map;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_222

    if-eqz v13, :cond_1d9

    .line 1237
    invoke-virtual/range {p1 .. p1}, Lorg/eclipse/jgit/transport/PacketLineOut;->writeDelim()V

    :cond_1d9
    const-string v1, "wanted-refs\n"

    .line 1239
    invoke-virtual {v6, v1}, Lorg/eclipse/jgit/transport/PacketLineOut;->writeString(Ljava/lang/String;)V

    .line 1241
    invoke-interface {v14}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    .line 1240
    :goto_1e6
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_1ed

    goto :goto_223

    .line 1241
    :cond_1ed
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    .line 1242
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/eclipse/jgit/lib/ObjectId;

    invoke-virtual {v4}, Lorg/eclipse/jgit/lib/ObjectId;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/16 v4, 0x20

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 1243
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 1242
    invoke-virtual {v6, v2}, Lorg/eclipse/jgit/transport/PacketLineOut;->writeString(Ljava/lang/String;)V

    goto :goto_1e6

    :cond_222
    move v11, v13

    :goto_223
    if-eqz v11, :cond_228

    .line 1249
    invoke-virtual/range {p1 .. p1}, Lorg/eclipse/jgit/transport/PacketLineOut;->writeDelim()V

    .line 1250
    :cond_228
    invoke-virtual/range {p1 .. p1}, Lorg/eclipse/jgit/transport/PacketLineOut;->isUsingSideband()Z

    move-result v0

    if-nez v0, :cond_233

    const-string v0, "packfile\n"

    .line 1253
    invoke-virtual {v6, v0}, Lorg/eclipse/jgit/transport/PacketLineOut;->writeString(Ljava/lang/String;)V

    .line 1258
    :cond_233
    invoke-static {}, Ljava/time/Instant;->now()Ljava/time/Instant;

    move-result-object v0

    invoke-static {v9, v0}, Ljava/time/Duration;->between(Ljava/time/temporal/Temporal;Ljava/time/temporal/Temporal;)Ljava/time/Duration;

    move-result-object v0

    invoke-virtual {v0}, Ljava/time/Duration;->toMillis()J

    move-result-wide v0

    .line 1257
    iput-wide v0, v8, Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;->timeNegotiating:J

    .line 1262
    invoke-virtual {v10}, Lorg/eclipse/jgit/transport/FetchV2Request;->getClientCapabilities()Ljava/util/Set;

    move-result-object v0

    const-string v1, "include-tag"

    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_25a

    .line 1263
    iget-object v0, v7, Lorg/eclipse/jgit/transport/UploadPack;->db:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/Repository;->getRefDatabase()Lorg/eclipse/jgit/lib/RefDatabase;

    move-result-object v0

    const-string v1, "refs/tags/"

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/lib/RefDatabase;->getRefsByPrefix(Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    goto :goto_25b

    :cond_25a
    const/4 v0, 0x0

    :goto_25b
    move-object v3, v0

    move-object/from16 v0, p0

    move-object v1, v8

    move-object v2, v10

    move-object/from16 v4, v17

    move-object v5, v12

    move-object/from16 v6, p1

    .line 1260
    invoke-direct/range {v0 .. v6}, Lorg/eclipse/jgit/transport/UploadPack;->sendPack(Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;Lorg/eclipse/jgit/transport/FetchRequest;Ljava/util/Collection;Ljava/util/List;Ljava/util/List;Lorg/eclipse/jgit/transport/PacketLineOut;)V

    :goto_268
    return-void

    .line 1205
    :cond_269
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/lib/ObjectId;

    .line 1206
    iget-object v2, v7, Lorg/eclipse/jgit/transport/UploadPack;->walk:Lorg/eclipse/jgit/revwalk/RevWalk;

    invoke-virtual {v2}, Lorg/eclipse/jgit/revwalk/RevWalk;->getObjectReader()Lorg/eclipse/jgit/lib/ObjectReader;

    move-result-object v2

    invoke-virtual {v2, v0}, Lorg/eclipse/jgit/lib/ObjectReader;->has(Lorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result v2

    if-eqz v2, :cond_113

    .line 1207
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "ACK "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/ObjectId;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "\n"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v6, v0}, Lorg/eclipse/jgit/transport/PacketLineOut;->writeString(Ljava/lang/String;)V

    goto/16 :goto_113

    .line 1164
    :cond_299
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 1165
    invoke-direct {v7, v1}, Lorg/eclipse/jgit/transport/UploadPack;->findRef(Ljava/lang/String;)Lorg/eclipse/jgit/lib/Ref;

    move-result-object v2

    if-eqz v2, :cond_2ae

    .line 1170
    invoke-interface {v2}, Lorg/eclipse/jgit/lib/Ref;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v1

    invoke-interface {v12, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto/16 :goto_61

    .line 1167
    :cond_2ae
    new-instance v0, Lorg/eclipse/jgit/errors/PackProtocolException;

    .line 1168
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v2

    iget-object v2, v2, Lorg/eclipse/jgit/internal/JGitText;->invalidRefName:Ljava/lang/String;

    new-array v3, v11, [Ljava/lang/Object;

    aput-object v1, v3, v13

    invoke-static {v2, v3}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 1167
    invoke-direct {v0, v1}, Lorg/eclipse/jgit/errors/PackProtocolException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private findRef(Ljava/lang/String;)Lorg/eclipse/jgit/lib/Ref;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .annotation runtime Lorg/eclipse/jgit/annotations/Nullable;
    .end annotation

    .line 986
    iget-object v0, p0, Lorg/eclipse/jgit/transport/UploadPack;->refs:Ljava/util/Map;

    if-eqz v0, :cond_9

    .line 987
    invoke-static {v0, p1}, Lorg/eclipse/jgit/lib/RefDatabase;->findRef(Ljava/util/Map;Ljava/lang/String;)Lorg/eclipse/jgit/lib/Ref;

    move-result-object p1

    return-object p1

    .line 989
    :cond_9
    iget-boolean v0, p0, Lorg/eclipse/jgit/transport/UploadPack;->advertiseRefsHookCalled:Z

    if-nez v0, :cond_15

    .line 990
    iget-object v0, p0, Lorg/eclipse/jgit/transport/UploadPack;->advertiseRefsHook:Lorg/eclipse/jgit/transport/AdvertiseRefsHook;

    invoke-interface {v0, p0}, Lorg/eclipse/jgit/transport/AdvertiseRefsHook;->advertiseRefs(Lorg/eclipse/jgit/transport/UploadPack;)V

    const/4 v0, 0x1

    .line 991
    iput-boolean v0, p0, Lorg/eclipse/jgit/transport/UploadPack;->advertiseRefsHookCalled:Z

    .line 993
    :cond_15
    iget-object v0, p0, Lorg/eclipse/jgit/transport/UploadPack;->refs:Ljava/util/Map;

    if-nez v0, :cond_32

    .line 994
    iget-object v0, p0, Lorg/eclipse/jgit/transport/UploadPack;->refFilter:Lorg/eclipse/jgit/transport/RefFilter;

    sget-object v1, Lorg/eclipse/jgit/transport/RefFilter;->DEFAULT:Lorg/eclipse/jgit/transport/RefFilter;

    if-ne v0, v1, :cond_32

    .line 995
    iget-object v0, p0, Lorg/eclipse/jgit/transport/UploadPack;->transferConfig:Lorg/eclipse/jgit/transport/TransferConfig;

    invoke-virtual {v0}, Lorg/eclipse/jgit/transport/TransferConfig;->hasDefaultRefFilter()Z

    move-result v0

    if-eqz v0, :cond_32

    .line 997
    iget-object v0, p0, Lorg/eclipse/jgit/transport/UploadPack;->db:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/Repository;->getRefDatabase()Lorg/eclipse/jgit/lib/RefDatabase;

    move-result-object v0

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/lib/RefDatabase;->findRef(Ljava/lang/String;)Lorg/eclipse/jgit/lib/Ref;

    move-result-object p1

    return-object p1

    .line 999
    :cond_32
    invoke-direct {p0}, Lorg/eclipse/jgit/transport/UploadPack;->getAdvertisedOrDefaultRefs()Ljava/util/Map;

    move-result-object v0

    invoke-static {v0, p1}, Lorg/eclipse/jgit/lib/RefDatabase;->findRef(Ljava/util/Map;Ljava/lang/String;)Lorg/eclipse/jgit/lib/Ref;

    move-result-object p1

    return-object p1
.end method

.method private static findSymrefs(Lorg/eclipse/jgit/transport/RefAdvertiser;Ljava/util/Map;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/transport/RefAdvertiser;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/eclipse/jgit/lib/Ref;",
            ">;)V"
        }
    .end annotation

    const-string v0, "HEAD"

    .line 2419
    invoke-interface {p1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/eclipse/jgit/lib/Ref;

    if-eqz p1, :cond_1b

    .line 2420
    invoke-interface {p1}, Lorg/eclipse/jgit/lib/Ref;->isSymbolic()Z

    move-result v1

    if-eqz v1, :cond_1b

    .line 2421
    invoke-interface {p1}, Lorg/eclipse/jgit/lib/Ref;->getLeaf()Lorg/eclipse/jgit/lib/Ref;

    move-result-object p1

    invoke-interface {p1}, Lorg/eclipse/jgit/lib/Ref;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, v0, p1}, Lorg/eclipse/jgit/transport/RefAdvertiser;->addSymref(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1b
    return-void
.end method

.method private getAdvertisedOrDefaultRefs()Ljava/util/Map;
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

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 868
    iget-object v0, p0, Lorg/eclipse/jgit/transport/UploadPack;->refs:Ljava/util/Map;

    if-eqz v0, :cond_5

    return-object v0

    .line 872
    :cond_5
    iget-boolean v0, p0, Lorg/eclipse/jgit/transport/UploadPack;->advertiseRefsHookCalled:Z

    if-nez v0, :cond_11

    .line 873
    iget-object v0, p0, Lorg/eclipse/jgit/transport/UploadPack;->advertiseRefsHook:Lorg/eclipse/jgit/transport/AdvertiseRefsHook;

    invoke-interface {v0, p0}, Lorg/eclipse/jgit/transport/AdvertiseRefsHook;->advertiseRefs(Lorg/eclipse/jgit/transport/UploadPack;)V

    const/4 v0, 0x1

    .line 874
    iput-boolean v0, p0, Lorg/eclipse/jgit/transport/UploadPack;->advertiseRefsHookCalled:Z

    .line 876
    :cond_11
    iget-object v0, p0, Lorg/eclipse/jgit/transport/UploadPack;->refs:Ljava/util/Map;

    if-nez v0, :cond_35

    .line 879
    iget-object v0, p0, Lorg/eclipse/jgit/transport/UploadPack;->db:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/Repository;->getRefDatabase()Lorg/eclipse/jgit/lib/RefDatabase;

    move-result-object v0

    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/RefDatabase;->getRefs()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object v0

    .line 880
    new-instance v1, Lorg/eclipse/jgit/transport/UploadPack$$ExternalSyntheticLambda0;

    invoke-direct {v1}, Lorg/eclipse/jgit/transport/UploadPack$$ExternalSyntheticLambda0;-><init>()V

    invoke-static {v1}, Lorg/eclipse/jgit/util/RefMap;->toRefMap(Ljava/util/function/BinaryOperator;)Ljava/util/stream/Collector;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map;

    .line 878
    invoke-virtual {p0, v0}, Lorg/eclipse/jgit/transport/UploadPack;->setAdvertisedRefs(Ljava/util/Map;)V

    .line 882
    :cond_35
    iget-object v0, p0, Lorg/eclipse/jgit/transport/UploadPack;->refs:Ljava/util/Map;

    return-object v0
.end method

.method private getFilteredRefs(Ljava/util/Collection;)Ljava/util/Map;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "Ljava/lang/String;",
            ">;)",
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

    .line 887
    invoke-interface {p1}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_b

    .line 888
    invoke-direct {p0}, Lorg/eclipse/jgit/transport/UploadPack;->getAdvertisedOrDefaultRefs()Ljava/util/Map;

    move-result-object p1

    return-object p1

    .line 890
    :cond_b
    iget-object v0, p0, Lorg/eclipse/jgit/transport/UploadPack;->refs:Ljava/util/Map;

    if-nez v0, :cond_1b

    iget-boolean v0, p0, Lorg/eclipse/jgit/transport/UploadPack;->advertiseRefsHookCalled:Z

    if-nez v0, :cond_1b

    .line 891
    iget-object v0, p0, Lorg/eclipse/jgit/transport/UploadPack;->advertiseRefsHook:Lorg/eclipse/jgit/transport/AdvertiseRefsHook;

    invoke-interface {v0, p0}, Lorg/eclipse/jgit/transport/AdvertiseRefsHook;->advertiseRefs(Lorg/eclipse/jgit/transport/UploadPack;)V

    const/4 v0, 0x1

    .line 892
    iput-boolean v0, p0, Lorg/eclipse/jgit/transport/UploadPack;->advertiseRefsHookCalled:Z

    .line 894
    :cond_1b
    iget-object v0, p0, Lorg/eclipse/jgit/transport/UploadPack;->refs:Ljava/util/Map;

    if-nez v0, :cond_5d

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/String;

    .line 896
    invoke-interface {p1, v0}, Ljava/util/Collection;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Ljava/lang/String;

    .line 898
    iget-object v0, p0, Lorg/eclipse/jgit/transport/UploadPack;->db:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/Repository;->getRefDatabase()Lorg/eclipse/jgit/lib/RefDatabase;

    move-result-object v0

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/lib/RefDatabase;->getRefsByPrefix([Ljava/lang/String;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object p1

    .line 899
    new-instance v0, Lorg/eclipse/jgit/transport/UploadPack$$ExternalSyntheticLambda4;

    invoke-direct {v0}, Lorg/eclipse/jgit/transport/UploadPack$$ExternalSyntheticLambda4;-><init>()V

    invoke-static {v0}, Lorg/eclipse/jgit/util/RefMap;->toRefMap(Ljava/util/function/BinaryOperator;)Ljava/util/stream/Collector;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Map;

    .line 900
    iget-object v0, p0, Lorg/eclipse/jgit/transport/UploadPack;->refFilter:Lorg/eclipse/jgit/transport/RefFilter;

    sget-object v1, Lorg/eclipse/jgit/transport/RefFilter;->DEFAULT:Lorg/eclipse/jgit/transport/RefFilter;

    if-eq v0, v1, :cond_52

    .line 901
    iget-object v0, p0, Lorg/eclipse/jgit/transport/UploadPack;->refFilter:Lorg/eclipse/jgit/transport/RefFilter;

    invoke-interface {v0, p1}, Lorg/eclipse/jgit/transport/RefFilter;->filter(Ljava/util/Map;)Ljava/util/Map;

    move-result-object p1

    return-object p1

    .line 903
    :cond_52
    iget-object v0, p0, Lorg/eclipse/jgit/transport/UploadPack;->transferConfig:Lorg/eclipse/jgit/transport/TransferConfig;

    invoke-virtual {v0}, Lorg/eclipse/jgit/transport/TransferConfig;->getRefFilter()Lorg/eclipse/jgit/transport/RefFilter;

    move-result-object v0

    invoke-interface {v0, p1}, Lorg/eclipse/jgit/transport/RefFilter;->filter(Ljava/util/Map;)Ljava/util/Map;

    move-result-object p1

    return-object p1

    .line 908
    :cond_5d
    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->stream()Ljava/util/stream/Stream;

    move-result-object v0

    .line 909
    new-instance v1, Lorg/eclipse/jgit/transport/UploadPack$$ExternalSyntheticLambda5;

    invoke-direct {v1, p1}, Lorg/eclipse/jgit/transport/UploadPack$$ExternalSyntheticLambda5;-><init>(Ljava/util/Collection;)V

    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object p1

    .line 911
    new-instance v0, Lorg/eclipse/jgit/transport/UploadPack$$ExternalSyntheticLambda6;

    invoke-direct {v0}, Lorg/eclipse/jgit/transport/UploadPack$$ExternalSyntheticLambda6;-><init>()V

    invoke-static {v0}, Lorg/eclipse/jgit/util/RefMap;->toRefMap(Ljava/util/function/BinaryOperator;)Ljava/util/stream/Collector;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Map;

    return-object p1
.end method

.method private getV2CapabilityAdvertisement()Ljava/util/List;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 1336
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const-string v1, "version 2"

    .line 1337
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const-string v1, "ls-refs"

    .line 1338
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1339
    iget-object v1, p0, Lorg/eclipse/jgit/transport/UploadPack;->transferConfig:Lorg/eclipse/jgit/transport/TransferConfig;

    invoke-virtual {v1}, Lorg/eclipse/jgit/transport/TransferConfig;->isAllowRefInWant()Z

    move-result v1

    if-eqz v1, :cond_2a

    .line 1340
    iget-object v1, p0, Lorg/eclipse/jgit/transport/UploadPack;->db:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/Repository;->getConfig()Lorg/eclipse/jgit/lib/StoredConfig;

    move-result-object v1

    const/4 v2, 0x0

    const-string v3, "advertiserefinwant"

    const-string v4, "uploadpack"

    const/4 v5, 0x1

    invoke-virtual {v1, v4, v2, v3, v5}, Lorg/eclipse/jgit/lib/StoredConfig;->getBoolean(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_2a

    goto :goto_2b

    :cond_2a
    const/4 v5, 0x0

    .line 1342
    :goto_2b
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "fetch="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1343
    iget-object v2, p0, Lorg/eclipse/jgit/transport/UploadPack;->transferConfig:Lorg/eclipse/jgit/transport/TransferConfig;

    invoke-virtual {v2}, Lorg/eclipse/jgit/transport/TransferConfig;->isAllowFilter()Z

    move-result v2

    const-string v3, ""

    if-eqz v2, :cond_3f

    const-string v2, "filter "

    goto :goto_40

    :cond_3f
    move-object v2, v3

    :goto_40
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    if-eqz v5, :cond_49

    const-string v2, "ref-in-want "

    goto :goto_4a

    :cond_49
    move-object v2, v3

    .line 1344
    :goto_4a
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 1345
    iget-object v2, p0, Lorg/eclipse/jgit/transport/UploadPack;->transferConfig:Lorg/eclipse/jgit/transport/TransferConfig;

    invoke-virtual {v2}, Lorg/eclipse/jgit/transport/TransferConfig;->isAdvertiseSidebandAll()Z

    move-result v2

    if-eqz v2, :cond_59

    const-string v2, "sideband-all "

    goto :goto_5a

    :cond_59
    move-object v2, v3

    :goto_5a
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 1348
    iget-object v2, p0, Lorg/eclipse/jgit/transport/UploadPack;->cachedPackUriProvider:Lorg/eclipse/jgit/internal/storage/pack/CachedPackUriProvider;

    if-eqz v2, :cond_65

    const-string v2, "packfile-uris "

    goto :goto_66

    :cond_65
    move-object v2, v3

    :goto_66
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 1349
    iget-object v2, p0, Lorg/eclipse/jgit/transport/UploadPack;->transferConfig:Lorg/eclipse/jgit/transport/TransferConfig;

    invoke-virtual {v2}, Lorg/eclipse/jgit/transport/TransferConfig;->isAdvertiseWaitForDone()Z

    move-result v2

    if-eqz v2, :cond_74

    const-string v3, "wait-for-done "

    :cond_74
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "shallow"

    .line 1352
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 1342
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const-string v1, "server-option"

    .line 1353
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-object v0
.end method

.method static importantRefsFirst(Ljava/util/Collection;)Ljava/util/stream/Stream;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "Lorg/eclipse/jgit/lib/Ref;",
            ">;)",
            "Ljava/util/stream/Stream<",
            "Lorg/eclipse/jgit/lib/Ref;",
            ">;"
        }
    .end annotation

    .line 2051
    new-instance v0, Lorg/eclipse/jgit/transport/UploadPack$$ExternalSyntheticLambda9;

    invoke-direct {v0}, Lorg/eclipse/jgit/transport/UploadPack$$ExternalSyntheticLambda9;-><init>()V

    .line 2053
    new-instance v1, Lorg/eclipse/jgit/transport/UploadPack$$ExternalSyntheticLambda10;

    invoke-direct {v1}, Lorg/eclipse/jgit/transport/UploadPack$$ExternalSyntheticLambda10;-><init>()V

    .line 2055
    new-instance v2, Lorg/eclipse/jgit/transport/UploadPack$$ExternalSyntheticLambda12;

    invoke-direct {v2, v0, v1}, Lorg/eclipse/jgit/transport/UploadPack$$ExternalSyntheticLambda12;-><init>(Ljava/util/function/Predicate;Ljava/util/function/Predicate;)V

    .line 2059
    invoke-interface {p0}, Ljava/util/Collection;->stream()Ljava/util/stream/Stream;

    move-result-object v3

    invoke-interface {v3, v0}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object v0

    .line 2061
    invoke-interface {p0}, Ljava/util/Collection;->stream()Ljava/util/stream/Stream;

    move-result-object v3

    invoke-interface {v3, v1}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object v1

    .line 2062
    invoke-interface {p0}, Ljava/util/Collection;->stream()Ljava/util/stream/Stream;

    move-result-object p0

    invoke-interface {p0, v2}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object p0

    .line 2060
    invoke-static {v1, p0}, Ljava/util/stream/Stream;->concat(Ljava/util/stream/Stream;Ljava/util/stream/Stream;)Ljava/util/stream/Stream;

    move-result-object p0

    .line 2058
    invoke-static {v0, p0}, Ljava/util/stream/Stream;->concat(Ljava/util/stream/Stream;Ljava/util/stream/Stream;)Ljava/util/stream/Stream;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$0(Lorg/eclipse/jgit/lib/Ref;Lorg/eclipse/jgit/lib/Ref;)Lorg/eclipse/jgit/lib/Ref;
    .registers 2

    return-object p1
.end method

.method static synthetic lambda$1(Lorg/eclipse/jgit/lib/Ref;Lorg/eclipse/jgit/lib/Ref;)Lorg/eclipse/jgit/lib/Ref;
    .registers 2

    return-object p1
.end method

.method static synthetic lambda$10(Ljava/util/List;Lorg/eclipse/jgit/lib/ObjectId;)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1190
    invoke-interface {p0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method static synthetic lambda$11(Ljava/util/List;Lorg/eclipse/jgit/lib/ObjectId;)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1191
    invoke-interface {p0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method static synthetic lambda$12(Lorg/eclipse/jgit/revwalk/RevObject;)Z
    .registers 1

    .line 1991
    instance-of p0, p0, Lorg/eclipse/jgit/revwalk/RevCommit;

    return p0
.end method

.method static synthetic lambda$13(Lorg/eclipse/jgit/revwalk/RevObject;)Lorg/eclipse/jgit/revwalk/RevCommit;
    .registers 1

    .line 1992
    check-cast p0, Lorg/eclipse/jgit/revwalk/RevCommit;

    return-object p0
.end method

.method static synthetic lambda$14(Lorg/eclipse/jgit/revwalk/RevObject;)Z
    .registers 1

    .line 2006
    instance-of p0, p0, Lorg/eclipse/jgit/revwalk/RevCommit;

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method static synthetic lambda$16(Lorg/eclipse/jgit/revwalk/ObjectWalk;Lorg/eclipse/jgit/lib/ObjectId;)Lorg/eclipse/jgit/revwalk/RevObject;
    .registers 2

    .line 2015
    invoke-static {p0, p1}, Lorg/eclipse/jgit/transport/UploadPack;->objectIdToRevObject(Lorg/eclipse/jgit/revwalk/RevWalk;Lorg/eclipse/jgit/lib/ObjectId;)Lorg/eclipse/jgit/revwalk/RevObject;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$19(Lorg/eclipse/jgit/revwalk/RevWalk;Lorg/eclipse/jgit/lib/ObjectId;)Lorg/eclipse/jgit/revwalk/RevCommit;
    .registers 2

    .line 2035
    invoke-static {p0, p1}, Lorg/eclipse/jgit/transport/UploadPack;->objectIdToRevCommit(Lorg/eclipse/jgit/revwalk/RevWalk;Lorg/eclipse/jgit/lib/ObjectId;)Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$2(Ljava/util/Collection;Lorg/eclipse/jgit/lib/Ref;)Z
    .registers 3

    .line 909
    invoke-interface {p0}, Ljava/util/Collection;->stream()Ljava/util/stream/Stream;

    move-result-object p0

    .line 910
    invoke-interface {p1}, Lorg/eclipse/jgit/lib/Ref;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v0, Lorg/eclipse/jgit/transport/UploadPack$$ExternalSyntheticLambda11;

    invoke-direct {v0, p1}, Lorg/eclipse/jgit/transport/UploadPack$$ExternalSyntheticLambda11;-><init>(Ljava/lang/String;)V

    invoke-interface {p0, v0}, Ljava/util/stream/Stream;->anyMatch(Ljava/util/function/Predicate;)Z

    move-result p0

    return p0
.end method

.method static synthetic lambda$21(Lorg/eclipse/jgit/lib/Ref;)Z
    .registers 2

    .line 2051
    invoke-interface {p0}, Lorg/eclipse/jgit/lib/Ref;->getName()Ljava/lang/String;

    move-result-object p0

    const-string v0, "refs/heads/"

    .line 2052
    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method static synthetic lambda$22(Lorg/eclipse/jgit/lib/Ref;)Z
    .registers 2

    .line 2053
    invoke-interface {p0}, Lorg/eclipse/jgit/lib/Ref;->getName()Ljava/lang/String;

    move-result-object p0

    const-string v0, "refs/tags/"

    .line 2054
    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method static synthetic lambda$23(Ljava/util/function/Predicate;Ljava/util/function/Predicate;Lorg/eclipse/jgit/lib/Ref;)Z
    .registers 3

    .line 2055
    invoke-interface {p0, p2}, Ljava/util/function/Predicate;->test(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_e

    .line 2056
    invoke-interface {p1, p2}, Ljava/util/function/Predicate;->test(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_e

    const/4 p0, 0x1

    goto :goto_f

    :cond_e
    const/4 p0, 0x0

    :goto_f
    return p0
.end method

.method static synthetic lambda$4(Lorg/eclipse/jgit/lib/Ref;Lorg/eclipse/jgit/lib/Ref;)Lorg/eclipse/jgit/lib/Ref;
    .registers 2

    return-object p1
.end method

.method static synthetic lambda$7(Lorg/eclipse/jgit/lib/Ref;Lorg/eclipse/jgit/lib/Ref;)Lorg/eclipse/jgit/lib/Ref;
    .registers 2

    return-object p1
.end method

.method static synthetic lambda$8(Lorg/eclipse/jgit/transport/PacketLineOut;Lorg/eclipse/jgit/lib/ObjectId;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1048
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "shallow "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/ObjectId;->name()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const/16 v0, 0xa

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/transport/PacketLineOut;->writeString(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic lambda$9(Lorg/eclipse/jgit/transport/PacketLineOut;Ljava/util/List;Lorg/eclipse/jgit/lib/ObjectId;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1050
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "unshallow "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2}, Lorg/eclipse/jgit/lib/ObjectId;->name()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v1, 0xa

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lorg/eclipse/jgit/transport/PacketLineOut;->writeString(Ljava/lang/String;)V

    .line 1051
    invoke-interface {p1, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method private lsRefsV2(Lorg/eclipse/jgit/transport/PacketLineOut;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1089
    new-instance v0, Lorg/eclipse/jgit/transport/ProtocolV2Parser;

    iget-object v1, p0, Lorg/eclipse/jgit/transport/UploadPack;->transferConfig:Lorg/eclipse/jgit/transport/TransferConfig;

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/transport/ProtocolV2Parser;-><init>(Lorg/eclipse/jgit/transport/TransferConfig;)V

    .line 1090
    iget-object v1, p0, Lorg/eclipse/jgit/transport/UploadPack;->pckIn:Lorg/eclipse/jgit/transport/PacketLineIn;

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/transport/ProtocolV2Parser;->parseLsRefsRequest(Lorg/eclipse/jgit/transport/PacketLineIn;)Lorg/eclipse/jgit/transport/LsRefsV2Request;

    move-result-object v0

    .line 1091
    iget-object v1, p0, Lorg/eclipse/jgit/transport/UploadPack;->protocolV2Hook:Lorg/eclipse/jgit/transport/ProtocolV2Hook;

    invoke-interface {v1, v0}, Lorg/eclipse/jgit/transport/ProtocolV2Hook;->onLsRefs(Lorg/eclipse/jgit/transport/LsRefsV2Request;)V

    .line 1093
    iget-object v1, p0, Lorg/eclipse/jgit/transport/UploadPack;->rawOut:Lorg/eclipse/jgit/transport/UploadPack$ResponseBufferedOutputStream;

    invoke-virtual {v1}, Lorg/eclipse/jgit/transport/UploadPack$ResponseBufferedOutputStream;->stopBuffering()V

    .line 1094
    new-instance v1, Lorg/eclipse/jgit/transport/RefAdvertiser$PacketLineOutRefAdvertiser;

    invoke-direct {v1, p1}, Lorg/eclipse/jgit/transport/RefAdvertiser$PacketLineOutRefAdvertiser;-><init>(Lorg/eclipse/jgit/transport/PacketLineOut;)V

    .line 1095
    iget-object p1, p0, Lorg/eclipse/jgit/transport/UploadPack;->db:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v1, p1}, Lorg/eclipse/jgit/transport/RefAdvertiser$PacketLineOutRefAdvertiser;->init(Lorg/eclipse/jgit/lib/Repository;)V

    const/4 p1, 0x1

    .line 1096
    invoke-virtual {v1, p1}, Lorg/eclipse/jgit/transport/RefAdvertiser$PacketLineOutRefAdvertiser;->setUseProtocolV2(Z)V

    .line 1097
    invoke-virtual {v0}, Lorg/eclipse/jgit/transport/LsRefsV2Request;->getPeel()Z

    move-result v2

    if-eqz v2, :cond_2e

    .line 1098
    invoke-virtual {v1, p1}, Lorg/eclipse/jgit/transport/RefAdvertiser$PacketLineOutRefAdvertiser;->setDerefTags(Z)V

    .line 1100
    :cond_2e
    invoke-virtual {v0}, Lorg/eclipse/jgit/transport/LsRefsV2Request;->getRefPrefixes()Ljava/util/List;

    move-result-object p1

    invoke-direct {p0, p1}, Lorg/eclipse/jgit/transport/UploadPack;->getFilteredRefs(Ljava/util/Collection;)Ljava/util/Map;

    move-result-object p1

    .line 1101
    invoke-virtual {v0}, Lorg/eclipse/jgit/transport/LsRefsV2Request;->getSymrefs()Z

    move-result v0

    if-eqz v0, :cond_3f

    .line 1102
    invoke-static {v1, p1}, Lorg/eclipse/jgit/transport/UploadPack;->findSymrefs(Lorg/eclipse/jgit/transport/RefAdvertiser;Ljava/util/Map;)V

    .line 1105
    :cond_3f
    invoke-interface {p1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object p1

    invoke-virtual {v1, p1}, Lorg/eclipse/jgit/transport/RefAdvertiser$PacketLineOutRefAdvertiser;->send(Ljava/util/Collection;)Ljava/util/Set;

    .line 1106
    invoke-virtual {v1}, Lorg/eclipse/jgit/transport/RefAdvertiser$PacketLineOutRefAdvertiser;->end()V

    return-void
.end method

.method private static mapRefs(Ljava/util/Map;Ljava/util/List;)Ljava/util/Map;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/eclipse/jgit/lib/Ref;",
            ">;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/eclipse/jgit/lib/Ref;",
            ">;"
        }
    .end annotation

    .line 931
    invoke-interface {p1}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object p1

    .line 932
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v0, Lorg/eclipse/jgit/transport/UploadPack$$ExternalSyntheticLambda15;

    invoke-direct {v0, p0}, Lorg/eclipse/jgit/transport/UploadPack$$ExternalSyntheticLambda15;-><init>(Ljava/util/Map;)V

    invoke-interface {p1, v0}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object p0

    .line 933
    new-instance p1, Lorg/eclipse/jgit/transport/UploadPack$$ExternalSyntheticLambda16;

    invoke-direct {p1}, Lorg/eclipse/jgit/transport/UploadPack$$ExternalSyntheticLambda16;-><init>()V

    invoke-interface {p0, p1}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object p0

    .line 934
    new-instance p1, Lorg/eclipse/jgit/transport/UploadPack$$ExternalSyntheticLambda17;

    invoke-direct {p1}, Lorg/eclipse/jgit/transport/UploadPack$$ExternalSyntheticLambda17;-><init>()V

    invoke-static {p1}, Lorg/eclipse/jgit/util/RefMap;->toRefMap(Ljava/util/function/BinaryOperator;)Ljava/util/stream/Collector;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/Map;

    .line 930
    invoke-static {p0}, Ljava/util/Collections;->unmodifiableMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object p0

    return-object p0
.end method

.method private negotiate(Lorg/eclipse/jgit/transport/FetchRequest;Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;Lorg/eclipse/jgit/transport/PacketLineOut;)Z
    .registers 16
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1676
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    iput-object v0, p0, Lorg/eclipse/jgit/transport/UploadPack;->okToGiveUp:Ljava/lang/Boolean;

    .line 1678
    invoke-static {}, Lorg/eclipse/jgit/lib/ObjectId;->zeroId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v0

    .line 1679
    new-instance v7, Ljava/util/ArrayList;

    const/16 v1, 0x40

    invoke-direct {v7, v1}, Ljava/util/ArrayList;-><init>(I)V

    move-object v3, v0

    :goto_10
    const/4 v0, 0x0

    .line 1683
    :try_start_11
    iget-object v1, p0, Lorg/eclipse/jgit/transport/UploadPack;->pckIn:Lorg/eclipse/jgit/transport/PacketLineIn;

    invoke-virtual {v1}, Lorg/eclipse/jgit/transport/PacketLineIn;->readString()Ljava/lang/String;

    move-result-object v1
    :try_end_17
    .catch Ljava/io/EOFException; {:try_start_11 .. :try_end_17} :catch_e3

    .line 1695
    invoke-static {v1}, Lorg/eclipse/jgit/transport/PacketLineIn;->isEnd(Ljava/lang/String;)Z

    move-result v2

    const-string v8, "\n"

    const-string v9, "ACK "

    const-string v10, "NAK\n"

    const/4 v11, 0x1

    if-eqz v2, :cond_69

    .line 1696
    sget-object v6, Lorg/eclipse/jgit/transport/UploadPack$Option;->NONE:Lorg/eclipse/jgit/transport/UploadPack$Option;

    move-object v1, p0

    move-object v2, v7

    move-object v4, p3

    move-object v5, p2

    invoke-direct/range {v1 .. v6}, Lorg/eclipse/jgit/transport/UploadPack;->processHaveLines(Ljava/util/List;Lorg/eclipse/jgit/lib/ObjectId;Lorg/eclipse/jgit/transport/PacketLineOut;Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;Lorg/eclipse/jgit/transport/UploadPack$Option;)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v3

    .line 1697
    iget-object v1, p0, Lorg/eclipse/jgit/transport/UploadPack;->commonBase:Ljava/util/Set;

    invoke-interface {v1}, Ljava/util/Set;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_3c

    iget-object v1, p0, Lorg/eclipse/jgit/transport/UploadPack;->multiAck:Lorg/eclipse/jgit/transport/GitProtocolConstants$MultiAck;

    sget-object v2, Lorg/eclipse/jgit/transport/GitProtocolConstants$MultiAck;->OFF:Lorg/eclipse/jgit/transport/GitProtocolConstants$MultiAck;

    if-eq v1, v2, :cond_3f

    .line 1698
    :cond_3c
    invoke-virtual {p3, v10}, Lorg/eclipse/jgit/transport/PacketLineOut;->writeString(Ljava/lang/String;)V

    .line 1699
    :cond_3f
    iget-boolean v1, p0, Lorg/eclipse/jgit/transport/UploadPack;->noDone:Z

    if-eqz v1, :cond_60

    iget-boolean v1, p0, Lorg/eclipse/jgit/transport/UploadPack;->sentReady:Z

    if-eqz v1, :cond_60

    .line 1700
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3}, Lorg/eclipse/jgit/lib/ObjectId;->name()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p3, p1}, Lorg/eclipse/jgit/transport/PacketLineOut;->writeString(Ljava/lang/String;)V

    return v11

    .line 1703
    :cond_60
    iget-boolean v1, p0, Lorg/eclipse/jgit/transport/UploadPack;->biDirectionalPipe:Z

    if-nez v1, :cond_65

    return v0

    .line 1705
    :cond_65
    invoke-virtual {p3}, Lorg/eclipse/jgit/transport/PacketLineOut;->flush()V

    goto :goto_10

    :cond_69
    const-string v2, "have "

    .line 1707
    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_8d

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    const/16 v4, 0x2d

    if-ne v2, v4, :cond_8d

    const/4 v0, 0x5

    .line 1708
    invoke-virtual {v1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lorg/eclipse/jgit/lib/ObjectId;->fromString(Ljava/lang/String;)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v0

    invoke-interface {v7, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1709
    iget-wide v0, p2, Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;->haves:J

    const-wide/16 v4, 0x1

    add-long/2addr v0, v4

    iput-wide v0, p2, Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;->haves:J

    goto :goto_10

    :cond_8d
    const-string p1, "done"

    .line 1710
    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_ca

    .line 1711
    sget-object v6, Lorg/eclipse/jgit/transport/UploadPack$Option;->NONE:Lorg/eclipse/jgit/transport/UploadPack$Option;

    move-object v1, p0

    move-object v2, v7

    move-object v4, p3

    move-object v5, p2

    invoke-direct/range {v1 .. v6}, Lorg/eclipse/jgit/transport/UploadPack;->processHaveLines(Ljava/util/List;Lorg/eclipse/jgit/lib/ObjectId;Lorg/eclipse/jgit/transport/PacketLineOut;Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;Lorg/eclipse/jgit/transport/UploadPack$Option;)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p1

    .line 1713
    iget-object p2, p0, Lorg/eclipse/jgit/transport/UploadPack;->commonBase:Ljava/util/Set;

    invoke-interface {p2}, Ljava/util/Set;->isEmpty()Z

    move-result p2

    if-eqz p2, :cond_ab

    .line 1714
    invoke-virtual {p3, v10}, Lorg/eclipse/jgit/transport/PacketLineOut;->writeString(Ljava/lang/String;)V

    goto :goto_c9

    .line 1716
    :cond_ab
    iget-object p2, p0, Lorg/eclipse/jgit/transport/UploadPack;->multiAck:Lorg/eclipse/jgit/transport/GitProtocolConstants$MultiAck;

    sget-object v0, Lorg/eclipse/jgit/transport/GitProtocolConstants$MultiAck;->OFF:Lorg/eclipse/jgit/transport/GitProtocolConstants$MultiAck;

    if-eq p2, v0, :cond_c9

    .line 1717
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/ObjectId;->name()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p3, p1}, Lorg/eclipse/jgit/transport/PacketLineOut;->writeString(Ljava/lang/String;)V

    :cond_c9
    :goto_c9
    return v11

    .line 1722
    :cond_ca
    new-instance p1, Lorg/eclipse/jgit/errors/PackProtocolException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p2

    iget-object p2, p2, Lorg/eclipse/jgit/internal/JGitText;->expectedGot:Ljava/lang/String;

    const/4 p3, 0x2

    new-array p3, p3, [Ljava/lang/Object;

    const-string v2, "have"

    aput-object v2, p3, v0

    aput-object v1, p3, v11

    invoke-static {p2, p3}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Lorg/eclipse/jgit/errors/PackProtocolException;-><init>(Ljava/lang/String;)V

    throw p1

    :catch_e3
    move-exception p2

    .line 1690
    iget-boolean p3, p0, Lorg/eclipse/jgit/transport/UploadPack;->biDirectionalPipe:Z

    if-nez p3, :cond_ef

    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/FetchRequest;->getDepth()I

    move-result p1

    if-lez p1, :cond_ef

    return v0

    .line 1692
    :cond_ef
    throw p2
.end method

.method private static objectIdToRevCommit(Lorg/eclipse/jgit/revwalk/RevWalk;Lorg/eclipse/jgit/lib/ObjectId;)Lorg/eclipse/jgit/revwalk/RevCommit;
    .registers 3
    .annotation runtime Lorg/eclipse/jgit/annotations/Nullable;
    .end annotation

    const/4 v0, 0x0

    if-nez p1, :cond_4

    return-object v0

    .line 2087
    :cond_4
    :try_start_4
    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/revwalk/RevWalk;->parseCommit(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object p0
    :try_end_8
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_8} :catch_9

    return-object p0

    :catch_9
    return-object v0
.end method

.method private static objectIdToRevObject(Lorg/eclipse/jgit/revwalk/RevWalk;Lorg/eclipse/jgit/lib/ObjectId;)Lorg/eclipse/jgit/revwalk/RevObject;
    .registers 3
    .annotation runtime Lorg/eclipse/jgit/annotations/Nullable;
    .end annotation

    const/4 v0, 0x0

    if-nez p1, :cond_4

    return-object v0

    .line 2110
    :cond_4
    :try_start_4
    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/revwalk/RevWalk;->parseAny(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/revwalk/RevObject;

    move-result-object p0
    :try_end_8
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_8} :catch_9

    return-object p0

    :catch_9
    return-object v0
.end method

.method private static objectIdsToRevObjects(Lorg/eclipse/jgit/revwalk/RevWalk;Ljava/lang/Iterable;)Ljava/util/List;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/revwalk/RevWalk;",
            "Ljava/lang/Iterable<",
            "Lorg/eclipse/jgit/lib/ObjectId;",
            ">;)",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/revwalk/RevObject;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/MissingObjectException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 2121
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 2122
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_9
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_10

    return-object v0

    :cond_10
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/eclipse/jgit/lib/ObjectId;

    .line 2123
    invoke-virtual {p0, v1}, Lorg/eclipse/jgit/revwalk/RevWalk;->parseAny(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/revwalk/RevObject;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_9
.end method

.method private objectInfo(Lorg/eclipse/jgit/transport/PacketLineOut;)V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1275
    new-instance v0, Lorg/eclipse/jgit/transport/ProtocolV2Parser;

    iget-object v1, p0, Lorg/eclipse/jgit/transport/UploadPack;->transferConfig:Lorg/eclipse/jgit/transport/TransferConfig;

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/transport/ProtocolV2Parser;-><init>(Lorg/eclipse/jgit/transport/TransferConfig;)V

    .line 1276
    iget-object v1, p0, Lorg/eclipse/jgit/transport/UploadPack;->pckIn:Lorg/eclipse/jgit/transport/PacketLineIn;

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/transport/ProtocolV2Parser;->parseObjectInfoRequest(Lorg/eclipse/jgit/transport/PacketLineIn;)Lorg/eclipse/jgit/transport/ObjectInfoRequest;

    move-result-object v0

    .line 1278
    iget-object v1, p0, Lorg/eclipse/jgit/transport/UploadPack;->protocolV2Hook:Lorg/eclipse/jgit/transport/ProtocolV2Hook;

    invoke-interface {v1, v0}, Lorg/eclipse/jgit/transport/ProtocolV2Hook;->onObjectInfo(Lorg/eclipse/jgit/transport/ObjectInfoRequest;)V

    .line 1280
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/UploadPack;->getRepository()Lorg/eclipse/jgit/lib/Repository;

    move-result-object v1

    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/Repository;->newObjectReader()Lorg/eclipse/jgit/lib/ObjectReader;

    move-result-object v1

    const-string v2, "size"

    .line 1283
    invoke-virtual {p1, v2}, Lorg/eclipse/jgit/transport/PacketLineOut;->writeString(Ljava/lang/String;)V

    .line 1285
    invoke-virtual {v0}, Lorg/eclipse/jgit/transport/ObjectInfoRequest;->getObjectIDs()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_27
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_31

    .line 1297
    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/PacketLineOut;->end()V

    return-void

    .line 1285
    :cond_31
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/eclipse/jgit/lib/ObjectId;

    const/4 v3, -0x1

    .line 1288
    :try_start_38
    invoke-virtual {v1, v2, v3}, Lorg/eclipse/jgit/lib/ObjectReader;->getObjectSize(Lorg/eclipse/jgit/lib/AnyObjectId;I)J

    move-result-wide v3
    :try_end_3c
    .catch Lorg/eclipse/jgit/errors/MissingObjectException; {:try_start_38 .. :try_end_3c} :catch_5b

    .line 1294
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Lorg/eclipse/jgit/lib/ObjectId;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v5, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v2, " "

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Lorg/eclipse/jgit/transport/PacketLineOut;->writeString(Ljava/lang/String;)V

    goto :goto_27

    :catch_5b
    move-exception p1

    .line 1290
    new-instance v0, Lorg/eclipse/jgit/errors/PackProtocolException;

    .line 1291
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->missingObject:Ljava/lang/String;

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    invoke-virtual {v2}, Lorg/eclipse/jgit/lib/ObjectId;->name()Ljava/lang/String;

    move-result-object v2

    aput-object v2, v3, v4

    invoke-static {v1, v3}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 1290
    invoke-direct {v0, v1, p1}, Lorg/eclipse/jgit/errors/PackProtocolException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0
.end method

.method private okToGiveUp()Z
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/PackProtocolException;
        }
    .end annotation

    .line 2137
    iget-object v0, p0, Lorg/eclipse/jgit/transport/UploadPack;->okToGiveUp:Ljava/lang/Boolean;

    if-nez v0, :cond_e

    .line 2138
    invoke-direct {p0}, Lorg/eclipse/jgit/transport/UploadPack;->okToGiveUpImp()Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Lorg/eclipse/jgit/transport/UploadPack;->okToGiveUp:Ljava/lang/Boolean;

    .line 2139
    :cond_e
    iget-object v0, p0, Lorg/eclipse/jgit/transport/UploadPack;->okToGiveUp:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method

.method private okToGiveUpImp()Z
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/PackProtocolException;
        }
    .end annotation

    .line 2143
    iget-object v0, p0, Lorg/eclipse/jgit/transport/UploadPack;->commonBase:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_a

    return v1

    .line 2147
    :cond_a
    :try_start_a
    iget-object v0, p0, Lorg/eclipse/jgit/transport/UploadPack;->wantAll:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_10
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_18

    const/4 v0, 0x1

    return v0

    :cond_18
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/eclipse/jgit/revwalk/RevObject;

    .line 2148
    invoke-direct {p0, v2}, Lorg/eclipse/jgit/transport/UploadPack;->wantSatisfied(Lorg/eclipse/jgit/revwalk/RevObject;)Z

    move-result v2
    :try_end_22
    .catch Ljava/io/IOException; {:try_start_a .. :try_end_22} :catch_25

    if-nez v2, :cond_10

    return v1

    :catch_25
    move-exception v0

    .line 2153
    new-instance v1, Lorg/eclipse/jgit/errors/PackProtocolException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v2

    iget-object v2, v2, Lorg/eclipse/jgit/internal/JGitText;->internalRevisionError:Ljava/lang/String;

    invoke-direct {v1, v2, v0}, Lorg/eclipse/jgit/errors/PackProtocolException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1
.end method

.method private parseWants(Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1850
    iget-object v0, p0, Lorg/eclipse/jgit/transport/UploadPack;->wantIds:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    :cond_7
    :goto_7
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_74

    if-eqz v1, :cond_2d

    .line 1858
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v0

    int-to-long v2, v0

    iput-wide v2, p1, Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;->notAdvertisedWants:J

    .line 1860
    invoke-static {}, Ljava/time/Instant;->now()Ljava/time/Instant;

    move-result-object v0

    .line 1862
    iget-object v2, p0, Lorg/eclipse/jgit/transport/UploadPack;->requestValidator:Lorg/eclipse/jgit/transport/UploadPack$RequestValidator;

    invoke-interface {v2, p0, v1}, Lorg/eclipse/jgit/transport/UploadPack$RequestValidator;->checkWants(Lorg/eclipse/jgit/transport/UploadPack;Ljava/util/List;)V

    .line 1865
    invoke-static {}, Ljava/time/Instant;->now()Ljava/time/Instant;

    move-result-object v1

    invoke-static {v0, v1}, Ljava/time/Duration;->between(Ljava/time/temporal/Temporal;Ljava/time/temporal/Temporal;)Ljava/time/Duration;

    move-result-object v0

    .line 1866
    invoke-virtual {v0}, Ljava/time/Duration;->toMillis()J

    move-result-wide v0

    .line 1864
    iput-wide v0, p1, Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;->reachabilityCheckDuration:J

    .line 1869
    :cond_2d
    iget-object p1, p0, Lorg/eclipse/jgit/transport/UploadPack;->walk:Lorg/eclipse/jgit/revwalk/RevWalk;

    iget-object v0, p0, Lorg/eclipse/jgit/transport/UploadPack;->wantIds:Ljava/util/Set;

    const/4 v1, 0x1

    invoke-virtual {p1, v0, v1}, Lorg/eclipse/jgit/revwalk/RevWalk;->parseAny(Ljava/lang/Iterable;Z)Lorg/eclipse/jgit/revwalk/AsyncRevObjectQueue;

    move-result-object p1

    .line 1872
    :cond_36
    :goto_36
    :try_start_36
    invoke-interface {p1}, Lorg/eclipse/jgit/revwalk/AsyncRevObjectQueue;->next()Lorg/eclipse/jgit/revwalk/RevObject;

    move-result-object v0

    if-nez v0, :cond_45

    .line 1883
    iget-object v0, p0, Lorg/eclipse/jgit/transport/UploadPack;->wantIds:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->clear()V
    :try_end_41
    .catch Lorg/eclipse/jgit/errors/MissingObjectException; {:try_start_36 .. :try_end_41} :catch_65
    .catchall {:try_start_36 .. :try_end_41} :catchall_63

    .line 1887
    invoke-interface {p1}, Lorg/eclipse/jgit/revwalk/AsyncRevObjectQueue;->release()V

    return-void

    .line 1873
    :cond_45
    :try_start_45
    invoke-direct {p0, v0}, Lorg/eclipse/jgit/transport/UploadPack;->want(Lorg/eclipse/jgit/revwalk/RevObject;)V

    .line 1875
    instance-of v1, v0, Lorg/eclipse/jgit/revwalk/RevCommit;

    if-nez v1, :cond_51

    .line 1876
    iget-object v1, p0, Lorg/eclipse/jgit/transport/UploadPack;->SATISFIED:Lorg/eclipse/jgit/revwalk/RevFlag;

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/revwalk/RevObject;->add(Lorg/eclipse/jgit/revwalk/RevFlag;)V

    .line 1877
    :cond_51
    instance-of v1, v0, Lorg/eclipse/jgit/revwalk/RevTag;

    if-eqz v1, :cond_36

    .line 1878
    iget-object v1, p0, Lorg/eclipse/jgit/transport/UploadPack;->walk:Lorg/eclipse/jgit/revwalk/RevWalk;

    invoke-virtual {v1, v0}, Lorg/eclipse/jgit/revwalk/RevWalk;->peel(Lorg/eclipse/jgit/revwalk/RevObject;)Lorg/eclipse/jgit/revwalk/RevObject;

    move-result-object v0

    .line 1879
    instance-of v1, v0, Lorg/eclipse/jgit/revwalk/RevCommit;

    if-eqz v1, :cond_36

    .line 1880
    invoke-direct {p0, v0}, Lorg/eclipse/jgit/transport/UploadPack;->want(Lorg/eclipse/jgit/revwalk/RevObject;)V
    :try_end_62
    .catch Lorg/eclipse/jgit/errors/MissingObjectException; {:try_start_45 .. :try_end_62} :catch_65
    .catchall {:try_start_45 .. :try_end_62} :catchall_63

    goto :goto_36

    :catchall_63
    move-exception v0

    goto :goto_70

    :catch_65
    move-exception v0

    .line 1885
    :try_start_66
    new-instance v1, Lorg/eclipse/jgit/transport/WantNotValidException;

    invoke-virtual {v0}, Lorg/eclipse/jgit/errors/MissingObjectException;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v2

    invoke-direct {v1, v2, v0}, Lorg/eclipse/jgit/transport/WantNotValidException;-><init>(Lorg/eclipse/jgit/lib/AnyObjectId;Ljava/lang/Throwable;)V

    throw v1
    :try_end_70
    .catchall {:try_start_66 .. :try_end_70} :catchall_63

    .line 1887
    :goto_70
    invoke-interface {p1}, Lorg/eclipse/jgit/revwalk/AsyncRevObjectQueue;->release()V

    .line 1888
    throw v0

    .line 1850
    :cond_74
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/eclipse/jgit/lib/ObjectId;

    .line 1851
    iget-object v3, p0, Lorg/eclipse/jgit/transport/UploadPack;->advertised:Ljava/util/Set;

    invoke-interface {v3, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_7

    if-nez v1, :cond_89

    .line 1853
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 1854
    :cond_89
    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto/16 :goto_7
.end method

.method private processHaveLines(Ljava/util/List;Lorg/eclipse/jgit/lib/ObjectId;Lorg/eclipse/jgit/transport/PacketLineOut;Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;Lorg/eclipse/jgit/transport/UploadPack$Option;)Lorg/eclipse/jgit/lib/ObjectId;
    .registers 14
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/lib/ObjectId;",
            ">;",
            "Lorg/eclipse/jgit/lib/ObjectId;",
            "Lorg/eclipse/jgit/transport/PacketLineOut;",
            "Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;",
            "Lorg/eclipse/jgit/transport/UploadPack$Option;",
            ")",
            "Lorg/eclipse/jgit/lib/ObjectId;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1736
    iget-object v0, p0, Lorg/eclipse/jgit/transport/UploadPack;->preUploadHook:Lorg/eclipse/jgit/transport/PreUploadHook;

    iget-object v1, p0, Lorg/eclipse/jgit/transport/UploadPack;->wantIds:Ljava/util/Set;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v2

    invoke-interface {v0, p0, v1, v2}, Lorg/eclipse/jgit/transport/PreUploadHook;->onBeginNegotiateRound(Lorg/eclipse/jgit/transport/UploadPack;Ljava/util/Collection;I)V

    .line 1737
    iget-object v0, p0, Lorg/eclipse/jgit/transport/UploadPack;->wantAll:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1e

    iget-object v0, p0, Lorg/eclipse/jgit/transport/UploadPack;->wantIds:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1e

    .line 1738
    invoke-direct {p0, p4}, Lorg/eclipse/jgit/transport/UploadPack;->parseWants(Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;)V

    .line 1739
    :cond_1e
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result p4

    if-eqz p4, :cond_25

    return-object p2

    :cond_25
    const/4 p4, 0x0

    .line 1742
    iput-boolean p4, p0, Lorg/eclipse/jgit/transport/UploadPack;->sentReady:Z

    .line 1744
    iget-object v0, p0, Lorg/eclipse/jgit/transport/UploadPack;->walk:Lorg/eclipse/jgit/revwalk/RevWalk;

    invoke-virtual {v0}, Lorg/eclipse/jgit/revwalk/RevWalk;->getObjectReader()Lorg/eclipse/jgit/lib/ObjectReader;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/lib/ObjectReader;->setAvoidUnreachableObjects(Z)V

    .line 1745
    iget-object v0, p0, Lorg/eclipse/jgit/transport/UploadPack;->walk:Lorg/eclipse/jgit/revwalk/RevWalk;

    invoke-virtual {v0, p1, p4}, Lorg/eclipse/jgit/revwalk/RevWalk;->parseAny(Ljava/lang/Iterable;Z)Lorg/eclipse/jgit/revwalk/AsyncRevObjectQueue;

    move-result-object v0

    move v5, p4

    .line 1750
    :catch_39
    :goto_39
    :try_start_39
    invoke-interface {v0}, Lorg/eclipse/jgit/revwalk/AsyncRevObjectQueue;->next()Lorg/eclipse/jgit/revwalk/RevObject;

    move-result-object v2
    :try_end_3d
    .catch Lorg/eclipse/jgit/errors/MissingObjectException; {:try_start_39 .. :try_end_3d} :catch_39
    .catchall {:try_start_39 .. :try_end_3d} :catchall_114

    if-nez v2, :cond_69

    .line 1790
    invoke-interface {v0}, Lorg/eclipse/jgit/revwalk/AsyncRevObjectQueue;->release()V

    .line 1791
    iget-object v0, p0, Lorg/eclipse/jgit/transport/UploadPack;->walk:Lorg/eclipse/jgit/revwalk/RevWalk;

    invoke-virtual {v0}, Lorg/eclipse/jgit/revwalk/RevWalk;->getObjectReader()Lorg/eclipse/jgit/lib/ObjectReader;

    move-result-object v0

    invoke-virtual {v0, p4}, Lorg/eclipse/jgit/lib/ObjectReader;->setAvoidUnreachableObjects(Z)V

    .line 1794
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p4

    sub-int v6, p4, v5

    .line 1800
    sget-object p4, Lorg/eclipse/jgit/transport/UploadPack$Option;->WAIT_FOR_DONE:Lorg/eclipse/jgit/transport/UploadPack$Option;

    if-eq p5, p4, :cond_5b

    .line 1801
    invoke-direct {p0, p1, p3, v6}, Lorg/eclipse/jgit/transport/UploadPack;->shouldGiveUp(Ljava/util/List;Lorg/eclipse/jgit/transport/PacketLineOut;I)Z

    move-result p3

    iput-boolean p3, p0, Lorg/eclipse/jgit/transport/UploadPack;->sentReady:Z

    .line 1804
    :cond_5b
    iget-object v2, p0, Lorg/eclipse/jgit/transport/UploadPack;->preUploadHook:Lorg/eclipse/jgit/transport/PreUploadHook;

    iget-object v4, p0, Lorg/eclipse/jgit/transport/UploadPack;->wantAll:Ljava/util/Set;

    iget-boolean v7, p0, Lorg/eclipse/jgit/transport/UploadPack;->sentReady:Z

    move-object v3, p0

    invoke-interface/range {v2 .. v7}, Lorg/eclipse/jgit/transport/PreUploadHook;->onEndNegotiateRound(Lorg/eclipse/jgit/transport/UploadPack;Ljava/util/Collection;IIZ)V

    .line 1805
    invoke-interface {p1}, Ljava/util/List;->clear()V

    return-object p2

    :cond_69
    add-int/lit8 v5, v5, 0x1

    .line 1760
    :try_start_6b
    instance-of p2, v2, Lorg/eclipse/jgit/revwalk/RevCommit;

    if-eqz p2, :cond_84

    .line 1761
    move-object p2, v2

    check-cast p2, Lorg/eclipse/jgit/revwalk/RevCommit;

    .line 1762
    iget v3, p0, Lorg/eclipse/jgit/transport/UploadPack;->oldestTime:I

    if-eqz v3, :cond_7e

    invoke-virtual {p2}, Lorg/eclipse/jgit/revwalk/RevCommit;->getCommitTime()I

    move-result v3

    iget v4, p0, Lorg/eclipse/jgit/transport/UploadPack;->oldestTime:I

    if-ge v3, v4, :cond_84

    .line 1763
    :cond_7e
    invoke-virtual {p2}, Lorg/eclipse/jgit/revwalk/RevCommit;->getCommitTime()I

    move-result p2

    iput p2, p0, Lorg/eclipse/jgit/transport/UploadPack;->oldestTime:I

    .line 1766
    :cond_84
    iget-object p2, p0, Lorg/eclipse/jgit/transport/UploadPack;->PEER_HAS:Lorg/eclipse/jgit/revwalk/RevFlag;

    invoke-virtual {v2, p2}, Lorg/eclipse/jgit/revwalk/RevObject;->has(Lorg/eclipse/jgit/revwalk/RevFlag;)Z

    move-result p2

    if-eqz p2, :cond_8e

    goto/16 :goto_111

    .line 1769
    :cond_8e
    iget-object p2, p0, Lorg/eclipse/jgit/transport/UploadPack;->PEER_HAS:Lorg/eclipse/jgit/revwalk/RevFlag;

    invoke-virtual {v2, p2}, Lorg/eclipse/jgit/revwalk/RevObject;->add(Lorg/eclipse/jgit/revwalk/RevFlag;)V

    .line 1770
    instance-of p2, v2, Lorg/eclipse/jgit/revwalk/RevCommit;

    if-eqz p2, :cond_9f

    .line 1771
    move-object p2, v2

    check-cast p2, Lorg/eclipse/jgit/revwalk/RevCommit;

    iget-object v3, p0, Lorg/eclipse/jgit/transport/UploadPack;->PEER_HAS:Lorg/eclipse/jgit/revwalk/RevFlag;

    invoke-virtual {p2, v3}, Lorg/eclipse/jgit/revwalk/RevCommit;->carry(Lorg/eclipse/jgit/revwalk/RevFlag;)V

    .line 1772
    :cond_9f
    invoke-direct {p0, v2}, Lorg/eclipse/jgit/transport/UploadPack;->addCommonBase(Lorg/eclipse/jgit/revwalk/RevObject;)V

    .line 1776
    invoke-static {}, Lorg/eclipse/jgit/transport/UploadPack;->$SWITCH_TABLE$org$eclipse$jgit$transport$GitProtocolConstants$MultiAck()[I

    move-result-object p2

    iget-object v3, p0, Lorg/eclipse/jgit/transport/UploadPack;->multiAck:Lorg/eclipse/jgit/transport/GitProtocolConstants$MultiAck;

    invoke-virtual {v3}, Lorg/eclipse/jgit/transport/GitProtocolConstants$MultiAck;->ordinal()I

    move-result v3

    aget p2, p2, v3
    :try_end_ae
    .catchall {:try_start_6b .. :try_end_ae} :catchall_114

    const-string v3, "ACK "

    if-eq p2, v1, :cond_ef

    const/4 v4, 0x2

    if-eq p2, v4, :cond_d4

    const/4 v4, 0x3

    if-eq p2, v4, :cond_b9

    goto :goto_111

    .line 1785
    :cond_b9
    :try_start_b9
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Lorg/eclipse/jgit/revwalk/RevObject;->name()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v3, " common\n"

    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p3, p2}, Lorg/eclipse/jgit/transport/PacketLineOut;->writeString(Ljava/lang/String;)V

    goto :goto_111

    .line 1782
    :cond_d4
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Lorg/eclipse/jgit/revwalk/RevObject;->name()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v3, " continue\n"

    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p3, p2}, Lorg/eclipse/jgit/transport/PacketLineOut;->writeString(Ljava/lang/String;)V

    goto :goto_111

    .line 1778
    :cond_ef
    iget-object p2, p0, Lorg/eclipse/jgit/transport/UploadPack;->commonBase:Ljava/util/Set;

    invoke-interface {p2}, Ljava/util/Set;->size()I

    move-result p2

    if-ne p2, v1, :cond_111

    .line 1779
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Lorg/eclipse/jgit/revwalk/RevObject;->name()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v3, "\n"

    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p3, p2}, Lorg/eclipse/jgit/transport/PacketLineOut;->writeString(Ljava/lang/String;)V
    :try_end_111
    .catchall {:try_start_b9 .. :try_end_111} :catchall_114

    :cond_111
    :goto_111
    move-object p2, v2

    goto/16 :goto_39

    :catchall_114
    move-exception p1

    .line 1790
    invoke-interface {v0}, Lorg/eclipse/jgit/revwalk/AsyncRevObjectQueue;->release()V

    .line 1791
    iget-object p2, p0, Lorg/eclipse/jgit/transport/UploadPack;->walk:Lorg/eclipse/jgit/revwalk/RevWalk;

    invoke-virtual {p2}, Lorg/eclipse/jgit/revwalk/RevWalk;->getObjectReader()Lorg/eclipse/jgit/lib/ObjectReader;

    move-result-object p2

    invoke-virtual {p2, p4}, Lorg/eclipse/jgit/lib/ObjectReader;->setAvoidUnreachableObjects(Z)V

    .line 1792
    throw p1
.end method

.method private static refIdSet(Ljava/util/Collection;)Ljava/util/Set;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "Lorg/eclipse/jgit/lib/Ref;",
            ">;)",
            "Ljava/util/Set<",
            "Lorg/eclipse/jgit/lib/ObjectId;",
            ">;"
        }
    .end annotation

    .line 1387
    new-instance v0, Ljava/util/HashSet;

    invoke-interface {p0}, Ljava/util/Collection;->size()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/HashSet;-><init>(I)V

    .line 1388
    invoke-interface {p0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_d
    :goto_d
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_14

    return-object v0

    :cond_14
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/eclipse/jgit/lib/Ref;

    .line 1389
    invoke-interface {v1}, Lorg/eclipse/jgit/lib/Ref;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v2

    if-eqz v2, :cond_23

    .line 1391
    invoke-interface {v0, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 1393
    :cond_23
    invoke-interface {v1}, Lorg/eclipse/jgit/lib/Ref;->getPeeledObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v1

    if-eqz v1, :cond_d

    .line 1395
    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_d
.end method

.method private static refToObjectId(Lorg/eclipse/jgit/lib/Ref;)Lorg/eclipse/jgit/lib/ObjectId;
    .registers 2

    .line 2066
    invoke-interface {p0}, Lorg/eclipse/jgit/lib/Ref;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v0

    if-eqz v0, :cond_b

    invoke-interface {p0}, Lorg/eclipse/jgit/lib/Ref;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p0

    goto :goto_f

    .line 2067
    :cond_b
    invoke-interface {p0}, Lorg/eclipse/jgit/lib/Ref;->getPeeledObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p0

    :goto_f
    return-object p0
.end method

.method private sendPack(Lorg/eclipse/jgit/lib/ProgressMonitor;Lorg/eclipse/jgit/transport/PacketLineOut;Ljava/io/OutputStream;Lorg/eclipse/jgit/transport/FetchRequest;Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;Ljava/util/Collection;Ljava/util/List;Ljava/util/List;)V
    .registers 22
    .param p6    # Ljava/util/Collection;
        .annotation runtime Lorg/eclipse/jgit/annotations/Nullable;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/lib/ProgressMonitor;",
            "Lorg/eclipse/jgit/transport/PacketLineOut;",
            "Ljava/io/OutputStream;",
            "Lorg/eclipse/jgit/transport/FetchRequest;",
            "Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;",
            "Ljava/util/Collection<",
            "Lorg/eclipse/jgit/lib/Ref;",
            ">;",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/lib/ObjectId;",
            ">;",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/lib/ObjectId;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object v1, p0

    move-object v0, p1

    move-object v8, p2

    move-object/from16 v9, p4

    .line 2266
    iget-object v2, v1, Lorg/eclipse/jgit/transport/UploadPack;->wantAll:Ljava/util/Set;

    invoke-interface {v2}, Ljava/util/Set;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_17

    .line 2267
    iget-object v2, v1, Lorg/eclipse/jgit/transport/UploadPack;->preUploadHook:Lorg/eclipse/jgit/transport/PreUploadHook;

    iget-object v3, v1, Lorg/eclipse/jgit/transport/UploadPack;->wantIds:Ljava/util/Set;

    iget-object v4, v1, Lorg/eclipse/jgit/transport/UploadPack;->commonBase:Ljava/util/Set;

    invoke-interface {v2, p0, v3, v4}, Lorg/eclipse/jgit/transport/PreUploadHook;->onSendPack(Lorg/eclipse/jgit/transport/UploadPack;Ljava/util/Collection;Ljava/util/Collection;)V

    goto :goto_20

    .line 2269
    :cond_17
    iget-object v2, v1, Lorg/eclipse/jgit/transport/UploadPack;->preUploadHook:Lorg/eclipse/jgit/transport/PreUploadHook;

    iget-object v3, v1, Lorg/eclipse/jgit/transport/UploadPack;->wantAll:Ljava/util/Set;

    iget-object v4, v1, Lorg/eclipse/jgit/transport/UploadPack;->commonBase:Ljava/util/Set;

    invoke-interface {v2, p0, v3, v4}, Lorg/eclipse/jgit/transport/PreUploadHook;->onSendPack(Lorg/eclipse/jgit/transport/UploadPack;Ljava/util/Collection;Ljava/util/Collection;)V

    .line 2271
    :goto_20
    iget-object v2, v1, Lorg/eclipse/jgit/transport/UploadPack;->msgOut:Ljava/io/OutputStream;

    invoke-virtual {v2}, Ljava/io/OutputStream;->flush()V

    const/4 v2, 0x0

    .line 2275
    iput-object v2, v1, Lorg/eclipse/jgit/transport/UploadPack;->advertised:Ljava/util/Set;

    .line 2276
    iput-object v2, v1, Lorg/eclipse/jgit/transport/UploadPack;->refs:Ljava/util/Map;

    .line 2278
    iget-object v2, v1, Lorg/eclipse/jgit/transport/UploadPack;->packConfig:Lorg/eclipse/jgit/storage/pack/PackConfig;

    if-nez v2, :cond_35

    .line 2280
    new-instance v2, Lorg/eclipse/jgit/storage/pack/PackConfig;

    iget-object v3, v1, Lorg/eclipse/jgit/transport/UploadPack;->db:Lorg/eclipse/jgit/lib/Repository;

    invoke-direct {v2, v3}, Lorg/eclipse/jgit/storage/pack/PackConfig;-><init>(Lorg/eclipse/jgit/lib/Repository;)V

    .line 2283
    :cond_35
    new-instance v10, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;

    iget-object v3, v1, Lorg/eclipse/jgit/transport/UploadPack;->walk:Lorg/eclipse/jgit/revwalk/RevWalk;

    invoke-virtual {v3}, Lorg/eclipse/jgit/revwalk/RevWalk;->getObjectReader()Lorg/eclipse/jgit/lib/ObjectReader;

    move-result-object v3

    move-object/from16 v4, p5

    invoke-direct {v10, v2, v3, v4}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;-><init>(Lorg/eclipse/jgit/storage/pack/PackConfig;Lorg/eclipse/jgit/lib/ObjectReader;Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;)V

    const/4 v2, 0x1

    .line 2286
    :try_start_43
    invoke-virtual {v10, v2}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->setIndexDisabled(Z)V

    .line 2287
    invoke-virtual/range {p4 .. p4}, Lorg/eclipse/jgit/transport/FetchRequest;->getFilterSpec()Lorg/eclipse/jgit/transport/FilterSpec;

    move-result-object v3

    invoke-virtual {v3}, Lorg/eclipse/jgit/transport/FilterSpec;->isNoOp()Z

    move-result v3

    const/4 v4, 0x0

    if-eqz v3, :cond_55

    .line 2288
    invoke-virtual {v10, v2}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->setUseCachedPacks(Z)V

    goto :goto_5f

    .line 2290
    :cond_55
    invoke-virtual/range {p4 .. p4}, Lorg/eclipse/jgit/transport/FetchRequest;->getFilterSpec()Lorg/eclipse/jgit/transport/FilterSpec;

    move-result-object v3

    invoke-virtual {v10, v3}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->setFilterSpec(Lorg/eclipse/jgit/transport/FilterSpec;)V

    .line 2291
    invoke-virtual {v10, v4}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->setUseCachedPacks(Z)V

    .line 2294
    :goto_5f
    invoke-virtual/range {p4 .. p4}, Lorg/eclipse/jgit/transport/FetchRequest;->getDepth()I

    move-result v3

    if-nez v3, :cond_7f

    .line 2295
    invoke-virtual/range {p4 .. p4}, Lorg/eclipse/jgit/transport/FetchRequest;->getClientShallowCommits()Ljava/util/Set;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Set;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_7f

    .line 2296
    invoke-virtual/range {p4 .. p4}, Lorg/eclipse/jgit/transport/FetchRequest;->getFilterSpec()Lorg/eclipse/jgit/transport/FilterSpec;

    move-result-object v3

    invoke-virtual {v3}, Lorg/eclipse/jgit/transport/FilterSpec;->getTreeDepthLimit()J

    move-result-wide v5

    const-wide/16 v11, -0x1

    cmp-long v3, v5, v11

    if-nez v3, :cond_7f

    move v3, v2

    goto :goto_80

    :cond_7f
    move v3, v4

    .line 2293
    :goto_80
    invoke-virtual {v10, v3}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->setUseBitmaps(Z)V

    .line 2297
    invoke-virtual/range {p4 .. p4}, Lorg/eclipse/jgit/transport/FetchRequest;->getClientShallowCommits()Ljava/util/Set;

    move-result-object v3

    invoke-virtual {v10, v3}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->setClientShallowCommits(Ljava/util/Set;)V

    .line 2298
    invoke-virtual {v10, v2}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->setReuseDeltaCommits(Z)V

    .line 2300
    invoke-virtual/range {p4 .. p4}, Lorg/eclipse/jgit/transport/FetchRequest;->getClientCapabilities()Ljava/util/Set;

    move-result-object v3

    const-string v5, "ofs-delta"

    invoke-interface {v3, v5}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v3

    .line 2299
    invoke-virtual {v10, v3}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->setDeltaBaseAsOffset(Z)V

    .line 2301
    invoke-virtual/range {p4 .. p4}, Lorg/eclipse/jgit/transport/FetchRequest;->getClientCapabilities()Ljava/util/Set;

    move-result-object v3

    const-string v5, "thin-pack"

    invoke-interface {v3, v5}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v3

    invoke-virtual {v10, v3}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->setThin(Z)V

    .line 2302
    invoke-virtual {v10, v4}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->setReuseValidatingObjects(Z)V

    .line 2306
    iget-object v3, v1, Lorg/eclipse/jgit/transport/UploadPack;->commonBase:Ljava/util/Set;

    invoke-interface {v3}, Ljava/util/Set;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_fe

    iget-object v3, v1, Lorg/eclipse/jgit/transport/UploadPack;->refs:Ljava/util/Map;

    if-eqz v3, :cond_fe

    .line 2307
    new-instance v3, Ljava/util/HashSet;

    invoke-direct {v3}, Ljava/util/HashSet;-><init>()V

    .line 2308
    iget-object v4, v1, Lorg/eclipse/jgit/transport/UploadPack;->refs:Ljava/util/Map;

    invoke-interface {v4}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_c5
    :goto_c5
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-nez v5, :cond_cf

    .line 2316
    invoke-virtual {v10, v3}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->setTagTargets(Ljava/util/Set;)V

    goto :goto_fe

    .line 2308
    :cond_cf
    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lorg/eclipse/jgit/lib/Ref;

    .line 2309
    invoke-interface {v5}, Lorg/eclipse/jgit/lib/Ref;->getPeeledObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v6

    if-eqz v6, :cond_e3

    .line 2310
    invoke-interface {v5}, Lorg/eclipse/jgit/lib/Ref;->getPeeledObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v5

    invoke-interface {v3, v5}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_c5

    .line 2311
    :cond_e3
    invoke-interface {v5}, Lorg/eclipse/jgit/lib/Ref;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v6

    if-nez v6, :cond_ea

    goto :goto_c5

    .line 2313
    :cond_ea
    invoke-interface {v5}, Lorg/eclipse/jgit/lib/Ref;->getName()Ljava/lang/String;

    move-result-object v6

    const-string v7, "refs/heads/"

    invoke-virtual {v6, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_c5

    .line 2314
    invoke-interface {v5}, Lorg/eclipse/jgit/lib/Ref;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v5

    invoke-interface {v3, v5}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_c5

    .line 2319
    :cond_fe
    :goto_fe
    iget-object v3, v1, Lorg/eclipse/jgit/transport/UploadPack;->walk:Lorg/eclipse/jgit/revwalk/RevWalk;

    .line 2320
    invoke-virtual/range {p4 .. p4}, Lorg/eclipse/jgit/transport/FetchRequest;->getDepth()I

    move-result v4

    if-gtz v4, :cond_112

    invoke-virtual/range {p4 .. p4}, Lorg/eclipse/jgit/transport/FetchRequest;->getDeepenSince()I

    move-result v4

    if-nez v4, :cond_112

    invoke-interface/range {p8 .. p8}, Ljava/util/List;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_149

    .line 2321
    :cond_112
    invoke-virtual/range {p4 .. p4}, Lorg/eclipse/jgit/transport/FetchRequest;->getDepth()I

    move-result v3

    if-nez v3, :cond_11c

    const v2, 0x7fffffff

    goto :goto_122

    .line 2322
    :cond_11c
    invoke-virtual/range {p4 .. p4}, Lorg/eclipse/jgit/transport/FetchRequest;->getDepth()I

    move-result v3

    add-int/lit8 v2, v3, -0x1

    .line 2323
    :goto_122
    invoke-virtual/range {p4 .. p4}, Lorg/eclipse/jgit/transport/FetchRequest;->getDepth()I

    move-result v3

    move-object/from16 v4, p7

    invoke-virtual {v10, v3, v4}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->setShallowPack(ILjava/util/Collection;)V

    .line 2326
    new-instance v3, Lorg/eclipse/jgit/revwalk/DepthWalk$RevWalk;

    .line 2327
    iget-object v4, v1, Lorg/eclipse/jgit/transport/UploadPack;->walk:Lorg/eclipse/jgit/revwalk/RevWalk;

    invoke-virtual {v4}, Lorg/eclipse/jgit/revwalk/RevWalk;->getObjectReader()Lorg/eclipse/jgit/lib/ObjectReader;

    move-result-object v4

    .line 2326
    invoke-direct {v3, v4, v2}, Lorg/eclipse/jgit/revwalk/DepthWalk$RevWalk;-><init>(Lorg/eclipse/jgit/lib/ObjectReader;I)V

    .line 2328
    invoke-virtual/range {p4 .. p4}, Lorg/eclipse/jgit/transport/FetchRequest;->getDeepenSince()I

    move-result v2

    invoke-virtual {v3, v2}, Lorg/eclipse/jgit/revwalk/DepthWalk$RevWalk;->setDeepenSince(I)V

    move-object/from16 v2, p8

    .line 2329
    invoke-virtual {v3, v2}, Lorg/eclipse/jgit/revwalk/DepthWalk$RevWalk;->setDeepenNots(Ljava/util/List;)V

    .line 2330
    invoke-virtual/range {p4 .. p4}, Lorg/eclipse/jgit/transport/FetchRequest;->getClientShallowCommits()Ljava/util/Set;

    move-result-object v2

    invoke-virtual {v3, v2}, Lorg/eclipse/jgit/revwalk/DepthWalk$RevWalk;->assumeShallow(Ljava/util/Collection;)V

    .line 2334
    :cond_149
    iget-object v2, v1, Lorg/eclipse/jgit/transport/UploadPack;->wantAll:Ljava/util/Set;

    invoke-interface {v2}, Ljava/util/Set;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_15d

    .line 2335
    iget-object v2, v1, Lorg/eclipse/jgit/transport/UploadPack;->wantIds:Ljava/util/Set;

    iget-object v4, v1, Lorg/eclipse/jgit/transport/UploadPack;->commonBase:Ljava/util/Set;

    .line 2336
    invoke-virtual/range {p4 .. p4}, Lorg/eclipse/jgit/transport/FetchRequest;->getClientShallowCommits()Ljava/util/Set;

    move-result-object v5

    .line 2335
    invoke-virtual {v10, p1, v2, v4, v5}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->preparePack(Lorg/eclipse/jgit/lib/ProgressMonitor;Ljava/util/Set;Ljava/util/Set;Ljava/util/Set;)V

    goto :goto_173

    .line 2338
    :cond_15d
    iget-object v2, v1, Lorg/eclipse/jgit/transport/UploadPack;->walk:Lorg/eclipse/jgit/revwalk/RevWalk;

    invoke-virtual {v2}, Lorg/eclipse/jgit/revwalk/RevWalk;->reset()V

    .line 2340
    invoke-virtual {v3}, Lorg/eclipse/jgit/revwalk/RevWalk;->toObjectWalkWithSameObjects()Lorg/eclipse/jgit/revwalk/ObjectWalk;

    move-result-object v11

    .line 2341
    iget-object v5, v1, Lorg/eclipse/jgit/transport/UploadPack;->wantAll:Ljava/util/Set;

    iget-object v6, v1, Lorg/eclipse/jgit/transport/UploadPack;->commonBase:Ljava/util/Set;

    sget-object v7, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->NONE:Ljava/util/Set;

    move-object v2, v10

    move-object v3, p1

    move-object v4, v11

    invoke-virtual/range {v2 .. v7}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->preparePack(Lorg/eclipse/jgit/lib/ProgressMonitor;Lorg/eclipse/jgit/revwalk/ObjectWalk;Ljava/util/Set;Ljava/util/Set;Ljava/util/Set;)V

    move-object v3, v11

    .line 2345
    :goto_173
    invoke-virtual/range {p4 .. p4}, Lorg/eclipse/jgit/transport/FetchRequest;->getClientCapabilities()Ljava/util/Set;

    move-result-object v2

    const-string v4, "include-tag"

    invoke-interface {v2, v4}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1f1

    if-eqz p6, :cond_1f1

    .line 2347
    invoke-interface/range {p6 .. p6}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_185
    :goto_185
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-nez v4, :cond_18c

    goto :goto_1f1

    :cond_18c
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/eclipse/jgit/lib/Ref;

    .line 2348
    invoke-interface {v4}, Lorg/eclipse/jgit/lib/Ref;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v5

    if-nez v5, :cond_199

    goto :goto_185

    .line 2355
    :cond_199
    iget-object v6, v1, Lorg/eclipse/jgit/transport/UploadPack;->wantAll:Ljava/util/Set;

    invoke-interface {v6}, Ljava/util/Set;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_1aa

    .line 2356
    iget-object v6, v1, Lorg/eclipse/jgit/transport/UploadPack;->wantIds:Ljava/util/Set;

    invoke-interface {v6, v5}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1b9

    goto :goto_185

    .line 2359
    :cond_1aa
    invoke-virtual {v3, v5}, Lorg/eclipse/jgit/revwalk/RevWalk;->lookupOrNull(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/revwalk/RevObject;

    move-result-object v5

    if-eqz v5, :cond_1b9

    .line 2360
    iget-object v6, v1, Lorg/eclipse/jgit/transport/UploadPack;->WANT:Lorg/eclipse/jgit/revwalk/RevFlag;

    invoke-virtual {v5, v6}, Lorg/eclipse/jgit/revwalk/RevObject;->has(Lorg/eclipse/jgit/revwalk/RevFlag;)Z

    move-result v5

    if-eqz v5, :cond_1b9

    goto :goto_185

    .line 2364
    :cond_1b9
    invoke-interface {v4}, Lorg/eclipse/jgit/lib/Ref;->isPeeled()Z

    move-result v5

    if-nez v5, :cond_1c9

    .line 2365
    iget-object v5, v1, Lorg/eclipse/jgit/transport/UploadPack;->db:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v5}, Lorg/eclipse/jgit/lib/Repository;->getRefDatabase()Lorg/eclipse/jgit/lib/RefDatabase;

    move-result-object v5

    invoke-virtual {v5, v4}, Lorg/eclipse/jgit/lib/RefDatabase;->peel(Lorg/eclipse/jgit/lib/Ref;)Lorg/eclipse/jgit/lib/Ref;

    move-result-object v4

    .line 2367
    :cond_1c9
    invoke-interface {v4}, Lorg/eclipse/jgit/lib/Ref;->getPeeledObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v5

    .line 2368
    invoke-interface {v4}, Lorg/eclipse/jgit/lib/Ref;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v6

    if-eqz v5, :cond_185

    if-nez v6, :cond_1d6

    goto :goto_185

    .line 2372
    :cond_1d6
    invoke-interface {v4}, Lorg/eclipse/jgit/lib/Ref;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v4

    .line 2373
    invoke-virtual {v10, v5}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->willInclude(Lorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result v5

    if-eqz v5, :cond_185

    invoke-virtual {v10, v4}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->willInclude(Lorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result v5

    if-nez v5, :cond_185

    .line 2374
    invoke-virtual {v3, v4}, Lorg/eclipse/jgit/revwalk/RevWalk;->parseAny(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/revwalk/RevObject;

    move-result-object v4

    .line 2375
    invoke-direct {p0, v4, v10}, Lorg/eclipse/jgit/transport/UploadPack;->addTagChain(Lorg/eclipse/jgit/revwalk/RevObject;Lorg/eclipse/jgit/internal/storage/pack/PackWriter;)V

    .line 2376
    invoke-virtual {v10, v4}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->addObject(Lorg/eclipse/jgit/revwalk/RevObject;)V

    goto :goto_185

    .line 2381
    :cond_1f1
    :goto_1f1
    invoke-virtual {p2}, Lorg/eclipse/jgit/transport/PacketLineOut;->isUsingSideband()Z

    move-result v2

    if-eqz v2, :cond_223

    .line 2382
    instance-of v2, v9, Lorg/eclipse/jgit/transport/FetchV2Request;

    if-eqz v2, :cond_21e

    .line 2383
    iget-object v2, v1, Lorg/eclipse/jgit/transport/UploadPack;->cachedPackUriProvider:Lorg/eclipse/jgit/internal/storage/pack/CachedPackUriProvider;

    if-eqz v2, :cond_21e

    .line 2384
    move-object v2, v9

    check-cast v2, Lorg/eclipse/jgit/transport/FetchV2Request;

    invoke-virtual {v2}, Lorg/eclipse/jgit/transport/FetchV2Request;->getPackfileUriProtocols()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_21e

    .line 2385
    move-object v2, v9

    check-cast v2, Lorg/eclipse/jgit/transport/FetchV2Request;

    .line 2386
    new-instance v3, Lorg/eclipse/jgit/internal/storage/pack/PackWriter$PackfileUriConfig;

    .line 2388
    invoke-virtual {v2}, Lorg/eclipse/jgit/transport/FetchV2Request;->getPackfileUriProtocols()Ljava/util/List;

    move-result-object v2

    .line 2389
    iget-object v4, v1, Lorg/eclipse/jgit/transport/UploadPack;->cachedPackUriProvider:Lorg/eclipse/jgit/internal/storage/pack/CachedPackUriProvider;

    invoke-direct {v3, p2, v2, v4}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter$PackfileUriConfig;-><init>(Lorg/eclipse/jgit/transport/PacketLineOut;Ljava/util/Collection;Lorg/eclipse/jgit/internal/storage/pack/CachedPackUriProvider;)V

    .line 2386
    invoke-virtual {v10, v3}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->setPackfileUriConfig(Lorg/eclipse/jgit/internal/storage/pack/PackWriter$PackfileUriConfig;)V

    goto :goto_223

    :cond_21e
    const-string v2, "packfile\n"

    .line 2395
    invoke-virtual {p2, v2}, Lorg/eclipse/jgit/transport/PacketLineOut;->writeString(Ljava/lang/String;)V

    .line 2399
    :cond_223
    :goto_223
    invoke-virtual {v10}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->enableSearchForReuseTimeout()V

    .line 2400
    sget-object v2, Lorg/eclipse/jgit/lib/NullProgressMonitor;->INSTANCE:Lorg/eclipse/jgit/lib/NullProgressMonitor;

    move-object/from16 v3, p3

    invoke-virtual {v10, p1, v2, v3}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->writePack(Lorg/eclipse/jgit/lib/ProgressMonitor;Lorg/eclipse/jgit/lib/ProgressMonitor;Ljava/io/OutputStream;)V

    .line 2402
    iget-object v0, v1, Lorg/eclipse/jgit/transport/UploadPack;->msgOut:Ljava/io/OutputStream;

    sget-object v2, Lorg/eclipse/jgit/util/io/NullOutputStream;->INSTANCE:Lorg/eclipse/jgit/util/io/NullOutputStream;

    if-eq v0, v2, :cond_25c

    .line 2403
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->getStatistics()Lorg/eclipse/jgit/storage/pack/PackStatistics;

    move-result-object v2

    invoke-virtual {v2}, Lorg/eclipse/jgit/storage/pack/PackStatistics;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/16 v2, 0xa

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 2404
    iget-object v2, v1, Lorg/eclipse/jgit/transport/UploadPack;->msgOut:Ljava/io/OutputStream;

    invoke-static {v0}, Lorg/eclipse/jgit/lib/Constants;->encode(Ljava/lang/String;)[B

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/io/OutputStream;->write([B)V

    .line 2405
    iget-object v0, v1, Lorg/eclipse/jgit/transport/UploadPack;->msgOut:Ljava/io/OutputStream;

    invoke-virtual {v0}, Ljava/io/OutputStream;->flush()V
    :try_end_25c
    .catchall {:try_start_43 .. :try_end_25c} :catchall_26d

    .line 2409
    :cond_25c
    invoke-virtual {v10}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->getStatistics()Lorg/eclipse/jgit/storage/pack/PackStatistics;

    move-result-object v0

    iput-object v0, v1, Lorg/eclipse/jgit/transport/UploadPack;->statistics:Lorg/eclipse/jgit/storage/pack/PackStatistics;

    if-eqz v0, :cond_269

    .line 2411
    iget-object v2, v1, Lorg/eclipse/jgit/transport/UploadPack;->postUploadHook:Lorg/eclipse/jgit/transport/PostUploadHook;

    invoke-interface {v2, v0}, Lorg/eclipse/jgit/transport/PostUploadHook;->onPostUpload(Lorg/eclipse/jgit/storage/pack/PackStatistics;)V

    .line 2413
    :cond_269
    invoke-virtual {v10}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->close()V

    return-void

    :catchall_26d
    move-exception v0

    .line 2409
    invoke-virtual {v10}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->getStatistics()Lorg/eclipse/jgit/storage/pack/PackStatistics;

    move-result-object v2

    iput-object v2, v1, Lorg/eclipse/jgit/transport/UploadPack;->statistics:Lorg/eclipse/jgit/storage/pack/PackStatistics;

    if-eqz v2, :cond_27b

    .line 2411
    iget-object v3, v1, Lorg/eclipse/jgit/transport/UploadPack;->postUploadHook:Lorg/eclipse/jgit/transport/PostUploadHook;

    invoke-interface {v3, v2}, Lorg/eclipse/jgit/transport/PostUploadHook;->onPostUpload(Lorg/eclipse/jgit/storage/pack/PackStatistics;)V

    .line 2413
    :cond_27b
    invoke-virtual {v10}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->close()V

    .line 2414
    throw v0
.end method

.method private sendPack(Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;Lorg/eclipse/jgit/transport/FetchRequest;Ljava/util/Collection;Ljava/util/List;Ljava/util/List;Lorg/eclipse/jgit/transport/PacketLineOut;)V
    .registers 17
    .param p3    # Ljava/util/Collection;
        .annotation runtime Lorg/eclipse/jgit/annotations/Nullable;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;",
            "Lorg/eclipse/jgit/transport/FetchRequest;",
            "Ljava/util/Collection<",
            "Lorg/eclipse/jgit/lib/Ref;",
            ">;",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/lib/ObjectId;",
            ">;",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/lib/ObjectId;",
            ">;",
            "Lorg/eclipse/jgit/transport/PacketLineOut;",
            ")V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object v9, p0

    .line 2208
    invoke-virtual {p2}, Lorg/eclipse/jgit/transport/FetchRequest;->getClientCapabilities()Ljava/util/Set;

    move-result-object v0

    const-string v1, "side-band"

    .line 2209
    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    const-string v2, "side-band-64k"

    const/4 v3, 0x1

    if-nez v1, :cond_18

    .line 2210
    invoke-interface {v0, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_18

    const/4 v0, 0x0

    goto :goto_19

    :cond_18
    move v0, v3

    :goto_19
    if-eqz v0, :cond_6a

    .line 2213
    new-instance v0, Lorg/eclipse/jgit/transport/UploadPack$SideBandErrorWriter;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lorg/eclipse/jgit/transport/UploadPack$SideBandErrorWriter;-><init>(Lorg/eclipse/jgit/transport/UploadPack;Lorg/eclipse/jgit/transport/UploadPack$SideBandErrorWriter;)V

    iput-object v0, v9, Lorg/eclipse/jgit/transport/UploadPack;->errOut:Lorg/eclipse/jgit/transport/UploadPack$ErrorWriter;

    .line 2216
    invoke-virtual {p2}, Lorg/eclipse/jgit/transport/FetchRequest;->getClientCapabilities()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_31

    const v0, 0xfff0

    goto :goto_33

    :cond_31
    const/16 v0, 0x3e8

    .line 2219
    :goto_33
    new-instance v4, Lorg/eclipse/jgit/transport/SideBandOutputStream;

    .line 2220
    iget-object v1, v9, Lorg/eclipse/jgit/transport/UploadPack;->rawOut:Lorg/eclipse/jgit/transport/UploadPack$ResponseBufferedOutputStream;

    .line 2219
    invoke-direct {v4, v3, v0, v1}, Lorg/eclipse/jgit/transport/SideBandOutputStream;-><init>(IILjava/io/OutputStream;)V

    .line 2222
    sget-object v1, Lorg/eclipse/jgit/lib/NullProgressMonitor;->INSTANCE:Lorg/eclipse/jgit/lib/NullProgressMonitor;

    .line 2223
    invoke-virtual {p2}, Lorg/eclipse/jgit/transport/FetchRequest;->getClientCapabilities()Ljava/util/Set;

    move-result-object v2

    const-string v3, "no-progress"

    invoke-interface {v2, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_5a

    .line 2224
    new-instance v1, Lorg/eclipse/jgit/transport/SideBandOutputStream;

    const/4 v2, 0x2

    .line 2225
    iget-object v3, v9, Lorg/eclipse/jgit/transport/UploadPack;->rawOut:Lorg/eclipse/jgit/transport/UploadPack$ResponseBufferedOutputStream;

    invoke-direct {v1, v2, v0, v3}, Lorg/eclipse/jgit/transport/SideBandOutputStream;-><init>(IILjava/io/OutputStream;)V

    .line 2224
    iput-object v1, v9, Lorg/eclipse/jgit/transport/UploadPack;->msgOut:Ljava/io/OutputStream;

    .line 2226
    new-instance v0, Lorg/eclipse/jgit/transport/SideBandProgressMonitor;

    iget-object v1, v9, Lorg/eclipse/jgit/transport/UploadPack;->msgOut:Ljava/io/OutputStream;

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/transport/SideBandProgressMonitor;-><init>(Ljava/io/OutputStream;)V

    move-object v1, v0

    :cond_5a
    move-object v0, p0

    move-object/from16 v2, p6

    move-object v3, v4

    move-object v4, p2

    move-object v5, p1

    move-object v6, p3

    move-object v7, p4

    move-object v8, p5

    .line 2229
    invoke-direct/range {v0 .. v8}, Lorg/eclipse/jgit/transport/UploadPack;->sendPack(Lorg/eclipse/jgit/lib/ProgressMonitor;Lorg/eclipse/jgit/transport/PacketLineOut;Ljava/io/OutputStream;Lorg/eclipse/jgit/transport/FetchRequest;Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;Ljava/util/Collection;Ljava/util/List;Ljava/util/List;)V

    .line 2231
    invoke-virtual/range {p6 .. p6}, Lorg/eclipse/jgit/transport/PacketLineOut;->end()V

    goto :goto_79

    .line 2233
    :cond_6a
    sget-object v1, Lorg/eclipse/jgit/lib/NullProgressMonitor;->INSTANCE:Lorg/eclipse/jgit/lib/NullProgressMonitor;

    iget-object v3, v9, Lorg/eclipse/jgit/transport/UploadPack;->rawOut:Lorg/eclipse/jgit/transport/UploadPack$ResponseBufferedOutputStream;

    move-object v0, p0

    move-object/from16 v2, p6

    move-object v4, p2

    move-object v5, p1

    move-object v6, p3

    move-object v7, p4

    move-object v8, p5

    invoke-direct/range {v0 .. v8}, Lorg/eclipse/jgit/transport/UploadPack;->sendPack(Lorg/eclipse/jgit/lib/ProgressMonitor;Lorg/eclipse/jgit/transport/PacketLineOut;Ljava/io/OutputStream;Lorg/eclipse/jgit/transport/FetchRequest;Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;Ljava/util/Collection;Ljava/util/List;Ljava/util/List;)V

    :goto_79
    return-void
.end method

.method private serveOneCommandV2(Lorg/eclipse/jgit/transport/PacketLineOut;)Z
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x1

    .line 1307
    :try_start_1
    iget-object v1, p0, Lorg/eclipse/jgit/transport/UploadPack;->pckIn:Lorg/eclipse/jgit/transport/PacketLineIn;

    invoke-virtual {v1}, Lorg/eclipse/jgit/transport/PacketLineIn;->readString()Ljava/lang/String;

    move-result-object v1
    :try_end_7
    .catch Ljava/io/EOFException; {:try_start_1 .. :try_end_7} :catch_47

    .line 1312
    invoke-static {v1}, Lorg/eclipse/jgit/transport/PacketLineIn;->isEnd(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_e

    return v0

    :cond_e
    const-string v2, "command=ls-refs"

    .line 1318
    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_1b

    .line 1319
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/transport/UploadPack;->lsRefsV2(Lorg/eclipse/jgit/transport/PacketLineOut;)V

    return v3

    :cond_1b
    const-string v2, "command=fetch"

    .line 1322
    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_27

    .line 1323
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/transport/UploadPack;->fetchV2(Lorg/eclipse/jgit/transport/PacketLineOut;)V

    return v3

    :cond_27
    const-string v2, "command=object-info"

    .line 1326
    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_33

    .line 1327
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/transport/UploadPack;->objectInfo(Lorg/eclipse/jgit/transport/PacketLineOut;)V

    return v3

    .line 1330
    :cond_33
    new-instance p1, Lorg/eclipse/jgit/errors/PackProtocolException;

    .line 1331
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v2

    iget-object v2, v2, Lorg/eclipse/jgit/internal/JGitText;->unknownTransportCommand:Ljava/lang/String;

    new-array v0, v0, [Ljava/lang/Object;

    aput-object v1, v0, v3

    invoke-static {v2, v0}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 1330
    invoke-direct {p1, v0}, Lorg/eclipse/jgit/errors/PackProtocolException;-><init>(Ljava/lang/String;)V

    throw p1

    :catch_47
    return v0
.end method

.method private service(Lorg/eclipse/jgit/transport/PacketLineOut;)V
    .registers 17
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object v8, p0

    move-object/from16 v0, p1

    .line 1006
    new-instance v2, Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;

    invoke-direct {v2}, Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;-><init>()V

    .line 1007
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    const-wide/16 v9, 0x800

    const-wide/16 v11, 0x0

    const/4 v7, 0x0

    .line 1010
    :try_start_12
    iget-boolean v1, v8, Lorg/eclipse/jgit/transport/UploadPack;->biDirectionalPipe:Z

    if-eqz v1, :cond_1f

    .line 1011
    new-instance v1, Lorg/eclipse/jgit/transport/RefAdvertiser$PacketLineOutRefAdvertiser;

    invoke-direct {v1, v0}, Lorg/eclipse/jgit/transport/RefAdvertiser$PacketLineOutRefAdvertiser;-><init>(Lorg/eclipse/jgit/transport/PacketLineOut;)V

    invoke-virtual {p0, v1}, Lorg/eclipse/jgit/transport/UploadPack;->sendAdvertisedRefs(Lorg/eclipse/jgit/transport/RefAdvertiser;)V

    goto :goto_3a

    .line 1012
    :cond_1f
    iget-object v1, v8, Lorg/eclipse/jgit/transport/UploadPack;->requestValidator:Lorg/eclipse/jgit/transport/UploadPack$RequestValidator;

    instance-of v1, v1, Lorg/eclipse/jgit/transport/UploadPack$AnyRequestValidator;

    if-eqz v1, :cond_2c

    .line 1013
    invoke-static {}, Ljava/util/Collections;->emptySet()Ljava/util/Set;

    move-result-object v1

    iput-object v1, v8, Lorg/eclipse/jgit/transport/UploadPack;->advertised:Ljava/util/Set;

    goto :goto_3a

    .line 1015
    :cond_2c
    invoke-direct {p0}, Lorg/eclipse/jgit/transport/UploadPack;->getAdvertisedOrDefaultRefs()Ljava/util/Map;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-static {v1}, Lorg/eclipse/jgit/transport/UploadPack;->refIdSet(Ljava/util/Collection;)Ljava/util/Set;

    move-result-object v1

    iput-object v1, v8, Lorg/eclipse/jgit/transport/UploadPack;->advertised:Ljava/util/Set;

    .line 1017
    :goto_3a
    invoke-static {}, Ljava/time/Instant;->now()Ljava/time/Instant;

    move-result-object v1

    .line 1018
    iget-object v3, v8, Lorg/eclipse/jgit/transport/UploadPack;->advertised:Ljava/util/Set;

    invoke-interface {v3}, Ljava/util/Set;->size()I

    move-result v3

    int-to-long v3, v3

    iput-wide v3, v2, Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;->advertised:J

    .line 1020
    new-instance v3, Lorg/eclipse/jgit/transport/ProtocolV0Parser;

    iget-object v4, v8, Lorg/eclipse/jgit/transport/UploadPack;->transferConfig:Lorg/eclipse/jgit/transport/TransferConfig;

    invoke-direct {v3, v4}, Lorg/eclipse/jgit/transport/ProtocolV0Parser;-><init>(Lorg/eclipse/jgit/transport/TransferConfig;)V

    .line 1021
    iget-object v4, v8, Lorg/eclipse/jgit/transport/UploadPack;->pckIn:Lorg/eclipse/jgit/transport/PacketLineIn;

    invoke-virtual {v3, v4}, Lorg/eclipse/jgit/transport/ProtocolV0Parser;->recvWants(Lorg/eclipse/jgit/transport/PacketLineIn;)Lorg/eclipse/jgit/transport/FetchV0Request;

    move-result-object v3

    .line 1022
    iput-object v3, v8, Lorg/eclipse/jgit/transport/UploadPack;->currentRequest:Lorg/eclipse/jgit/transport/FetchRequest;

    .line 1024
    invoke-virtual {v3}, Lorg/eclipse/jgit/transport/FetchRequest;->getWantIds()Ljava/util/Set;

    move-result-object v4

    iput-object v4, v8, Lorg/eclipse/jgit/transport/UploadPack;->wantIds:Ljava/util/Set;

    .line 1026
    invoke-virtual {v3}, Lorg/eclipse/jgit/transport/FetchRequest;->getWantIds()Ljava/util/Set;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/Set;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_98

    .line 1027
    iget-object v0, v8, Lorg/eclipse/jgit/transport/UploadPack;->preUploadHook:Lorg/eclipse/jgit/transport/PreUploadHook;

    invoke-virtual {v3}, Lorg/eclipse/jgit/transport/FetchRequest;->getWantIds()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v0, p0, v1, v7}, Lorg/eclipse/jgit/transport/PreUploadHook;->onBeginNegotiateRound(Lorg/eclipse/jgit/transport/UploadPack;Ljava/util/Collection;I)V

    .line 1028
    iget-object v1, v8, Lorg/eclipse/jgit/transport/UploadPack;->preUploadHook:Lorg/eclipse/jgit/transport/PreUploadHook;

    invoke-virtual {v3}, Lorg/eclipse/jgit/transport/FetchRequest;->getWantIds()Ljava/util/Set;

    move-result-object v3

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v2, p0

    invoke-interface/range {v1 .. v6}, Lorg/eclipse/jgit/transport/PreUploadHook;->onEndNegotiateRound(Lorg/eclipse/jgit/transport/UploadPack;Ljava/util/Collection;IIZ)V
    :try_end_7c
    .catchall {:try_start_12 .. :try_end_7c} :catchall_19a

    .line 1074
    iget-boolean v0, v8, Lorg/eclipse/jgit/transport/UploadPack;->biDirectionalPipe:Z

    if-nez v0, :cond_92

    .line 1075
    :cond_80
    iget-object v0, v8, Lorg/eclipse/jgit/transport/UploadPack;->rawIn:Ljava/io/InputStream;

    invoke-virtual {v0, v9, v10}, Ljava/io/InputStream;->skip(J)J

    move-result-wide v0

    cmp-long v0, v11, v0

    if-ltz v0, :cond_80

    iget-object v0, v8, Lorg/eclipse/jgit/transport/UploadPack;->rawIn:Ljava/io/InputStream;

    invoke-virtual {v0}, Ljava/io/InputStream;->read()I

    move-result v0

    if-gez v0, :cond_80

    .line 1079
    :cond_92
    iget-object v0, v8, Lorg/eclipse/jgit/transport/UploadPack;->rawOut:Lorg/eclipse/jgit/transport/UploadPack$ResponseBufferedOutputStream;

    invoke-virtual {v0}, Lorg/eclipse/jgit/transport/UploadPack$ResponseBufferedOutputStream;->stopBuffering()V

    return-void

    .line 1032
    :cond_98
    :try_start_98
    invoke-virtual {v3}, Lorg/eclipse/jgit/transport/FetchRequest;->getWantIds()Ljava/util/Set;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/Set;->size()I

    move-result v4

    int-to-long v13, v4

    iput-wide v13, v2, Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;->wants:J

    .line 1034
    invoke-virtual {v3}, Lorg/eclipse/jgit/transport/FetchRequest;->getClientCapabilities()Ljava/util/Set;

    move-result-object v4

    const-string v6, "multi_ack_detailed"

    invoke-interface {v4, v6}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_c0

    .line 1035
    sget-object v4, Lorg/eclipse/jgit/transport/GitProtocolConstants$MultiAck;->DETAILED:Lorg/eclipse/jgit/transport/GitProtocolConstants$MultiAck;

    iput-object v4, v8, Lorg/eclipse/jgit/transport/UploadPack;->multiAck:Lorg/eclipse/jgit/transport/GitProtocolConstants$MultiAck;

    .line 1036
    invoke-virtual {v3}, Lorg/eclipse/jgit/transport/FetchRequest;->getClientCapabilities()Ljava/util/Set;

    move-result-object v4

    const-string v6, "no-done"

    invoke-interface {v4, v6}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v4

    iput-boolean v4, v8, Lorg/eclipse/jgit/transport/UploadPack;->noDone:Z

    goto :goto_d5

    .line 1037
    :cond_c0
    invoke-virtual {v3}, Lorg/eclipse/jgit/transport/FetchRequest;->getClientCapabilities()Ljava/util/Set;

    move-result-object v4

    const-string v6, "multi_ack"

    invoke-interface {v4, v6}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_d1

    .line 1038
    sget-object v4, Lorg/eclipse/jgit/transport/GitProtocolConstants$MultiAck;->CONTINUE:Lorg/eclipse/jgit/transport/GitProtocolConstants$MultiAck;

    iput-object v4, v8, Lorg/eclipse/jgit/transport/UploadPack;->multiAck:Lorg/eclipse/jgit/transport/GitProtocolConstants$MultiAck;

    goto :goto_d5

    .line 1040
    :cond_d1
    sget-object v4, Lorg/eclipse/jgit/transport/GitProtocolConstants$MultiAck;->OFF:Lorg/eclipse/jgit/transport/GitProtocolConstants$MultiAck;

    iput-object v4, v8, Lorg/eclipse/jgit/transport/UploadPack;->multiAck:Lorg/eclipse/jgit/transport/GitProtocolConstants$MultiAck;

    .line 1042
    :goto_d5
    invoke-virtual {v3}, Lorg/eclipse/jgit/transport/FetchRequest;->getClientShallowCommits()Ljava/util/Set;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/Set;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_e6

    .line 1043
    invoke-virtual {v3}, Lorg/eclipse/jgit/transport/FetchRequest;->getClientShallowCommits()Ljava/util/Set;

    move-result-object v4

    invoke-direct {p0, v4}, Lorg/eclipse/jgit/transport/UploadPack;->verifyClientShallow(Ljava/util/Set;)V

    .line 1046
    :cond_e6
    invoke-virtual {v3}, Lorg/eclipse/jgit/transport/FetchRequest;->getDepth()I

    move-result v4

    if-nez v4, :cond_f2

    invoke-virtual {v3}, Lorg/eclipse/jgit/transport/FetchRequest;->getDeepenSince()I

    move-result v4

    if-eqz v4, :cond_106

    .line 1047
    :cond_f2
    new-instance v4, Lorg/eclipse/jgit/transport/UploadPack$$ExternalSyntheticLambda7;

    invoke-direct {v4, v0}, Lorg/eclipse/jgit/transport/UploadPack$$ExternalSyntheticLambda7;-><init>(Lorg/eclipse/jgit/transport/PacketLineOut;)V

    .line 1049
    new-instance v6, Lorg/eclipse/jgit/transport/UploadPack$$ExternalSyntheticLambda8;

    invoke-direct {v6, v0, v5}, Lorg/eclipse/jgit/transport/UploadPack$$ExternalSyntheticLambda8;-><init>(Lorg/eclipse/jgit/transport/PacketLineOut;Ljava/util/List;)V

    .line 1052
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v13

    .line 1047
    invoke-direct {p0, v3, v4, v6, v13}, Lorg/eclipse/jgit/transport/UploadPack;->computeShallowsAndUnshallows(Lorg/eclipse/jgit/transport/FetchRequest;Lorg/eclipse/jgit/transport/UploadPack$IOConsumer;Lorg/eclipse/jgit/transport/UploadPack$IOConsumer;Ljava/util/List;)V

    .line 1053
    invoke-virtual/range {p1 .. p1}, Lorg/eclipse/jgit/transport/PacketLineOut;->end()V

    .line 1056
    :cond_106
    invoke-virtual {v3}, Lorg/eclipse/jgit/transport/FetchRequest;->getClientShallowCommits()Ljava/util/Set;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/Set;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_119

    .line 1057
    iget-object v4, v8, Lorg/eclipse/jgit/transport/UploadPack;->walk:Lorg/eclipse/jgit/revwalk/RevWalk;

    invoke-virtual {v3}, Lorg/eclipse/jgit/transport/FetchRequest;->getClientShallowCommits()Ljava/util/Set;

    move-result-object v6

    invoke-virtual {v4, v6}, Lorg/eclipse/jgit/revwalk/RevWalk;->assumeShallow(Ljava/util/Collection;)V

    .line 1058
    :cond_119
    invoke-direct {p0, v3, v2, v0}, Lorg/eclipse/jgit/transport/UploadPack;->negotiate(Lorg/eclipse/jgit/transport/FetchRequest;Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;Lorg/eclipse/jgit/transport/PacketLineOut;)Z

    move-result v4
    :try_end_11d
    .catchall {:try_start_98 .. :try_end_11d} :catchall_19a

    .line 1060
    :try_start_11d
    invoke-static {}, Ljava/time/Instant;->now()Ljava/time/Instant;

    move-result-object v6

    invoke-static {v1, v6}, Ljava/time/Duration;->between(Ljava/time/temporal/Temporal;Ljava/time/temporal/Temporal;)Ljava/time/Duration;

    move-result-object v1

    invoke-virtual {v1}, Ljava/time/Duration;->toMillis()J

    move-result-wide v13

    .line 1059
    iput-wide v13, v2, Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;->timeNegotiating:J

    if-eqz v4, :cond_162

    .line 1062
    iget-boolean v1, v8, Lorg/eclipse/jgit/transport/UploadPack;->biDirectionalPipe:Z

    if-nez v1, :cond_162

    .line 1065
    iget-object v1, v8, Lorg/eclipse/jgit/transport/UploadPack;->rawIn:Ljava/io/InputStream;

    invoke-virtual {v1}, Ljava/io/InputStream;->read()I

    move-result v1
    :try_end_137
    .catchall {:try_start_11d .. :try_end_137} :catchall_197

    if-gez v1, :cond_13a

    goto :goto_162

    .line 1068
    :cond_13a
    :try_start_13a
    new-instance v0, Lorg/eclipse/jgit/errors/CorruptObjectException;

    .line 1069
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v2

    iget-object v2, v2, Lorg/eclipse/jgit/internal/JGitText;->expectedEOFReceived:Ljava/lang/String;

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Object;

    .line 1070
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "\\x"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    aput-object v1, v3, v7

    .line 1068
    invoke-static {v2, v3}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/errors/CorruptObjectException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_162
    .catchall {:try_start_13a .. :try_end_162} :catchall_19a

    :cond_162
    :goto_162
    if-nez v4, :cond_17a

    .line 1074
    iget-boolean v1, v8, Lorg/eclipse/jgit/transport/UploadPack;->biDirectionalPipe:Z

    if-nez v1, :cond_17a

    .line 1075
    :cond_168
    iget-object v1, v8, Lorg/eclipse/jgit/transport/UploadPack;->rawIn:Ljava/io/InputStream;

    invoke-virtual {v1, v9, v10}, Ljava/io/InputStream;->skip(J)J

    move-result-wide v6

    cmp-long v1, v11, v6

    if-ltz v1, :cond_168

    iget-object v1, v8, Lorg/eclipse/jgit/transport/UploadPack;->rawIn:Ljava/io/InputStream;

    invoke-virtual {v1}, Ljava/io/InputStream;->read()I

    move-result v1

    if-gez v1, :cond_168

    .line 1079
    :cond_17a
    iget-object v1, v8, Lorg/eclipse/jgit/transport/UploadPack;->rawOut:Lorg/eclipse/jgit/transport/UploadPack$ResponseBufferedOutputStream;

    invoke-virtual {v1}, Lorg/eclipse/jgit/transport/UploadPack$ResponseBufferedOutputStream;->stopBuffering()V

    if-eqz v4, :cond_196

    .line 1083
    iget-object v1, v8, Lorg/eclipse/jgit/transport/UploadPack;->refs:Ljava/util/Map;

    if-nez v1, :cond_187

    const/4 v1, 0x0

    goto :goto_18b

    :cond_187
    invoke-interface {v1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v1

    :goto_18b
    move-object v4, v1

    .line 1084
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v6

    move-object v1, p0

    move-object/from16 v7, p1

    .line 1083
    invoke-direct/range {v1 .. v7}, Lorg/eclipse/jgit/transport/UploadPack;->sendPack(Lorg/eclipse/jgit/storage/pack/PackStatistics$Accumulator;Lorg/eclipse/jgit/transport/FetchRequest;Ljava/util/Collection;Ljava/util/List;Ljava/util/List;Lorg/eclipse/jgit/transport/PacketLineOut;)V

    :cond_196
    return-void

    :catchall_197
    move-exception v0

    move v7, v4

    goto :goto_19b

    :catchall_19a
    move-exception v0

    :goto_19b
    if-nez v7, :cond_1b4

    .line 1074
    iget-boolean v1, v8, Lorg/eclipse/jgit/transport/UploadPack;->biDirectionalPipe:Z

    if-nez v1, :cond_1b4

    .line 1075
    :cond_1a1
    :goto_1a1
    iget-object v1, v8, Lorg/eclipse/jgit/transport/UploadPack;->rawIn:Ljava/io/InputStream;

    invoke-virtual {v1, v9, v10}, Ljava/io/InputStream;->skip(J)J

    move-result-wide v1

    cmp-long v1, v11, v1

    if-ltz v1, :cond_1a1

    iget-object v1, v8, Lorg/eclipse/jgit/transport/UploadPack;->rawIn:Ljava/io/InputStream;

    invoke-virtual {v1}, Ljava/io/InputStream;->read()I

    move-result v1

    if-ltz v1, :cond_1b4

    goto :goto_1a1

    .line 1079
    :cond_1b4
    iget-object v1, v8, Lorg/eclipse/jgit/transport/UploadPack;->rawOut:Lorg/eclipse/jgit/transport/UploadPack$ResponseBufferedOutputStream;

    invoke-virtual {v1}, Lorg/eclipse/jgit/transport/UploadPack$ResponseBufferedOutputStream;->stopBuffering()V

    .line 1080
    throw v0
.end method

.method private serviceV2(Lorg/eclipse/jgit/transport/PacketLineOut;)V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1358
    iget-boolean v0, p0, Lorg/eclipse/jgit/transport/UploadPack;->biDirectionalPipe:Z

    if-eqz v0, :cond_46

    .line 1363
    iget-object v0, p0, Lorg/eclipse/jgit/transport/UploadPack;->protocolV2Hook:Lorg/eclipse/jgit/transport/ProtocolV2Hook;

    .line 1364
    invoke-static {}, Lorg/eclipse/jgit/transport/CapabilitiesV2Request;->builder()Lorg/eclipse/jgit/transport/CapabilitiesV2Request$Builder;

    move-result-object v1

    invoke-virtual {v1}, Lorg/eclipse/jgit/transport/CapabilitiesV2Request$Builder;->build()Lorg/eclipse/jgit/transport/CapabilitiesV2Request;

    move-result-object v1

    invoke-interface {v0, v1}, Lorg/eclipse/jgit/transport/ProtocolV2Hook;->onCapabilities(Lorg/eclipse/jgit/transport/CapabilitiesV2Request;)V

    .line 1365
    invoke-direct {p0}, Lorg/eclipse/jgit/transport/UploadPack;->getV2CapabilityAdvertisement()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_19
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_29

    .line 1368
    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/PacketLineOut;->end()V

    .line 1370
    :cond_22
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/transport/UploadPack;->serveOneCommandV2(Lorg/eclipse/jgit/transport/PacketLineOut;)Z

    move-result v0

    if-eqz v0, :cond_22

    return-void

    .line 1365
    :cond_29
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 1366
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v1, "\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Lorg/eclipse/jgit/transport/PacketLineOut;->writeString(Ljava/lang/String;)V

    goto :goto_19

    :cond_46
    const-wide/16 v0, 0x800

    const-wide/16 v2, 0x0

    .line 1377
    :try_start_4a
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/transport/UploadPack;->serveOneCommandV2(Lorg/eclipse/jgit/transport/PacketLineOut;)Z
    :try_end_4d
    .catchall {:try_start_4a .. :try_end_4d} :catchall_65

    .line 1379
    :cond_4d
    iget-object p1, p0, Lorg/eclipse/jgit/transport/UploadPack;->rawIn:Ljava/io/InputStream;

    invoke-virtual {p1, v0, v1}, Ljava/io/InputStream;->skip(J)J

    move-result-wide v4

    cmp-long p1, v2, v4

    if-ltz p1, :cond_4d

    iget-object p1, p0, Lorg/eclipse/jgit/transport/UploadPack;->rawIn:Ljava/io/InputStream;

    invoke-virtual {p1}, Ljava/io/InputStream;->read()I

    move-result p1

    if-gez p1, :cond_4d

    .line 1382
    iget-object p1, p0, Lorg/eclipse/jgit/transport/UploadPack;->rawOut:Lorg/eclipse/jgit/transport/UploadPack$ResponseBufferedOutputStream;

    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/UploadPack$ResponseBufferedOutputStream;->stopBuffering()V

    return-void

    :catchall_65
    move-exception p1

    .line 1379
    :cond_66
    :goto_66
    iget-object v4, p0, Lorg/eclipse/jgit/transport/UploadPack;->rawIn:Ljava/io/InputStream;

    invoke-virtual {v4, v0, v1}, Ljava/io/InputStream;->skip(J)J

    move-result-wide v4

    cmp-long v4, v2, v4

    if-ltz v4, :cond_66

    iget-object v4, p0, Lorg/eclipse/jgit/transport/UploadPack;->rawIn:Ljava/io/InputStream;

    invoke-virtual {v4}, Ljava/io/InputStream;->read()I

    move-result v4

    if-ltz v4, :cond_79

    goto :goto_66

    .line 1382
    :cond_79
    iget-object v0, p0, Lorg/eclipse/jgit/transport/UploadPack;->rawOut:Lorg/eclipse/jgit/transport/UploadPack$ResponseBufferedOutputStream;

    invoke-virtual {v0}, Lorg/eclipse/jgit/transport/UploadPack$ResponseBufferedOutputStream;->stopBuffering()V

    .line 1383
    throw p1
.end method

.method private shouldGiveUp(Ljava/util/List;Lorg/eclipse/jgit/transport/PacketLineOut;I)Z
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/lib/ObjectId;",
            ">;",
            "Lorg/eclipse/jgit/transport/PacketLineOut;",
            "I)Z"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-string v0, " ready\n"

    const-string v1, "ACK "

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-lez p3, :cond_73

    .line 1814
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p3

    sub-int/2addr p3, v2

    :goto_d
    if-gez p3, :cond_10

    goto :goto_73

    .line 1815
    :cond_10
    invoke-interface {p1, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/eclipse/jgit/lib/ObjectId;

    .line 1816
    iget-object v5, p0, Lorg/eclipse/jgit/transport/UploadPack;->walk:Lorg/eclipse/jgit/revwalk/RevWalk;

    invoke-virtual {v5, v4}, Lorg/eclipse/jgit/revwalk/RevWalk;->lookupOrNull(Lorg/eclipse/jgit/lib/AnyObjectId;)Lorg/eclipse/jgit/revwalk/RevObject;

    move-result-object v5

    if-nez v5, :cond_70

    .line 1818
    invoke-direct {p0}, Lorg/eclipse/jgit/transport/UploadPack;->okToGiveUp()Z

    move-result p3

    if-eqz p3, :cond_6d

    .line 1819
    invoke-static {}, Lorg/eclipse/jgit/transport/UploadPack;->$SWITCH_TABLE$org$eclipse$jgit$transport$GitProtocolConstants$MultiAck()[I

    move-result-object p3

    iget-object v5, p0, Lorg/eclipse/jgit/transport/UploadPack;->multiAck:Lorg/eclipse/jgit/transport/GitProtocolConstants$MultiAck;

    invoke-virtual {v5}, Lorg/eclipse/jgit/transport/GitProtocolConstants$MultiAck;->ordinal()I

    move-result v5

    aget p3, p3, v5

    if-eq p3, v2, :cond_6d

    const/4 v5, 0x2

    if-eq p3, v5, :cond_53

    const/4 v5, 0x3

    if-eq p3, v5, :cond_39

    goto :goto_6d

    .line 1828
    :cond_39
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4}, Lorg/eclipse/jgit/lib/ObjectId;->name()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p3, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    .line 1827
    invoke-virtual {p2, p3}, Lorg/eclipse/jgit/transport/PacketLineOut;->writeString(Ljava/lang/String;)V

    move v3, v2

    goto :goto_6d

    .line 1824
    :cond_53
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4}, Lorg/eclipse/jgit/lib/ObjectId;->name()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    const-string v4, " continue\n"

    invoke-virtual {p3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    .line 1823
    invoke-virtual {p2, p3}, Lorg/eclipse/jgit/transport/PacketLineOut;->writeString(Ljava/lang/String;)V

    :cond_6d
    :goto_6d
    move p3, v3

    move v3, v2

    goto :goto_74

    :cond_70
    add-int/lit8 p3, p3, -0x1

    goto :goto_d

    :cond_73
    :goto_73
    move p3, v3

    .line 1838
    :goto_74
    iget-object v4, p0, Lorg/eclipse/jgit/transport/UploadPack;->multiAck:Lorg/eclipse/jgit/transport/GitProtocolConstants$MultiAck;

    sget-object v5, Lorg/eclipse/jgit/transport/GitProtocolConstants$MultiAck;->DETAILED:Lorg/eclipse/jgit/transport/GitProtocolConstants$MultiAck;

    if-ne v4, v5, :cond_a6

    if-nez v3, :cond_a6

    .line 1839
    invoke-direct {p0}, Lorg/eclipse/jgit/transport/UploadPack;->okToGiveUp()Z

    move-result v3

    if-eqz v3, :cond_a6

    .line 1840
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p3

    sub-int/2addr p3, v2

    invoke-interface {p1, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/eclipse/jgit/lib/ObjectId;

    .line 1841
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/ObjectId;->name()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Lorg/eclipse/jgit/transport/PacketLineOut;->writeString(Ljava/lang/String;)V

    goto :goto_a7

    :cond_a6
    move v2, p3

    :goto_a7
    return v2
.end method

.method private useProtocolV2()Z
    .registers 3

    .line 728
    iget-object v0, p0, Lorg/eclipse/jgit/transport/UploadPack;->transferConfig:Lorg/eclipse/jgit/transport/TransferConfig;

    iget-object v0, v0, Lorg/eclipse/jgit/transport/TransferConfig;->protocolVersion:Lorg/eclipse/jgit/transport/TransferConfig$ProtocolVersion;

    if-eqz v0, :cond_12

    .line 729
    sget-object v0, Lorg/eclipse/jgit/transport/TransferConfig$ProtocolVersion;->V2:Lorg/eclipse/jgit/transport/TransferConfig$ProtocolVersion;

    iget-object v1, p0, Lorg/eclipse/jgit/transport/UploadPack;->transferConfig:Lorg/eclipse/jgit/transport/TransferConfig;

    iget-object v1, v1, Lorg/eclipse/jgit/transport/TransferConfig;->protocolVersion:Lorg/eclipse/jgit/transport/TransferConfig$ProtocolVersion;

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/transport/TransferConfig$ProtocolVersion;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_18

    .line 730
    :cond_12
    iget-boolean v0, p0, Lorg/eclipse/jgit/transport/UploadPack;->clientRequestedV2:Z

    if-eqz v0, :cond_18

    const/4 v0, 0x1

    return v0

    :cond_18
    const/4 v0, 0x0

    return v0
.end method

.method private verifyClientShallow(Ljava/util/Set;)V
    .registers 9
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
            Lorg/eclipse/jgit/errors/PackProtocolException;
        }
    .end annotation

    .line 1467
    iget-object v0, p0, Lorg/eclipse/jgit/transport/UploadPack;->walk:Lorg/eclipse/jgit/revwalk/RevWalk;

    const/4 v1, 0x1

    invoke-virtual {v0, p1, v1}, Lorg/eclipse/jgit/revwalk/RevWalk;->parseAny(Ljava/lang/Iterable;Z)Lorg/eclipse/jgit/revwalk/AsyncRevObjectQueue;

    move-result-object v0

    .line 1472
    :goto_7
    :try_start_7
    invoke-interface {v0}, Lorg/eclipse/jgit/revwalk/AsyncRevObjectQueue;->next()Lorg/eclipse/jgit/revwalk/RevObject;

    move-result-object v2
    :try_end_b
    .catch Lorg/eclipse/jgit/errors/MissingObjectException; {:try_start_7 .. :try_end_b} :catch_31
    .catchall {:try_start_7 .. :try_end_b} :catchall_2f

    if-nez v2, :cond_11

    .line 1490
    invoke-interface {v0}, Lorg/eclipse/jgit/revwalk/AsyncRevObjectQueue;->release()V

    return-void

    .line 1476
    :cond_11
    :try_start_11
    instance-of v3, v2, Lorg/eclipse/jgit/revwalk/RevCommit;

    if-eqz v3, :cond_16

    goto :goto_7

    .line 1477
    :cond_16
    new-instance v3, Lorg/eclipse/jgit/errors/PackProtocolException;

    .line 1479
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v4

    iget-object v4, v4, Lorg/eclipse/jgit/internal/JGitText;->invalidShallowObject:Ljava/lang/String;

    new-array v5, v1, [Ljava/lang/Object;

    .line 1480
    invoke-virtual {v2}, Lorg/eclipse/jgit/revwalk/RevObject;->name()Ljava/lang/String;

    move-result-object v2

    const/4 v6, 0x0

    aput-object v2, v5, v6

    .line 1478
    invoke-static {v4, v5}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    .line 1477
    invoke-direct {v3, v2}, Lorg/eclipse/jgit/errors/PackProtocolException;-><init>(Ljava/lang/String;)V

    throw v3
    :try_end_2f
    .catch Lorg/eclipse/jgit/errors/MissingObjectException; {:try_start_11 .. :try_end_2f} :catch_31
    .catchall {:try_start_11 .. :try_end_2f} :catchall_2f

    :catchall_2f
    move-exception p1

    goto :goto_3a

    :catch_31
    move-exception v2

    .line 1485
    :try_start_32
    invoke-virtual {v2}, Lorg/eclipse/jgit/errors/MissingObjectException;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v2

    invoke-interface {p1, v2}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z
    :try_end_39
    .catchall {:try_start_32 .. :try_end_39} :catchall_2f

    goto :goto_7

    .line 1490
    :goto_3a
    invoke-interface {v0}, Lorg/eclipse/jgit/revwalk/AsyncRevObjectQueue;->release()V

    .line 1491
    throw p1
.end method

.method private want(Lorg/eclipse/jgit/revwalk/RevObject;)V
    .registers 3

    .line 1892
    iget-object v0, p0, Lorg/eclipse/jgit/transport/UploadPack;->WANT:Lorg/eclipse/jgit/revwalk/RevFlag;

    invoke-virtual {p1, v0}, Lorg/eclipse/jgit/revwalk/RevObject;->has(Lorg/eclipse/jgit/revwalk/RevFlag;)Z

    move-result v0

    if-nez v0, :cond_12

    .line 1893
    iget-object v0, p0, Lorg/eclipse/jgit/transport/UploadPack;->WANT:Lorg/eclipse/jgit/revwalk/RevFlag;

    invoke-virtual {p1, v0}, Lorg/eclipse/jgit/revwalk/RevObject;->add(Lorg/eclipse/jgit/revwalk/RevFlag;)V

    .line 1894
    iget-object v0, p0, Lorg/eclipse/jgit/transport/UploadPack;->wantAll:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :cond_12
    return-void
.end method

.method private wantSatisfied(Lorg/eclipse/jgit/revwalk/RevObject;)Z
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2158
    iget-object v0, p0, Lorg/eclipse/jgit/transport/UploadPack;->SATISFIED:Lorg/eclipse/jgit/revwalk/RevFlag;

    invoke-virtual {p1, v0}, Lorg/eclipse/jgit/revwalk/RevObject;->has(Lorg/eclipse/jgit/revwalk/RevFlag;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_a

    return v1

    .line 2161
    :cond_a
    move-object v0, p1

    check-cast v0, Lorg/eclipse/jgit/revwalk/RevCommit;

    invoke-virtual {v0}, Lorg/eclipse/jgit/revwalk/RevCommit;->getParentCount()I

    move-result v2

    if-nez v2, :cond_19

    .line 2162
    iget-object v0, p0, Lorg/eclipse/jgit/transport/UploadPack;->SATISFIED:Lorg/eclipse/jgit/revwalk/RevFlag;

    invoke-virtual {p1, v0}, Lorg/eclipse/jgit/revwalk/RevObject;->add(Lorg/eclipse/jgit/revwalk/RevFlag;)V

    return v1

    .line 2166
    :cond_19
    iget-object v2, p0, Lorg/eclipse/jgit/transport/UploadPack;->walk:Lorg/eclipse/jgit/revwalk/RevWalk;

    iget-object v3, p0, Lorg/eclipse/jgit/transport/UploadPack;->SAVE:Lorg/eclipse/jgit/revwalk/RevFlagSet;

    invoke-virtual {v2, v3}, Lorg/eclipse/jgit/revwalk/RevWalk;->resetRetain(Lorg/eclipse/jgit/revwalk/RevFlagSet;)V

    .line 2167
    iget-object v2, p0, Lorg/eclipse/jgit/transport/UploadPack;->walk:Lorg/eclipse/jgit/revwalk/RevWalk;

    invoke-virtual {v2, v0}, Lorg/eclipse/jgit/revwalk/RevWalk;->markStart(Lorg/eclipse/jgit/revwalk/RevCommit;)V

    .line 2168
    iget v0, p0, Lorg/eclipse/jgit/transport/UploadPack;->oldestTime:I

    if-eqz v0, :cond_36

    .line 2169
    iget-object v2, p0, Lorg/eclipse/jgit/transport/UploadPack;->walk:Lorg/eclipse/jgit/revwalk/RevWalk;

    int-to-long v3, v0

    const-wide/16 v5, 0x3e8

    mul-long/2addr v3, v5

    invoke-static {v3, v4}, Lorg/eclipse/jgit/revwalk/filter/CommitTimeRevFilter;->after(J)Lorg/eclipse/jgit/revwalk/filter/RevFilter;

    move-result-object v0

    invoke-virtual {v2, v0}, Lorg/eclipse/jgit/revwalk/RevWalk;->setRevFilter(Lorg/eclipse/jgit/revwalk/filter/RevFilter;)V

    .line 2171
    :cond_36
    iget-object v0, p0, Lorg/eclipse/jgit/transport/UploadPack;->walk:Lorg/eclipse/jgit/revwalk/RevWalk;

    invoke-virtual {v0}, Lorg/eclipse/jgit/revwalk/RevWalk;->next()Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object v0

    if-nez v0, :cond_40

    const/4 p1, 0x0

    return p1

    .line 2174
    :cond_40
    iget-object v2, p0, Lorg/eclipse/jgit/transport/UploadPack;->PEER_HAS:Lorg/eclipse/jgit/revwalk/RevFlag;

    invoke-virtual {v0, v2}, Lorg/eclipse/jgit/revwalk/RevCommit;->has(Lorg/eclipse/jgit/revwalk/RevFlag;)Z

    move-result v2

    if-eqz v2, :cond_36

    .line 2175
    invoke-direct {p0, v0}, Lorg/eclipse/jgit/transport/UploadPack;->addCommonBase(Lorg/eclipse/jgit/revwalk/RevObject;)V

    .line 2176
    iget-object v0, p0, Lorg/eclipse/jgit/transport/UploadPack;->SATISFIED:Lorg/eclipse/jgit/revwalk/RevFlag;

    invoke-virtual {p1, v0}, Lorg/eclipse/jgit/revwalk/RevObject;->add(Lorg/eclipse/jgit/revwalk/RevFlag;)V

    return v1
.end method

.method private wantedRefs(Lorg/eclipse/jgit/transport/FetchV2Request;)Ljava/util/Map;
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/transport/FetchV2Request;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/eclipse/jgit/lib/ObjectId;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1113
    new-instance v0, Ljava/util/TreeMap;

    invoke-direct {v0}, Ljava/util/TreeMap;-><init>()V

    .line 1115
    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/FetchV2Request;->getWantedRefs()Ljava/util/List;

    move-result-object p1

    .line 1116
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/transport/UploadPack;->exactRefs(Ljava/util/List;)Ljava/util/Map;

    move-result-object v1

    .line 1118
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_11
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_18

    return-object v0

    :cond_18
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 1119
    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/eclipse/jgit/lib/Ref;

    const/4 v4, 0x0

    const/4 v5, 0x1

    if-eqz v3, :cond_46

    .line 1124
    invoke-interface {v3}, Lorg/eclipse/jgit/lib/Ref;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v3

    if-eqz v3, :cond_32

    .line 1129
    invoke-interface {v0, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_11

    .line 1126
    :cond_32
    new-instance p1, Lorg/eclipse/jgit/errors/PackProtocolException;

    .line 1127
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->invalidRefName:Ljava/lang/String;

    new-array v1, v5, [Ljava/lang/Object;

    aput-object v2, v1, v4

    invoke-static {v0, v1}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 1126
    invoke-direct {p1, v0}, Lorg/eclipse/jgit/errors/PackProtocolException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 1121
    :cond_46
    new-instance p1, Lorg/eclipse/jgit/errors/PackProtocolException;

    .line 1122
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->invalidRefName:Ljava/lang/String;

    new-array v1, v5, [Ljava/lang/Object;

    aput-object v2, v1, v4

    invoke-static {v0, v1}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 1121
    invoke-direct {p1, v0}, Lorg/eclipse/jgit/errors/PackProtocolException;-><init>(Ljava/lang/String;)V

    throw p1
.end method


# virtual methods
.method public getAdvertiseRefsHook()Lorg/eclipse/jgit/transport/AdvertiseRefsHook;
    .registers 2

    .line 543
    iget-object v0, p0, Lorg/eclipse/jgit/transport/UploadPack;->advertiseRefsHook:Lorg/eclipse/jgit/transport/AdvertiseRefsHook;

    return-object v0
.end method

.method public final getAdvertisedRefs()Ljava/util/Map;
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

    .line 392
    iget-object v0, p0, Lorg/eclipse/jgit/transport/UploadPack;->refs:Ljava/util/Map;

    return-object v0
.end method

.method public getDepth()I
    .registers 2

    .line 1617
    iget-object v0, p0, Lorg/eclipse/jgit/transport/UploadPack;->currentRequest:Lorg/eclipse/jgit/transport/FetchRequest;

    if-eqz v0, :cond_9

    .line 1619
    invoke-virtual {v0}, Lorg/eclipse/jgit/transport/FetchRequest;->getDepth()I

    move-result v0

    return v0

    .line 1618
    :cond_9
    new-instance v0, Lorg/eclipse/jgit/transport/RequestNotYetReadException;

    invoke-direct {v0}, Lorg/eclipse/jgit/transport/RequestNotYetReadException;-><init>()V

    throw v0
.end method

.method public final getFilterBlobLimit()J
    .registers 3
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 1631
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/UploadPack;->getFilterSpec()Lorg/eclipse/jgit/transport/FilterSpec;

    move-result-object v0

    invoke-virtual {v0}, Lorg/eclipse/jgit/transport/FilterSpec;->getBlobLimit()J

    move-result-wide v0

    return-wide v0
.end method

.method public final getFilterSpec()Lorg/eclipse/jgit/transport/FilterSpec;
    .registers 2

    .line 1643
    iget-object v0, p0, Lorg/eclipse/jgit/transport/UploadPack;->currentRequest:Lorg/eclipse/jgit/transport/FetchRequest;

    if-eqz v0, :cond_9

    .line 1646
    invoke-virtual {v0}, Lorg/eclipse/jgit/transport/FetchRequest;->getFilterSpec()Lorg/eclipse/jgit/transport/FilterSpec;

    move-result-object v0

    return-object v0

    .line 1644
    :cond_9
    new-instance v0, Lorg/eclipse/jgit/transport/RequestNotYetReadException;

    invoke-direct {v0}, Lorg/eclipse/jgit/transport/RequestNotYetReadException;-><init>()V

    throw v0
.end method

.method public getMessageOutputStream()Ljava/io/OutputStream;
    .registers 2

    .line 1606
    iget-object v0, p0, Lorg/eclipse/jgit/transport/UploadPack;->msgOut:Ljava/io/OutputStream;

    return-object v0
.end method

.method public getPeerUserAgent()Ljava/lang/String;
    .registers 2

    .line 1665
    iget-object v0, p0, Lorg/eclipse/jgit/transport/UploadPack;->currentRequest:Lorg/eclipse/jgit/transport/FetchRequest;

    if-eqz v0, :cond_11

    invoke-virtual {v0}, Lorg/eclipse/jgit/transport/FetchRequest;->getAgent()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_11

    .line 1666
    iget-object v0, p0, Lorg/eclipse/jgit/transport/UploadPack;->currentRequest:Lorg/eclipse/jgit/transport/FetchRequest;

    invoke-virtual {v0}, Lorg/eclipse/jgit/transport/FetchRequest;->getAgent()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 1669
    :cond_11
    iget-object v0, p0, Lorg/eclipse/jgit/transport/UploadPack;->userAgent:Ljava/lang/String;

    return-object v0
.end method

.method public getPostUploadHook()Lorg/eclipse/jgit/transport/PostUploadHook;
    .registers 2

    .line 637
    iget-object v0, p0, Lorg/eclipse/jgit/transport/UploadPack;->postUploadHook:Lorg/eclipse/jgit/transport/PostUploadHook;

    return-object v0
.end method

.method public getPreUploadHook()Lorg/eclipse/jgit/transport/PreUploadHook;
    .registers 2

    .line 617
    iget-object v0, p0, Lorg/eclipse/jgit/transport/UploadPack;->preUploadHook:Lorg/eclipse/jgit/transport/PreUploadHook;

    return-object v0
.end method

.method public getProtocolV2Hook()Lorg/eclipse/jgit/transport/ProtocolV2Hook;
    .registers 2

    .line 591
    iget-object v0, p0, Lorg/eclipse/jgit/transport/UploadPack;->protocolV2Hook:Lorg/eclipse/jgit/transport/ProtocolV2Hook;

    if-eqz v0, :cond_5

    goto :goto_7

    .line 592
    :cond_5
    sget-object v0, Lorg/eclipse/jgit/transport/ProtocolV2Hook;->DEFAULT:Lorg/eclipse/jgit/transport/ProtocolV2Hook;

    :goto_7
    return-object v0
.end method

.method public getRefFilter()Lorg/eclipse/jgit/transport/RefFilter;
    .registers 2

    .line 552
    iget-object v0, p0, Lorg/eclipse/jgit/transport/UploadPack;->refFilter:Lorg/eclipse/jgit/transport/RefFilter;

    return-object v0
.end method

.method public final getRepository()Lorg/eclipse/jgit/lib/Repository;
    .registers 2

    .line 371
    iget-object v0, p0, Lorg/eclipse/jgit/transport/UploadPack;->db:Lorg/eclipse/jgit/lib/Repository;

    return-object v0
.end method

.method public getRequestPolicy()Lorg/eclipse/jgit/transport/UploadPack$RequestPolicy;
    .registers 3

    .line 474
    iget-object v0, p0, Lorg/eclipse/jgit/transport/UploadPack;->requestValidator:Lorg/eclipse/jgit/transport/UploadPack$RequestValidator;

    instance-of v1, v0, Lorg/eclipse/jgit/transport/UploadPack$AdvertisedRequestValidator;

    if-eqz v1, :cond_9

    .line 475
    sget-object v0, Lorg/eclipse/jgit/transport/UploadPack$RequestPolicy;->ADVERTISED:Lorg/eclipse/jgit/transport/UploadPack$RequestPolicy;

    return-object v0

    .line 476
    :cond_9
    instance-of v1, v0, Lorg/eclipse/jgit/transport/UploadPack$ReachableCommitRequestValidator;

    if-eqz v1, :cond_10

    .line 477
    sget-object v0, Lorg/eclipse/jgit/transport/UploadPack$RequestPolicy;->REACHABLE_COMMIT:Lorg/eclipse/jgit/transport/UploadPack$RequestPolicy;

    return-object v0

    .line 478
    :cond_10
    instance-of v1, v0, Lorg/eclipse/jgit/transport/UploadPack$TipRequestValidator;

    if-eqz v1, :cond_17

    .line 479
    sget-object v0, Lorg/eclipse/jgit/transport/UploadPack$RequestPolicy;->TIP:Lorg/eclipse/jgit/transport/UploadPack$RequestPolicy;

    return-object v0

    .line 480
    :cond_17
    instance-of v1, v0, Lorg/eclipse/jgit/transport/UploadPack$ReachableCommitTipRequestValidator;

    if-eqz v1, :cond_1e

    .line 481
    sget-object v0, Lorg/eclipse/jgit/transport/UploadPack$RequestPolicy;->REACHABLE_COMMIT_TIP:Lorg/eclipse/jgit/transport/UploadPack$RequestPolicy;

    return-object v0

    .line 482
    :cond_1e
    instance-of v0, v0, Lorg/eclipse/jgit/transport/UploadPack$AnyRequestValidator;

    if-eqz v0, :cond_25

    .line 483
    sget-object v0, Lorg/eclipse/jgit/transport/UploadPack$RequestPolicy;->ANY:Lorg/eclipse/jgit/transport/UploadPack$RequestPolicy;

    return-object v0

    :cond_25
    const/4 v0, 0x0

    return-object v0
.end method

.method public final getRevWalk()Lorg/eclipse/jgit/revwalk/RevWalk;
    .registers 2

    .line 380
    iget-object v0, p0, Lorg/eclipse/jgit/transport/UploadPack;->walk:Lorg/eclipse/jgit/revwalk/RevWalk;

    return-object v0
.end method

.method public getStatistics()Lorg/eclipse/jgit/storage/pack/PackStatistics;
    .registers 2

    .line 864
    iget-object v0, p0, Lorg/eclipse/jgit/transport/UploadPack;->statistics:Lorg/eclipse/jgit/storage/pack/PackStatistics;

    return-object v0
.end method

.method public getTimeout()I
    .registers 2

    .line 425
    iget v0, p0, Lorg/eclipse/jgit/transport/UploadPack;->timeout:I

    return v0
.end method

.method public isBiDirectionalPipe()Z
    .registers 2

    .line 448
    iget-boolean v0, p0, Lorg/eclipse/jgit/transport/UploadPack;->biDirectionalPipe:Z

    return v0
.end method

.method public isSideBand()Z
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/transport/RequestNotYetReadException;
        }
    .end annotation

    .line 693
    iget-object v0, p0, Lorg/eclipse/jgit/transport/UploadPack;->currentRequest:Lorg/eclipse/jgit/transport/FetchRequest;

    if-eqz v0, :cond_1c

    .line 696
    invoke-virtual {v0}, Lorg/eclipse/jgit/transport/FetchRequest;->getClientCapabilities()Ljava/util/Set;

    move-result-object v0

    const-string v1, "side-band"

    .line 697
    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1a

    const-string v1, "side-band-64k"

    .line 698
    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1a

    const/4 v0, 0x0

    return v0

    :cond_1a
    const/4 v0, 0x1

    return v0

    .line 694
    :cond_1c
    new-instance v0, Lorg/eclipse/jgit/transport/RequestNotYetReadException;

    invoke-direct {v0}, Lorg/eclipse/jgit/transport/RequestNotYetReadException;-><init>()V

    throw v0
.end method

.method public sendAdvertisedRefs(Lorg/eclipse/jgit/transport/RefAdvertiser;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/eclipse/jgit/transport/ServiceMayNotContinueException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 1506
    invoke-virtual {p0, p1, v0}, Lorg/eclipse/jgit/transport/UploadPack;->sendAdvertisedRefs(Lorg/eclipse/jgit/transport/RefAdvertiser;Ljava/lang/String;)V

    return-void
.end method

.method public sendAdvertisedRefs(Lorg/eclipse/jgit/transport/RefAdvertiser;Ljava/lang/String;)V
    .registers 6
    .param p2    # Ljava/lang/String;
        .annotation runtime Lorg/eclipse/jgit/annotations/Nullable;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/eclipse/jgit/transport/ServiceMayNotContinueException;
        }
    .end annotation

    .line 1528
    invoke-direct {p0}, Lorg/eclipse/jgit/transport/UploadPack;->useProtocolV2()Z

    move-result v0

    if-eqz v0, :cond_2f

    .line 1531
    iget-object p2, p0, Lorg/eclipse/jgit/transport/UploadPack;->protocolV2Hook:Lorg/eclipse/jgit/transport/ProtocolV2Hook;

    .line 1532
    invoke-static {}, Lorg/eclipse/jgit/transport/CapabilitiesV2Request;->builder()Lorg/eclipse/jgit/transport/CapabilitiesV2Request$Builder;

    move-result-object v0

    invoke-virtual {v0}, Lorg/eclipse/jgit/transport/CapabilitiesV2Request$Builder;->build()Lorg/eclipse/jgit/transport/CapabilitiesV2Request;

    move-result-object v0

    invoke-interface {p2, v0}, Lorg/eclipse/jgit/transport/ProtocolV2Hook;->onCapabilities(Lorg/eclipse/jgit/transport/CapabilitiesV2Request;)V

    .line 1533
    invoke-direct {p0}, Lorg/eclipse/jgit/transport/UploadPack;->getV2CapabilityAdvertisement()Ljava/util/List;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1b
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-nez p2, :cond_25

    .line 1536
    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/RefAdvertiser;->end()V

    return-void

    .line 1533
    :cond_25
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    .line 1534
    invoke-virtual {p1, p2}, Lorg/eclipse/jgit/transport/RefAdvertiser;->writeOne(Ljava/lang/CharSequence;)V

    goto :goto_1b

    .line 1540
    :cond_2f
    invoke-direct {p0}, Lorg/eclipse/jgit/transport/UploadPack;->getAdvertisedOrDefaultRefs()Ljava/util/Map;

    move-result-object v0

    if-eqz p2, :cond_50

    .line 1543
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "# service="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const/16 v1, 0xa

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lorg/eclipse/jgit/transport/RefAdvertiser;->writeOne(Ljava/lang/CharSequence;)V

    .line 1544
    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/RefAdvertiser;->end()V

    .line 1546
    :cond_50
    iget-object p2, p0, Lorg/eclipse/jgit/transport/UploadPack;->db:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {p1, p2}, Lorg/eclipse/jgit/transport/RefAdvertiser;->init(Lorg/eclipse/jgit/lib/Repository;)V

    const-string p2, "include-tag"

    .line 1547
    invoke-virtual {p1, p2}, Lorg/eclipse/jgit/transport/RefAdvertiser;->advertiseCapability(Ljava/lang/String;)V

    const-string p2, "multi_ack_detailed"

    .line 1548
    invoke-virtual {p1, p2}, Lorg/eclipse/jgit/transport/RefAdvertiser;->advertiseCapability(Ljava/lang/String;)V

    const-string p2, "multi_ack"

    .line 1549
    invoke-virtual {p1, p2}, Lorg/eclipse/jgit/transport/RefAdvertiser;->advertiseCapability(Ljava/lang/String;)V

    const-string p2, "ofs-delta"

    .line 1550
    invoke-virtual {p1, p2}, Lorg/eclipse/jgit/transport/RefAdvertiser;->advertiseCapability(Ljava/lang/String;)V

    const-string p2, "side-band"

    .line 1551
    invoke-virtual {p1, p2}, Lorg/eclipse/jgit/transport/RefAdvertiser;->advertiseCapability(Ljava/lang/String;)V

    const-string p2, "side-band-64k"

    .line 1552
    invoke-virtual {p1, p2}, Lorg/eclipse/jgit/transport/RefAdvertiser;->advertiseCapability(Ljava/lang/String;)V

    const-string p2, "thin-pack"

    .line 1553
    invoke-virtual {p1, p2}, Lorg/eclipse/jgit/transport/RefAdvertiser;->advertiseCapability(Ljava/lang/String;)V

    const-string p2, "no-progress"

    .line 1554
    invoke-virtual {p1, p2}, Lorg/eclipse/jgit/transport/RefAdvertiser;->advertiseCapability(Ljava/lang/String;)V

    const-string p2, "shallow"

    .line 1555
    invoke-virtual {p1, p2}, Lorg/eclipse/jgit/transport/RefAdvertiser;->advertiseCapability(Ljava/lang/String;)V

    .line 1556
    iget-boolean p2, p0, Lorg/eclipse/jgit/transport/UploadPack;->biDirectionalPipe:Z

    if-nez p2, :cond_8b

    const-string p2, "no-done"

    .line 1557
    invoke-virtual {p1, p2}, Lorg/eclipse/jgit/transport/RefAdvertiser;->advertiseCapability(Ljava/lang/String;)V

    .line 1558
    :cond_8b
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/UploadPack;->getRequestPolicy()Lorg/eclipse/jgit/transport/UploadPack$RequestPolicy;

    move-result-object p2

    .line 1559
    sget-object v1, Lorg/eclipse/jgit/transport/UploadPack$RequestPolicy;->TIP:Lorg/eclipse/jgit/transport/UploadPack$RequestPolicy;

    if-eq p2, v1, :cond_99

    .line 1560
    sget-object v1, Lorg/eclipse/jgit/transport/UploadPack$RequestPolicy;->REACHABLE_COMMIT_TIP:Lorg/eclipse/jgit/transport/UploadPack$RequestPolicy;

    if-eq p2, v1, :cond_99

    if-nez p2, :cond_9e

    :cond_99
    const-string v1, "allow-tip-sha1-in-want"

    .line 1562
    invoke-virtual {p1, v1}, Lorg/eclipse/jgit/transport/RefAdvertiser;->advertiseCapability(Ljava/lang/String;)V

    .line 1563
    :cond_9e
    sget-object v1, Lorg/eclipse/jgit/transport/UploadPack$RequestPolicy;->REACHABLE_COMMIT:Lorg/eclipse/jgit/transport/UploadPack$RequestPolicy;

    if-eq p2, v1, :cond_a8

    .line 1564
    sget-object v1, Lorg/eclipse/jgit/transport/UploadPack$RequestPolicy;->REACHABLE_COMMIT_TIP:Lorg/eclipse/jgit/transport/UploadPack$RequestPolicy;

    if-eq p2, v1, :cond_a8

    if-nez p2, :cond_ad

    :cond_a8
    const-string p2, "allow-reachable-sha1-in-want"

    .line 1566
    invoke-virtual {p1, p2}, Lorg/eclipse/jgit/transport/RefAdvertiser;->advertiseCapability(Ljava/lang/String;)V

    :cond_ad
    const-string p2, "agent"

    .line 1567
    invoke-static {}, Lorg/eclipse/jgit/transport/UserAgent;->get()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, p2, v1}, Lorg/eclipse/jgit/transport/RefAdvertiser;->advertiseCapability(Ljava/lang/String;Ljava/lang/String;)V

    .line 1568
    iget-object p2, p0, Lorg/eclipse/jgit/transport/UploadPack;->transferConfig:Lorg/eclipse/jgit/transport/TransferConfig;

    invoke-virtual {p2}, Lorg/eclipse/jgit/transport/TransferConfig;->isAllowFilter()Z

    move-result p2

    if-eqz p2, :cond_c3

    const-string p2, "filter"

    .line 1569
    invoke-virtual {p1, p2}, Lorg/eclipse/jgit/transport/RefAdvertiser;->advertiseCapability(Ljava/lang/String;)V

    :cond_c3
    const/4 p2, 0x1

    .line 1571
    invoke-virtual {p1, p2}, Lorg/eclipse/jgit/transport/RefAdvertiser;->setDerefTags(Z)V

    .line 1572
    invoke-static {p1, v0}, Lorg/eclipse/jgit/transport/UploadPack;->findSymrefs(Lorg/eclipse/jgit/transport/RefAdvertiser;Ljava/util/Map;)V

    .line 1573
    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object p2

    invoke-virtual {p1, p2}, Lorg/eclipse/jgit/transport/RefAdvertiser;->send(Ljava/util/Collection;)Ljava/util/Set;

    move-result-object p2

    iput-object p2, p0, Lorg/eclipse/jgit/transport/UploadPack;->advertised:Ljava/util/Set;

    .line 1575
    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/RefAdvertiser;->isEmpty()Z

    move-result p2

    if-eqz p2, :cond_e3

    .line 1576
    invoke-static {}, Lorg/eclipse/jgit/lib/ObjectId;->zeroId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p2

    const-string v0, "capabilities^{}"

    invoke-virtual {p1, p2, v0}, Lorg/eclipse/jgit/transport/RefAdvertiser;->advertiseId(Lorg/eclipse/jgit/lib/AnyObjectId;Ljava/lang/String;)V

    .line 1577
    :cond_e3
    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/RefAdvertiser;->end()V

    return-void
.end method

.method public sendMessage(Ljava/lang/String;)V
    .registers 4

    .line 1593
    :try_start_0
    iget-object v0, p0, Lorg/eclipse/jgit/transport/UploadPack;->msgOut:Ljava/io/OutputStream;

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

    invoke-virtual {v0, p1}, Ljava/io/OutputStream;->write([B)V
    :try_end_1c
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_1c} :catch_1c

    :catch_1c
    return-void
.end method

.method public setAdvertiseRefsHook(Lorg/eclipse/jgit/transport/AdvertiseRefsHook;)V
    .registers 2
    .param p1    # Lorg/eclipse/jgit/transport/AdvertiseRefsHook;
        .annotation runtime Lorg/eclipse/jgit/annotations/Nullable;
        .end annotation
    .end param

    if-eqz p1, :cond_3

    goto :goto_5

    .line 569
    :cond_3
    sget-object p1, Lorg/eclipse/jgit/transport/AdvertiseRefsHook;->DEFAULT:Lorg/eclipse/jgit/transport/AdvertiseRefsHook;

    .line 568
    :goto_5
    iput-object p1, p0, Lorg/eclipse/jgit/transport/UploadPack;->advertiseRefsHook:Lorg/eclipse/jgit/transport/AdvertiseRefsHook;

    return-void
.end method

.method public setAdvertisedRefs(Ljava/util/Map;)V
    .registers 3
    .param p1    # Ljava/util/Map;
        .annotation runtime Lorg/eclipse/jgit/annotations/Nullable;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/eclipse/jgit/lib/Ref;",
            ">;)V"
        }
    .end annotation

    if-eqz p1, :cond_5

    .line 410
    iput-object p1, p0, Lorg/eclipse/jgit/transport/UploadPack;->refs:Ljava/util/Map;

    goto :goto_d

    .line 412
    :cond_5
    iget-object p1, p0, Lorg/eclipse/jgit/transport/UploadPack;->db:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/Repository;->getAllRefs()Ljava/util/Map;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/transport/UploadPack;->refs:Ljava/util/Map;

    .line 413
    :goto_d
    iget-object p1, p0, Lorg/eclipse/jgit/transport/UploadPack;->refFilter:Lorg/eclipse/jgit/transport/RefFilter;

    sget-object v0, Lorg/eclipse/jgit/transport/RefFilter;->DEFAULT:Lorg/eclipse/jgit/transport/RefFilter;

    if-ne p1, v0, :cond_22

    .line 414
    iget-object p1, p0, Lorg/eclipse/jgit/transport/UploadPack;->transferConfig:Lorg/eclipse/jgit/transport/TransferConfig;

    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/TransferConfig;->getRefFilter()Lorg/eclipse/jgit/transport/RefFilter;

    move-result-object p1

    iget-object v0, p0, Lorg/eclipse/jgit/transport/UploadPack;->refs:Ljava/util/Map;

    invoke-interface {p1, v0}, Lorg/eclipse/jgit/transport/RefFilter;->filter(Ljava/util/Map;)Ljava/util/Map;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/transport/UploadPack;->refs:Ljava/util/Map;

    goto :goto_2c

    .line 416
    :cond_22
    iget-object p1, p0, Lorg/eclipse/jgit/transport/UploadPack;->refFilter:Lorg/eclipse/jgit/transport/RefFilter;

    iget-object v0, p0, Lorg/eclipse/jgit/transport/UploadPack;->refs:Ljava/util/Map;

    invoke-interface {p1, v0}, Lorg/eclipse/jgit/transport/RefFilter;->filter(Ljava/util/Map;)Ljava/util/Map;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/transport/UploadPack;->refs:Ljava/util/Map;

    :goto_2c
    return-void
.end method

.method public setBiDirectionalPipe(Z)V
    .registers 2

    .line 464
    iput-boolean p1, p0, Lorg/eclipse/jgit/transport/UploadPack;->biDirectionalPipe:Z

    return-void
.end method

.method public setCachedPackUriProvider(Lorg/eclipse/jgit/internal/storage/pack/CachedPackUriProvider;)V
    .registers 2
    .param p1    # Lorg/eclipse/jgit/internal/storage/pack/CachedPackUriProvider;
        .annotation runtime Lorg/eclipse/jgit/annotations/Nullable;
        .end annotation
    .end param

    .line 724
    iput-object p1, p0, Lorg/eclipse/jgit/transport/UploadPack;->cachedPackUriProvider:Lorg/eclipse/jgit/internal/storage/pack/CachedPackUriProvider;

    return-void
.end method

.method public setExtraParameters(Ljava/util/Collection;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    const-string v0, "version=2"

    .line 715
    invoke-interface {p1, v0}, Ljava/util/Collection;->contains(Ljava/lang/Object;)Z

    move-result p1

    iput-boolean p1, p0, Lorg/eclipse/jgit/transport/UploadPack;->clientRequestedV2:Z

    return-void
.end method

.method public setPackConfig(Lorg/eclipse/jgit/storage/pack/PackConfig;)V
    .registers 2
    .param p1    # Lorg/eclipse/jgit/storage/pack/PackConfig;
        .annotation runtime Lorg/eclipse/jgit/annotations/Nullable;
        .end annotation
    .end param

    .line 659
    iput-object p1, p0, Lorg/eclipse/jgit/transport/UploadPack;->packConfig:Lorg/eclipse/jgit/storage/pack/PackConfig;

    return-void
.end method

.method public setPostUploadHook(Lorg/eclipse/jgit/transport/PostUploadHook;)V
    .registers 2
    .param p1    # Lorg/eclipse/jgit/transport/PostUploadHook;
        .annotation runtime Lorg/eclipse/jgit/annotations/Nullable;
        .end annotation
    .end param

    if-eqz p1, :cond_3

    goto :goto_5

    .line 648
    :cond_3
    sget-object p1, Lorg/eclipse/jgit/transport/PostUploadHook;->NULL:Lorg/eclipse/jgit/transport/PostUploadHook;

    :goto_5
    iput-object p1, p0, Lorg/eclipse/jgit/transport/UploadPack;->postUploadHook:Lorg/eclipse/jgit/transport/PostUploadHook;

    return-void
.end method

.method public setPreUploadHook(Lorg/eclipse/jgit/transport/PreUploadHook;)V
    .registers 2
    .param p1    # Lorg/eclipse/jgit/transport/PreUploadHook;
        .annotation runtime Lorg/eclipse/jgit/annotations/Nullable;
        .end annotation
    .end param

    if-eqz p1, :cond_3

    goto :goto_5

    .line 627
    :cond_3
    sget-object p1, Lorg/eclipse/jgit/transport/PreUploadHook;->NULL:Lorg/eclipse/jgit/transport/PreUploadHook;

    :goto_5
    iput-object p1, p0, Lorg/eclipse/jgit/transport/UploadPack;->preUploadHook:Lorg/eclipse/jgit/transport/PreUploadHook;

    return-void
.end method

.method public setProtocolV2Hook(Lorg/eclipse/jgit/transport/ProtocolV2Hook;)V
    .registers 2
    .param p1    # Lorg/eclipse/jgit/transport/ProtocolV2Hook;
        .annotation runtime Lorg/eclipse/jgit/annotations/Nullable;
        .end annotation
    .end param

    if-eqz p1, :cond_3

    goto :goto_5

    .line 580
    :cond_3
    sget-object p1, Lorg/eclipse/jgit/transport/ProtocolV2Hook;->DEFAULT:Lorg/eclipse/jgit/transport/ProtocolV2Hook;

    :goto_5
    iput-object p1, p0, Lorg/eclipse/jgit/transport/UploadPack;->protocolV2Hook:Lorg/eclipse/jgit/transport/ProtocolV2Hook;

    return-void
.end method

.method public setRefFilter(Lorg/eclipse/jgit/transport/RefFilter;)V
    .registers 2
    .param p1    # Lorg/eclipse/jgit/transport/RefFilter;
        .annotation runtime Lorg/eclipse/jgit/annotations/Nullable;
        .end annotation
    .end param

    if-eqz p1, :cond_3

    goto :goto_5

    .line 608
    :cond_3
    sget-object p1, Lorg/eclipse/jgit/transport/RefFilter;->DEFAULT:Lorg/eclipse/jgit/transport/RefFilter;

    :goto_5
    iput-object p1, p0, Lorg/eclipse/jgit/transport/UploadPack;->refFilter:Lorg/eclipse/jgit/transport/RefFilter;

    return-void
.end method

.method public setRequestPolicy(Lorg/eclipse/jgit/transport/UploadPack$RequestPolicy;)V
    .registers 3

    .line 505
    invoke-static {}, Lorg/eclipse/jgit/transport/UploadPack;->$SWITCH_TABLE$org$eclipse$jgit$transport$UploadPack$RequestPolicy()[I

    move-result-object v0

    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/UploadPack$RequestPolicy;->ordinal()I

    move-result p1

    aget p1, v0, p1

    const/4 v0, 0x2

    if-eq p1, v0, :cond_36

    const/4 v0, 0x3

    if-eq p1, v0, :cond_2e

    const/4 v0, 0x4

    if-eq p1, v0, :cond_26

    const/4 v0, 0x5

    if-eq p1, v0, :cond_1e

    .line 508
    new-instance p1, Lorg/eclipse/jgit/transport/UploadPack$AdvertisedRequestValidator;

    invoke-direct {p1}, Lorg/eclipse/jgit/transport/UploadPack$AdvertisedRequestValidator;-><init>()V

    iput-object p1, p0, Lorg/eclipse/jgit/transport/UploadPack;->requestValidator:Lorg/eclipse/jgit/transport/UploadPack$RequestValidator;

    goto :goto_3d

    .line 520
    :cond_1e
    new-instance p1, Lorg/eclipse/jgit/transport/UploadPack$AnyRequestValidator;

    invoke-direct {p1}, Lorg/eclipse/jgit/transport/UploadPack$AnyRequestValidator;-><init>()V

    iput-object p1, p0, Lorg/eclipse/jgit/transport/UploadPack;->requestValidator:Lorg/eclipse/jgit/transport/UploadPack$RequestValidator;

    goto :goto_3d

    .line 517
    :cond_26
    new-instance p1, Lorg/eclipse/jgit/transport/UploadPack$ReachableCommitTipRequestValidator;

    invoke-direct {p1}, Lorg/eclipse/jgit/transport/UploadPack$ReachableCommitTipRequestValidator;-><init>()V

    iput-object p1, p0, Lorg/eclipse/jgit/transport/UploadPack;->requestValidator:Lorg/eclipse/jgit/transport/UploadPack$RequestValidator;

    goto :goto_3d

    .line 514
    :cond_2e
    new-instance p1, Lorg/eclipse/jgit/transport/UploadPack$TipRequestValidator;

    invoke-direct {p1}, Lorg/eclipse/jgit/transport/UploadPack$TipRequestValidator;-><init>()V

    iput-object p1, p0, Lorg/eclipse/jgit/transport/UploadPack;->requestValidator:Lorg/eclipse/jgit/transport/UploadPack$RequestValidator;

    goto :goto_3d

    .line 511
    :cond_36
    new-instance p1, Lorg/eclipse/jgit/transport/UploadPack$ReachableCommitRequestValidator;

    invoke-direct {p1}, Lorg/eclipse/jgit/transport/UploadPack$ReachableCommitRequestValidator;-><init>()V

    iput-object p1, p0, Lorg/eclipse/jgit/transport/UploadPack;->requestValidator:Lorg/eclipse/jgit/transport/UploadPack$RequestValidator;

    :goto_3d
    return-void
.end method

.method public setRequestValidator(Lorg/eclipse/jgit/transport/UploadPack$RequestValidator;)V
    .registers 2
    .param p1    # Lorg/eclipse/jgit/transport/UploadPack$RequestValidator;
        .annotation runtime Lorg/eclipse/jgit/annotations/Nullable;
        .end annotation
    .end param

    if-eqz p1, :cond_3

    goto :goto_8

    .line 534
    :cond_3
    new-instance p1, Lorg/eclipse/jgit/transport/UploadPack$AdvertisedRequestValidator;

    invoke-direct {p1}, Lorg/eclipse/jgit/transport/UploadPack$AdvertisedRequestValidator;-><init>()V

    .line 533
    :goto_8
    iput-object p1, p0, Lorg/eclipse/jgit/transport/UploadPack;->requestValidator:Lorg/eclipse/jgit/transport/UploadPack$RequestValidator;

    return-void
.end method

.method public setTimeout(I)V
    .registers 2

    .line 437
    iput p1, p0, Lorg/eclipse/jgit/transport/UploadPack;->timeout:I

    return-void
.end method

.method public setTransferConfig(Lorg/eclipse/jgit/transport/TransferConfig;)V
    .registers 3
    .param p1    # Lorg/eclipse/jgit/transport/TransferConfig;
        .annotation runtime Lorg/eclipse/jgit/annotations/Nullable;
        .end annotation
    .end param

    if-eqz p1, :cond_3

    goto :goto_a

    .line 671
    :cond_3
    new-instance p1, Lorg/eclipse/jgit/transport/TransferConfig;

    iget-object v0, p0, Lorg/eclipse/jgit/transport/UploadPack;->db:Lorg/eclipse/jgit/lib/Repository;

    invoke-direct {p1, v0}, Lorg/eclipse/jgit/transport/TransferConfig;-><init>(Lorg/eclipse/jgit/lib/Repository;)V

    :goto_a
    iput-object p1, p0, Lorg/eclipse/jgit/transport/UploadPack;->transferConfig:Lorg/eclipse/jgit/transport/TransferConfig;

    .line 672
    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/TransferConfig;->isAllowTipSha1InWant()Z

    move-result p1

    if-eqz p1, :cond_23

    .line 673
    iget-object p1, p0, Lorg/eclipse/jgit/transport/UploadPack;->transferConfig:Lorg/eclipse/jgit/transport/TransferConfig;

    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/TransferConfig;->isAllowReachableSha1InWant()Z

    move-result p1

    if-eqz p1, :cond_1d

    .line 674
    sget-object p1, Lorg/eclipse/jgit/transport/UploadPack$RequestPolicy;->REACHABLE_COMMIT_TIP:Lorg/eclipse/jgit/transport/UploadPack$RequestPolicy;

    goto :goto_1f

    :cond_1d
    sget-object p1, Lorg/eclipse/jgit/transport/UploadPack$RequestPolicy;->TIP:Lorg/eclipse/jgit/transport/UploadPack$RequestPolicy;

    .line 673
    :goto_1f
    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/transport/UploadPack;->setRequestPolicy(Lorg/eclipse/jgit/transport/UploadPack$RequestPolicy;)V

    goto :goto_33

    .line 676
    :cond_23
    iget-object p1, p0, Lorg/eclipse/jgit/transport/UploadPack;->transferConfig:Lorg/eclipse/jgit/transport/TransferConfig;

    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/TransferConfig;->isAllowReachableSha1InWant()Z

    move-result p1

    if-eqz p1, :cond_2e

    .line 677
    sget-object p1, Lorg/eclipse/jgit/transport/UploadPack$RequestPolicy;->REACHABLE_COMMIT:Lorg/eclipse/jgit/transport/UploadPack$RequestPolicy;

    goto :goto_30

    :cond_2e
    sget-object p1, Lorg/eclipse/jgit/transport/UploadPack$RequestPolicy;->ADVERTISED:Lorg/eclipse/jgit/transport/UploadPack$RequestPolicy;

    .line 676
    :goto_30
    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/transport/UploadPack;->setRequestPolicy(Lorg/eclipse/jgit/transport/UploadPack$RequestPolicy;)V

    :goto_33
    return-void
.end method

.method public upload(Ljava/io/InputStream;Ljava/io/OutputStream;Ljava/io/OutputStream;)V
    .registers 4
    .param p3    # Ljava/io/OutputStream;
        .annotation runtime Lorg/eclipse/jgit/annotations/Nullable;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 754
    :try_start_0
    invoke-virtual {p0, p1, p2, p3}, Lorg/eclipse/jgit/transport/UploadPack;->uploadWithExceptionPropagation(Ljava/io/InputStream;Ljava/io/OutputStream;Ljava/io/OutputStream;)V
    :try_end_3
    .catch Lorg/eclipse/jgit/transport/ServiceMayNotContinueException; {:try_start_0 .. :try_end_3} :catch_2d
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_3} :catch_8
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_3} :catch_6
    .catch Ljava/lang/Error; {:try_start_0 .. :try_end_3} :catch_4

    return-void

    :catch_4
    move-exception p1

    goto :goto_9

    :catch_6
    move-exception p1

    goto :goto_9

    :catch_8
    move-exception p1

    .line 767
    :goto_9
    iget-object p2, p0, Lorg/eclipse/jgit/transport/UploadPack;->rawOut:Lorg/eclipse/jgit/transport/UploadPack$ResponseBufferedOutputStream;

    if-eqz p2, :cond_2c

    .line 768
    instance-of p2, p1, Lorg/eclipse/jgit/errors/PackProtocolException;

    if-eqz p2, :cond_16

    .line 769
    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p2

    goto :goto_1c

    .line 770
    :cond_16
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p2

    iget-object p2, p2, Lorg/eclipse/jgit/internal/JGitText;->internalServerError:Ljava/lang/String;

    .line 772
    :goto_1c
    :try_start_1c
    iget-object p3, p0, Lorg/eclipse/jgit/transport/UploadPack;->errOut:Lorg/eclipse/jgit/transport/UploadPack$ErrorWriter;

    invoke-interface {p3, p2}, Lorg/eclipse/jgit/transport/UploadPack$ErrorWriter;->writeError(Ljava/lang/String;)V
    :try_end_21
    .catch Ljava/io/IOException; {:try_start_1c .. :try_end_21} :catch_27

    .line 777
    new-instance p2, Lorg/eclipse/jgit/transport/UploadPackInternalServerErrorException;

    invoke-direct {p2, p1}, Lorg/eclipse/jgit/transport/UploadPackInternalServerErrorException;-><init>(Ljava/lang/Throwable;)V

    throw p2

    :catch_27
    move-exception p2

    .line 774
    invoke-virtual {p1, p2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 775
    throw p1

    .line 779
    :cond_2c
    throw p1

    :catch_2d
    move-exception p1

    .line 756
    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/ServiceMayNotContinueException;->isOutput()Z

    move-result p2

    if-nez p2, :cond_4c

    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/ServiceMayNotContinueException;->getMessage()Ljava/lang/String;

    move-result-object p2

    if-eqz p2, :cond_4c

    .line 758
    :try_start_3a
    iget-object p2, p0, Lorg/eclipse/jgit/transport/UploadPack;->errOut:Lorg/eclipse/jgit/transport/UploadPack$ErrorWriter;

    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/ServiceMayNotContinueException;->getMessage()Ljava/lang/String;

    move-result-object p3

    invoke-interface {p2, p3}, Lorg/eclipse/jgit/transport/UploadPack$ErrorWriter;->writeError(Ljava/lang/String;)V
    :try_end_43
    .catch Ljava/io/IOException; {:try_start_3a .. :try_end_43} :catch_47

    .line 763
    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/ServiceMayNotContinueException;->setOutput()V

    goto :goto_4c

    :catch_47
    move-exception p2

    .line 760
    invoke-virtual {p1, p2}, Lorg/eclipse/jgit/transport/ServiceMayNotContinueException;->addSuppressed(Ljava/lang/Throwable;)V

    .line 761
    throw p1

    .line 765
    :cond_4c
    :goto_4c
    throw p1
.end method

.method public uploadWithExceptionPropagation(Ljava/io/InputStream;Ljava/io/OutputStream;Ljava/io/OutputStream;)V
    .registers 6
    .param p3    # Ljava/io/OutputStream;
        .annotation runtime Lorg/eclipse/jgit/annotations/Nullable;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/transport/ServiceMayNotContinueException;,
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 813
    :try_start_1
    iput-object p1, p0, Lorg/eclipse/jgit/transport/UploadPack;->rawIn:Ljava/io/InputStream;

    if-eqz p3, :cond_7

    .line 815
    iput-object p3, p0, Lorg/eclipse/jgit/transport/UploadPack;->msgOut:Ljava/io/OutputStream;

    .line 818
    :cond_7
    iget p1, p0, Lorg/eclipse/jgit/transport/UploadPack;->timeout:I

    if-lez p1, :cond_4e

    .line 819
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p1

    .line 820
    new-instance p3, Lorg/eclipse/jgit/util/io/InterruptTimer;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/Thread;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v1, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string p1, "-Timer"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p3, p1}, Lorg/eclipse/jgit/util/io/InterruptTimer;-><init>(Ljava/lang/String;)V

    iput-object p3, p0, Lorg/eclipse/jgit/transport/UploadPack;->timer:Lorg/eclipse/jgit/util/io/InterruptTimer;

    .line 821
    new-instance p1, Lorg/eclipse/jgit/util/io/TimeoutInputStream;

    iget-object p3, p0, Lorg/eclipse/jgit/transport/UploadPack;->rawIn:Ljava/io/InputStream;

    iget-object v1, p0, Lorg/eclipse/jgit/transport/UploadPack;->timer:Lorg/eclipse/jgit/util/io/InterruptTimer;

    invoke-direct {p1, p3, v1}, Lorg/eclipse/jgit/util/io/TimeoutInputStream;-><init>(Ljava/io/InputStream;Lorg/eclipse/jgit/util/io/InterruptTimer;)V

    .line 823
    new-instance p3, Lorg/eclipse/jgit/util/io/TimeoutOutputStream;

    iget-object v1, p0, Lorg/eclipse/jgit/transport/UploadPack;->timer:Lorg/eclipse/jgit/util/io/InterruptTimer;

    invoke-direct {p3, p2, v1}, Lorg/eclipse/jgit/util/io/TimeoutOutputStream;-><init>(Ljava/io/OutputStream;Lorg/eclipse/jgit/util/io/InterruptTimer;)V

    .line 824
    iget p2, p0, Lorg/eclipse/jgit/transport/UploadPack;->timeout:I

    mul-int/lit16 p2, p2, 0x3e8

    invoke-virtual {p1, p2}, Lorg/eclipse/jgit/util/io/TimeoutInputStream;->setTimeout(I)V

    .line 825
    iget p2, p0, Lorg/eclipse/jgit/transport/UploadPack;->timeout:I

    mul-int/lit16 p2, p2, 0x3e8

    invoke-virtual {p3, p2}, Lorg/eclipse/jgit/util/io/TimeoutOutputStream;->setTimeout(I)V

    .line 826
    iput-object p1, p0, Lorg/eclipse/jgit/transport/UploadPack;->rawIn:Ljava/io/InputStream;

    move-object p2, p3

    .line 830
    :cond_4e
    new-instance p1, Lorg/eclipse/jgit/transport/UploadPack$ResponseBufferedOutputStream;

    invoke-direct {p1, p2}, Lorg/eclipse/jgit/transport/UploadPack$ResponseBufferedOutputStream;-><init>(Ljava/io/OutputStream;)V

    iput-object p1, p0, Lorg/eclipse/jgit/transport/UploadPack;->rawOut:Lorg/eclipse/jgit/transport/UploadPack$ResponseBufferedOutputStream;

    .line 831
    iget-boolean p2, p0, Lorg/eclipse/jgit/transport/UploadPack;->biDirectionalPipe:Z

    if-eqz p2, :cond_5c

    .line 832
    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/UploadPack$ResponseBufferedOutputStream;->stopBuffering()V

    .line 835
    :cond_5c
    new-instance p1, Lorg/eclipse/jgit/transport/PacketLineIn;

    iget-object p2, p0, Lorg/eclipse/jgit/transport/UploadPack;->rawIn:Ljava/io/InputStream;

    invoke-direct {p1, p2}, Lorg/eclipse/jgit/transport/PacketLineIn;-><init>(Ljava/io/InputStream;)V

    iput-object p1, p0, Lorg/eclipse/jgit/transport/UploadPack;->pckIn:Lorg/eclipse/jgit/transport/PacketLineIn;

    .line 836
    new-instance p1, Lorg/eclipse/jgit/transport/PacketLineOut;

    iget-object p2, p0, Lorg/eclipse/jgit/transport/UploadPack;->rawOut:Lorg/eclipse/jgit/transport/UploadPack$ResponseBufferedOutputStream;

    invoke-direct {p1, p2}, Lorg/eclipse/jgit/transport/PacketLineOut;-><init>(Ljava/io/OutputStream;)V

    .line 837
    invoke-direct {p0}, Lorg/eclipse/jgit/transport/UploadPack;->useProtocolV2()Z

    move-result p2

    if-eqz p2, :cond_76

    .line 838
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/transport/UploadPack;->serviceV2(Lorg/eclipse/jgit/transport/PacketLineOut;)V

    goto :goto_79

    .line 840
    :cond_76
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/transport/UploadPack;->service(Lorg/eclipse/jgit/transport/PacketLineOut;)V
    :try_end_79
    .catchall {:try_start_1 .. :try_end_79} :catchall_91

    .line 843
    :goto_79
    sget-object p1, Lorg/eclipse/jgit/util/io/NullOutputStream;->INSTANCE:Lorg/eclipse/jgit/util/io/NullOutputStream;

    iput-object p1, p0, Lorg/eclipse/jgit/transport/UploadPack;->msgOut:Ljava/io/OutputStream;

    .line 844
    iget-object p1, p0, Lorg/eclipse/jgit/transport/UploadPack;->walk:Lorg/eclipse/jgit/revwalk/RevWalk;

    invoke-virtual {p1}, Lorg/eclipse/jgit/revwalk/RevWalk;->close()V

    .line 845
    iget-object p1, p0, Lorg/eclipse/jgit/transport/UploadPack;->timer:Lorg/eclipse/jgit/util/io/InterruptTimer;

    if-eqz p1, :cond_90

    .line 847
    :try_start_86
    invoke-virtual {p1}, Lorg/eclipse/jgit/util/io/InterruptTimer;->terminate()V
    :try_end_89
    .catchall {:try_start_86 .. :try_end_89} :catchall_8c

    .line 849
    iput-object v0, p0, Lorg/eclipse/jgit/transport/UploadPack;->timer:Lorg/eclipse/jgit/util/io/InterruptTimer;

    goto :goto_90

    :catchall_8c
    move-exception p1

    iput-object v0, p0, Lorg/eclipse/jgit/transport/UploadPack;->timer:Lorg/eclipse/jgit/util/io/InterruptTimer;

    .line 850
    throw p1

    :cond_90
    :goto_90
    return-void

    :catchall_91
    move-exception p1

    .line 843
    sget-object p2, Lorg/eclipse/jgit/util/io/NullOutputStream;->INSTANCE:Lorg/eclipse/jgit/util/io/NullOutputStream;

    iput-object p2, p0, Lorg/eclipse/jgit/transport/UploadPack;->msgOut:Ljava/io/OutputStream;

    .line 844
    iget-object p2, p0, Lorg/eclipse/jgit/transport/UploadPack;->walk:Lorg/eclipse/jgit/revwalk/RevWalk;

    invoke-virtual {p2}, Lorg/eclipse/jgit/revwalk/RevWalk;->close()V

    .line 845
    iget-object p2, p0, Lorg/eclipse/jgit/transport/UploadPack;->timer:Lorg/eclipse/jgit/util/io/InterruptTimer;

    if-eqz p2, :cond_a9

    .line 847
    :try_start_9f
    invoke-virtual {p2}, Lorg/eclipse/jgit/util/io/InterruptTimer;->terminate()V
    :try_end_a2
    .catchall {:try_start_9f .. :try_end_a2} :catchall_a5

    .line 849
    iput-object v0, p0, Lorg/eclipse/jgit/transport/UploadPack;->timer:Lorg/eclipse/jgit/util/io/InterruptTimer;

    goto :goto_a9

    :catchall_a5
    move-exception p1

    iput-object v0, p0, Lorg/eclipse/jgit/transport/UploadPack;->timer:Lorg/eclipse/jgit/util/io/InterruptTimer;

    .line 850
    throw p1

    .line 852
    :cond_a9
    :goto_a9
    throw p1
.end method

###### Class org.eclipse.jgit.transport.UploadPack.AdvertisedRequestValidator (org.eclipse.jgit.transport.UploadPack$AdvertisedRequestValidator)
.class public final Lorg/eclipse/jgit/transport/UploadPack$AdvertisedRequestValidator;
.super Ljava/lang/Object;
.source "UploadPack.java"

# interfaces
.implements Lorg/eclipse/jgit/transport/UploadPack$RequestValidator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/transport/UploadPack;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "AdvertisedRequestValidator"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 1903
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public checkWants(Lorg/eclipse/jgit/transport/UploadPack;Ljava/util/List;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/transport/UploadPack;",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/lib/ObjectId;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/PackProtocolException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 1908
    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/UploadPack;->isBiDirectionalPipe()Z

    move-result v0

    if-nez v0, :cond_f

    .line 1909
    new-instance v0, Lorg/eclipse/jgit/transport/UploadPack$ReachableCommitRequestValidator;

    invoke-direct {v0}, Lorg/eclipse/jgit/transport/UploadPack$ReachableCommitRequestValidator;-><init>()V

    invoke-virtual {v0, p1, p2}, Lorg/eclipse/jgit/transport/UploadPack$ReachableCommitRequestValidator;->checkWants(Lorg/eclipse/jgit/transport/UploadPack;Ljava/util/List;)V

    goto :goto_15

    .line 1910
    :cond_f
    invoke-interface {p2}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_16

    :goto_15
    return-void

    .line 1911
    :cond_16
    new-instance p1, Lorg/eclipse/jgit/transport/WantNotValidException;

    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lorg/eclipse/jgit/lib/AnyObjectId;

    invoke-direct {p1, p2}, Lorg/eclipse/jgit/transport/WantNotValidException;-><init>(Lorg/eclipse/jgit/lib/AnyObjectId;)V

    throw p1
.end method

###### Class org.eclipse.jgit.transport.UploadPack.AnyRequestValidator (org.eclipse.jgit.transport.UploadPack$AnyRequestValidator)
.class public final Lorg/eclipse/jgit/transport/UploadPack$AnyRequestValidator;
.super Ljava/lang/Object;
.source "UploadPack.java"

# interfaces
.implements Lorg/eclipse/jgit/transport/UploadPack$RequestValidator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/transport/UploadPack;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "AnyRequestValidator"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 1971
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public checkWants(Lorg/eclipse/jgit/transport/UploadPack;Ljava/util/List;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/transport/UploadPack;",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/lib/ObjectId;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/PackProtocolException;,
            Ljava/io/IOException;
        }
    .end annotation

    return-void
.end method

###### Class org.eclipse.jgit.transport.UploadPack.ErrorWriter (org.eclipse.jgit.transport.UploadPack$ErrorWriter)
.class interface abstract Lorg/eclipse/jgit/transport/UploadPack$ErrorWriter;
.super Ljava/lang/Object;
.source "UploadPack.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/transport/UploadPack;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x60a
    name = "ErrorWriter"
.end annotation


# virtual methods
.method public abstract writeError(Ljava/lang/String;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

###### Class org.eclipse.jgit.transport.UploadPack.FirstLine (org.eclipse.jgit.transport.UploadPack$FirstLine)
.class public Lorg/eclipse/jgit/transport/UploadPack$FirstLine;
.super Ljava/lang/Object;
.source "UploadPack.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/transport/UploadPack;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "FirstLine"
.end annotation

.annotation runtime Ljava/lang/Deprecated;
.end annotation


# instance fields
.field private final firstWant:Lorg/eclipse/jgit/internal/transport/parser/FirstWant;


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .registers 3

    .line 179
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 181
    :try_start_3
    invoke-static {p1}, Lorg/eclipse/jgit/internal/transport/parser/FirstWant;->fromLine(Ljava/lang/String;)Lorg/eclipse/jgit/internal/transport/parser/FirstWant;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/transport/UploadPack$FirstLine;->firstWant:Lorg/eclipse/jgit/internal/transport/parser/FirstWant;
    :try_end_9
    .catch Lorg/eclipse/jgit/errors/PackProtocolException; {:try_start_3 .. :try_end_9} :catch_a

    return-void

    :catch_a
    move-exception p1

    .line 183
    new-instance v0, Ljava/io/UncheckedIOException;

    invoke-direct {v0, p1}, Ljava/io/UncheckedIOException;-><init>(Ljava/io/IOException;)V

    throw v0
.end method


# virtual methods
.method public getLine()Ljava/lang/String;
    .registers 2

    .line 189
    iget-object v0, p0, Lorg/eclipse/jgit/transport/UploadPack$FirstLine;->firstWant:Lorg/eclipse/jgit/internal/transport/parser/FirstWant;

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/transport/parser/FirstWant;->getLine()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getOptions()Ljava/util/Set;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 194
    iget-object v0, p0, Lorg/eclipse/jgit/transport/UploadPack$FirstLine;->firstWant:Lorg/eclipse/jgit/internal/transport/parser/FirstWant;

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/transport/parser/FirstWant;->getAgent()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_2c

    .line 195
    new-instance v0, Ljava/util/HashSet;

    iget-object v1, p0, Lorg/eclipse/jgit/transport/UploadPack$FirstLine;->firstWant:Lorg/eclipse/jgit/internal/transport/parser/FirstWant;

    invoke-virtual {v1}, Lorg/eclipse/jgit/internal/transport/parser/FirstWant;->getCapabilities()Ljava/util/Set;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    .line 196
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "agent="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lorg/eclipse/jgit/transport/UploadPack$FirstLine;->firstWant:Lorg/eclipse/jgit/internal/transport/parser/FirstWant;

    invoke-virtual {v2}, Lorg/eclipse/jgit/internal/transport/parser/FirstWant;->getAgent()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    return-object v0

    .line 199
    :cond_2c
    iget-object v0, p0, Lorg/eclipse/jgit/transport/UploadPack$FirstLine;->firstWant:Lorg/eclipse/jgit/internal/transport/parser/FirstWant;

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/transport/parser/FirstWant;->getCapabilities()Ljava/util/Set;

    move-result-object v0

    return-object v0
.end method

###### Class org.eclipse.jgit.transport.UploadPack.IOConsumer (org.eclipse.jgit.transport.UploadPack$IOConsumer)
.class interface abstract Lorg/eclipse/jgit/transport/UploadPack$IOConsumer;
.super Ljava/lang/Object;
.source "UploadPack.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/transport/UploadPack;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x60a
    name = "IOConsumer"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<R:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation

.annotation runtime Ljava/lang/FunctionalInterface;
.end annotation


# virtual methods
.method public abstract accept(Ljava/lang/Object;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TR;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

###### Class org.eclipse.jgit.transport.UploadPack.Option (org.eclipse.jgit.transport.UploadPack$Option)
.class final enum Lorg/eclipse/jgit/transport/UploadPack$Option;
.super Ljava/lang/Enum;
.source "UploadPack.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/transport/UploadPack;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x401a
    name = "Option"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lorg/eclipse/jgit/transport/UploadPack$Option;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic ENUM$VALUES:[Lorg/eclipse/jgit/transport/UploadPack$Option;

.field public static final enum NONE:Lorg/eclipse/jgit/transport/UploadPack$Option;

.field public static final enum WAIT_FOR_DONE:Lorg/eclipse/jgit/transport/UploadPack$Option;


# direct methods
.method static constructor <clinit>()V
    .registers 5

    .line 1728
    new-instance v0, Lorg/eclipse/jgit/transport/UploadPack$Option;

    const-string v1, "WAIT_FOR_DONE"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lorg/eclipse/jgit/transport/UploadPack$Option;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lorg/eclipse/jgit/transport/UploadPack$Option;->WAIT_FOR_DONE:Lorg/eclipse/jgit/transport/UploadPack$Option;

    .line 1729
    new-instance v1, Lorg/eclipse/jgit/transport/UploadPack$Option;

    const-string v3, "NONE"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Lorg/eclipse/jgit/transport/UploadPack$Option;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lorg/eclipse/jgit/transport/UploadPack$Option;->NONE:Lorg/eclipse/jgit/transport/UploadPack$Option;

    const/4 v3, 0x2

    new-array v3, v3, [Lorg/eclipse/jgit/transport/UploadPack$Option;

    aput-object v0, v3, v2

    aput-object v1, v3, v4

    .line 1727
    sput-object v3, Lorg/eclipse/jgit/transport/UploadPack$Option;->ENUM$VALUES:[Lorg/eclipse/jgit/transport/UploadPack$Option;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3

    .line 1727
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lorg/eclipse/jgit/transport/UploadPack$Option;
    .registers 2

    .line 1
    const-class v0, Lorg/eclipse/jgit/transport/UploadPack$Option;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lorg/eclipse/jgit/transport/UploadPack$Option;

    return-object p0
.end method

.method public static values()[Lorg/eclipse/jgit/transport/UploadPack$Option;
    .registers 4

    .line 1
    sget-object v0, Lorg/eclipse/jgit/transport/UploadPack$Option;->ENUM$VALUES:[Lorg/eclipse/jgit/transport/UploadPack$Option;

    array-length v1, v0

    new-array v2, v1, [Lorg/eclipse/jgit/transport/UploadPack$Option;

    const/4 v3, 0x0

    invoke-static {v0, v3, v2, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v2
.end method

###### Class org.eclipse.jgit.transport.UploadPack.PackProtocolErrorWriter (org.eclipse.jgit.transport.UploadPack$PackProtocolErrorWriter)
.class Lorg/eclipse/jgit/transport/UploadPack$PackProtocolErrorWriter;
.super Ljava/lang/Object;
.source "UploadPack.java"

# interfaces
.implements Lorg/eclipse/jgit/transport/UploadPack$ErrorWriter;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/transport/UploadPack;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "PackProtocolErrorWriter"
.end annotation


# instance fields
.field final synthetic this$0:Lorg/eclipse/jgit/transport/UploadPack;


# direct methods
.method private constructor <init>(Lorg/eclipse/jgit/transport/UploadPack;)V
    .registers 2

    .line 2496
    iput-object p1, p0, Lorg/eclipse/jgit/transport/UploadPack$PackProtocolErrorWriter;->this$0:Lorg/eclipse/jgit/transport/UploadPack;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lorg/eclipse/jgit/transport/UploadPack;Lorg/eclipse/jgit/transport/UploadPack$PackProtocolErrorWriter;)V
    .registers 3

    .line 2496
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/transport/UploadPack$PackProtocolErrorWriter;-><init>(Lorg/eclipse/jgit/transport/UploadPack;)V

    return-void
.end method


# virtual methods
.method public writeError(Ljava/lang/String;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2499
    new-instance v0, Lorg/eclipse/jgit/transport/PacketLineOut;

    iget-object v1, p0, Lorg/eclipse/jgit/transport/UploadPack$PackProtocolErrorWriter;->this$0:Lorg/eclipse/jgit/transport/UploadPack;

    invoke-static {v1}, Lorg/eclipse/jgit/transport/UploadPack;->access$2(Lorg/eclipse/jgit/transport/UploadPack;)Lorg/eclipse/jgit/transport/UploadPack$ResponseBufferedOutputStream;

    move-result-object v1

    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/io/OutputStream;

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/transport/PacketLineOut;-><init>(Ljava/io/OutputStream;)V

    .line 2500
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "ERR "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const/16 v1, 0xa

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/transport/PacketLineOut;->writeString(Ljava/lang/String;)V

    return-void
.end method

###### Class org.eclipse.jgit.transport.UploadPack.ReachableCommitRequestValidator (org.eclipse.jgit.transport.UploadPack$ReachableCommitRequestValidator)
.class public final Lorg/eclipse/jgit/transport/UploadPack$ReachableCommitRequestValidator;
.super Ljava/lang/Object;
.source "UploadPack.java"

# interfaces
.implements Lorg/eclipse/jgit/transport/UploadPack$RequestValidator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/transport/UploadPack;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "ReachableCommitRequestValidator"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 1920
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public checkWants(Lorg/eclipse/jgit/transport/UploadPack;Ljava/util/List;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/transport/UploadPack;",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/lib/ObjectId;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/PackProtocolException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 1925
    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/UploadPack;->getAdvertisedRefs()Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-static {p1, p2, v0}, Lorg/eclipse/jgit/transport/UploadPack;->access$0(Lorg/eclipse/jgit/transport/UploadPack;Ljava/util/List;Ljava/util/Collection;)V

    return-void
.end method

###### Class org.eclipse.jgit.transport.UploadPack.ReachableCommitTipRequestValidator (org.eclipse.jgit.transport.UploadPack$ReachableCommitTipRequestValidator)
.class public final Lorg/eclipse/jgit/transport/UploadPack$ReachableCommitTipRequestValidator;
.super Ljava/lang/Object;
.source "UploadPack.java"

# interfaces
.implements Lorg/eclipse/jgit/transport/UploadPack$RequestValidator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/transport/UploadPack;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "ReachableCommitTipRequestValidator"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 1956
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public checkWants(Lorg/eclipse/jgit/transport/UploadPack;Ljava/util/List;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/transport/UploadPack;",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/lib/ObjectId;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/PackProtocolException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 1962
    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/UploadPack;->getRepository()Lorg/eclipse/jgit/lib/Repository;

    move-result-object v0

    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/Repository;->getRefDatabase()Lorg/eclipse/jgit/lib/RefDatabase;

    move-result-object v0

    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/RefDatabase;->getRefs()Ljava/util/List;

    move-result-object v0

    .line 1961
    invoke-static {p1, p2, v0}, Lorg/eclipse/jgit/transport/UploadPack;->access$0(Lorg/eclipse/jgit/transport/UploadPack;Ljava/util/List;Ljava/util/Collection;)V

    return-void
.end method

###### Class org.eclipse.jgit.transport.UploadPack.RequestPolicy (org.eclipse.jgit.transport.UploadPack$RequestPolicy)
.class public final enum Lorg/eclipse/jgit/transport/UploadPack$RequestPolicy;
.super Ljava/lang/Enum;
.source "UploadPack.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/transport/UploadPack;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "RequestPolicy"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lorg/eclipse/jgit/transport/UploadPack$RequestPolicy;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum ADVERTISED:Lorg/eclipse/jgit/transport/UploadPack$RequestPolicy;

.field public static final enum ANY:Lorg/eclipse/jgit/transport/UploadPack$RequestPolicy;

.field private static final synthetic ENUM$VALUES:[Lorg/eclipse/jgit/transport/UploadPack$RequestPolicy;

.field public static final enum REACHABLE_COMMIT:Lorg/eclipse/jgit/transport/UploadPack$RequestPolicy;

.field public static final enum REACHABLE_COMMIT_TIP:Lorg/eclipse/jgit/transport/UploadPack$RequestPolicy;

.field public static final enum TIP:Lorg/eclipse/jgit/transport/UploadPack$RequestPolicy;


# direct methods
.method static constructor <clinit>()V
    .registers 11

    .line 110
    new-instance v0, Lorg/eclipse/jgit/transport/UploadPack$RequestPolicy;

    const-string v1, "ADVERTISED"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lorg/eclipse/jgit/transport/UploadPack$RequestPolicy;-><init>(Ljava/lang/String;I)V

    .line 111
    sput-object v0, Lorg/eclipse/jgit/transport/UploadPack$RequestPolicy;->ADVERTISED:Lorg/eclipse/jgit/transport/UploadPack$RequestPolicy;

    .line 113
    new-instance v1, Lorg/eclipse/jgit/transport/UploadPack$RequestPolicy;

    const-string v3, "REACHABLE_COMMIT"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Lorg/eclipse/jgit/transport/UploadPack$RequestPolicy;-><init>(Ljava/lang/String;I)V

    .line 117
    sput-object v1, Lorg/eclipse/jgit/transport/UploadPack$RequestPolicy;->REACHABLE_COMMIT:Lorg/eclipse/jgit/transport/UploadPack$RequestPolicy;

    .line 119
    new-instance v3, Lorg/eclipse/jgit/transport/UploadPack$RequestPolicy;

    const-string v5, "TIP"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Lorg/eclipse/jgit/transport/UploadPack$RequestPolicy;-><init>(Ljava/lang/String;I)V

    .line 127
    sput-object v3, Lorg/eclipse/jgit/transport/UploadPack$RequestPolicy;->TIP:Lorg/eclipse/jgit/transport/UploadPack$RequestPolicy;

    .line 129
    new-instance v5, Lorg/eclipse/jgit/transport/UploadPack$RequestPolicy;

    const-string v7, "REACHABLE_COMMIT_TIP"

    const/4 v8, 0x3

    invoke-direct {v5, v7, v8}, Lorg/eclipse/jgit/transport/UploadPack$RequestPolicy;-><init>(Ljava/lang/String;I)V

    .line 135
    sput-object v5, Lorg/eclipse/jgit/transport/UploadPack$RequestPolicy;->REACHABLE_COMMIT_TIP:Lorg/eclipse/jgit/transport/UploadPack$RequestPolicy;

    .line 137
    new-instance v7, Lorg/eclipse/jgit/transport/UploadPack$RequestPolicy;

    const-string v9, "ANY"

    const/4 v10, 0x4

    invoke-direct {v7, v9, v10}, Lorg/eclipse/jgit/transport/UploadPack$RequestPolicy;-><init>(Ljava/lang/String;I)V

    .line 138
    sput-object v7, Lorg/eclipse/jgit/transport/UploadPack$RequestPolicy;->ANY:Lorg/eclipse/jgit/transport/UploadPack$RequestPolicy;

    const/4 v9, 0x5

    new-array v9, v9, [Lorg/eclipse/jgit/transport/UploadPack$RequestPolicy;

    aput-object v0, v9, v2

    aput-object v1, v9, v4

    aput-object v3, v9, v6

    aput-object v5, v9, v8

    aput-object v7, v9, v10

    .line 109
    sput-object v9, Lorg/eclipse/jgit/transport/UploadPack$RequestPolicy;->ENUM$VALUES:[Lorg/eclipse/jgit/transport/UploadPack$RequestPolicy;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3

    .line 109
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lorg/eclipse/jgit/transport/UploadPack$RequestPolicy;
    .registers 2

    .line 1
    const-class v0, Lorg/eclipse/jgit/transport/UploadPack$RequestPolicy;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lorg/eclipse/jgit/transport/UploadPack$RequestPolicy;

    return-object p0
.end method

.method public static values()[Lorg/eclipse/jgit/transport/UploadPack$RequestPolicy;
    .registers 4

    .line 1
    sget-object v0, Lorg/eclipse/jgit/transport/UploadPack$RequestPolicy;->ENUM$VALUES:[Lorg/eclipse/jgit/transport/UploadPack$RequestPolicy;

    array-length v1, v0

    new-array v2, v1, [Lorg/eclipse/jgit/transport/UploadPack$RequestPolicy;

    const/4 v3, 0x0

    invoke-static {v0, v3, v2, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v2
.end method

###### Class org.eclipse.jgit.transport.UploadPack.RequestValidator (org.eclipse.jgit.transport.UploadPack$RequestValidator)
.class public interface abstract Lorg/eclipse/jgit/transport/UploadPack$RequestValidator;
.super Ljava/lang/Object;
.source "UploadPack.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/transport/UploadPack;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "RequestValidator"
.end annotation


# virtual methods
.method public abstract checkWants(Lorg/eclipse/jgit/transport/UploadPack;Ljava/util/List;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/transport/UploadPack;",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/lib/ObjectId;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/PackProtocolException;,
            Ljava/io/IOException;
        }
    .end annotation
.end method

###### Class org.eclipse.jgit.transport.UploadPack.ResponseBufferedOutputStream (org.eclipse.jgit.transport.UploadPack$ResponseBufferedOutputStream)
.class Lorg/eclipse/jgit/transport/UploadPack$ResponseBufferedOutputStream;
.super Ljava/io/OutputStream;
.source "UploadPack.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/transport/UploadPack;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "ResponseBufferedOutputStream"
.end annotation


# instance fields
.field private out:Ljava/io/OutputStream;

.field private final rawOut:Ljava/io/OutputStream;


# direct methods
.method constructor <init>(Ljava/io/OutputStream;)V
    .registers 2

    .line 2442
    invoke-direct {p0}, Ljava/io/OutputStream;-><init>()V

    .line 2443
    iput-object p1, p0, Lorg/eclipse/jgit/transport/UploadPack$ResponseBufferedOutputStream;->rawOut:Ljava/io/OutputStream;

    .line 2444
    new-instance p1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {p1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    iput-object p1, p0, Lorg/eclipse/jgit/transport/UploadPack$ResponseBufferedOutputStream;->out:Ljava/io/OutputStream;

    return-void
.end method


# virtual methods
.method public close()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2469
    iget-object v0, p0, Lorg/eclipse/jgit/transport/UploadPack$ResponseBufferedOutputStream;->out:Ljava/io/OutputStream;

    invoke-virtual {v0}, Ljava/io/OutputStream;->close()V

    return-void
.end method

.method public flush()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2464
    iget-object v0, p0, Lorg/eclipse/jgit/transport/UploadPack$ResponseBufferedOutputStream;->out:Ljava/io/OutputStream;

    invoke-virtual {v0}, Ljava/io/OutputStream;->flush()V

    return-void
.end method

.method stopBuffering()V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2473
    iget-object v0, p0, Lorg/eclipse/jgit/transport/UploadPack$ResponseBufferedOutputStream;->out:Ljava/io/OutputStream;

    iget-object v1, p0, Lorg/eclipse/jgit/transport/UploadPack$ResponseBufferedOutputStream;->rawOut:Ljava/io/OutputStream;

    if-eq v0, v1, :cond_f

    .line 2474
    check-cast v0, Ljava/io/ByteArrayOutputStream;

    invoke-virtual {v0, v1}, Ljava/io/ByteArrayOutputStream;->writeTo(Ljava/io/OutputStream;)V

    .line 2475
    iget-object v0, p0, Lorg/eclipse/jgit/transport/UploadPack$ResponseBufferedOutputStream;->rawOut:Ljava/io/OutputStream;

    iput-object v0, p0, Lorg/eclipse/jgit/transport/UploadPack$ResponseBufferedOutputStream;->out:Ljava/io/OutputStream;

    :cond_f
    return-void
.end method

.method public write(I)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2449
    iget-object v0, p0, Lorg/eclipse/jgit/transport/UploadPack$ResponseBufferedOutputStream;->out:Ljava/io/OutputStream;

    invoke-virtual {v0, p1}, Ljava/io/OutputStream;->write(I)V

    return-void
.end method

.method public write([B)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2454
    iget-object v0, p0, Lorg/eclipse/jgit/transport/UploadPack$ResponseBufferedOutputStream;->out:Ljava/io/OutputStream;

    invoke-virtual {v0, p1}, Ljava/io/OutputStream;->write([B)V

    return-void
.end method

.method public write([BII)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2459
    iget-object v0, p0, Lorg/eclipse/jgit/transport/UploadPack$ResponseBufferedOutputStream;->out:Ljava/io/OutputStream;

    invoke-virtual {v0, p1, p2, p3}, Ljava/io/OutputStream;->write([BII)V

    return-void
.end method

###### Class org.eclipse.jgit.transport.UploadPack.SideBandErrorWriter (org.eclipse.jgit.transport.UploadPack$SideBandErrorWriter)
.class Lorg/eclipse/jgit/transport/UploadPack$SideBandErrorWriter;
.super Ljava/lang/Object;
.source "UploadPack.java"

# interfaces
.implements Lorg/eclipse/jgit/transport/UploadPack$ErrorWriter;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/transport/UploadPack;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "SideBandErrorWriter"
.end annotation


# instance fields
.field final synthetic this$0:Lorg/eclipse/jgit/transport/UploadPack;


# direct methods
.method private constructor <init>(Lorg/eclipse/jgit/transport/UploadPack;)V
    .registers 2

    .line 2484
    iput-object p1, p0, Lorg/eclipse/jgit/transport/UploadPack$SideBandErrorWriter;->this$0:Lorg/eclipse/jgit/transport/UploadPack;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lorg/eclipse/jgit/transport/UploadPack;Lorg/eclipse/jgit/transport/UploadPack$SideBandErrorWriter;)V
    .registers 3

    .line 2484
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/transport/UploadPack$SideBandErrorWriter;-><init>(Lorg/eclipse/jgit/transport/UploadPack;)V

    return-void
.end method


# virtual methods
.method public writeError(Ljava/lang/String;)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2488
    new-instance v0, Lorg/eclipse/jgit/transport/SideBandOutputStream;

    .line 2490
    iget-object v1, p0, Lorg/eclipse/jgit/transport/UploadPack$SideBandErrorWriter;->this$0:Lorg/eclipse/jgit/transport/UploadPack;

    invoke-static {v1}, Lorg/eclipse/jgit/transport/UploadPack;->access$2(Lorg/eclipse/jgit/transport/UploadPack;)Lorg/eclipse/jgit/transport/UploadPack$ResponseBufferedOutputStream;

    move-result-object v1

    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/io/OutputStream;

    const/4 v2, 0x3

    const/16 v3, 0x3e8

    .line 2488
    invoke-direct {v0, v2, v3, v1}, Lorg/eclipse/jgit/transport/SideBandOutputStream;-><init>(IILjava/io/OutputStream;)V

    .line 2491
    invoke-static {p1}, Lorg/eclipse/jgit/lib/Constants;->encode(Ljava/lang/String;)[B

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/transport/SideBandOutputStream;->write([B)V

    .line 2492
    invoke-virtual {v0}, Lorg/eclipse/jgit/transport/SideBandOutputStream;->flush()V

    return-void
.end method

###### Class org.eclipse.jgit.transport.UploadPack.TipRequestValidator (org.eclipse.jgit.transport.UploadPack$TipRequestValidator)
.class public final Lorg/eclipse/jgit/transport/UploadPack$TipRequestValidator;
.super Ljava/lang/Object;
.source "UploadPack.java"

# interfaces
.implements Lorg/eclipse/jgit/transport/UploadPack$RequestValidator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/transport/UploadPack;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "TipRequestValidator"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 1934
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public checkWants(Lorg/eclipse/jgit/transport/UploadPack;Ljava/util/List;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/transport/UploadPack;",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/lib/ObjectId;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/PackProtocolException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 1938
    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/UploadPack;->isBiDirectionalPipe()Z

    move-result v0

    if-nez v0, :cond_f

    .line 1939
    new-instance v0, Lorg/eclipse/jgit/transport/UploadPack$ReachableCommitTipRequestValidator;

    invoke-direct {v0}, Lorg/eclipse/jgit/transport/UploadPack$ReachableCommitTipRequestValidator;-><init>()V

    invoke-virtual {v0, p1, p2}, Lorg/eclipse/jgit/transport/UploadPack$ReachableCommitTipRequestValidator;->checkWants(Lorg/eclipse/jgit/transport/UploadPack;Ljava/util/List;)V

    goto :goto_43

    .line 1940
    :cond_f
    invoke-interface {p2}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_43

    .line 1942
    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/UploadPack;->getRepository()Lorg/eclipse/jgit/lib/Repository;

    move-result-object p1

    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/Repository;->getRefDatabase()Lorg/eclipse/jgit/lib/RefDatabase;

    move-result-object p1

    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/RefDatabase;->getRefs()Ljava/util/List;

    move-result-object p1

    invoke-static {p1}, Lorg/eclipse/jgit/transport/UploadPack;->access$1(Ljava/util/Collection;)Ljava/util/Set;

    move-result-object p1

    .line 1943
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_29
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_30

    goto :goto_43

    :cond_30
    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/lib/ObjectId;

    .line 1944
    invoke-interface {p1, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3d

    goto :goto_29

    .line 1945
    :cond_3d
    new-instance p1, Lorg/eclipse/jgit/transport/WantNotValidException;

    invoke-direct {p1, v0}, Lorg/eclipse/jgit/transport/WantNotValidException;-><init>(Lorg/eclipse/jgit/lib/AnyObjectId;)V

    throw p1

    :cond_43
    :goto_43
    return-void
.end method

###### Class org.eclipse.jgit.transport.UploadPack$$ExternalSyntheticLambda0 (org.eclipse.jgit.transport.UploadPack$$ExternalSyntheticLambda0)
.class public final synthetic Lorg/eclipse/jgit/transport/UploadPack$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/BinaryOperator;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    check-cast p1, Lorg/eclipse/jgit/lib/Ref;

    check-cast p2, Lorg/eclipse/jgit/lib/Ref;

    invoke-static {p1, p2}, Lorg/eclipse/jgit/transport/UploadPack;->lambda$0(Lorg/eclipse/jgit/lib/Ref;Lorg/eclipse/jgit/lib/Ref;)Lorg/eclipse/jgit/lib/Ref;

    move-result-object p1

    return-object p1
.end method

###### Class org.eclipse.jgit.transport.UploadPack$$ExternalSyntheticLambda1 (org.eclipse.jgit.transport.UploadPack$$ExternalSyntheticLambda1)
.class public final synthetic Lorg/eclipse/jgit/transport/UploadPack$$ExternalSyntheticLambda1;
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

    check-cast p1, Lorg/eclipse/jgit/revwalk/RevObject;

    invoke-static {p1}, Lorg/eclipse/jgit/transport/UploadPack;->$r8$lambda$Yr7UuikDfJNHXBpIeZlSuPZtS38(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

###### Class org.eclipse.jgit.transport.UploadPack$$ExternalSyntheticLambda10 (org.eclipse.jgit.transport.UploadPack$$ExternalSyntheticLambda10)
.class public final synthetic Lorg/eclipse/jgit/transport/UploadPack$$ExternalSyntheticLambda10;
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

    check-cast p1, Lorg/eclipse/jgit/lib/Ref;

    invoke-static {p1}, Lorg/eclipse/jgit/transport/UploadPack;->lambda$22(Lorg/eclipse/jgit/lib/Ref;)Z

    move-result p1

    return p1
.end method

###### Class org.eclipse.jgit.transport.UploadPack$$ExternalSyntheticLambda11 (org.eclipse.jgit.transport.UploadPack$$ExternalSyntheticLambda11)
.class public final synthetic Lorg/eclipse/jgit/transport/UploadPack$$ExternalSyntheticLambda11;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Predicate;


# instance fields
.field public final synthetic f$0:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/String;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/eclipse/jgit/transport/UploadPack$$ExternalSyntheticLambda11;->f$0:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .registers 3

    iget-object v0, p0, Lorg/eclipse/jgit/transport/UploadPack$$ExternalSyntheticLambda11;->f$0:Ljava/lang/String;

    check-cast p1, Ljava/lang/String;

    invoke-static {v0, p1}, Lorg/eclipse/jgit/transport/UploadPack;->$r8$lambda$zg0G0oEcFMkKKCozwrUwVwcgQbQ(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1

    return p1
.end method

###### Class org.eclipse.jgit.transport.UploadPack$$ExternalSyntheticLambda12 (org.eclipse.jgit.transport.UploadPack$$ExternalSyntheticLambda12)
.class public final synthetic Lorg/eclipse/jgit/transport/UploadPack$$ExternalSyntheticLambda12;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Predicate;


# instance fields
.field public final synthetic f$0:Ljava/util/function/Predicate;

.field public final synthetic f$1:Ljava/util/function/Predicate;


# direct methods
.method public synthetic constructor <init>(Ljava/util/function/Predicate;Ljava/util/function/Predicate;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/eclipse/jgit/transport/UploadPack$$ExternalSyntheticLambda12;->f$0:Ljava/util/function/Predicate;

    iput-object p2, p0, Lorg/eclipse/jgit/transport/UploadPack$$ExternalSyntheticLambda12;->f$1:Ljava/util/function/Predicate;

    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .registers 4

    iget-object v0, p0, Lorg/eclipse/jgit/transport/UploadPack$$ExternalSyntheticLambda12;->f$0:Ljava/util/function/Predicate;

    iget-object v1, p0, Lorg/eclipse/jgit/transport/UploadPack$$ExternalSyntheticLambda12;->f$1:Ljava/util/function/Predicate;

    check-cast p1, Lorg/eclipse/jgit/lib/Ref;

    invoke-static {v0, v1, p1}, Lorg/eclipse/jgit/transport/UploadPack;->lambda$23(Ljava/util/function/Predicate;Ljava/util/function/Predicate;Lorg/eclipse/jgit/lib/Ref;)Z

    move-result p1

    return p1
.end method

###### Class org.eclipse.jgit.transport.UploadPack$$ExternalSyntheticLambda13 (org.eclipse.jgit.transport.UploadPack$$ExternalSyntheticLambda13)
.class public final synthetic Lorg/eclipse/jgit/transport/UploadPack$$ExternalSyntheticLambda13;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lorg/eclipse/jgit/transport/UploadPack$IOConsumer;


# instance fields
.field public final synthetic f$0:Ljava/util/List;


# direct methods
.method public synthetic constructor <init>(Ljava/util/List;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/eclipse/jgit/transport/UploadPack$$ExternalSyntheticLambda13;->f$0:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .registers 3

    iget-object v0, p0, Lorg/eclipse/jgit/transport/UploadPack$$ExternalSyntheticLambda13;->f$0:Ljava/util/List;

    check-cast p1, Lorg/eclipse/jgit/lib/ObjectId;

    invoke-static {v0, p1}, Lorg/eclipse/jgit/transport/UploadPack;->lambda$10(Ljava/util/List;Lorg/eclipse/jgit/lib/ObjectId;)V

    return-void
.end method

###### Class org.eclipse.jgit.transport.UploadPack$$ExternalSyntheticLambda14 (org.eclipse.jgit.transport.UploadPack$$ExternalSyntheticLambda14)
.class public final synthetic Lorg/eclipse/jgit/transport/UploadPack$$ExternalSyntheticLambda14;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lorg/eclipse/jgit/transport/UploadPack$IOConsumer;


# instance fields
.field public final synthetic f$0:Ljava/util/List;


# direct methods
.method public synthetic constructor <init>(Ljava/util/List;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/eclipse/jgit/transport/UploadPack$$ExternalSyntheticLambda14;->f$0:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .registers 3

    iget-object v0, p0, Lorg/eclipse/jgit/transport/UploadPack$$ExternalSyntheticLambda14;->f$0:Ljava/util/List;

    check-cast p1, Lorg/eclipse/jgit/lib/ObjectId;

    invoke-static {v0, p1}, Lorg/eclipse/jgit/transport/UploadPack;->lambda$11(Ljava/util/List;Lorg/eclipse/jgit/lib/ObjectId;)V

    return-void
.end method

###### Class org.eclipse.jgit.transport.UploadPack$$ExternalSyntheticLambda15 (org.eclipse.jgit.transport.UploadPack$$ExternalSyntheticLambda15)
.class public final synthetic Lorg/eclipse/jgit/transport/UploadPack$$ExternalSyntheticLambda15;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Function;


# instance fields
.field public final synthetic f$0:Ljava/util/Map;


# direct methods
.method public synthetic constructor <init>(Ljava/util/Map;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/eclipse/jgit/transport/UploadPack$$ExternalSyntheticLambda15;->f$0:Ljava/util/Map;

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    iget-object v0, p0, Lorg/eclipse/jgit/transport/UploadPack$$ExternalSyntheticLambda15;->f$0:Ljava/util/Map;

    check-cast p1, Ljava/lang/String;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/eclipse/jgit/lib/Ref;

    return-object p1
.end method

###### Class org.eclipse.jgit.transport.UploadPack$$ExternalSyntheticLambda16 (org.eclipse.jgit.transport.UploadPack$$ExternalSyntheticLambda16)
.class public final synthetic Lorg/eclipse/jgit/transport/UploadPack$$ExternalSyntheticLambda16;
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

    check-cast p1, Lorg/eclipse/jgit/lib/Ref;

    invoke-static {p1}, Lorg/eclipse/jgit/transport/UploadPack;->$r8$lambda$Y5aNI0Rko-TJKu2e9-Hg5X9B824(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

###### Class org.eclipse.jgit.transport.UploadPack$$ExternalSyntheticLambda17 (org.eclipse.jgit.transport.UploadPack$$ExternalSyntheticLambda17)
.class public final synthetic Lorg/eclipse/jgit/transport/UploadPack$$ExternalSyntheticLambda17;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/BinaryOperator;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    check-cast p1, Lorg/eclipse/jgit/lib/Ref;

    check-cast p2, Lorg/eclipse/jgit/lib/Ref;

    invoke-static {p1, p2}, Lorg/eclipse/jgit/transport/UploadPack;->lambda$7(Lorg/eclipse/jgit/lib/Ref;Lorg/eclipse/jgit/lib/Ref;)Lorg/eclipse/jgit/lib/Ref;

    move-result-object p1

    return-object p1
.end method

###### Class org.eclipse.jgit.transport.UploadPack$$ExternalSyntheticLambda18 (org.eclipse.jgit.transport.UploadPack$$ExternalSyntheticLambda18)
.class public final synthetic Lorg/eclipse/jgit/transport/UploadPack$$ExternalSyntheticLambda18;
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

    check-cast p1, Lorg/eclipse/jgit/revwalk/RevObject;

    invoke-static {p1}, Lorg/eclipse/jgit/transport/UploadPack;->lambda$12(Lorg/eclipse/jgit/revwalk/RevObject;)Z

    move-result p1

    return p1
.end method

###### Class org.eclipse.jgit.transport.UploadPack$$ExternalSyntheticLambda19 (org.eclipse.jgit.transport.UploadPack$$ExternalSyntheticLambda19)
.class public final synthetic Lorg/eclipse/jgit/transport/UploadPack$$ExternalSyntheticLambda19;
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

    check-cast p1, Lorg/eclipse/jgit/revwalk/RevObject;

    invoke-static {p1}, Lorg/eclipse/jgit/transport/UploadPack;->lambda$13(Lorg/eclipse/jgit/revwalk/RevObject;)Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object p1

    return-object p1
.end method

###### Class org.eclipse.jgit.transport.UploadPack$$ExternalSyntheticLambda2 (org.eclipse.jgit.transport.UploadPack$$ExternalSyntheticLambda2)
.class public final synthetic Lorg/eclipse/jgit/transport/UploadPack$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Function;


# instance fields
.field public final synthetic f$0:Lorg/eclipse/jgit/revwalk/RevWalk;


# direct methods
.method public synthetic constructor <init>(Lorg/eclipse/jgit/revwalk/RevWalk;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/eclipse/jgit/transport/UploadPack$$ExternalSyntheticLambda2;->f$0:Lorg/eclipse/jgit/revwalk/RevWalk;

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    iget-object v0, p0, Lorg/eclipse/jgit/transport/UploadPack$$ExternalSyntheticLambda2;->f$0:Lorg/eclipse/jgit/revwalk/RevWalk;

    check-cast p1, Lorg/eclipse/jgit/lib/ObjectId;

    invoke-static {v0, p1}, Lorg/eclipse/jgit/transport/UploadPack;->lambda$19(Lorg/eclipse/jgit/revwalk/RevWalk;Lorg/eclipse/jgit/lib/ObjectId;)Lorg/eclipse/jgit/revwalk/RevCommit;

    move-result-object p1

    return-object p1
.end method

###### Class org.eclipse.jgit.transport.UploadPack$$ExternalSyntheticLambda20 (org.eclipse.jgit.transport.UploadPack$$ExternalSyntheticLambda20)
.class public final synthetic Lorg/eclipse/jgit/transport/UploadPack$$ExternalSyntheticLambda20;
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

    check-cast p1, Lorg/eclipse/jgit/revwalk/RevObject;

    invoke-static {p1}, Lorg/eclipse/jgit/transport/UploadPack;->lambda$14(Lorg/eclipse/jgit/revwalk/RevObject;)Z

    move-result p1

    return p1
.end method

###### Class org.eclipse.jgit.transport.UploadPack$$ExternalSyntheticLambda21 (org.eclipse.jgit.transport.UploadPack$$ExternalSyntheticLambda21)
.class public final synthetic Lorg/eclipse/jgit/transport/UploadPack$$ExternalSyntheticLambda21;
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

    invoke-static {p1}, Lorg/eclipse/jgit/transport/UploadPack;->$r8$lambda$WTthiaQ1YzCMI_U09bZDeZPf5e8(Lorg/eclipse/jgit/lib/Ref;)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p1

    return-object p1
.end method

###### Class org.eclipse.jgit.transport.UploadPack$$ExternalSyntheticLambda22 (org.eclipse.jgit.transport.UploadPack$$ExternalSyntheticLambda22)
.class public final synthetic Lorg/eclipse/jgit/transport/UploadPack$$ExternalSyntheticLambda22;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Function;


# instance fields
.field public final synthetic f$0:Lorg/eclipse/jgit/revwalk/ObjectWalk;


# direct methods
.method public synthetic constructor <init>(Lorg/eclipse/jgit/revwalk/ObjectWalk;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/eclipse/jgit/transport/UploadPack$$ExternalSyntheticLambda22;->f$0:Lorg/eclipse/jgit/revwalk/ObjectWalk;

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    iget-object v0, p0, Lorg/eclipse/jgit/transport/UploadPack$$ExternalSyntheticLambda22;->f$0:Lorg/eclipse/jgit/revwalk/ObjectWalk;

    check-cast p1, Lorg/eclipse/jgit/lib/ObjectId;

    invoke-static {v0, p1}, Lorg/eclipse/jgit/transport/UploadPack;->lambda$16(Lorg/eclipse/jgit/revwalk/ObjectWalk;Lorg/eclipse/jgit/lib/ObjectId;)Lorg/eclipse/jgit/revwalk/RevObject;

    move-result-object p1

    return-object p1
.end method

###### Class org.eclipse.jgit.transport.UploadPack$$ExternalSyntheticLambda3 (org.eclipse.jgit.transport.UploadPack$$ExternalSyntheticLambda3)
.class public final synthetic Lorg/eclipse/jgit/transport/UploadPack$$ExternalSyntheticLambda3;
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

    check-cast p1, Lorg/eclipse/jgit/revwalk/RevCommit;

    invoke-static {p1}, Lorg/eclipse/jgit/transport/UploadPack;->$r8$lambda$uRcxAunDRzHn9zp3qcdHQYB6XNA(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

###### Class org.eclipse.jgit.transport.UploadPack$$ExternalSyntheticLambda4 (org.eclipse.jgit.transport.UploadPack$$ExternalSyntheticLambda4)
.class public final synthetic Lorg/eclipse/jgit/transport/UploadPack$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/BinaryOperator;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    check-cast p1, Lorg/eclipse/jgit/lib/Ref;

    check-cast p2, Lorg/eclipse/jgit/lib/Ref;

    invoke-static {p1, p2}, Lorg/eclipse/jgit/transport/UploadPack;->lambda$1(Lorg/eclipse/jgit/lib/Ref;Lorg/eclipse/jgit/lib/Ref;)Lorg/eclipse/jgit/lib/Ref;

    move-result-object p1

    return-object p1
.end method

###### Class org.eclipse.jgit.transport.UploadPack$$ExternalSyntheticLambda5 (org.eclipse.jgit.transport.UploadPack$$ExternalSyntheticLambda5)
.class public final synthetic Lorg/eclipse/jgit/transport/UploadPack$$ExternalSyntheticLambda5;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Predicate;


# instance fields
.field public final synthetic f$0:Ljava/util/Collection;


# direct methods
.method public synthetic constructor <init>(Ljava/util/Collection;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/eclipse/jgit/transport/UploadPack$$ExternalSyntheticLambda5;->f$0:Ljava/util/Collection;

    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .registers 3

    iget-object v0, p0, Lorg/eclipse/jgit/transport/UploadPack$$ExternalSyntheticLambda5;->f$0:Ljava/util/Collection;

    check-cast p1, Lorg/eclipse/jgit/lib/Ref;

    invoke-static {v0, p1}, Lorg/eclipse/jgit/transport/UploadPack;->lambda$2(Ljava/util/Collection;Lorg/eclipse/jgit/lib/Ref;)Z

    move-result p1

    return p1
.end method

###### Class org.eclipse.jgit.transport.UploadPack$$ExternalSyntheticLambda6 (org.eclipse.jgit.transport.UploadPack$$ExternalSyntheticLambda6)
.class public final synthetic Lorg/eclipse/jgit/transport/UploadPack$$ExternalSyntheticLambda6;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/BinaryOperator;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    check-cast p1, Lorg/eclipse/jgit/lib/Ref;

    check-cast p2, Lorg/eclipse/jgit/lib/Ref;

    invoke-static {p1, p2}, Lorg/eclipse/jgit/transport/UploadPack;->lambda$4(Lorg/eclipse/jgit/lib/Ref;Lorg/eclipse/jgit/lib/Ref;)Lorg/eclipse/jgit/lib/Ref;

    move-result-object p1

    return-object p1
.end method

###### Class org.eclipse.jgit.transport.UploadPack$$ExternalSyntheticLambda7 (org.eclipse.jgit.transport.UploadPack$$ExternalSyntheticLambda7)
.class public final synthetic Lorg/eclipse/jgit/transport/UploadPack$$ExternalSyntheticLambda7;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lorg/eclipse/jgit/transport/UploadPack$IOConsumer;


# instance fields
.field public final synthetic f$0:Lorg/eclipse/jgit/transport/PacketLineOut;


# direct methods
.method public synthetic constructor <init>(Lorg/eclipse/jgit/transport/PacketLineOut;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/eclipse/jgit/transport/UploadPack$$ExternalSyntheticLambda7;->f$0:Lorg/eclipse/jgit/transport/PacketLineOut;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .registers 3

    iget-object v0, p0, Lorg/eclipse/jgit/transport/UploadPack$$ExternalSyntheticLambda7;->f$0:Lorg/eclipse/jgit/transport/PacketLineOut;

    check-cast p1, Lorg/eclipse/jgit/lib/ObjectId;

    invoke-static {v0, p1}, Lorg/eclipse/jgit/transport/UploadPack;->lambda$8(Lorg/eclipse/jgit/transport/PacketLineOut;Lorg/eclipse/jgit/lib/ObjectId;)V

    return-void
.end method

###### Class org.eclipse.jgit.transport.UploadPack$$ExternalSyntheticLambda8 (org.eclipse.jgit.transport.UploadPack$$ExternalSyntheticLambda8)
.class public final synthetic Lorg/eclipse/jgit/transport/UploadPack$$ExternalSyntheticLambda8;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lorg/eclipse/jgit/transport/UploadPack$IOConsumer;


# instance fields
.field public final synthetic f$0:Lorg/eclipse/jgit/transport/PacketLineOut;

.field public final synthetic f$1:Ljava/util/List;


# direct methods
.method public synthetic constructor <init>(Lorg/eclipse/jgit/transport/PacketLineOut;Ljava/util/List;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/eclipse/jgit/transport/UploadPack$$ExternalSyntheticLambda8;->f$0:Lorg/eclipse/jgit/transport/PacketLineOut;

    iput-object p2, p0, Lorg/eclipse/jgit/transport/UploadPack$$ExternalSyntheticLambda8;->f$1:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .registers 4

    iget-object v0, p0, Lorg/eclipse/jgit/transport/UploadPack$$ExternalSyntheticLambda8;->f$0:Lorg/eclipse/jgit/transport/PacketLineOut;

    iget-object v1, p0, Lorg/eclipse/jgit/transport/UploadPack$$ExternalSyntheticLambda8;->f$1:Ljava/util/List;

    check-cast p1, Lorg/eclipse/jgit/lib/ObjectId;

    invoke-static {v0, v1, p1}, Lorg/eclipse/jgit/transport/UploadPack;->lambda$9(Lorg/eclipse/jgit/transport/PacketLineOut;Ljava/util/List;Lorg/eclipse/jgit/lib/ObjectId;)V

    return-void
.end method

###### Class org.eclipse.jgit.transport.UploadPack$$ExternalSyntheticLambda9 (org.eclipse.jgit.transport.UploadPack$$ExternalSyntheticLambda9)
.class public final synthetic Lorg/eclipse/jgit/transport/UploadPack$$ExternalSyntheticLambda9;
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

    check-cast p1, Lorg/eclipse/jgit/lib/Ref;

    invoke-static {p1}, Lorg/eclipse/jgit/transport/UploadPack;->lambda$21(Lorg/eclipse/jgit/lib/Ref;)Z

    move-result p1

    return p1
.end method
