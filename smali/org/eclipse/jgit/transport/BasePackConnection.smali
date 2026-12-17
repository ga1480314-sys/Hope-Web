###### Class org.eclipse.jgit.transport.BasePackConnection (org.eclipse.jgit.transport.BasePackConnection)
.class abstract Lorg/eclipse/jgit/transport/BasePackConnection;
.super Lorg/eclipse/jgit/transport/BaseConnection;
.source "BasePackConnection.java"


# static fields
.field protected static final CAPABILITY_SYMREF_PREFIX:Ljava/lang/String; = "symref="


# instance fields
.field protected final additionalHaves:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lorg/eclipse/jgit/lib/ObjectId;",
            ">;"
        }
    .end annotation
.end field

.field protected in:Ljava/io/InputStream;

.field protected final local:Lorg/eclipse/jgit/lib/Repository;

.field private myTimer:Lorg/eclipse/jgit/util/io/InterruptTimer;

.field protected out:Ljava/io/OutputStream;

.field protected outNeedsEnd:Z

.field protected pckIn:Lorg/eclipse/jgit/transport/PacketLineIn;

.field protected pckOut:Lorg/eclipse/jgit/transport/PacketLineOut;

.field private protocol:Lorg/eclipse/jgit/transport/TransferConfig$ProtocolVersion;

.field private final remoteCapabilities:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field protected statelessRPC:Z

.field protected timeoutIn:Lorg/eclipse/jgit/util/io/TimeoutInputStream;

.field protected timeoutOut:Lorg/eclipse/jgit/util/io/TimeoutOutputStream;

.field protected final transport:Lorg/eclipse/jgit/transport/Transport;

.field protected final uri:Lorg/eclipse/jgit/transport/URIish;


# direct methods
.method public static synthetic $r8$lambda$RUgTMKBFSM5JmQYe-scT_4CThWo(Ljava/lang/Object;)Z
    .registers 1

    invoke-static {p0}, Ljava/util/Objects;->nonNull(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method constructor <init>(Lorg/eclipse/jgit/transport/PackTransport;)V
    .registers 3

    .line 113
    invoke-direct {p0}, Lorg/eclipse/jgit/transport/BaseConnection;-><init>()V

    .line 106
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lorg/eclipse/jgit/transport/BasePackConnection;->remoteCapabilities:Ljava/util/Map;

    .line 109
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lorg/eclipse/jgit/transport/BasePackConnection;->additionalHaves:Ljava/util/Set;

    .line 111
    sget-object v0, Lorg/eclipse/jgit/transport/TransferConfig$ProtocolVersion;->V0:Lorg/eclipse/jgit/transport/TransferConfig$ProtocolVersion;

    iput-object v0, p0, Lorg/eclipse/jgit/transport/BasePackConnection;->protocol:Lorg/eclipse/jgit/transport/TransferConfig$ProtocolVersion;

    .line 114
    check-cast p1, Lorg/eclipse/jgit/transport/Transport;

    iput-object p1, p0, Lorg/eclipse/jgit/transport/BasePackConnection;->transport:Lorg/eclipse/jgit/transport/Transport;

    .line 115
    iget-object v0, p1, Lorg/eclipse/jgit/transport/Transport;->local:Lorg/eclipse/jgit/lib/Repository;

    iput-object v0, p0, Lorg/eclipse/jgit/transport/BasePackConnection;->local:Lorg/eclipse/jgit/lib/Repository;

    .line 116
    iget-object p1, p1, Lorg/eclipse/jgit/transport/Transport;->uri:Lorg/eclipse/jgit/transport/URIish;

    iput-object p1, p0, Lorg/eclipse/jgit/transport/BasePackConnection;->uri:Lorg/eclipse/jgit/transport/URIish;

    return-void
.end method

.method private addCapability(Ljava/lang/String;)V
    .registers 6

    const-string v0, "="

    const/4 v1, 0x2

    .line 394
    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v0

    .line 395
    array-length v2, v0

    if-ne v2, v1, :cond_15

    .line 396
    iget-object v1, p0, Lorg/eclipse/jgit/transport/BasePackConnection;->remoteCapabilities:Ljava/util/Map;

    const/4 v2, 0x0

    aget-object v2, v0, v2

    const/4 v3, 0x1

    aget-object v0, v0, v3

    invoke-interface {v1, v2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 398
    :cond_15
    iget-object v0, p0, Lorg/eclipse/jgit/transport/BasePackConnection;->remoteCapabilities:Ljava/util/Map;

    const/4 v1, 0x0

    invoke-interface {v0, p1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method private duplicateAdvertisement(Ljava/lang/String;)Lorg/eclipse/jgit/errors/PackProtocolException;
    .registers 7

    .line 638
    new-instance v0, Lorg/eclipse/jgit/errors/PackProtocolException;

    iget-object v1, p0, Lorg/eclipse/jgit/transport/BasePackConnection;->uri:Lorg/eclipse/jgit/transport/URIish;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v2

    iget-object v2, v2, Lorg/eclipse/jgit/internal/JGitText;->duplicateAdvertisementsOf:Ljava/lang/String;

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object p1, v3, v4

    invoke-static {v2, v3}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, v1, p1}, Lorg/eclipse/jgit/errors/PackProtocolException;-><init>(Lorg/eclipse/jgit/transport/URIish;Ljava/lang/String;)V

    return-object v0
.end method

.method private varargs getRefPrefixes(Ljava/util/Collection;[Ljava/lang/String;)Ljava/util/Collection;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "Lorg/eclipse/jgit/transport/RefSpec;",
            ">;[",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Collection<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 350
    invoke-interface {p1}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_10

    if-eqz p2, :cond_b

    .line 351
    array-length v0, p2

    if-nez v0, :cond_10

    .line 352
    :cond_b
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object p1

    return-object p1

    .line 354
    :cond_10
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    if-eqz p2, :cond_2c

    .line 356
    invoke-static {p2}, Ljava/util/Arrays;->stream([Ljava/lang/Object;)Ljava/util/stream/Stream;

    move-result-object p2

    new-instance v1, Lorg/eclipse/jgit/transport/BasePackConnection$$ExternalSyntheticLambda0;

    invoke-direct {v1}, Lorg/eclipse/jgit/transport/BasePackConnection$$ExternalSyntheticLambda0;-><init>()V

    invoke-interface {p2, v1}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object p2

    .line 357
    new-instance v1, Lorg/apache/tools/ant/taskdefs/Sync$MyCopy$$ExternalSyntheticLambda1;

    invoke-direct {v1, v0}, Lorg/apache/tools/ant/taskdefs/Sync$MyCopy$$ExternalSyntheticLambda1;-><init>(Ljava/util/Set;)V

    invoke-interface {p2, v1}, Ljava/util/stream/Stream;->forEach(Ljava/util/function/Consumer;)V

    .line 359
    :cond_2c
    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_30
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-nez p2, :cond_37

    return-object v0

    :cond_37
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lorg/eclipse/jgit/transport/RefSpec;

    .line 363
    invoke-virtual {p2}, Lorg/eclipse/jgit/transport/RefSpec;->getSource()Ljava/lang/String;

    move-result-object v1

    .line 364
    invoke-static {v1}, Lorg/eclipse/jgit/lib/ObjectId;->isId(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_48

    goto :goto_30

    .line 367
    :cond_48
    invoke-virtual {p2}, Lorg/eclipse/jgit/transport/RefSpec;->isWildcard()Z

    move-result p2

    if-eqz p2, :cond_5d

    const/16 p2, 0x2a

    .line 368
    invoke-virtual {v1, p2}, Ljava/lang/String;->indexOf(I)I

    move-result p2

    const/4 v2, 0x0

    invoke-virtual {v1, v2, p2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p2

    invoke-interface {v0, p2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_30

    .line 370
    :cond_5d
    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 371
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v2, "refs/"

    invoke-direct {p2, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-interface {v0, p2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 372
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v2, "refs/heads/"

    invoke-direct {p2, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-interface {v0, p2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 373
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v2, "refs/tags/"

    invoke-direct {p2, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-interface {v0, p2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_30
.end method

.method private invalidRefAdvertisementLine(Ljava/lang/String;)Lorg/eclipse/jgit/errors/PackProtocolException;
    .registers 7

    .line 642
    new-instance v0, Lorg/eclipse/jgit/errors/PackProtocolException;

    iget-object v1, p0, Lorg/eclipse/jgit/transport/BasePackConnection;->uri:Lorg/eclipse/jgit/transport/URIish;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v2

    iget-object v2, v2, Lorg/eclipse/jgit/internal/JGitText;->invalidRefAdvertisementLine:Ljava/lang/String;

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object p1, v3, v4

    invoke-static {v2, v3}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, v1, p1}, Lorg/eclipse/jgit/errors/PackProtocolException;-><init>(Lorg/eclipse/jgit/transport/URIish;Ljava/lang/String;)V

    return-object v0
.end method

.method private varargs lsRefsImpl(Ljava/util/Collection;[Ljava/lang/String;)V
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "Lorg/eclipse/jgit/transport/RefSpec;",
            ">;[",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 312
    iget-object v0, p0, Lorg/eclipse/jgit/transport/BasePackConnection;->pckOut:Lorg/eclipse/jgit/transport/PacketLineOut;

    const-string v1, "command=ls-refs"

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/transport/PacketLineOut;->writeString(Ljava/lang/String;)V

    .line 314
    invoke-static {}, Lorg/eclipse/jgit/transport/UserAgent;->get()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_29

    const-string v1, "agent"

    .line 315
    invoke-virtual {p0, v1}, Lorg/eclipse/jgit/transport/BasePackConnection;->isCapableOf(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_29

    .line 316
    iget-object v1, p0, Lorg/eclipse/jgit/transport/BasePackConnection;->pckOut:Lorg/eclipse/jgit/transport/PacketLineOut;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "agent="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lorg/eclipse/jgit/transport/PacketLineOut;->writeString(Ljava/lang/String;)V

    .line 318
    :cond_29
    iget-object v0, p0, Lorg/eclipse/jgit/transport/BasePackConnection;->pckOut:Lorg/eclipse/jgit/transport/PacketLineOut;

    invoke-virtual {v0}, Lorg/eclipse/jgit/transport/PacketLineOut;->writeDelim()V

    .line 319
    iget-object v0, p0, Lorg/eclipse/jgit/transport/BasePackConnection;->pckOut:Lorg/eclipse/jgit/transport/PacketLineOut;

    const-string v1, "peel"

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/transport/PacketLineOut;->writeString(Ljava/lang/String;)V

    .line 320
    iget-object v0, p0, Lorg/eclipse/jgit/transport/BasePackConnection;->pckOut:Lorg/eclipse/jgit/transport/PacketLineOut;

    const-string v1, "symrefs"

    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/transport/PacketLineOut;->writeString(Ljava/lang/String;)V

    .line 321
    invoke-direct {p0, p1, p2}, Lorg/eclipse/jgit/transport/BasePackConnection;->getRefPrefixes(Ljava/util/Collection;[Ljava/lang/String;)Ljava/util/Collection;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_44
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-nez p2, :cond_a3

    .line 324
    iget-object p1, p0, Lorg/eclipse/jgit/transport/BasePackConnection;->pckOut:Lorg/eclipse/jgit/transport/PacketLineOut;

    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/PacketLineOut;->end()V

    .line 325
    new-instance p1, Ljava/util/LinkedHashMap;

    invoke-direct {p1}, Ljava/util/LinkedHashMap;-><init>()V

    .line 326
    new-instance p2, Ljava/util/LinkedHashMap;

    invoke-direct {p2}, Ljava/util/LinkedHashMap;-><init>()V

    .line 328
    :goto_59
    invoke-direct {p0}, Lorg/eclipse/jgit/transport/BasePackConnection;->readLine()Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_66

    .line 344
    invoke-static {p1, p2}, Lorg/eclipse/jgit/transport/BasePackConnection;->updateWithSymRefs(Ljava/util/Map;Ljava/util/Map;)V

    .line 345
    invoke-virtual {p0, p1}, Lorg/eclipse/jgit/transport/BasePackConnection;->available(Ljava/util/Map;)V

    return-void

    .line 333
    :cond_66
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v2, 0x29

    if-lt v0, v2, :cond_9e

    const/16 v0, 0x28

    invoke-virtual {v1, v0}, Ljava/lang/String;->charAt(I)C

    move-result v3

    const/16 v4, 0x20

    if-ne v3, v4, :cond_9e

    .line 336
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v3

    invoke-virtual {v1, v2, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    const/4 v2, 0x0

    .line 337
    invoke-virtual {v1, v2, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v1, v0}, Lorg/eclipse/jgit/transport/BasePackConnection;->toId(Ljava/lang/String;Ljava/lang/String;)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v2

    const-string v0, ".have"

    .line 338
    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_97

    .line 339
    iget-object v0, p0, Lorg/eclipse/jgit/transport/BasePackConnection;->additionalHaves:Ljava/util/Set;

    invoke-interface {v0, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_59

    :cond_97
    move-object v0, p0

    move-object v4, p1

    move-object v5, p2

    .line 341
    invoke-direct/range {v0 .. v5}, Lorg/eclipse/jgit/transport/BasePackConnection;->processLineV2(Ljava/lang/String;Lorg/eclipse/jgit/lib/ObjectId;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;)V

    goto :goto_59

    .line 334
    :cond_9e
    invoke-direct {p0, v1}, Lorg/eclipse/jgit/transport/BasePackConnection;->invalidRefAdvertisementLine(Ljava/lang/String;)Lorg/eclipse/jgit/errors/PackProtocolException;

    move-result-object p1

    throw p1

    .line 321
    :cond_a3
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    .line 322
    iget-object v0, p0, Lorg/eclipse/jgit/transport/BasePackConnection;->pckOut:Lorg/eclipse/jgit/transport/PacketLineOut;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "ref-prefix "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Lorg/eclipse/jgit/transport/PacketLineOut;->writeString(Ljava/lang/String;)V

    goto :goto_44
.end method

.method private processLineV1(Ljava/lang/String;Lorg/eclipse/jgit/lib/ObjectId;Ljava/util/Map;)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lorg/eclipse/jgit/lib/ObjectId;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/eclipse/jgit/lib/Ref;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-string v0, "^{}"

    .line 414
    invoke-virtual {p1, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_60

    .line 415
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    add-int/lit8 v1, v1, -0x3

    const/4 v2, 0x0

    invoke-virtual {p1, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    .line 416
    invoke-interface {p3, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/eclipse/jgit/lib/Ref;

    if-eqz v1, :cond_46

    .line 421
    invoke-interface {v1}, Lorg/eclipse/jgit/lib/Ref;->getPeeledObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v2

    if-nez v2, :cond_30

    .line 424
    new-instance v0, Lorg/eclipse/jgit/lib/ObjectIdRef$PeeledTag;

    sget-object v2, Lorg/eclipse/jgit/lib/Ref$Storage;->NETWORK:Lorg/eclipse/jgit/lib/Ref$Storage;

    .line 425
    invoke-interface {v1}, Lorg/eclipse/jgit/lib/Ref;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v1

    invoke-direct {v0, v2, p1, v1, p2}, Lorg/eclipse/jgit/lib/ObjectIdRef$PeeledTag;-><init>(Lorg/eclipse/jgit/lib/Ref$Storage;Ljava/lang/String;Lorg/eclipse/jgit/lib/ObjectId;Lorg/eclipse/jgit/lib/ObjectId;)V

    .line 424
    invoke-interface {p3, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_6f

    .line 422
    :cond_30
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lorg/eclipse/jgit/transport/BasePackConnection;->duplicateAdvertisement(Ljava/lang/String;)Lorg/eclipse/jgit/errors/PackProtocolException;

    move-result-object p1

    throw p1

    .line 418
    :cond_46
    new-instance p2, Lorg/eclipse/jgit/errors/PackProtocolException;

    iget-object p3, p0, Lorg/eclipse/jgit/transport/BasePackConnection;->uri:Lorg/eclipse/jgit/transport/URIish;

    .line 419
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->advertisementCameBefore:Ljava/lang/String;

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/Object;

    aput-object p1, v1, v2

    const/4 v2, 0x1

    aput-object p1, v1, v2

    .line 418
    invoke-static {v0, v1}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p3, p1}, Lorg/eclipse/jgit/errors/PackProtocolException;-><init>(Lorg/eclipse/jgit/transport/URIish;Ljava/lang/String;)V

    throw p2

    .line 427
    :cond_60
    new-instance v0, Lorg/eclipse/jgit/lib/ObjectIdRef$PeeledNonTag;

    .line 428
    sget-object v1, Lorg/eclipse/jgit/lib/Ref$Storage;->NETWORK:Lorg/eclipse/jgit/lib/Ref$Storage;

    invoke-direct {v0, v1, p1, p2}, Lorg/eclipse/jgit/lib/ObjectIdRef$PeeledNonTag;-><init>(Lorg/eclipse/jgit/lib/Ref$Storage;Ljava/lang/String;Lorg/eclipse/jgit/lib/ObjectId;)V

    .line 427
    invoke-interface {p3, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lorg/eclipse/jgit/lib/Ref;

    if-nez p2, :cond_70

    :goto_6f
    return-void

    .line 430
    :cond_70
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/transport/BasePackConnection;->duplicateAdvertisement(Ljava/lang/String;)Lorg/eclipse/jgit/errors/PackProtocolException;

    move-result-object p1

    throw p1
.end method

.method private processLineV2(Ljava/lang/String;Lorg/eclipse/jgit/lib/ObjectId;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;)V
    .registers 14
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lorg/eclipse/jgit/lib/ObjectId;",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/eclipse/jgit/lib/Ref;",
            ">;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-string v0, " "

    .line 438
    invoke-virtual {p3, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p3

    const/4 v0, 0x0

    .line 439
    aget-object v1, p3, v0

    const/4 v2, 0x0

    const/4 v3, 0x1

    move-object v4, v2

    move v5, v3

    .line 443
    :goto_d
    array-length v6, p3

    if-lt v5, v6, :cond_11

    goto :goto_6a

    .line 444
    :cond_11
    aget-object v6, p3, v5

    const-string v7, "symref-target:"

    invoke-virtual {v6, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_3c

    if-nez v2, :cond_26

    .line 449
    aget-object v2, p3, v5

    const/16 v6, 0xe

    .line 450
    invoke-virtual {v2, v6}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    goto :goto_66

    .line 446
    :cond_26
    new-instance p2, Lorg/eclipse/jgit/errors/PackProtocolException;

    iget-object p3, p0, Lorg/eclipse/jgit/transport/BasePackConnection;->uri:Lorg/eclipse/jgit/transport/URIish;

    .line 447
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p4

    iget-object p4, p4, Lorg/eclipse/jgit/internal/JGitText;->duplicateRefAttribute:Ljava/lang/String;

    new-array p5, v3, [Ljava/lang/Object;

    aput-object p1, p5, v0

    .line 446
    invoke-static {p4, p5}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p3, p1}, Lorg/eclipse/jgit/errors/PackProtocolException;-><init>(Lorg/eclipse/jgit/transport/URIish;Ljava/lang/String;)V

    throw p2

    .line 451
    :cond_3c
    aget-object v6, p3, v5

    const-string v7, "peeled:"

    invoke-virtual {v6, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_66

    if-nez v4, :cond_50

    .line 456
    aget-object v4, p3, v5

    const/4 v6, 0x7

    invoke-virtual {v4, v6}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v4

    goto :goto_66

    .line 453
    :cond_50
    new-instance p2, Lorg/eclipse/jgit/errors/PackProtocolException;

    iget-object p3, p0, Lorg/eclipse/jgit/transport/BasePackConnection;->uri:Lorg/eclipse/jgit/transport/URIish;

    .line 454
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p4

    iget-object p4, p4, Lorg/eclipse/jgit/internal/JGitText;->duplicateRefAttribute:Ljava/lang/String;

    new-array p5, v3, [Ljava/lang/Object;

    aput-object p1, p5, v0

    .line 453
    invoke-static {p4, p5}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p3, p1}, Lorg/eclipse/jgit/errors/PackProtocolException;-><init>(Lorg/eclipse/jgit/transport/URIish;Ljava/lang/String;)V

    throw p2

    :cond_66
    :goto_66
    if-eqz v4, :cond_96

    if-eqz v2, :cond_96

    :goto_6a
    if-eqz v4, :cond_78

    .line 464
    new-instance p3, Lorg/eclipse/jgit/lib/ObjectIdRef$PeeledTag;

    sget-object v0, Lorg/eclipse/jgit/lib/Ref$Storage;->NETWORK:Lorg/eclipse/jgit/lib/Ref$Storage;

    .line 465
    invoke-direct {p0, p1, v4}, Lorg/eclipse/jgit/transport/BasePackConnection;->toId(Ljava/lang/String;Ljava/lang/String;)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p1

    .line 464
    invoke-direct {p3, v0, v1, p2, p1}, Lorg/eclipse/jgit/lib/ObjectIdRef$PeeledTag;-><init>(Lorg/eclipse/jgit/lib/Ref$Storage;Ljava/lang/String;Lorg/eclipse/jgit/lib/ObjectId;Lorg/eclipse/jgit/lib/ObjectId;)V

    goto :goto_7f

    .line 467
    :cond_78
    new-instance p3, Lorg/eclipse/jgit/lib/ObjectIdRef$PeeledNonTag;

    sget-object p1, Lorg/eclipse/jgit/lib/Ref$Storage;->NETWORK:Lorg/eclipse/jgit/lib/Ref$Storage;

    invoke-direct {p3, p1, v1, p2}, Lorg/eclipse/jgit/lib/ObjectIdRef$PeeledNonTag;-><init>(Lorg/eclipse/jgit/lib/Ref$Storage;Ljava/lang/String;Lorg/eclipse/jgit/lib/ObjectId;)V

    .line 469
    :goto_7f
    invoke-interface {p4, v1, p3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/eclipse/jgit/lib/Ref;

    if-nez p1, :cond_91

    .line 473
    invoke-static {v2}, Lorg/eclipse/jgit/util/StringUtils;->isEmptyOrNull(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_90

    .line 474
    invoke-interface {p5, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_90
    return-void

    .line 471
    :cond_91
    invoke-direct {p0, v1}, Lorg/eclipse/jgit/transport/BasePackConnection;->duplicateAdvertisement(Ljava/lang/String;)Lorg/eclipse/jgit/errors/PackProtocolException;

    move-result-object p1

    throw p1

    :cond_96
    add-int/lit8 v5, v5, 0x1

    goto/16 :goto_d
.end method

.method private readAdvertisedRefsImpl()Z
    .registers 14
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 203
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    .line 204
    new-instance v1, Ljava/util/LinkedHashMap;

    invoke-direct {v1}, Ljava/util/LinkedHashMap;-><init>()V

    const/4 v2, 0x1

    move v3, v2

    :goto_c
    const/4 v4, 0x0

    if-eqz v3, :cond_93

    .line 211
    :try_start_f
    invoke-direct {p0}, Lorg/eclipse/jgit/transport/BasePackConnection;->readLine()Ljava/lang/String;

    move-result-object v5
    :try_end_13
    .catch Ljava/io/EOFException; {:try_start_f .. :try_end_13} :catch_8d

    if-eqz v5, :cond_28

    const-string v6, "version 1"

    .line 215
    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_28

    .line 218
    sget-object v5, Lorg/eclipse/jgit/transport/TransferConfig$ProtocolVersion;->V0:Lorg/eclipse/jgit/transport/TransferConfig$ProtocolVersion;

    invoke-virtual {p0, v5}, Lorg/eclipse/jgit/transport/BasePackConnection;->setProtocolVersion(Lorg/eclipse/jgit/transport/TransferConfig$ProtocolVersion;)V

    .line 220
    invoke-direct {p0}, Lorg/eclipse/jgit/transport/BasePackConnection;->readLine()Ljava/lang/String;

    move-result-object v5

    move v6, v2

    goto :goto_29

    :cond_28
    move v6, v4

    :goto_29
    if-nez v5, :cond_2d

    goto/16 :goto_99

    .line 225
    :cond_2d
    invoke-virtual {v5, v4}, Ljava/lang/String;->indexOf(I)I

    move-result v7

    if-ltz v7, :cond_74

    add-int/lit8 v6, v7, 0x1

    .line 229
    invoke-virtual {v5, v6}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v6

    const-string v8, " "

    .line 230
    invoke-virtual {v6, v8}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v8

    array-length v9, v8

    move v6, v4

    :goto_41
    if-lt v6, v9, :cond_4d

    .line 243
    invoke-virtual {v5, v4, v7}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v5

    .line 244
    sget-object v6, Lorg/eclipse/jgit/transport/TransferConfig$ProtocolVersion;->V0:Lorg/eclipse/jgit/transport/TransferConfig$ProtocolVersion;

    invoke-virtual {p0, v6}, Lorg/eclipse/jgit/transport/BasePackConnection;->setProtocolVersion(Lorg/eclipse/jgit/transport/TransferConfig$ProtocolVersion;)V

    goto :goto_a0

    .line 230
    :cond_4d
    aget-object v10, v8, v6

    const-string v11, "symref="

    .line 231
    invoke-virtual {v10, v11}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v11

    if-eqz v11, :cond_6e

    const/4 v11, 0x7

    .line 233
    invoke-virtual {v10, v11}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v10

    const-string v11, ":"

    const/4 v12, 0x2

    .line 235
    invoke-virtual {v10, v11, v12}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v10

    .line 236
    array-length v11, v10

    if-ne v11, v12, :cond_71

    .line 237
    aget-object v11, v10, v4

    aget-object v10, v10, v2

    invoke-interface {v1, v11, v10}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_71

    .line 240
    :cond_6e
    invoke-direct {p0, v10}, Lorg/eclipse/jgit/transport/BasePackConnection;->addCapability(Ljava/lang/String;)V

    :cond_71
    :goto_71
    add-int/lit8 v6, v6, 0x1

    goto :goto_41

    :cond_74
    if-nez v6, :cond_87

    const-string v6, "version 2"

    .line 245
    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_87

    .line 248
    sget-object v0, Lorg/eclipse/jgit/transport/TransferConfig$ProtocolVersion;->V2:Lorg/eclipse/jgit/transport/TransferConfig$ProtocolVersion;

    invoke-virtual {p0, v0}, Lorg/eclipse/jgit/transport/BasePackConnection;->setProtocolVersion(Lorg/eclipse/jgit/transport/TransferConfig$ProtocolVersion;)V

    .line 249
    invoke-direct {p0}, Lorg/eclipse/jgit/transport/BasePackConnection;->readCapabilitiesV2()V

    return v4

    .line 254
    :cond_87
    sget-object v6, Lorg/eclipse/jgit/transport/TransferConfig$ProtocolVersion;->V0:Lorg/eclipse/jgit/transport/TransferConfig$ProtocolVersion;

    invoke-virtual {p0, v6}, Lorg/eclipse/jgit/transport/BasePackConnection;->setProtocolVersion(Lorg/eclipse/jgit/transport/TransferConfig$ProtocolVersion;)V

    goto :goto_a0

    :catch_8d
    move-exception v0

    .line 213
    invoke-virtual {p0, v0}, Lorg/eclipse/jgit/transport/BasePackConnection;->noRepository(Ljava/lang/Throwable;)Lorg/eclipse/jgit/errors/TransportException;

    move-result-object v0

    throw v0

    .line 257
    :cond_93
    invoke-direct {p0}, Lorg/eclipse/jgit/transport/BasePackConnection;->readLine()Ljava/lang/String;

    move-result-object v5

    if-nez v5, :cond_a0

    .line 281
    :goto_99
    invoke-static {v0, v1}, Lorg/eclipse/jgit/transport/BasePackConnection;->updateWithSymRefs(Ljava/util/Map;Ljava/util/Map;)V

    .line 282
    invoke-virtual {p0, v0}, Lorg/eclipse/jgit/transport/BasePackConnection;->available(Ljava/util/Map;)V

    return v2

    .line 264
    :cond_a0
    :goto_a0
    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v6

    const/16 v7, 0x29

    if-lt v6, v7, :cond_e1

    const/16 v6, 0x28

    invoke-virtual {v5, v6}, Ljava/lang/String;->charAt(I)C

    move-result v8

    const/16 v9, 0x20

    if-ne v8, v9, :cond_e1

    .line 267
    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v8

    invoke-virtual {v5, v7, v8}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v7

    if-eqz v3, :cond_c5

    const-string v3, "capabilities^{}"

    .line 268
    invoke-virtual {v7, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_c5

    goto :goto_de

    .line 274
    :cond_c5
    invoke-virtual {v5, v4, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v5, v3}, Lorg/eclipse/jgit/transport/BasePackConnection;->toId(Ljava/lang/String;Ljava/lang/String;)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v3

    const-string v5, ".have"

    .line 275
    invoke-virtual {v7, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_db

    .line 276
    iget-object v5, p0, Lorg/eclipse/jgit/transport/BasePackConnection;->additionalHaves:Ljava/util/Set;

    invoke-interface {v5, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_de

    .line 278
    :cond_db
    invoke-direct {p0, v7, v3, v0}, Lorg/eclipse/jgit/transport/BasePackConnection;->processLineV1(Ljava/lang/String;Lorg/eclipse/jgit/lib/ObjectId;Ljava/util/Map;)V

    :goto_de
    move v3, v4

    goto/16 :goto_c

    .line 265
    :cond_e1
    invoke-direct {p0, v5}, Lorg/eclipse/jgit/transport/BasePackConnection;->invalidRefAdvertisementLine(Ljava/lang/String;)Lorg/eclipse/jgit/errors/PackProtocolException;

    move-result-object v0

    throw v0
.end method

.method private readCapabilitiesV2()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 385
    :goto_0
    invoke-direct {p0}, Lorg/eclipse/jgit/transport/BasePackConnection;->readLine()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_7

    return-void

    .line 389
    :cond_7
    invoke-direct {p0, v0}, Lorg/eclipse/jgit/transport/BasePackConnection;->addCapability(Ljava/lang/String;)V

    goto :goto_0
.end method

.method private readLine()Ljava/lang/String;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 190
    iget-object v0, p0, Lorg/eclipse/jgit/transport/BasePackConnection;->pckIn:Lorg/eclipse/jgit/transport/PacketLineIn;

    invoke-virtual {v0}, Lorg/eclipse/jgit/transport/PacketLineIn;->readString()Ljava/lang/String;

    move-result-object v0

    .line 191
    invoke-static {v0}, Lorg/eclipse/jgit/transport/PacketLineIn;->isEnd(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_e

    const/4 v0, 0x0

    return-object v0

    :cond_e
    const-string v1, "ERR "

    .line 194
    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_17

    return-object v0

    .line 197
    :cond_17
    new-instance v1, Lorg/eclipse/jgit/errors/RemoteRepositoryException;

    iget-object v2, p0, Lorg/eclipse/jgit/transport/BasePackConnection;->uri:Lorg/eclipse/jgit/transport/URIish;

    const/4 v3, 0x4

    invoke-virtual {v0, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v2, v0}, Lorg/eclipse/jgit/errors/RemoteRepositoryException;-><init>(Lorg/eclipse/jgit/transport/URIish;Ljava/lang/String;)V

    throw v1
.end method

.method private toId(Ljava/lang/String;Ljava/lang/String;)Lorg/eclipse/jgit/lib/ObjectId;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/PackProtocolException;
        }
    .end annotation

    .line 404
    :try_start_0
    invoke-static {p2}, Lorg/eclipse/jgit/lib/ObjectId;->fromString(Ljava/lang/String;)Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object p1
    :try_end_4
    .catch Lorg/eclipse/jgit/errors/InvalidObjectIdException; {:try_start_0 .. :try_end_4} :catch_5

    return-object p1

    :catch_5
    move-exception p2

    .line 406
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/transport/BasePackConnection;->invalidRefAdvertisementLine(Ljava/lang/String;)Lorg/eclipse/jgit/errors/PackProtocolException;

    move-result-object p1

    .line 407
    invoke-virtual {p1, p2}, Lorg/eclipse/jgit/errors/PackProtocolException;->initCause(Ljava/lang/Throwable;)Ljava/lang/Throwable;

    .line 408
    throw p1
.end method

.method static updateWithSymRefs(Ljava/util/Map;Ljava/util/Map;)V
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/eclipse/jgit/lib/Ref;",
            ">;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 528
    invoke-interface {p0}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    const/4 v1, 0x1

    xor-int/2addr v0, v1

    .line 529
    :goto_6
    invoke-interface {p1}, Ljava/util/Map;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_55

    if-nez v0, :cond_f

    goto :goto_55

    .line 531
    :cond_f
    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v2, 0x0

    .line 532
    :cond_18
    :goto_18
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-nez v3, :cond_20

    move v0, v2

    goto :goto_6

    .line 533
    :cond_20
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map$Entry;

    .line 534
    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v4

    invoke-interface {p1, v4}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_18

    .line 535
    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v4

    invoke-interface {p0, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/eclipse/jgit/lib/Ref;

    if-eqz v4, :cond_18

    .line 537
    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    new-instance v5, Lorg/eclipse/jgit/lib/SymbolicRef;

    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-direct {v5, v3, v4}, Lorg/eclipse/jgit/lib/SymbolicRef;-><init>(Ljava/lang/String;Lorg/eclipse/jgit/lib/Ref;)V

    invoke-interface {p0, v2, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 539
    invoke-interface {v0}, Ljava/util/Iterator;->remove()V

    move v2, v1

    goto :goto_18

    :cond_55
    :goto_55
    const-string v0, "HEAD"

    .line 547
    invoke-interface {p1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    if-eqz v1, :cond_86

    .line 548
    invoke-interface {p0, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_86

    .line 549
    invoke-interface {p0, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/eclipse/jgit/lib/Ref;

    if-eqz v2, :cond_86

    .line 551
    invoke-interface {v2}, Lorg/eclipse/jgit/lib/Ref;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v2

    .line 552
    new-instance v3, Lorg/eclipse/jgit/lib/ObjectIdRef$PeeledNonTag;

    sget-object v4, Lorg/eclipse/jgit/lib/Ref$Storage;->NETWORK:Lorg/eclipse/jgit/lib/Ref$Storage;

    invoke-direct {v3, v4, v1, v2}, Lorg/eclipse/jgit/lib/ObjectIdRef$PeeledNonTag;-><init>(Lorg/eclipse/jgit/lib/Ref$Storage;Ljava/lang/String;Lorg/eclipse/jgit/lib/ObjectId;)V

    .line 554
    invoke-interface {p0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 555
    new-instance v1, Lorg/eclipse/jgit/lib/SymbolicRef;

    invoke-direct {v1, v0, v3}, Lorg/eclipse/jgit/lib/SymbolicRef;-><init>(Ljava/lang/String;Lorg/eclipse/jgit/lib/Ref;)V

    .line 556
    invoke-interface {p0, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 557
    invoke-interface {p1, v0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_86
    return-void
.end method


# virtual methods
.method protected addUserAgentCapability(Ljava/lang/StringBuilder;)V
    .registers 5

    .line 624
    invoke-static {}, Lorg/eclipse/jgit/transport/UserAgent;->get()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_23

    .line 625
    iget-object v1, p0, Lorg/eclipse/jgit/transport/BasePackConnection;->remoteCapabilities:Ljava/util/Map;

    const-string v2, "agent"

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_23

    const/16 v1, 0x20

    .line 626
    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const/16 v1, 0x3d

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_23
    return-void
.end method

.method public close()V
    .registers 3

    .line 648
    iget-object v0, p0, Lorg/eclipse/jgit/transport/BasePackConnection;->out:Ljava/io/OutputStream;

    const/4 v1, 0x0

    if-eqz v0, :cond_21

    .line 650
    :try_start_5
    iget-boolean v0, p0, Lorg/eclipse/jgit/transport/BasePackConnection;->outNeedsEnd:Z

    if-eqz v0, :cond_11

    const/4 v0, 0x0

    .line 651
    iput-boolean v0, p0, Lorg/eclipse/jgit/transport/BasePackConnection;->outNeedsEnd:Z

    .line 652
    iget-object v0, p0, Lorg/eclipse/jgit/transport/BasePackConnection;->pckOut:Lorg/eclipse/jgit/transport/PacketLineOut;

    invoke-virtual {v0}, Lorg/eclipse/jgit/transport/PacketLineOut;->end()V

    .line 654
    :cond_11
    iget-object v0, p0, Lorg/eclipse/jgit/transport/BasePackConnection;->out:Ljava/io/OutputStream;

    invoke-virtual {v0}, Ljava/io/OutputStream;->close()V
    :try_end_16
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_16} :catch_1d
    .catchall {:try_start_5 .. :try_end_16} :catchall_17

    goto :goto_1d

    :catchall_17
    move-exception v0

    .line 658
    iput-object v1, p0, Lorg/eclipse/jgit/transport/BasePackConnection;->out:Ljava/io/OutputStream;

    .line 659
    iput-object v1, p0, Lorg/eclipse/jgit/transport/BasePackConnection;->pckOut:Lorg/eclipse/jgit/transport/PacketLineOut;

    .line 660
    throw v0

    .line 658
    :catch_1d
    :goto_1d
    iput-object v1, p0, Lorg/eclipse/jgit/transport/BasePackConnection;->out:Ljava/io/OutputStream;

    .line 659
    iput-object v1, p0, Lorg/eclipse/jgit/transport/BasePackConnection;->pckOut:Lorg/eclipse/jgit/transport/PacketLineOut;

    .line 663
    :cond_21
    iget-object v0, p0, Lorg/eclipse/jgit/transport/BasePackConnection;->in:Ljava/io/InputStream;

    if-eqz v0, :cond_33

    .line 665
    :try_start_25
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_28
    .catch Ljava/io/IOException; {:try_start_25 .. :try_end_28} :catch_2f
    .catchall {:try_start_25 .. :try_end_28} :catchall_29

    goto :goto_2f

    :catchall_29
    move-exception v0

    .line 669
    iput-object v1, p0, Lorg/eclipse/jgit/transport/BasePackConnection;->in:Ljava/io/InputStream;

    .line 670
    iput-object v1, p0, Lorg/eclipse/jgit/transport/BasePackConnection;->pckIn:Lorg/eclipse/jgit/transport/PacketLineIn;

    .line 671
    throw v0

    .line 669
    :catch_2f
    :goto_2f
    iput-object v1, p0, Lorg/eclipse/jgit/transport/BasePackConnection;->in:Ljava/io/InputStream;

    .line 670
    iput-object v1, p0, Lorg/eclipse/jgit/transport/BasePackConnection;->pckIn:Lorg/eclipse/jgit/transport/PacketLineIn;

    .line 674
    :cond_33
    iget-object v0, p0, Lorg/eclipse/jgit/transport/BasePackConnection;->myTimer:Lorg/eclipse/jgit/util/io/InterruptTimer;

    if-eqz v0, :cond_49

    .line 676
    :try_start_37
    invoke-virtual {v0}, Lorg/eclipse/jgit/util/io/InterruptTimer;->terminate()V
    :try_end_3a
    .catchall {:try_start_37 .. :try_end_3a} :catchall_41

    .line 678
    iput-object v1, p0, Lorg/eclipse/jgit/transport/BasePackConnection;->myTimer:Lorg/eclipse/jgit/util/io/InterruptTimer;

    .line 679
    iput-object v1, p0, Lorg/eclipse/jgit/transport/BasePackConnection;->timeoutIn:Lorg/eclipse/jgit/util/io/TimeoutInputStream;

    .line 680
    iput-object v1, p0, Lorg/eclipse/jgit/transport/BasePackConnection;->timeoutOut:Lorg/eclipse/jgit/util/io/TimeoutOutputStream;

    goto :goto_49

    :catchall_41
    move-exception v0

    .line 678
    iput-object v1, p0, Lorg/eclipse/jgit/transport/BasePackConnection;->myTimer:Lorg/eclipse/jgit/util/io/InterruptTimer;

    .line 679
    iput-object v1, p0, Lorg/eclipse/jgit/transport/BasePackConnection;->timeoutIn:Lorg/eclipse/jgit/util/io/TimeoutInputStream;

    .line 680
    iput-object v1, p0, Lorg/eclipse/jgit/transport/BasePackConnection;->timeoutOut:Lorg/eclipse/jgit/util/io/TimeoutOutputStream;

    .line 681
    throw v0

    :cond_49
    :goto_49
    return-void
.end method

.method protected endOut()V
    .registers 3

    .line 689
    iget-boolean v0, p0, Lorg/eclipse/jgit/transport/BasePackConnection;->outNeedsEnd:Z

    if-eqz v0, :cond_22

    iget-object v0, p0, Lorg/eclipse/jgit/transport/BasePackConnection;->out:Ljava/io/OutputStream;

    if-eqz v0, :cond_22

    const/4 v0, 0x0

    .line 691
    :try_start_9
    iput-boolean v0, p0, Lorg/eclipse/jgit/transport/BasePackConnection;->outNeedsEnd:Z

    .line 692
    iget-object v0, p0, Lorg/eclipse/jgit/transport/BasePackConnection;->pckOut:Lorg/eclipse/jgit/transport/PacketLineOut;

    invoke-virtual {v0}, Lorg/eclipse/jgit/transport/PacketLineOut;->end()V
    :try_end_10
    .catch Ljava/io/IOException; {:try_start_9 .. :try_end_10} :catch_11

    goto :goto_22

    :catch_11
    const/4 v0, 0x0

    .line 695
    :try_start_12
    iget-object v1, p0, Lorg/eclipse/jgit/transport/BasePackConnection;->out:Ljava/io/OutputStream;

    invoke-virtual {v1}, Ljava/io/OutputStream;->close()V
    :try_end_17
    .catch Ljava/io/IOException; {:try_start_12 .. :try_end_17} :catch_1e
    .catchall {:try_start_12 .. :try_end_17} :catchall_18

    goto :goto_1e

    :catchall_18
    move-exception v1

    .line 699
    iput-object v0, p0, Lorg/eclipse/jgit/transport/BasePackConnection;->out:Ljava/io/OutputStream;

    .line 700
    iput-object v0, p0, Lorg/eclipse/jgit/transport/BasePackConnection;->pckOut:Lorg/eclipse/jgit/transport/PacketLineOut;

    .line 701
    throw v1

    .line 699
    :catch_1e
    :goto_1e
    iput-object v0, p0, Lorg/eclipse/jgit/transport/BasePackConnection;->out:Ljava/io/OutputStream;

    .line 700
    iput-object v0, p0, Lorg/eclipse/jgit/transport/BasePackConnection;->pckOut:Lorg/eclipse/jgit/transport/PacketLineOut;

    :cond_22
    :goto_22
    return-void
.end method

.method protected getCapability(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 614
    iget-object v0, p0, Lorg/eclipse/jgit/transport/BasePackConnection;->remoteCapabilities:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    return-object p1
.end method

.method public getPeerUserAgent()Ljava/lang/String;
    .registers 3

    .line 633
    iget-object v0, p0, Lorg/eclipse/jgit/transport/BasePackConnection;->remoteCapabilities:Ljava/util/Map;

    const-string v1, "agent"

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    if-eqz v0, :cond_d

    goto :goto_11

    .line 634
    :cond_d
    invoke-super {p0}, Lorg/eclipse/jgit/transport/BaseConnection;->getPeerUserAgent()Ljava/lang/String;

    move-result-object v0

    :goto_11
    return-object v0
.end method

.method getProtocolVersion()Lorg/eclipse/jgit/transport/TransferConfig$ProtocolVersion;
    .registers 2

    .line 120
    iget-object v0, p0, Lorg/eclipse/jgit/transport/BasePackConnection;->protocol:Lorg/eclipse/jgit/transport/TransferConfig$ProtocolVersion;

    return-object v0
.end method

.method protected final init(Ljava/io/InputStream;Ljava/io/OutputStream;)V
    .registers 7

    .line 139
    iget-object v0, p0, Lorg/eclipse/jgit/transport/BasePackConnection;->transport:Lorg/eclipse/jgit/transport/Transport;

    invoke-virtual {v0}, Lorg/eclipse/jgit/transport/Transport;->getTimeout()I

    move-result v0

    if-lez v0, :cond_50

    .line 141
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v1

    .line 142
    iget-object v2, p0, Lorg/eclipse/jgit/transport/BasePackConnection;->myTimer:Lorg/eclipse/jgit/util/io/InterruptTimer;

    if-nez v2, :cond_2e

    .line 143
    new-instance v2, Lorg/eclipse/jgit/util/io/InterruptTimer;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/Thread;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v1, "-Timer"

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v2, v1}, Lorg/eclipse/jgit/util/io/InterruptTimer;-><init>(Ljava/lang/String;)V

    iput-object v2, p0, Lorg/eclipse/jgit/transport/BasePackConnection;->myTimer:Lorg/eclipse/jgit/util/io/InterruptTimer;

    .line 145
    :cond_2e
    new-instance v1, Lorg/eclipse/jgit/util/io/TimeoutInputStream;

    iget-object v2, p0, Lorg/eclipse/jgit/transport/BasePackConnection;->myTimer:Lorg/eclipse/jgit/util/io/InterruptTimer;

    invoke-direct {v1, p1, v2}, Lorg/eclipse/jgit/util/io/TimeoutInputStream;-><init>(Ljava/io/InputStream;Lorg/eclipse/jgit/util/io/InterruptTimer;)V

    iput-object v1, p0, Lorg/eclipse/jgit/transport/BasePackConnection;->timeoutIn:Lorg/eclipse/jgit/util/io/TimeoutInputStream;

    .line 146
    new-instance p1, Lorg/eclipse/jgit/util/io/TimeoutOutputStream;

    iget-object v1, p0, Lorg/eclipse/jgit/transport/BasePackConnection;->myTimer:Lorg/eclipse/jgit/util/io/InterruptTimer;

    invoke-direct {p1, p2, v1}, Lorg/eclipse/jgit/util/io/TimeoutOutputStream;-><init>(Ljava/io/OutputStream;Lorg/eclipse/jgit/util/io/InterruptTimer;)V

    iput-object p1, p0, Lorg/eclipse/jgit/transport/BasePackConnection;->timeoutOut:Lorg/eclipse/jgit/util/io/TimeoutOutputStream;

    .line 147
    iget-object p1, p0, Lorg/eclipse/jgit/transport/BasePackConnection;->timeoutIn:Lorg/eclipse/jgit/util/io/TimeoutInputStream;

    mul-int/lit16 v0, v0, 0x3e8

    invoke-virtual {p1, v0}, Lorg/eclipse/jgit/util/io/TimeoutInputStream;->setTimeout(I)V

    .line 148
    iget-object p1, p0, Lorg/eclipse/jgit/transport/BasePackConnection;->timeoutOut:Lorg/eclipse/jgit/util/io/TimeoutOutputStream;

    invoke-virtual {p1, v0}, Lorg/eclipse/jgit/util/io/TimeoutOutputStream;->setTimeout(I)V

    .line 149
    iget-object p1, p0, Lorg/eclipse/jgit/transport/BasePackConnection;->timeoutIn:Lorg/eclipse/jgit/util/io/TimeoutInputStream;

    .line 150
    iget-object p2, p0, Lorg/eclipse/jgit/transport/BasePackConnection;->timeoutOut:Lorg/eclipse/jgit/util/io/TimeoutOutputStream;

    .line 153
    :cond_50
    iput-object p1, p0, Lorg/eclipse/jgit/transport/BasePackConnection;->in:Ljava/io/InputStream;

    .line 154
    iput-object p2, p0, Lorg/eclipse/jgit/transport/BasePackConnection;->out:Ljava/io/OutputStream;

    .line 156
    new-instance p1, Lorg/eclipse/jgit/transport/PacketLineIn;

    iget-object p2, p0, Lorg/eclipse/jgit/transport/BasePackConnection;->in:Ljava/io/InputStream;

    invoke-direct {p1, p2}, Lorg/eclipse/jgit/transport/PacketLineIn;-><init>(Ljava/io/InputStream;)V

    iput-object p1, p0, Lorg/eclipse/jgit/transport/BasePackConnection;->pckIn:Lorg/eclipse/jgit/transport/PacketLineIn;

    .line 157
    new-instance p1, Lorg/eclipse/jgit/transport/PacketLineOut;

    iget-object p2, p0, Lorg/eclipse/jgit/transport/BasePackConnection;->out:Ljava/io/OutputStream;

    invoke-direct {p1, p2}, Lorg/eclipse/jgit/transport/PacketLineOut;-><init>(Ljava/io/OutputStream;)V

    iput-object p1, p0, Lorg/eclipse/jgit/transport/BasePackConnection;->pckOut:Lorg/eclipse/jgit/transport/PacketLineOut;

    const/4 p1, 0x1

    .line 158
    iput-boolean p1, p0, Lorg/eclipse/jgit/transport/BasePackConnection;->outNeedsEnd:Z

    return-void
.end method

.method protected isCapableOf(Ljava/lang/String;)Z
    .registers 3

    .line 586
    iget-object v0, p0, Lorg/eclipse/jgit/transport/BasePackConnection;->remoteCapabilities:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method protected varargs lsRefs(Ljava/util/Collection;[Ljava/lang/String;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "Lorg/eclipse/jgit/transport/RefSpec;",
            ">;[",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/TransportException;
        }
    .end annotation

    .line 300
    :try_start_0
    invoke-direct {p0, p1, p2}, Lorg/eclipse/jgit/transport/BasePackConnection;->lsRefsImpl(Ljava/util/Collection;[Ljava/lang/String;)V
    :try_end_3
    .catch Lorg/eclipse/jgit/errors/TransportException; {:try_start_0 .. :try_end_3} :catch_14
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_3} :catch_6
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_3} :catch_4

    return-void

    :catch_4
    move-exception p1

    goto :goto_7

    :catch_6
    move-exception p1

    .line 305
    :goto_7
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/BasePackConnection;->close()V

    .line 306
    new-instance p2, Lorg/eclipse/jgit/errors/TransportException;

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p2, v0, p1}, Lorg/eclipse/jgit/errors/TransportException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p2

    :catch_14
    move-exception p1

    .line 302
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/BasePackConnection;->close()V

    .line 303
    throw p1
.end method

.method protected noRepository(Ljava/lang/Throwable;)Lorg/eclipse/jgit/errors/TransportException;
    .registers 5

    .line 574
    new-instance v0, Lorg/eclipse/jgit/errors/NoRemoteRepositoryException;

    iget-object v1, p0, Lorg/eclipse/jgit/transport/BasePackConnection;->uri:Lorg/eclipse/jgit/transport/URIish;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v2

    iget-object v2, v2, Lorg/eclipse/jgit/internal/JGitText;->notFound:Ljava/lang/String;

    invoke-direct {v0, v1, v2, p1}, Lorg/eclipse/jgit/errors/NoRemoteRepositoryException;-><init>(Lorg/eclipse/jgit/transport/URIish;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-object v0
.end method

.method protected readAdvertisedRefs()Z
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/TransportException;
        }
    .end annotation

    .line 179
    :try_start_0
    invoke-direct {p0}, Lorg/eclipse/jgit/transport/BasePackConnection;->readAdvertisedRefsImpl()Z

    move-result v0
    :try_end_4
    .catch Lorg/eclipse/jgit/errors/TransportException; {:try_start_0 .. :try_end_4} :catch_15
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_4} :catch_7
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_4} :catch_5

    return v0

    :catch_5
    move-exception v0

    goto :goto_8

    :catch_7
    move-exception v0

    .line 184
    :goto_8
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/BasePackConnection;->close()V

    .line 185
    new-instance v1, Lorg/eclipse/jgit/errors/TransportException;

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2, v0}, Lorg/eclipse/jgit/errors/TransportException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1

    :catch_15
    move-exception v0

    .line 181
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/BasePackConnection;->close()V

    .line 182
    throw v0
.end method

.method setProtocolVersion(Lorg/eclipse/jgit/transport/TransferConfig$ProtocolVersion;)V
    .registers 2

    .line 124
    iput-object p1, p0, Lorg/eclipse/jgit/transport/BasePackConnection;->protocol:Lorg/eclipse/jgit/transport/TransferConfig$ProtocolVersion;

    return-void
.end method

.method protected wantCapability(Ljava/lang/StringBuilder;Ljava/lang/String;)Z
    .registers 4

    .line 599
    invoke-virtual {p0, p2}, Lorg/eclipse/jgit/transport/BasePackConnection;->isCapableOf(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_8

    const/4 p1, 0x0

    return p1

    :cond_8
    const/16 v0, 0x20

    .line 601
    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 602
    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 p1, 0x1

    return p1
.end method

###### Class org.eclipse.jgit.transport.BasePackConnection$$ExternalSyntheticLambda0 (org.eclipse.jgit.transport.BasePackConnection$$ExternalSyntheticLambda0)
.class public final synthetic Lorg/eclipse/jgit/transport/BasePackConnection$$ExternalSyntheticLambda0;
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

    invoke-static {p1}, Lorg/eclipse/jgit/transport/BasePackConnection;->$r8$lambda$RUgTMKBFSM5JmQYe-scT_4CThWo(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method
