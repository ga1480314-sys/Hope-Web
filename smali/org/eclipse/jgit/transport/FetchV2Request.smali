###### Class org.eclipse.jgit.transport.FetchV2Request (org.eclipse.jgit.transport.FetchV2Request)
.class public final Lorg/eclipse/jgit/transport/FetchV2Request;
.super Lorg/eclipse/jgit/transport/FetchRequest;
.source "FetchV2Request.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/transport/FetchV2Request$Builder;
    }
.end annotation


# instance fields
.field private final doneReceived:Z

.field private final packfileUriProtocols:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final peerHas:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/lib/ObjectId;",
            ">;"
        }
    .end annotation
.end field

.field private final serverOptions:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final sidebandAll:Z

.field private final waitForDone:Z

.field private final wantedRefs:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Ljava/util/List;Ljava/util/List;Ljava/util/Set;Ljava/util/Set;ILjava/util/List;ILorg/eclipse/jgit/transport/FilterSpec;ZZLjava/util/Set;Ljava/lang/String;Ljava/util/List;ZLjava/util/List;)V
    .registers 26
    .param p12    # Ljava/lang/String;
        .annotation runtime Lorg/eclipse/jgit/annotations/Nullable;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/lib/ObjectId;",
            ">;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/Set<",
            "Lorg/eclipse/jgit/lib/ObjectId;",
            ">;",
            "Ljava/util/Set<",
            "Lorg/eclipse/jgit/lib/ObjectId;",
            ">;I",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;I",
            "Lorg/eclipse/jgit/transport/FilterSpec;",
            "ZZ",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;Z",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    move-object v9, p0

    move-object v0, p0

    move-object v1, p3

    move/from16 v2, p7

    move-object v3, p4

    move-object/from16 v4, p8

    move-object/from16 v5, p11

    move v6, p5

    move-object/from16 v7, p6

    move-object/from16 v8, p12

    .line 61
    invoke-direct/range {v0 .. v8}, Lorg/eclipse/jgit/transport/FetchRequest;-><init>(Ljava/util/Set;ILjava/util/Set;Lorg/eclipse/jgit/transport/FilterSpec;Ljava/util/Set;ILjava/util/List;Ljava/lang/String;)V

    .line 62
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    iput-object v0, v9, Lorg/eclipse/jgit/transport/FetchV2Request;->peerHas:Ljava/util/List;

    .line 63
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    iput-object v0, v9, Lorg/eclipse/jgit/transport/FetchV2Request;->wantedRefs:Ljava/util/List;

    move/from16 v0, p9

    .line 64
    iput-boolean v0, v9, Lorg/eclipse/jgit/transport/FetchV2Request;->doneReceived:Z

    move/from16 v0, p10

    .line 65
    iput-boolean v0, v9, Lorg/eclipse/jgit/transport/FetchV2Request;->waitForDone:Z

    .line 66
    invoke-static/range {p13 .. p13}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    iput-object v0, v9, Lorg/eclipse/jgit/transport/FetchV2Request;->serverOptions:Ljava/util/List;

    move/from16 v0, p14

    .line 67
    iput-boolean v0, v9, Lorg/eclipse/jgit/transport/FetchV2Request;->sidebandAll:Z

    move-object/from16 v0, p15

    .line 68
    iput-object v0, v9, Lorg/eclipse/jgit/transport/FetchV2Request;->packfileUriProtocols:Ljava/util/List;

    return-void
.end method

.method static builder()Lorg/eclipse/jgit/transport/FetchV2Request$Builder;
    .registers 2

    .line 130
    new-instance v0, Lorg/eclipse/jgit/transport/FetchV2Request$Builder;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/transport/FetchV2Request$Builder;-><init>(Lorg/eclipse/jgit/transport/FetchV2Request$Builder;)V

    return-object v0
.end method


# virtual methods
.method getPackfileUriProtocols()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 125
    iget-object v0, p0, Lorg/eclipse/jgit/transport/FetchV2Request;->packfileUriProtocols:Ljava/util/List;

    return-object v0
.end method

.method getPeerHas()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/lib/ObjectId;",
            ">;"
        }
    .end annotation

    .line 76
    iget-object v0, p0, Lorg/eclipse/jgit/transport/FetchV2Request;->peerHas:Ljava/util/List;

    return-object v0
.end method

.method public getServerOptions()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 113
    iget-object v0, p0, Lorg/eclipse/jgit/transport/FetchV2Request;->serverOptions:Ljava/util/List;

    return-object v0
.end method

.method getSidebandAll()Z
    .registers 2

    .line 120
    iget-boolean v0, p0, Lorg/eclipse/jgit/transport/FetchV2Request;->sidebandAll:Z

    return v0
.end method

.method public getWantedRefs()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 86
    iget-object v0, p0, Lorg/eclipse/jgit/transport/FetchV2Request;->wantedRefs:Ljava/util/List;

    return-object v0
.end method

.method wasDoneReceived()Z
    .registers 2

    .line 93
    iget-boolean v0, p0, Lorg/eclipse/jgit/transport/FetchV2Request;->doneReceived:Z

    return v0
.end method

.method wasWaitForDoneReceived()Z
    .registers 2

    .line 100
    iget-boolean v0, p0, Lorg/eclipse/jgit/transport/FetchV2Request;->waitForDone:Z

    return v0
.end method

###### Class org.eclipse.jgit.transport.FetchV2Request.Builder (org.eclipse.jgit.transport.FetchV2Request$Builder)
.class final Lorg/eclipse/jgit/transport/FetchV2Request$Builder;
.super Ljava/lang/Object;
.source "FetchV2Request.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/transport/FetchV2Request;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Builder"
.end annotation


# instance fields
.field agent:Ljava/lang/String;
    .annotation runtime Lorg/eclipse/jgit/annotations/Nullable;
    .end annotation
.end field

.field final clientCapabilities:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final clientShallowCommits:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lorg/eclipse/jgit/lib/ObjectId;",
            ">;"
        }
    .end annotation
.end field

.field final deepenNotRefs:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field deepenSince:I

.field depth:I

.field doneReceived:Z

.field filterSpec:Lorg/eclipse/jgit/transport/FilterSpec;

.field final packfileUriProtocols:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final peerHas:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/lib/ObjectId;",
            ">;"
        }
    .end annotation
.end field

.field final serverOptions:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field sidebandAll:Z

.field waitForDone:Z

.field final wantIds:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lorg/eclipse/jgit/lib/ObjectId;",
            ">;"
        }
    .end annotation
.end field

.field final wantedRefs:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method private constructor <init>()V
    .registers 2

    .line 166
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 135
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lorg/eclipse/jgit/transport/FetchV2Request$Builder;->peerHas:Ljava/util/List;

    .line 137
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lorg/eclipse/jgit/transport/FetchV2Request$Builder;->wantedRefs:Ljava/util/List;

    .line 139
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lorg/eclipse/jgit/transport/FetchV2Request$Builder;->wantIds:Ljava/util/Set;

    .line 141
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lorg/eclipse/jgit/transport/FetchV2Request$Builder;->clientShallowCommits:Ljava/util/Set;

    .line 143
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lorg/eclipse/jgit/transport/FetchV2Request$Builder;->deepenNotRefs:Ljava/util/List;

    .line 145
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lorg/eclipse/jgit/transport/FetchV2Request$Builder;->clientCapabilities:Ljava/util/Set;

    .line 151
    sget-object v0, Lorg/eclipse/jgit/transport/FilterSpec;->NO_FILTER:Lorg/eclipse/jgit/transport/FilterSpec;

    iput-object v0, p0, Lorg/eclipse/jgit/transport/FetchV2Request$Builder;->filterSpec:Lorg/eclipse/jgit/transport/FilterSpec;

    .line 160
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lorg/eclipse/jgit/transport/FetchV2Request$Builder;->serverOptions:Ljava/util/List;

    .line 164
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lorg/eclipse/jgit/transport/FetchV2Request$Builder;->packfileUriProtocols:Ljava/util/List;

    return-void
.end method

.method synthetic constructor <init>(Lorg/eclipse/jgit/transport/FetchV2Request$Builder;)V
    .registers 2

    .line 166
    invoke-direct {p0}, Lorg/eclipse/jgit/transport/FetchV2Request$Builder;-><init>()V

    return-void
.end method


# virtual methods
.method addClientCapability(Ljava/lang/String;)Lorg/eclipse/jgit/transport/FetchV2Request$Builder;
    .registers 3

    .line 197
    iget-object v0, p0, Lorg/eclipse/jgit/transport/FetchV2Request$Builder;->clientCapabilities:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method addClientShallowCommit(Lorg/eclipse/jgit/lib/ObjectId;)Lorg/eclipse/jgit/transport/FetchV2Request$Builder;
    .registers 3

    .line 217
    iget-object v0, p0, Lorg/eclipse/jgit/transport/FetchV2Request$Builder;->clientShallowCommits:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method addDeepenNotRef(Ljava/lang/String;)Lorg/eclipse/jgit/transport/FetchV2Request$Builder;
    .registers 3

    .line 253
    iget-object v0, p0, Lorg/eclipse/jgit/transport/FetchV2Request$Builder;->deepenNotRefs:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method addPackfileUriProtocol(Ljava/lang/String;)Lorg/eclipse/jgit/transport/FetchV2Request$Builder;
    .registers 3

    .line 344
    iget-object v0, p0, Lorg/eclipse/jgit/transport/FetchV2Request$Builder;->packfileUriProtocols:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method addPeerHas(Lorg/eclipse/jgit/lib/ObjectId;)Lorg/eclipse/jgit/transport/FetchV2Request$Builder;
    .registers 3

    .line 175
    iget-object v0, p0, Lorg/eclipse/jgit/transport/FetchV2Request$Builder;->peerHas:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method addServerOption(Ljava/lang/String;)Lorg/eclipse/jgit/transport/FetchV2Request$Builder;
    .registers 3

    .line 330
    iget-object v0, p0, Lorg/eclipse/jgit/transport/FetchV2Request$Builder;->serverOptions:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method addWantId(Lorg/eclipse/jgit/lib/ObjectId;)Lorg/eclipse/jgit/transport/FetchV2Request$Builder;
    .registers 3

    .line 207
    iget-object v0, p0, Lorg/eclipse/jgit/transport/FetchV2Request$Builder;->wantIds:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method addWantedRef(Ljava/lang/String;)Lorg/eclipse/jgit/transport/FetchV2Request$Builder;
    .registers 3

    .line 187
    iget-object v0, p0, Lorg/eclipse/jgit/transport/FetchV2Request$Builder;->wantedRefs:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method build()Lorg/eclipse/jgit/transport/FetchV2Request;
    .registers 19

    move-object/from16 v0, p0

    .line 352
    new-instance v17, Lorg/eclipse/jgit/transport/FetchV2Request;

    iget-object v2, v0, Lorg/eclipse/jgit/transport/FetchV2Request$Builder;->peerHas:Ljava/util/List;

    iget-object v3, v0, Lorg/eclipse/jgit/transport/FetchV2Request$Builder;->wantedRefs:Ljava/util/List;

    iget-object v4, v0, Lorg/eclipse/jgit/transport/FetchV2Request$Builder;->wantIds:Ljava/util/Set;

    .line 353
    iget-object v5, v0, Lorg/eclipse/jgit/transport/FetchV2Request$Builder;->clientShallowCommits:Ljava/util/Set;

    iget v6, v0, Lorg/eclipse/jgit/transport/FetchV2Request$Builder;->deepenSince:I

    iget-object v7, v0, Lorg/eclipse/jgit/transport/FetchV2Request$Builder;->deepenNotRefs:Ljava/util/List;

    .line 354
    iget v8, v0, Lorg/eclipse/jgit/transport/FetchV2Request$Builder;->depth:I

    iget-object v9, v0, Lorg/eclipse/jgit/transport/FetchV2Request$Builder;->filterSpec:Lorg/eclipse/jgit/transport/FilterSpec;

    iget-boolean v10, v0, Lorg/eclipse/jgit/transport/FetchV2Request$Builder;->doneReceived:Z

    iget-boolean v11, v0, Lorg/eclipse/jgit/transport/FetchV2Request$Builder;->waitForDone:Z

    iget-object v12, v0, Lorg/eclipse/jgit/transport/FetchV2Request$Builder;->clientCapabilities:Ljava/util/Set;

    .line 355
    iget-object v13, v0, Lorg/eclipse/jgit/transport/FetchV2Request$Builder;->agent:Ljava/lang/String;

    iget-object v1, v0, Lorg/eclipse/jgit/transport/FetchV2Request$Builder;->serverOptions:Ljava/util/List;

    invoke-static {v1}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v14

    .line 356
    iget-boolean v15, v0, Lorg/eclipse/jgit/transport/FetchV2Request$Builder;->sidebandAll:Z

    .line 357
    iget-object v1, v0, Lorg/eclipse/jgit/transport/FetchV2Request$Builder;->packfileUriProtocols:Ljava/util/List;

    invoke-static {v1}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v16

    move-object/from16 v1, v17

    .line 352
    invoke-direct/range {v1 .. v16}, Lorg/eclipse/jgit/transport/FetchV2Request;-><init>(Ljava/util/List;Ljava/util/List;Ljava/util/Set;Ljava/util/Set;ILjava/util/List;ILorg/eclipse/jgit/transport/FilterSpec;ZZLjava/util/Set;Ljava/lang/String;Ljava/util/List;ZLjava/util/List;)V

    return-object v17
.end method

.method getDeepenSince()I
    .registers 2

    .line 272
    iget v0, p0, Lorg/eclipse/jgit/transport/FetchV2Request$Builder;->deepenSince:I

    return v0
.end method

.method getDepth()I
    .registers 2

    .line 236
    iget v0, p0, Lorg/eclipse/jgit/transport/FetchV2Request$Builder;->depth:I

    return v0
.end method

.method hasDeepenNotRefs()Z
    .registers 2

    .line 244
    iget-object v0, p0, Lorg/eclipse/jgit/transport/FetchV2Request$Builder;->deepenNotRefs:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method

.method setAgent(Ljava/lang/String;)Lorg/eclipse/jgit/transport/FetchV2Request$Builder;
    .registers 2
    .param p1    # Ljava/lang/String;
        .annotation runtime Lorg/eclipse/jgit/annotations/Nullable;
        .end annotation
    .end param

    .line 315
    iput-object p1, p0, Lorg/eclipse/jgit/transport/FetchV2Request$Builder;->agent:Ljava/lang/String;

    return-object p0
.end method

.method setDeepenSince(I)Lorg/eclipse/jgit/transport/FetchV2Request$Builder;
    .registers 2

    .line 263
    iput p1, p0, Lorg/eclipse/jgit/transport/FetchV2Request$Builder;->deepenSince:I

    return-object p0
.end method

.method setDepth(I)Lorg/eclipse/jgit/transport/FetchV2Request$Builder;
    .registers 2

    .line 227
    iput p1, p0, Lorg/eclipse/jgit/transport/FetchV2Request$Builder;->depth:I

    return-object p0
.end method

.method setDoneReceived()Lorg/eclipse/jgit/transport/FetchV2Request$Builder;
    .registers 2

    const/4 v0, 0x1

    .line 291
    iput-boolean v0, p0, Lorg/eclipse/jgit/transport/FetchV2Request$Builder;->doneReceived:Z

    return-object p0
.end method

.method setFilterSpec(Lorg/eclipse/jgit/transport/FilterSpec;)Lorg/eclipse/jgit/transport/FetchV2Request$Builder;
    .registers 2

    .line 281
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/eclipse/jgit/transport/FilterSpec;

    iput-object p1, p0, Lorg/eclipse/jgit/transport/FetchV2Request$Builder;->filterSpec:Lorg/eclipse/jgit/transport/FilterSpec;

    return-object p0
.end method

.method setSidebandAll(Z)Lorg/eclipse/jgit/transport/FetchV2Request$Builder;
    .registers 2

    .line 339
    iput-boolean p1, p0, Lorg/eclipse/jgit/transport/FetchV2Request$Builder;->sidebandAll:Z

    return-object p0
.end method

.method setWaitForDone()Lorg/eclipse/jgit/transport/FetchV2Request$Builder;
    .registers 2

    const/4 v0, 0x1

    .line 301
    iput-boolean v0, p0, Lorg/eclipse/jgit/transport/FetchV2Request$Builder;->waitForDone:Z

    return-object p0
.end method
