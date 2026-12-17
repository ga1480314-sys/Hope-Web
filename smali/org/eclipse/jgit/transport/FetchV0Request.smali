###### Class org.eclipse.jgit.transport.FetchV0Request (org.eclipse.jgit.transport.FetchV0Request)
.class final Lorg/eclipse/jgit/transport/FetchV0Request;
.super Lorg/eclipse/jgit/transport/FetchRequest;
.source "FetchV0Request.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/transport/FetchV0Request$Builder;
    }
.end annotation


# direct methods
.method constructor <init>(Ljava/util/Set;ILjava/util/Set;Lorg/eclipse/jgit/transport/FilterSpec;Ljava/util/Set;Ljava/lang/String;)V
    .registers 16
    .param p6    # Ljava/lang/String;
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
            ">;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    const/4 v6, 0x0

    .line 33
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v7

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object v5, p5

    move-object v8, p6

    invoke-direct/range {v0 .. v8}, Lorg/eclipse/jgit/transport/FetchRequest;-><init>(Ljava/util/Set;ILjava/util/Set;Lorg/eclipse/jgit/transport/FilterSpec;Ljava/util/Set;ILjava/util/List;Ljava/lang/String;)V

    return-void
.end method

###### Class org.eclipse.jgit.transport.FetchV0Request.Builder (org.eclipse.jgit.transport.FetchV0Request$Builder)
.class final Lorg/eclipse/jgit/transport/FetchV0Request$Builder;
.super Ljava/lang/Object;
.source "FetchV0Request.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/transport/FetchV0Request;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Builder"
.end annotation


# instance fields
.field agent:Ljava/lang/String;

.field final clientCaps:Ljava/util/Set;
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

.field depth:I

.field filterSpec:Lorg/eclipse/jgit/transport/FilterSpec;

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
.method constructor <init>()V
    .registers 2

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 40
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lorg/eclipse/jgit/transport/FetchV0Request$Builder;->wantIds:Ljava/util/Set;

    .line 42
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lorg/eclipse/jgit/transport/FetchV0Request$Builder;->clientShallowCommits:Ljava/util/Set;

    .line 44
    sget-object v0, Lorg/eclipse/jgit/transport/FilterSpec;->NO_FILTER:Lorg/eclipse/jgit/transport/FilterSpec;

    iput-object v0, p0, Lorg/eclipse/jgit/transport/FetchV0Request$Builder;->filterSpec:Lorg/eclipse/jgit/transport/FilterSpec;

    .line 46
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lorg/eclipse/jgit/transport/FetchV0Request$Builder;->clientCaps:Ljava/util/Set;

    return-void
.end method


# virtual methods
.method addClientCapabilities(Ljava/util/Collection;)Lorg/eclipse/jgit/transport/FetchV0Request$Builder;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "Ljava/lang/String;",
            ">;)",
            "Lorg/eclipse/jgit/transport/FetchV0Request$Builder;"
        }
    .end annotation

    .line 87
    iget-object v0, p0, Lorg/eclipse/jgit/transport/FetchV0Request$Builder;->clientCaps:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    return-object p0
.end method

.method addClientShallowCommit(Lorg/eclipse/jgit/lib/ObjectId;)Lorg/eclipse/jgit/transport/FetchV0Request$Builder;
    .registers 3

    .line 76
    iget-object v0, p0, Lorg/eclipse/jgit/transport/FetchV0Request$Builder;->clientShallowCommits:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method addWantId(Lorg/eclipse/jgit/lib/ObjectId;)Lorg/eclipse/jgit/transport/FetchV0Request$Builder;
    .registers 3

    .line 56
    iget-object v0, p0, Lorg/eclipse/jgit/transport/FetchV0Request$Builder;->wantIds:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method build()Lorg/eclipse/jgit/transport/FetchV0Request;
    .registers 9

    .line 112
    new-instance v7, Lorg/eclipse/jgit/transport/FetchV0Request;

    iget-object v1, p0, Lorg/eclipse/jgit/transport/FetchV0Request$Builder;->wantIds:Ljava/util/Set;

    iget v2, p0, Lorg/eclipse/jgit/transport/FetchV0Request$Builder;->depth:I

    iget-object v3, p0, Lorg/eclipse/jgit/transport/FetchV0Request$Builder;->clientShallowCommits:Ljava/util/Set;

    .line 113
    iget-object v4, p0, Lorg/eclipse/jgit/transport/FetchV0Request$Builder;->filterSpec:Lorg/eclipse/jgit/transport/FilterSpec;

    iget-object v5, p0, Lorg/eclipse/jgit/transport/FetchV0Request$Builder;->clientCaps:Ljava/util/Set;

    iget-object v6, p0, Lorg/eclipse/jgit/transport/FetchV0Request$Builder;->agent:Ljava/lang/String;

    move-object v0, v7

    .line 112
    invoke-direct/range {v0 .. v6}, Lorg/eclipse/jgit/transport/FetchV0Request;-><init>(Ljava/util/Set;ILjava/util/Set;Lorg/eclipse/jgit/transport/FilterSpec;Ljava/util/Set;Ljava/lang/String;)V

    return-object v7
.end method

.method setAgent(Ljava/lang/String;)Lorg/eclipse/jgit/transport/FetchV0Request$Builder;
    .registers 2

    .line 97
    iput-object p1, p0, Lorg/eclipse/jgit/transport/FetchV0Request$Builder;->agent:Ljava/lang/String;

    return-object p0
.end method

.method setDepth(I)Lorg/eclipse/jgit/transport/FetchV0Request$Builder;
    .registers 2

    .line 66
    iput p1, p0, Lorg/eclipse/jgit/transport/FetchV0Request$Builder;->depth:I

    return-object p0
.end method

.method setFilterSpec(Lorg/eclipse/jgit/transport/FilterSpec;)Lorg/eclipse/jgit/transport/FetchV0Request$Builder;
    .registers 2

    .line 107
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/eclipse/jgit/transport/FilterSpec;

    iput-object p1, p0, Lorg/eclipse/jgit/transport/FetchV0Request$Builder;->filterSpec:Lorg/eclipse/jgit/transport/FilterSpec;

    return-object p0
.end method
