###### Class org.eclipse.jgit.transport.BasePackPushConnection (org.eclipse.jgit.transport.BasePackPushConnection)
.class public abstract Lorg/eclipse/jgit/transport/BasePackPushConnection;
.super Lorg/eclipse/jgit/transport/BasePackConnection;
.source "BasePackPushConnection.java"

# interfaces
.implements Lorg/eclipse/jgit/transport/PushConnection;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/transport/BasePackPushConnection$CheckingSideBandOutputStream;
    }
.end annotation


# static fields
.field public static final CAPABILITY_DELETE_REFS:Ljava/lang/String; = "delete-refs"

.field public static final CAPABILITY_OFS_DELTA:Ljava/lang/String; = "ofs-delta"

.field public static final CAPABILITY_PUSH_OPTIONS:Ljava/lang/String; = "push-options"

.field public static final CAPABILITY_REPORT_STATUS:Ljava/lang/String; = "report-status"

.field public static final CAPABILITY_SIDE_BAND_64K:Ljava/lang/String; = "side-band-64k"


# instance fields
.field private final atomic:Z

.field private capableAtomic:Z

.field private capableDeleteRefs:Z

.field private capableOfsDelta:Z

.field private capablePushOptions:Z

.field private capableReport:Z

.field private capableSideBand:Z

.field private packTransferTime:J

.field private pushOptions:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private sentCommand:Z

.field private final thinPack:Z

.field private writePack:Z


# direct methods
.method public constructor <init>(Lorg/eclipse/jgit/transport/PackTransport;)V
    .registers 2

    .line 117
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/transport/BasePackConnection;-><init>(Lorg/eclipse/jgit/transport/PackTransport;)V

    .line 118
    iget-object p1, p0, Lorg/eclipse/jgit/transport/BasePackPushConnection;->transport:Lorg/eclipse/jgit/transport/Transport;

    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/Transport;->isPushThin()Z

    move-result p1

    iput-boolean p1, p0, Lorg/eclipse/jgit/transport/BasePackPushConnection;->thinPack:Z

    .line 119
    iget-object p1, p0, Lorg/eclipse/jgit/transport/BasePackPushConnection;->transport:Lorg/eclipse/jgit/transport/Transport;

    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/Transport;->isPushAtomic()Z

    move-result p1

    iput-boolean p1, p0, Lorg/eclipse/jgit/transport/BasePackPushConnection;->atomic:Z

    .line 120
    iget-object p1, p0, Lorg/eclipse/jgit/transport/BasePackPushConnection;->transport:Lorg/eclipse/jgit/transport/Transport;

    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/Transport;->getPushOptions()Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/transport/BasePackPushConnection;->pushOptions:Ljava/util/List;

    return-void
.end method

.method private enableCapabilities(Lorg/eclipse/jgit/lib/ProgressMonitor;Ljava/io/OutputStream;)Ljava/lang/String;
    .registers 7

    .line 273
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 274
    iget-boolean v1, p0, Lorg/eclipse/jgit/transport/BasePackPushConnection;->atomic:Z

    if-eqz v1, :cond_11

    const-string v1, "atomic"

    .line 275
    invoke-virtual {p0, v0, v1}, Lorg/eclipse/jgit/transport/BasePackPushConnection;->wantCapability(Ljava/lang/StringBuilder;Ljava/lang/String;)Z

    move-result v1

    iput-boolean v1, p0, Lorg/eclipse/jgit/transport/BasePackPushConnection;->capableAtomic:Z

    :cond_11
    const-string v1, "report-status"

    .line 276
    invoke-virtual {p0, v0, v1}, Lorg/eclipse/jgit/transport/BasePackPushConnection;->wantCapability(Ljava/lang/StringBuilder;Ljava/lang/String;)Z

    move-result v1

    iput-boolean v1, p0, Lorg/eclipse/jgit/transport/BasePackPushConnection;->capableReport:Z

    const-string v1, "delete-refs"

    .line 277
    invoke-virtual {p0, v0, v1}, Lorg/eclipse/jgit/transport/BasePackPushConnection;->wantCapability(Ljava/lang/StringBuilder;Ljava/lang/String;)Z

    move-result v1

    iput-boolean v1, p0, Lorg/eclipse/jgit/transport/BasePackPushConnection;->capableDeleteRefs:Z

    const-string v1, "ofs-delta"

    .line 278
    invoke-virtual {p0, v0, v1}, Lorg/eclipse/jgit/transport/BasePackPushConnection;->wantCapability(Ljava/lang/StringBuilder;Ljava/lang/String;)Z

    move-result v1

    iput-boolean v1, p0, Lorg/eclipse/jgit/transport/BasePackPushConnection;->capableOfsDelta:Z

    .line 280
    iget-object v1, p0, Lorg/eclipse/jgit/transport/BasePackPushConnection;->pushOptions:Ljava/util/List;

    if-eqz v1, :cond_35

    const-string v1, "push-options"

    .line 281
    invoke-virtual {p0, v0, v1}, Lorg/eclipse/jgit/transport/BasePackPushConnection;->wantCapability(Ljava/lang/StringBuilder;Ljava/lang/String;)Z

    move-result v1

    iput-boolean v1, p0, Lorg/eclipse/jgit/transport/BasePackPushConnection;->capablePushOptions:Z

    :cond_35
    const-string v1, "side-band-64k"

    .line 284
    invoke-virtual {p0, v0, v1}, Lorg/eclipse/jgit/transport/BasePackPushConnection;->wantCapability(Ljava/lang/StringBuilder;Ljava/lang/String;)Z

    move-result v1

    iput-boolean v1, p0, Lorg/eclipse/jgit/transport/BasePackPushConnection;->capableSideBand:Z

    if-eqz v1, :cond_55

    .line 286
    new-instance v1, Lorg/eclipse/jgit/transport/SideBandInputStream;

    iget-object v2, p0, Lorg/eclipse/jgit/transport/BasePackPushConnection;->in:Ljava/io/InputStream;

    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/BasePackPushConnection;->getMessageWriter()Ljava/io/Writer;

    move-result-object v3

    .line 287
    invoke-direct {v1, v2, p1, v3, p2}, Lorg/eclipse/jgit/transport/SideBandInputStream;-><init>(Ljava/io/InputStream;Lorg/eclipse/jgit/lib/ProgressMonitor;Ljava/io/Writer;Ljava/io/OutputStream;)V

    .line 286
    iput-object v1, p0, Lorg/eclipse/jgit/transport/BasePackPushConnection;->in:Ljava/io/InputStream;

    .line 288
    new-instance p1, Lorg/eclipse/jgit/transport/PacketLineIn;

    iget-object p2, p0, Lorg/eclipse/jgit/transport/BasePackPushConnection;->in:Ljava/io/InputStream;

    invoke-direct {p1, p2}, Lorg/eclipse/jgit/transport/PacketLineIn;-><init>(Ljava/io/InputStream;)V

    iput-object p1, p0, Lorg/eclipse/jgit/transport/BasePackPushConnection;->pckIn:Lorg/eclipse/jgit/transport/PacketLineIn;

    .line 290
    :cond_55
    invoke-virtual {p0, v0}, Lorg/eclipse/jgit/transport/BasePackPushConnection;->addUserAgentCapability(Ljava/lang/StringBuilder;)V

    .line 292
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result p1

    if-lez p1, :cond_62

    const/4 p1, 0x0

    .line 293
    invoke-virtual {v0, p1, p1}, Ljava/lang/StringBuilder;->setCharAt(IC)V

    .line 294
    :cond_62
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private readStatusReport(Ljava/util/Map;)V
    .registers 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/eclipse/jgit/transport/RemoteRefUpdate;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 337
    invoke-direct {p0}, Lorg/eclipse/jgit/transport/BasePackPushConnection;->readStringLongTimeout()Ljava/lang/String;

    move-result-object v0

    const-string v1, "unpack "

    .line 338
    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz v1, :cond_128

    const/4 v1, 0x7

    .line 341
    invoke-virtual {v0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    const-string v1, "error Pack exceeds the limit of"

    .line 342
    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    const/4 v4, 0x6

    if-nez v1, :cond_11c

    const-string v1, "error Object too large"

    .line 345
    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_110

    const-string v1, "ok"

    .line 348
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_fa

    .line 353
    iget-object v0, p0, Lorg/eclipse/jgit/transport/BasePackPushConnection;->pckIn:Lorg/eclipse/jgit/transport/PacketLineIn;

    invoke-virtual {v0}, Lorg/eclipse/jgit/transport/PacketLineIn;->readStrings()Lorg/eclipse/jgit/transport/PacketLineIn$PacketLineInIterator;

    move-result-object v0

    invoke-virtual {v0}, Lorg/eclipse/jgit/transport/PacketLineIn$PacketLineInIterator;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_36
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const/4 v4, 0x2

    if-nez v1, :cond_77

    .line 380
    invoke-interface {p1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_45
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_4c

    return-void

    :cond_4c
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/transport/RemoteRefUpdate;

    .line 381
    invoke-virtual {v0}, Lorg/eclipse/jgit/transport/RemoteRefUpdate;->getStatus()Lorg/eclipse/jgit/transport/RemoteRefUpdate$Status;

    move-result-object v1

    sget-object v5, Lorg/eclipse/jgit/transport/RemoteRefUpdate$Status;->AWAITING_REPORT:Lorg/eclipse/jgit/transport/RemoteRefUpdate$Status;

    if-eq v1, v5, :cond_5b

    goto :goto_45

    .line 382
    :cond_5b
    new-instance p1, Lorg/eclipse/jgit/errors/PackProtocolException;

    .line 383
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->expectedReportForRefNotReceived:Ljava/lang/String;

    new-array v4, v4, [Ljava/lang/Object;

    iget-object v5, p0, Lorg/eclipse/jgit/transport/BasePackPushConnection;->uri:Lorg/eclipse/jgit/transport/URIish;

    aput-object v5, v4, v2

    invoke-virtual {v0}, Lorg/eclipse/jgit/transport/RemoteRefUpdate;->getRemoteName()Ljava/lang/String;

    move-result-object v0

    aput-object v0, v4, v3

    .line 382
    invoke-static {v1, v4}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Lorg/eclipse/jgit/errors/PackProtocolException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 353
    :cond_77
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    const-string v5, "ok "

    .line 356
    invoke-virtual {v1, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    const/4 v6, 0x3

    const/4 v7, -0x1

    if-eqz v5, :cond_8d

    .line 358
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v5

    move v8, v3

    goto :goto_9f

    :cond_8d
    const-string v5, "ng "

    .line 359
    invoke-virtual {v1, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_9d

    const/16 v5, 0x20

    .line 361
    invoke-virtual {v1, v5, v6}, Ljava/lang/String;->indexOf(II)I

    move-result v5

    move v8, v2

    goto :goto_9f

    :cond_9d
    move v8, v2

    move v5, v7

    :goto_9f
    if-eq v5, v7, :cond_e2

    .line 366
    invoke-virtual {v1, v6, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v6

    if-eqz v8, :cond_a9

    const/4 v1, 0x0

    goto :goto_af

    :cond_a9
    add-int/lit8 v5, v5, 0x1

    .line 368
    invoke-virtual {v1, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    .line 370
    :goto_af
    invoke-interface {p1, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lorg/eclipse/jgit/transport/RemoteRefUpdate;

    if-eqz v5, :cond_ca

    if-eqz v8, :cond_c0

    .line 374
    sget-object v1, Lorg/eclipse/jgit/transport/RemoteRefUpdate$Status;->OK:Lorg/eclipse/jgit/transport/RemoteRefUpdate$Status;

    invoke-virtual {v5, v1}, Lorg/eclipse/jgit/transport/RemoteRefUpdate;->setStatus(Lorg/eclipse/jgit/transport/RemoteRefUpdate$Status;)V

    goto/16 :goto_36

    .line 376
    :cond_c0
    sget-object v4, Lorg/eclipse/jgit/transport/RemoteRefUpdate$Status;->REJECTED_OTHER_REASON:Lorg/eclipse/jgit/transport/RemoteRefUpdate$Status;

    invoke-virtual {v5, v4}, Lorg/eclipse/jgit/transport/RemoteRefUpdate;->setStatus(Lorg/eclipse/jgit/transport/RemoteRefUpdate$Status;)V

    .line 377
    invoke-virtual {v5, v1}, Lorg/eclipse/jgit/transport/RemoteRefUpdate;->setMessage(Ljava/lang/String;)V

    goto/16 :goto_36

    .line 372
    :cond_ca
    new-instance p1, Lorg/eclipse/jgit/errors/PackProtocolException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->unexpectedRefReport:Ljava/lang/String;

    new-array v1, v4, [Ljava/lang/Object;

    iget-object v4, p0, Lorg/eclipse/jgit/transport/BasePackPushConnection;->uri:Lorg/eclipse/jgit/transport/URIish;

    aput-object v4, v1, v2

    aput-object v6, v1, v3

    invoke-static {v0, v1}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Lorg/eclipse/jgit/errors/PackProtocolException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 364
    :cond_e2
    new-instance p1, Lorg/eclipse/jgit/errors/PackProtocolException;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->unexpectedReportLine2:Ljava/lang/String;

    new-array v4, v4, [Ljava/lang/Object;

    .line 365
    iget-object v5, p0, Lorg/eclipse/jgit/transport/BasePackPushConnection;->uri:Lorg/eclipse/jgit/transport/URIish;

    aput-object v5, v4, v2

    aput-object v1, v4, v3

    .line 364
    invoke-static {v0, v4}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Lorg/eclipse/jgit/errors/PackProtocolException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 349
    :cond_fa
    new-instance p1, Lorg/eclipse/jgit/errors/TransportException;

    iget-object v1, p0, Lorg/eclipse/jgit/transport/BasePackPushConnection;->uri:Lorg/eclipse/jgit/transport/URIish;

    .line 350
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v4

    iget-object v4, v4, Lorg/eclipse/jgit/internal/JGitText;->errorOccurredDuringUnpackingOnTheRemoteEnd:Ljava/lang/String;

    new-array v3, v3, [Ljava/lang/Object;

    aput-object v0, v3, v2

    .line 349
    invoke-static {v4, v3}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v1, v0}, Lorg/eclipse/jgit/errors/TransportException;-><init>(Lorg/eclipse/jgit/transport/URIish;Ljava/lang/String;)V

    throw p1

    .line 346
    :cond_110
    new-instance p1, Lorg/eclipse/jgit/errors/TooLargeObjectInPackException;

    iget-object v1, p0, Lorg/eclipse/jgit/transport/BasePackPushConnection;->uri:Lorg/eclipse/jgit/transport/URIish;

    .line 347
    invoke-virtual {v0, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    .line 346
    invoke-direct {p1, v1, v0}, Lorg/eclipse/jgit/errors/TooLargeObjectInPackException;-><init>(Lorg/eclipse/jgit/transport/URIish;Ljava/lang/String;)V

    throw p1

    .line 343
    :cond_11c
    new-instance p1, Lorg/eclipse/jgit/errors/TooLargePackException;

    iget-object v1, p0, Lorg/eclipse/jgit/transport/BasePackPushConnection;->uri:Lorg/eclipse/jgit/transport/URIish;

    .line 344
    invoke-virtual {v0, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    .line 343
    invoke-direct {p1, v1, v0}, Lorg/eclipse/jgit/errors/TooLargePackException;-><init>(Lorg/eclipse/jgit/transport/URIish;Ljava/lang/String;)V

    throw p1

    .line 339
    :cond_128
    new-instance p1, Lorg/eclipse/jgit/errors/PackProtocolException;

    iget-object v1, p0, Lorg/eclipse/jgit/transport/BasePackPushConnection;->uri:Lorg/eclipse/jgit/transport/URIish;

    .line 340
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v4

    iget-object v4, v4, Lorg/eclipse/jgit/internal/JGitText;->unexpectedReportLine:Ljava/lang/String;

    new-array v3, v3, [Ljava/lang/Object;

    aput-object v0, v3, v2

    invoke-static {v4, v3}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 339
    invoke-direct {p1, v1, v0}, Lorg/eclipse/jgit/errors/PackProtocolException;-><init>(Lorg/eclipse/jgit/transport/URIish;Ljava/lang/String;)V

    throw p1
.end method

.method private readStringLongTimeout()Ljava/lang/String;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 388
    iget-object v0, p0, Lorg/eclipse/jgit/transport/BasePackPushConnection;->timeoutIn:Lorg/eclipse/jgit/util/io/TimeoutInputStream;

    if-nez v0, :cond_b

    .line 389
    iget-object v0, p0, Lorg/eclipse/jgit/transport/BasePackPushConnection;->pckIn:Lorg/eclipse/jgit/transport/PacketLineIn;

    invoke-virtual {v0}, Lorg/eclipse/jgit/transport/PacketLineIn;->readString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 399
    :cond_b
    iget-object v0, p0, Lorg/eclipse/jgit/transport/BasePackPushConnection;->timeoutIn:Lorg/eclipse/jgit/util/io/TimeoutInputStream;

    invoke-virtual {v0}, Lorg/eclipse/jgit/util/io/TimeoutInputStream;->getTimeout()I

    move-result v0

    .line 400
    iget-wide v1, p0, Lorg/eclipse/jgit/transport/BasePackPushConnection;->packTransferTime:J

    const-wide/32 v3, 0x1b77400

    invoke-static {v1, v2, v3, v4}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v1

    long-to-int v1, v1

    .line 402
    :try_start_1b
    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v1

    mul-int/lit8 v1, v1, 0xa

    .line 403
    iget-object v2, p0, Lorg/eclipse/jgit/transport/BasePackPushConnection;->timeoutIn:Lorg/eclipse/jgit/util/io/TimeoutInputStream;

    if-gez v1, :cond_28

    const v1, 0x7fffffff

    :cond_28
    invoke-virtual {v2, v1}, Lorg/eclipse/jgit/util/io/TimeoutInputStream;->setTimeout(I)V

    .line 404
    iget-object v1, p0, Lorg/eclipse/jgit/transport/BasePackPushConnection;->pckIn:Lorg/eclipse/jgit/transport/PacketLineIn;

    invoke-virtual {v1}, Lorg/eclipse/jgit/transport/PacketLineIn;->readString()Ljava/lang/String;

    move-result-object v1
    :try_end_31
    .catchall {:try_start_1b .. :try_end_31} :catchall_37

    .line 406
    iget-object v2, p0, Lorg/eclipse/jgit/transport/BasePackPushConnection;->timeoutIn:Lorg/eclipse/jgit/util/io/TimeoutInputStream;

    invoke-virtual {v2, v0}, Lorg/eclipse/jgit/util/io/TimeoutInputStream;->setTimeout(I)V

    return-object v1

    :catchall_37
    move-exception v1

    iget-object v2, p0, Lorg/eclipse/jgit/transport/BasePackPushConnection;->timeoutIn:Lorg/eclipse/jgit/util/io/TimeoutInputStream;

    invoke-virtual {v2, v0}, Lorg/eclipse/jgit/util/io/TimeoutInputStream;->setTimeout(I)V

    .line 407
    throw v1
.end method

.method private transmitOptions()V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 264
    iget-object v0, p0, Lorg/eclipse/jgit/transport/BasePackPushConnection;->pushOptions:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_12

    .line 268
    iget-object v0, p0, Lorg/eclipse/jgit/transport/BasePackPushConnection;->pckOut:Lorg/eclipse/jgit/transport/PacketLineOut;

    invoke-virtual {v0}, Lorg/eclipse/jgit/transport/PacketLineOut;->end()V

    return-void

    .line 264
    :cond_12
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 265
    iget-object v2, p0, Lorg/eclipse/jgit/transport/BasePackPushConnection;->pckOut:Lorg/eclipse/jgit/transport/PacketLineOut;

    invoke-virtual {v2, v1}, Lorg/eclipse/jgit/transport/PacketLineOut;->writeString(Ljava/lang/String;)V

    goto :goto_6
.end method

.method private writeCommands(Ljava/util/Collection;Lorg/eclipse/jgit/lib/ProgressMonitor;Ljava/io/OutputStream;)V
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "Lorg/eclipse/jgit/transport/RemoteRefUpdate;",
            ">;",
            "Lorg/eclipse/jgit/lib/ProgressMonitor;",
            "Ljava/io/OutputStream;",
            ")V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 214
    invoke-direct {p0, p2, p3}, Lorg/eclipse/jgit/transport/BasePackPushConnection;->enableCapabilities(Lorg/eclipse/jgit/lib/ProgressMonitor;Ljava/io/OutputStream;)Ljava/lang/String;

    move-result-object p3

    .line 215
    iget-boolean v0, p0, Lorg/eclipse/jgit/transport/BasePackPushConnection;->atomic:Z

    if-eqz v0, :cond_1b

    iget-boolean v0, p0, Lorg/eclipse/jgit/transport/BasePackPushConnection;->capableAtomic:Z

    if-eqz v0, :cond_d

    goto :goto_1b

    .line 216
    :cond_d
    new-instance p1, Lorg/eclipse/jgit/errors/TransportException;

    iget-object p2, p0, Lorg/eclipse/jgit/transport/BasePackPushConnection;->uri:Lorg/eclipse/jgit/transport/URIish;

    .line 217
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p3

    iget-object p3, p3, Lorg/eclipse/jgit/internal/JGitText;->atomicPushNotSupported:Ljava/lang/String;

    .line 216
    invoke-direct {p1, p2, p3}, Lorg/eclipse/jgit/errors/TransportException;-><init>(Lorg/eclipse/jgit/transport/URIish;Ljava/lang/String;)V

    throw p1

    .line 220
    :cond_1b
    :goto_1b
    iget-object v0, p0, Lorg/eclipse/jgit/transport/BasePackPushConnection;->pushOptions:Ljava/util/List;

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_42

    iget-boolean v0, p0, Lorg/eclipse/jgit/transport/BasePackPushConnection;->capablePushOptions:Z

    if-eqz v0, :cond_26

    goto :goto_42

    .line 221
    :cond_26
    new-instance p1, Lorg/eclipse/jgit/errors/TransportException;

    iget-object p2, p0, Lorg/eclipse/jgit/transport/BasePackPushConnection;->uri:Lorg/eclipse/jgit/transport/URIish;

    .line 222
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p3

    iget-object p3, p3, Lorg/eclipse/jgit/internal/JGitText;->pushOptionsNotSupported:Ljava/lang/String;

    new-array v0, v2, [Ljava/lang/Object;

    .line 223
    iget-object v2, p0, Lorg/eclipse/jgit/transport/BasePackPushConnection;->pushOptions:Ljava/util/List;

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v1

    .line 222
    invoke-static {p3, v0}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p3

    .line 221
    invoke-direct {p1, p2, p3}, Lorg/eclipse/jgit/errors/TransportException;-><init>(Lorg/eclipse/jgit/transport/URIish;Ljava/lang/String;)V

    throw p1

    .line 226
    :cond_42
    :goto_42
    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_46
    :goto_46
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_68

    .line 257
    invoke-interface {p2}, Lorg/eclipse/jgit/lib/ProgressMonitor;->isCancelled()Z

    move-result p1

    if-nez p1, :cond_5a

    .line 259
    iget-object p1, p0, Lorg/eclipse/jgit/transport/BasePackPushConnection;->pckOut:Lorg/eclipse/jgit/transport/PacketLineOut;

    invoke-virtual {p1}, Lorg/eclipse/jgit/transport/PacketLineOut;->end()V

    .line 260
    iput-boolean v1, p0, Lorg/eclipse/jgit/transport/BasePackPushConnection;->outNeedsEnd:Z

    return-void

    .line 258
    :cond_5a
    new-instance p1, Lorg/eclipse/jgit/errors/TransportException;

    iget-object p2, p0, Lorg/eclipse/jgit/transport/BasePackPushConnection;->uri:Lorg/eclipse/jgit/transport/URIish;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object p3

    iget-object p3, p3, Lorg/eclipse/jgit/internal/JGitText;->pushCancelled:Ljava/lang/String;

    invoke-direct {p1, p2, p3}, Lorg/eclipse/jgit/errors/TransportException;-><init>(Lorg/eclipse/jgit/transport/URIish;Ljava/lang/String;)V

    throw p1

    .line 226
    :cond_68
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/transport/RemoteRefUpdate;

    .line 227
    iget-boolean v3, p0, Lorg/eclipse/jgit/transport/BasePackPushConnection;->capableDeleteRefs:Z

    if-nez v3, :cond_7e

    invoke-virtual {v0}, Lorg/eclipse/jgit/transport/RemoteRefUpdate;->isDelete()Z

    move-result v3

    if-eqz v3, :cond_7e

    .line 228
    sget-object v3, Lorg/eclipse/jgit/transport/RemoteRefUpdate$Status;->REJECTED_NODELETE:Lorg/eclipse/jgit/transport/RemoteRefUpdate$Status;

    invoke-virtual {v0, v3}, Lorg/eclipse/jgit/transport/RemoteRefUpdate;->setStatus(Lorg/eclipse/jgit/transport/RemoteRefUpdate$Status;)V

    goto :goto_46

    .line 232
    :cond_7e
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    .line 233
    invoke-virtual {v0}, Lorg/eclipse/jgit/transport/RemoteRefUpdate;->getExpectedOldObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v4

    if-nez v4, :cond_9f

    .line 235
    invoke-virtual {v0}, Lorg/eclipse/jgit/transport/RemoteRefUpdate;->getRemoteName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v4}, Lorg/eclipse/jgit/transport/BasePackPushConnection;->getRef(Ljava/lang/String;)Lorg/eclipse/jgit/lib/Ref;

    move-result-object v4

    if-eqz v4, :cond_98

    .line 236
    invoke-interface {v4}, Lorg/eclipse/jgit/lib/Ref;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v4

    goto :goto_99

    :cond_98
    const/4 v4, 0x0

    :goto_99
    if-nez v4, :cond_9f

    .line 238
    invoke-static {}, Lorg/eclipse/jgit/lib/ObjectId;->zeroId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v4

    .line 241
    :cond_9f
    invoke-virtual {v4}, Lorg/eclipse/jgit/lib/ObjectId;->name()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v4, 0x20

    .line 242
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 243
    invoke-virtual {v0}, Lorg/eclipse/jgit/transport/RemoteRefUpdate;->getNewObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v5

    invoke-virtual {v5}, Lorg/eclipse/jgit/lib/ObjectId;->name()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 244
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 245
    invoke-virtual {v0}, Lorg/eclipse/jgit/transport/RemoteRefUpdate;->getRemoteName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 246
    iget-boolean v4, p0, Lorg/eclipse/jgit/transport/BasePackPushConnection;->sentCommand:Z

    if-nez v4, :cond_c9

    .line 247
    iput-boolean v2, p0, Lorg/eclipse/jgit/transport/BasePackPushConnection;->sentCommand:Z

    .line 248
    invoke-virtual {v3, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 251
    :cond_c9
    iget-object v4, p0, Lorg/eclipse/jgit/transport/BasePackPushConnection;->pckOut:Lorg/eclipse/jgit/transport/PacketLineOut;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Lorg/eclipse/jgit/transport/PacketLineOut;->writeString(Ljava/lang/String;)V

    .line 252
    sget-object v3, Lorg/eclipse/jgit/transport/RemoteRefUpdate$Status;->AWAITING_REPORT:Lorg/eclipse/jgit/transport/RemoteRefUpdate$Status;

    invoke-virtual {v0, v3}, Lorg/eclipse/jgit/transport/RemoteRefUpdate;->setStatus(Lorg/eclipse/jgit/transport/RemoteRefUpdate$Status;)V

    .line 253
    invoke-virtual {v0}, Lorg/eclipse/jgit/transport/RemoteRefUpdate;->isDelete()Z

    move-result v0

    if-nez v0, :cond_46

    .line 254
    iput-boolean v2, p0, Lorg/eclipse/jgit/transport/BasePackPushConnection;->writePack:Z

    goto/16 :goto_46
.end method

.method private writePack(Ljava/util/Map;Lorg/eclipse/jgit/lib/ProgressMonitor;)V
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/eclipse/jgit/transport/RemoteRefUpdate;",
            ">;",
            "Lorg/eclipse/jgit/lib/ProgressMonitor;",
            ")V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 299
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 300
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    const/4 v2, 0x0

    .line 302
    :try_start_b
    new-instance v3, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;

    iget-object v4, p0, Lorg/eclipse/jgit/transport/BasePackPushConnection;->transport:Lorg/eclipse/jgit/transport/Transport;

    invoke-virtual {v4}, Lorg/eclipse/jgit/transport/Transport;->getPackConfig()Lorg/eclipse/jgit/storage/pack/PackConfig;

    move-result-object v4

    .line 303
    iget-object v5, p0, Lorg/eclipse/jgit/transport/BasePackPushConnection;->local:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v5}, Lorg/eclipse/jgit/lib/Repository;->newObjectReader()Lorg/eclipse/jgit/lib/ObjectReader;

    move-result-object v5

    .line 302
    invoke-direct {v3, v4, v5}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;-><init>(Lorg/eclipse/jgit/storage/pack/PackConfig;Lorg/eclipse/jgit/lib/ObjectReader;)V
    :try_end_1c
    .catchall {:try_start_b .. :try_end_1c} :catchall_b5

    .line 305
    :try_start_1c
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/BasePackPushConnection;->getRefs()Ljava/util/Collection;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_24
    :goto_24
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-nez v5, :cond_94

    .line 311
    iget-object v4, p0, Lorg/eclipse/jgit/transport/BasePackPushConnection;->additionalHaves:Ljava/util/Set;

    invoke-interface {v0, v4}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 312
    invoke-interface {p1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_37
    :goto_37
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-nez v4, :cond_78

    const/4 p1, 0x1

    .line 317
    invoke-virtual {v3, p1}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->setIndexDisabled(Z)V

    .line 318
    invoke-virtual {v3, p1}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->setUseCachedPacks(Z)V

    .line 319
    invoke-virtual {v3, p1}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->setUseBitmaps(Z)V

    .line 320
    iget-boolean p1, p0, Lorg/eclipse/jgit/transport/BasePackPushConnection;->thinPack:Z

    invoke-virtual {v3, p1}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->setThin(Z)V

    const/4 p1, 0x0

    .line 321
    invoke-virtual {v3, p1}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->setReuseValidatingObjects(Z)V

    .line 322
    iget-boolean p1, p0, Lorg/eclipse/jgit/transport/BasePackPushConnection;->capableOfsDelta:Z

    invoke-virtual {v3, p1}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->setDeltaBaseAsOffset(Z)V

    .line 323
    invoke-virtual {v3, p2, v1, v0}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->preparePack(Lorg/eclipse/jgit/lib/ProgressMonitor;Ljava/util/Set;Ljava/util/Set;)V

    .line 325
    iget-object p1, p0, Lorg/eclipse/jgit/transport/BasePackPushConnection;->out:Ljava/io/OutputStream;

    .line 326
    iget-boolean v0, p0, Lorg/eclipse/jgit/transport/BasePackPushConnection;->capableSideBand:Z

    if-eqz v0, :cond_67

    .line 327
    new-instance p1, Lorg/eclipse/jgit/transport/BasePackPushConnection$CheckingSideBandOutputStream;

    iget-object v0, p0, Lorg/eclipse/jgit/transport/BasePackPushConnection;->in:Ljava/io/InputStream;

    iget-object v1, p0, Lorg/eclipse/jgit/transport/BasePackPushConnection;->out:Ljava/io/OutputStream;

    invoke-direct {p1, v0, v1}, Lorg/eclipse/jgit/transport/BasePackPushConnection$CheckingSideBandOutputStream;-><init>(Ljava/io/InputStream;Ljava/io/OutputStream;)V

    .line 329
    :cond_67
    invoke-virtual {v3, p2, p2, p1}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->writePack(Lorg/eclipse/jgit/lib/ProgressMonitor;Lorg/eclipse/jgit/lib/ProgressMonitor;Ljava/io/OutputStream;)V

    .line 331
    invoke-virtual {v3}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->getStatistics()Lorg/eclipse/jgit/storage/pack/PackStatistics;

    move-result-object p1

    invoke-virtual {p1}, Lorg/eclipse/jgit/storage/pack/PackStatistics;->getTimeWriting()J

    move-result-wide p1

    iput-wide p1, p0, Lorg/eclipse/jgit/transport/BasePackPushConnection;->packTransferTime:J
    :try_end_74
    .catchall {:try_start_1c .. :try_end_74} :catchall_af

    .line 332
    :try_start_74
    invoke-virtual {v3}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->close()V
    :try_end_77
    .catchall {:try_start_74 .. :try_end_77} :catchall_b5

    return-void

    .line 312
    :cond_78
    :try_start_78
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/eclipse/jgit/transport/RemoteRefUpdate;

    .line 313
    invoke-static {}, Lorg/eclipse/jgit/lib/ObjectId;->zeroId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v5

    invoke-virtual {v4}, Lorg/eclipse/jgit/transport/RemoteRefUpdate;->getNewObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v6

    invoke-virtual {v5, v6}, Lorg/eclipse/jgit/lib/ObjectId;->equals(Lorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result v5

    if-nez v5, :cond_37

    .line 314
    invoke-virtual {v4}, Lorg/eclipse/jgit/transport/RemoteRefUpdate;->getNewObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v4

    invoke-interface {v1, v4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_37

    .line 305
    :cond_94
    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lorg/eclipse/jgit/lib/Ref;

    .line 307
    invoke-interface {v5}, Lorg/eclipse/jgit/lib/Ref;->getObjectId()Lorg/eclipse/jgit/lib/ObjectId;

    move-result-object v5

    .line 308
    iget-object v6, p0, Lorg/eclipse/jgit/transport/BasePackPushConnection;->local:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v6}, Lorg/eclipse/jgit/lib/Repository;->getObjectDatabase()Lorg/eclipse/jgit/lib/ObjectDatabase;

    move-result-object v6

    invoke-virtual {v6, v5}, Lorg/eclipse/jgit/lib/ObjectDatabase;->has(Lorg/eclipse/jgit/lib/AnyObjectId;)Z

    move-result v6

    if-eqz v6, :cond_24

    .line 309
    invoke-interface {v0, v5}, Ljava/util/Set;->add(Ljava/lang/Object;)Z
    :try_end_ad
    .catchall {:try_start_78 .. :try_end_ad} :catchall_af

    goto/16 :goto_24

    :catchall_af
    move-exception p1

    move-object v2, p1

    .line 332
    :try_start_b1
    invoke-virtual {v3}, Lorg/eclipse/jgit/internal/storage/pack/PackWriter;->close()V

    throw v2
    :try_end_b5
    .catchall {:try_start_b1 .. :try_end_b5} :catchall_b5

    :catchall_b5
    move-exception p1

    if-eqz v2, :cond_be

    if-eq v2, p1, :cond_bd

    invoke-virtual {v2, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_bd
    move-object p1, v2

    :cond_be
    throw p1
.end method


# virtual methods
.method public bridge synthetic close()V
    .registers 1

    .line 1
    invoke-super {p0}, Lorg/eclipse/jgit/transport/BasePackConnection;->close()V

    return-void
.end method

.method protected doPush(Lorg/eclipse/jgit/lib/ProgressMonitor;Ljava/util/Map;Ljava/io/OutputStream;)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/lib/ProgressMonitor;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/eclipse/jgit/transport/RemoteRefUpdate;",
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

    .line 181
    :try_start_0
    invoke-interface {p2}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-direct {p0, v0, p1, p3}, Lorg/eclipse/jgit/transport/BasePackPushConnection;->writeCommands(Ljava/util/Collection;Lorg/eclipse/jgit/lib/ProgressMonitor;Ljava/io/OutputStream;)V

    .line 183
    iget-object p3, p0, Lorg/eclipse/jgit/transport/BasePackPushConnection;->pushOptions:Ljava/util/List;

    if-eqz p3, :cond_12

    iget-boolean p3, p0, Lorg/eclipse/jgit/transport/BasePackPushConnection;->capablePushOptions:Z

    if-eqz p3, :cond_12

    .line 184
    invoke-direct {p0}, Lorg/eclipse/jgit/transport/BasePackPushConnection;->transmitOptions()V

    .line 185
    :cond_12
    iget-boolean p3, p0, Lorg/eclipse/jgit/transport/BasePackPushConnection;->writePack:Z

    if-eqz p3, :cond_19

    .line 186
    invoke-direct {p0, p2, p1}, Lorg/eclipse/jgit/transport/BasePackPushConnection;->writePack(Ljava/util/Map;Lorg/eclipse/jgit/lib/ProgressMonitor;)V

    .line 187
    :cond_19
    iget-boolean p1, p0, Lorg/eclipse/jgit/transport/BasePackPushConnection;->sentCommand:Z

    if-eqz p1, :cond_4e

    .line 188
    iget-boolean p1, p0, Lorg/eclipse/jgit/transport/BasePackPushConnection;->capableReport:Z

    if-eqz p1, :cond_24

    .line 189
    invoke-direct {p0, p2}, Lorg/eclipse/jgit/transport/BasePackPushConnection;->readStatusReport(Ljava/util/Map;)V

    .line 190
    :cond_24
    iget-boolean p1, p0, Lorg/eclipse/jgit/transport/BasePackPushConnection;->capableSideBand:Z

    if-eqz p1, :cond_4e

    .line 196
    iget-object p1, p0, Lorg/eclipse/jgit/transport/BasePackPushConnection;->in:Ljava/io/InputStream;

    invoke-virtual {p1}, Ljava/io/InputStream;->read()I

    move-result p1

    if-gez p1, :cond_31

    goto :goto_4e

    .line 198
    :cond_31
    new-instance p2, Lorg/eclipse/jgit/errors/TransportException;

    iget-object p3, p0, Lorg/eclipse/jgit/transport/BasePackPushConnection;->uri:Lorg/eclipse/jgit/transport/URIish;

    .line 199
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v0

    iget-object v0, v0, Lorg/eclipse/jgit/internal/JGitText;->expectedEOFReceived:Ljava/lang/String;

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    int-to-char p1, p1

    .line 200
    invoke-static {p1}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object p1

    const/4 v2, 0x0

    aput-object p1, v1, v2

    .line 198
    invoke-static {v0, v1}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p3, p1}, Lorg/eclipse/jgit/errors/TransportException;-><init>(Lorg/eclipse/jgit/transport/URIish;Ljava/lang/String;)V

    throw p2
    :try_end_4e
    .catch Lorg/eclipse/jgit/errors/TransportException; {:try_start_0 .. :try_end_4e} :catch_61
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_4e} :catch_54
    .catchall {:try_start_0 .. :try_end_4e} :catchall_52

    .line 208
    :cond_4e
    :goto_4e
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/BasePackPushConnection;->close()V

    return-void

    :catchall_52
    move-exception p1

    goto :goto_63

    :catch_54
    move-exception p1

    .line 206
    :try_start_55
    new-instance p2, Lorg/eclipse/jgit/errors/TransportException;

    iget-object p3, p0, Lorg/eclipse/jgit/transport/BasePackPushConnection;->uri:Lorg/eclipse/jgit/transport/URIish;

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p2, p3, v0, p1}, Lorg/eclipse/jgit/errors/TransportException;-><init>(Lorg/eclipse/jgit/transport/URIish;Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p2

    :catch_61
    move-exception p1

    .line 204
    throw p1
    :try_end_63
    .catchall {:try_start_55 .. :try_end_63} :catchall_52

    .line 208
    :goto_63
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/BasePackPushConnection;->close()V

    .line 209
    throw p1
.end method

.method public bridge synthetic getPeerUserAgent()Ljava/lang/String;
    .registers 2

    .line 1
    invoke-super {p0}, Lorg/eclipse/jgit/transport/BasePackConnection;->getPeerUserAgent()Ljava/lang/String;

    move-result-object v0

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

    .line 417
    iget-object v0, p0, Lorg/eclipse/jgit/transport/BasePackPushConnection;->pushOptions:Ljava/util/List;

    return-object v0
.end method

.method protected noRepository(Ljava/lang/Throwable;)Lorg/eclipse/jgit/errors/TransportException;
    .registers 6

    .line 152
    :try_start_0
    iget-object v0, p0, Lorg/eclipse/jgit/transport/BasePackPushConnection;->transport:Lorg/eclipse/jgit/transport/Transport;

    invoke-virtual {v0}, Lorg/eclipse/jgit/transport/Transport;->openFetch()Lorg/eclipse/jgit/transport/FetchConnection;

    move-result-object v0

    invoke-interface {v0}, Lorg/eclipse/jgit/transport/FetchConnection;->close()V

    .line 153
    new-instance v0, Lorg/eclipse/jgit/errors/TransportException;

    iget-object v1, p0, Lorg/eclipse/jgit/transport/BasePackPushConnection;->uri:Lorg/eclipse/jgit/transport/URIish;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v2

    iget-object v2, v2, Lorg/eclipse/jgit/internal/JGitText;->pushNotPermitted:Ljava/lang/String;

    invoke-direct {v0, v1, v2}, Lorg/eclipse/jgit/errors/TransportException;-><init>(Lorg/eclipse/jgit/transport/URIish;Ljava/lang/String;)V
    :try_end_16
    .catch Lorg/eclipse/jgit/errors/NoRemoteRepositoryException; {:try_start_0 .. :try_end_16} :catch_29
    .catch Lorg/eclipse/jgit/errors/NotSupportedException; {:try_start_0 .. :try_end_16} :catch_19
    .catch Lorg/eclipse/jgit/errors/TransportException; {:try_start_0 .. :try_end_16} :catch_17

    goto :goto_2a

    :catch_17
    move-exception v0

    goto :goto_1a

    :catch_19
    move-exception v0

    .line 158
    :goto_1a
    new-instance v1, Lorg/eclipse/jgit/errors/TransportException;

    iget-object v2, p0, Lorg/eclipse/jgit/transport/BasePackPushConnection;->uri:Lorg/eclipse/jgit/transport/URIish;

    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v3

    iget-object v3, v3, Lorg/eclipse/jgit/internal/JGitText;->pushNotPermitted:Ljava/lang/String;

    invoke-direct {v1, v2, v3, v0}, Lorg/eclipse/jgit/errors/TransportException;-><init>(Lorg/eclipse/jgit/transport/URIish;Ljava/lang/String;Ljava/lang/Throwable;)V

    move-object v0, v1

    goto :goto_2a

    :catch_29
    move-exception v0

    .line 160
    :goto_2a
    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/errors/TransportException;->addSuppressed(Ljava/lang/Throwable;)V

    return-object v0
.end method

.method public push(Lorg/eclipse/jgit/lib/ProgressMonitor;Ljava/util/Map;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/lib/ProgressMonitor;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/eclipse/jgit/transport/RemoteRefUpdate;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/eclipse/jgit/errors/TransportException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 128
    invoke-virtual {p0, p1, p2, v0}, Lorg/eclipse/jgit/transport/BasePackPushConnection;->push(Lorg/eclipse/jgit/lib/ProgressMonitor;Ljava/util/Map;Ljava/io/OutputStream;)V

    return-void
.end method

.method public push(Lorg/eclipse/jgit/lib/ProgressMonitor;Ljava/util/Map;Ljava/io/OutputStream;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/lib/ProgressMonitor;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/eclipse/jgit/transport/RemoteRefUpdate;",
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

    .line 136
    invoke-virtual {p0}, Lorg/eclipse/jgit/transport/BasePackPushConnection;->markStartedOperation()V

    .line 137
    invoke-virtual {p0, p1, p2, p3}, Lorg/eclipse/jgit/transport/BasePackPushConnection;->doPush(Lorg/eclipse/jgit/lib/ProgressMonitor;Ljava/util/Map;Ljava/io/OutputStream;)V

    return-void
.end method

###### Class org.eclipse.jgit.transport.BasePackPushConnection.CheckingSideBandOutputStream (org.eclipse.jgit.transport.BasePackPushConnection$CheckingSideBandOutputStream)
.class Lorg/eclipse/jgit/transport/BasePackPushConnection$CheckingSideBandOutputStream;
.super Ljava/io/OutputStream;
.source "BasePackPushConnection.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/transport/BasePackPushConnection;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "CheckingSideBandOutputStream"
.end annotation


# instance fields
.field private final in:Ljava/io/InputStream;

.field private final out:Ljava/io/OutputStream;


# direct methods
.method constructor <init>(Ljava/io/InputStream;Ljava/io/OutputStream;)V
    .registers 3

    .line 424
    invoke-direct {p0}, Ljava/io/OutputStream;-><init>()V

    .line 425
    iput-object p1, p0, Lorg/eclipse/jgit/transport/BasePackPushConnection$CheckingSideBandOutputStream;->in:Ljava/io/InputStream;

    .line 426
    iput-object p2, p0, Lorg/eclipse/jgit/transport/BasePackPushConnection$CheckingSideBandOutputStream;->out:Ljava/io/OutputStream;

    return-void
.end method

.method private checkError(Ljava/io/IOException;)Ljava/io/IOException;
    .registers 3

    .line 454
    :try_start_0
    iget-object v0, p0, Lorg/eclipse/jgit/transport/BasePackPushConnection$CheckingSideBandOutputStream;->in:Ljava/io/InputStream;

    invoke-virtual {v0}, Ljava/io/InputStream;->read()I
    :try_end_5
    .catch Lorg/eclipse/jgit/errors/TransportException; {:try_start_0 .. :try_end_5} :catch_6
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_5} :catch_5

    :catch_5
    return-object p1

    :catch_6
    move-exception p1

    return-object p1
.end method


# virtual methods
.method public flush()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 446
    :try_start_0
    iget-object v0, p0, Lorg/eclipse/jgit/transport/BasePackPushConnection$CheckingSideBandOutputStream;->out:Ljava/io/OutputStream;

    invoke-virtual {v0}, Ljava/io/OutputStream;->flush()V
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_5} :catch_6

    return-void

    :catch_6
    move-exception v0

    .line 448
    invoke-direct {p0, v0}, Lorg/eclipse/jgit/transport/BasePackPushConnection$CheckingSideBandOutputStream;->checkError(Ljava/io/IOException;)Ljava/io/IOException;

    move-result-object v0

    throw v0
.end method

.method public write(I)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x1

    new-array v0, v0, [B

    const/4 v1, 0x0

    int-to-byte p1, p1

    aput-byte p1, v0, v1

    .line 431
    invoke-virtual {p0, v0}, Lorg/eclipse/jgit/transport/BasePackPushConnection$CheckingSideBandOutputStream;->write([B)V

    return-void
.end method

.method public write([BII)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 437
    :try_start_0
    iget-object v0, p0, Lorg/eclipse/jgit/transport/BasePackPushConnection$CheckingSideBandOutputStream;->out:Ljava/io/OutputStream;

    invoke-virtual {v0, p1, p2, p3}, Ljava/io/OutputStream;->write([BII)V
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_5} :catch_6

    return-void

    :catch_6
    move-exception p1

    .line 439
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/transport/BasePackPushConnection$CheckingSideBandOutputStream;->checkError(Ljava/io/IOException;)Ljava/io/IOException;

    move-result-object p1

    throw p1
.end method
