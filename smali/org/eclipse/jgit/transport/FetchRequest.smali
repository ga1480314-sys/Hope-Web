###### Class org.eclipse.jgit.transport.FetchRequest (org.eclipse.jgit.transport.FetchRequest)
.class abstract Lorg/eclipse/jgit/transport/FetchRequest;
.super Ljava/lang/Object;
.source "FetchRequest.java"


# instance fields
.field final agent:Ljava/lang/String;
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

.field final deepenSince:I

.field final depth:I

.field final filterSpec:Lorg/eclipse/jgit/transport/FilterSpec;

.field final wantIds:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lorg/eclipse/jgit/lib/ObjectId;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Ljava/util/Set;ILjava/util/Set;Lorg/eclipse/jgit/transport/FilterSpec;Ljava/util/Set;ILjava/util/List;Ljava/lang/String;)V
    .registers 9
    .param p8    # Ljava/lang/String;
        .annotation runtime Lorg/eclipse/jgit/annotations/Nullable;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Lorg/eclipse/jgit/lib/ObjectId;",
            ">;I",
            "Ljava/util/Set<",
            "Lorg/eclipse/jgit/lib/ObjectId;",
            ">;",
            "Lorg/eclipse/jgit/transport/FilterSpec;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;I",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 65
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 70
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Set;

    iput-object p1, p0, Lorg/eclipse/jgit/transport/FetchRequest;->wantIds:Ljava/util/Set;

    .line 71
    iput p2, p0, Lorg/eclipse/jgit/transport/FetchRequest;->depth:I

    .line 72
    invoke-static {p3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Set;

    iput-object p1, p0, Lorg/eclipse/jgit/transport/FetchRequest;->clientShallowCommits:Ljava/util/Set;

    .line 73
    invoke-static {p4}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/eclipse/jgit/transport/FilterSpec;

    iput-object p1, p0, Lorg/eclipse/jgit/transport/FetchRequest;->filterSpec:Lorg/eclipse/jgit/transport/FilterSpec;

    .line 74
    invoke-static {p5}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Set;

    iput-object p1, p0, Lorg/eclipse/jgit/transport/FetchRequest;->clientCapabilities:Ljava/util/Set;

    .line 75
    iput p6, p0, Lorg/eclipse/jgit/transport/FetchRequest;->deepenSince:I

    .line 76
    invoke-static {p7}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    iput-object p1, p0, Lorg/eclipse/jgit/transport/FetchRequest;->deepenNotRefs:Ljava/util/List;

    .line 77
    iput-object p8, p0, Lorg/eclipse/jgit/transport/FetchRequest;->agent:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method getAgent()Ljava/lang/String;
    .registers 2
    .annotation runtime Lorg/eclipse/jgit/annotations/Nullable;
    .end annotation

    .line 161
    iget-object v0, p0, Lorg/eclipse/jgit/transport/FetchRequest;->agent:Ljava/lang/String;

    return-object v0
.end method

.method getClientCapabilities()Ljava/util/Set;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 133
    iget-object v0, p0, Lorg/eclipse/jgit/transport/FetchRequest;->clientCapabilities:Ljava/util/Set;

    return-object v0
.end method

.method getClientShallowCommits()Ljava/util/Set;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Lorg/eclipse/jgit/lib/ObjectId;",
            ">;"
        }
    .end annotation

    .line 104
    iget-object v0, p0, Lorg/eclipse/jgit/transport/FetchRequest;->clientShallowCommits:Ljava/util/Set;

    return-object v0
.end method

.method getDeepenNotRefs()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 152
    iget-object v0, p0, Lorg/eclipse/jgit/transport/FetchRequest;->deepenNotRefs:Ljava/util/List;

    return-object v0
.end method

.method getDeepenSince()I
    .registers 2

    .line 144
    iget v0, p0, Lorg/eclipse/jgit/transport/FetchRequest;->deepenSince:I

    return v0
.end method

.method getDepth()I
    .registers 2

    .line 92
    iget v0, p0, Lorg/eclipse/jgit/transport/FetchRequest;->depth:I

    return v0
.end method

.method getFilterSpec()Lorg/eclipse/jgit/transport/FilterSpec;
    .registers 2

    .line 112
    iget-object v0, p0, Lorg/eclipse/jgit/transport/FetchRequest;->filterSpec:Lorg/eclipse/jgit/transport/FilterSpec;

    return-object v0
.end method

.method getWantIds()Ljava/util/Set;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Lorg/eclipse/jgit/lib/ObjectId;",
            ">;"
        }
    .end annotation

    .line 85
    iget-object v0, p0, Lorg/eclipse/jgit/transport/FetchRequest;->wantIds:Ljava/util/Set;

    return-object v0
.end method
