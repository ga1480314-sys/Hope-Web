###### Class org.eclipse.jgit.transport.LsRefsV2Request (org.eclipse.jgit.transport.LsRefsV2Request)
.class public final Lorg/eclipse/jgit/transport/LsRefsV2Request;
.super Ljava/lang/Object;
.source "LsRefsV2Request.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/transport/LsRefsV2Request$Builder;
    }
.end annotation


# instance fields
.field private final agent:Ljava/lang/String;
    .annotation runtime Lorg/eclipse/jgit/annotations/Nullable;
    .end annotation
.end field

.field private final peel:Z

.field private final refPrefixes:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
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

.field private final symrefs:Z


# direct methods
.method private constructor <init>(Ljava/util/List;ZZLjava/lang/String;Ljava/util/List;)V
    .registers 6
    .param p4    # Ljava/lang/String;
        .annotation runtime Lorg/eclipse/jgit/annotations/Nullable;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;ZZ",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 42
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 45
    iput-object p1, p0, Lorg/eclipse/jgit/transport/LsRefsV2Request;->refPrefixes:Ljava/util/List;

    .line 46
    iput-boolean p2, p0, Lorg/eclipse/jgit/transport/LsRefsV2Request;->symrefs:Z

    .line 47
    iput-boolean p3, p0, Lorg/eclipse/jgit/transport/LsRefsV2Request;->peel:Z

    .line 48
    iput-object p4, p0, Lorg/eclipse/jgit/transport/LsRefsV2Request;->agent:Ljava/lang/String;

    .line 49
    invoke-static {p5}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    iput-object p1, p0, Lorg/eclipse/jgit/transport/LsRefsV2Request;->serverOptions:Ljava/util/List;

    return-void
.end method

.method synthetic constructor <init>(Ljava/util/List;ZZLjava/lang/String;Ljava/util/List;Lorg/eclipse/jgit/transport/LsRefsV2Request;)V
    .registers 7

    .line 42
    invoke-direct/range {p0 .. p5}, Lorg/eclipse/jgit/transport/LsRefsV2Request;-><init>(Ljava/util/List;ZZLjava/lang/String;Ljava/util/List;)V

    return-void
.end method

.method public static builder()Lorg/eclipse/jgit/transport/LsRefsV2Request$Builder;
    .registers 2

    .line 97
    new-instance v0, Lorg/eclipse/jgit/transport/LsRefsV2Request$Builder;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/transport/LsRefsV2Request$Builder;-><init>(Lorg/eclipse/jgit/transport/LsRefsV2Request$Builder;)V

    return-object v0
.end method


# virtual methods
.method public getAgent()Ljava/lang/String;
    .registers 2
    .annotation runtime Lorg/eclipse/jgit/annotations/Nullable;
    .end annotation

    .line 74
    iget-object v0, p0, Lorg/eclipse/jgit/transport/LsRefsV2Request;->agent:Ljava/lang/String;

    return-object v0
.end method

.method public getPeel()Z
    .registers 2

    .line 64
    iget-boolean v0, p0, Lorg/eclipse/jgit/transport/LsRefsV2Request;->peel:Z

    return v0
.end method

.method public getRefPrefixes()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 54
    iget-object v0, p0, Lorg/eclipse/jgit/transport/LsRefsV2Request;->refPrefixes:Ljava/util/List;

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

    .line 92
    iget-object v0, p0, Lorg/eclipse/jgit/transport/LsRefsV2Request;->serverOptions:Ljava/util/List;

    return-object v0
.end method

.method public getSymrefs()Z
    .registers 2

    .line 59
    iget-boolean v0, p0, Lorg/eclipse/jgit/transport/LsRefsV2Request;->symrefs:Z

    return v0
.end method

###### Class org.eclipse.jgit.transport.LsRefsV2Request.Builder (org.eclipse.jgit.transport.LsRefsV2Request$Builder)
.class public final Lorg/eclipse/jgit/transport/LsRefsV2Request$Builder;
.super Ljava/lang/Object;
.source "LsRefsV2Request.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/transport/LsRefsV2Request;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation


# instance fields
.field private agent:Ljava/lang/String;

.field private peel:Z

.field private refPrefixes:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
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

.field private symrefs:Z


# direct methods
.method private constructor <init>()V
    .registers 2

    .line 112
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 102
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lorg/eclipse/jgit/transport/LsRefsV2Request$Builder;->refPrefixes:Ljava/util/List;

    .line 108
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lorg/eclipse/jgit/transport/LsRefsV2Request$Builder;->serverOptions:Ljava/util/List;

    return-void
.end method

.method synthetic constructor <init>(Lorg/eclipse/jgit/transport/LsRefsV2Request$Builder;)V
    .registers 2

    .line 112
    invoke-direct {p0}, Lorg/eclipse/jgit/transport/LsRefsV2Request$Builder;-><init>()V

    return-void
.end method


# virtual methods
.method public addServerOption(Ljava/lang/String;)Lorg/eclipse/jgit/transport/LsRefsV2Request$Builder;
    .registers 3

    .line 154
    iget-object v0, p0, Lorg/eclipse/jgit/transport/LsRefsV2Request$Builder;->serverOptions:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public build()Lorg/eclipse/jgit/transport/LsRefsV2Request;
    .registers 9

    .line 176
    new-instance v7, Lorg/eclipse/jgit/transport/LsRefsV2Request;

    .line 177
    iget-object v0, p0, Lorg/eclipse/jgit/transport/LsRefsV2Request$Builder;->refPrefixes:Ljava/util/List;

    invoke-static {v0}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v1

    iget-boolean v2, p0, Lorg/eclipse/jgit/transport/LsRefsV2Request$Builder;->symrefs:Z

    iget-boolean v3, p0, Lorg/eclipse/jgit/transport/LsRefsV2Request$Builder;->peel:Z

    .line 178
    iget-object v4, p0, Lorg/eclipse/jgit/transport/LsRefsV2Request$Builder;->agent:Ljava/lang/String;

    iget-object v0, p0, Lorg/eclipse/jgit/transport/LsRefsV2Request$Builder;->serverOptions:Ljava/util/List;

    invoke-static {v0}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v5

    const/4 v6, 0x0

    move-object v0, v7

    .line 176
    invoke-direct/range {v0 .. v6}, Lorg/eclipse/jgit/transport/LsRefsV2Request;-><init>(Ljava/util/List;ZZLjava/lang/String;Ljava/util/List;Lorg/eclipse/jgit/transport/LsRefsV2Request;)V

    return-object v7
.end method

.method public setAgent(Ljava/lang/String;)Lorg/eclipse/jgit/transport/LsRefsV2Request$Builder;
    .registers 2
    .param p1    # Ljava/lang/String;
        .annotation runtime Lorg/eclipse/jgit/annotations/Nullable;
        .end annotation
    .end param

    .line 170
    iput-object p1, p0, Lorg/eclipse/jgit/transport/LsRefsV2Request$Builder;->agent:Ljava/lang/String;

    return-object p0
.end method

.method public setPeel(Z)Lorg/eclipse/jgit/transport/LsRefsV2Request$Builder;
    .registers 2

    .line 138
    iput-boolean p1, p0, Lorg/eclipse/jgit/transport/LsRefsV2Request$Builder;->peel:Z

    return-object p0
.end method

.method public setRefPrefixes(Ljava/util/List;)Lorg/eclipse/jgit/transport/LsRefsV2Request$Builder;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
            "Lorg/eclipse/jgit/transport/LsRefsV2Request$Builder;"
        }
    .end annotation

    .line 120
    iput-object p1, p0, Lorg/eclipse/jgit/transport/LsRefsV2Request$Builder;->refPrefixes:Ljava/util/List;

    return-object p0
.end method

.method public setSymrefs(Z)Lorg/eclipse/jgit/transport/LsRefsV2Request$Builder;
    .registers 2

    .line 129
    iput-boolean p1, p0, Lorg/eclipse/jgit/transport/LsRefsV2Request$Builder;->symrefs:Z

    return-object p0
.end method
