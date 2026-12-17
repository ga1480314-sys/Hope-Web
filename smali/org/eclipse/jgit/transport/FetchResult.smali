###### Class org.eclipse.jgit.transport.FetchResult (org.eclipse.jgit.transport.FetchResult)
.class public Lorg/eclipse/jgit/transport/FetchResult;
.super Lorg/eclipse/jgit/transport/OperationResult;
.source "FetchResult.java"


# instance fields
.field private final forMerge:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/eclipse/jgit/transport/FetchHeadRecord;",
            ">;"
        }
    .end annotation
.end field

.field private final submodules:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/eclipse/jgit/transport/FetchResult;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>()V
    .registers 2

    .line 33
    invoke-direct {p0}, Lorg/eclipse/jgit/transport/OperationResult;-><init>()V

    .line 34
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lorg/eclipse/jgit/transport/FetchResult;->forMerge:Ljava/util/List;

    .line 35
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lorg/eclipse/jgit/transport/FetchResult;->submodules:Ljava/util/Map;

    return-void
.end method


# virtual methods
.method add(Lorg/eclipse/jgit/transport/FetchHeadRecord;)V
    .registers 3

    .line 39
    iget-boolean v0, p1, Lorg/eclipse/jgit/transport/FetchHeadRecord;->notForMerge:Z

    if-nez v0, :cond_9

    .line 40
    iget-object v0, p0, Lorg/eclipse/jgit/transport/FetchResult;->forMerge:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_9
    return-void
.end method

.method public addSubmodule(Ljava/lang/String;Lorg/eclipse/jgit/transport/FetchResult;)V
    .registers 4

    .line 53
    iget-object v0, p0, Lorg/eclipse/jgit/transport/FetchResult;->submodules:Ljava/util/Map;

    invoke-interface {v0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public submoduleResults()Ljava/util/Map;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/eclipse/jgit/transport/FetchResult;",
            ">;"
        }
    .end annotation

    .line 64
    iget-object v0, p0, Lorg/eclipse/jgit/transport/FetchResult;->submodules:Ljava/util/Map;

    invoke-static {v0}, Ljava/util/Collections;->unmodifiableMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v0

    return-object v0
.end method
