###### Class cn.leancloud.ops.CompoundOperation (cn.leancloud.ops.CompoundOperation)
.class public Lcn/leancloud/ops/CompoundOperation;
.super Lcn/leancloud/ops/BaseOperation;
.source "CompoundOperation.java"


# instance fields
.field private operations:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcn/leancloud/ops/ObjectFieldOperation;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .registers 5

    const/4 v0, 0x0

    const/4 v1, 0x0

    const-string v2, "Compound"

    .line 11
    invoke-direct {p0, v2, p1, v0, v1}, Lcn/leancloud/ops/BaseOperation;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;Z)V

    .line 8
    new-instance p1, Ljava/util/LinkedList;

    invoke-direct {p1}, Ljava/util/LinkedList;-><init>()V

    iput-object p1, p0, Lcn/leancloud/ops/CompoundOperation;->operations:Ljava/util/List;

    return-void
.end method

.method public varargs constructor <init>(Ljava/lang/String;[Lcn/leancloud/ops/ObjectFieldOperation;)V
    .registers 3

    .line 14
    invoke-direct {p0, p1}, Lcn/leancloud/ops/CompoundOperation;-><init>(Ljava/lang/String;)V

    .line 15
    iget-object p1, p0, Lcn/leancloud/ops/CompoundOperation;->operations:Ljava/util/List;

    invoke-static {p2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p2

    invoke-interface {p1, p2}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    return-void
.end method

.method private encodeHeadOp()Ljava/util/Map;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .line 63
    iget-object v0, p0, Lcn/leancloud/ops/CompoundOperation;->operations:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x1

    if-ge v0, v1, :cond_b

    const/4 v0, 0x0

    return-object v0

    .line 67
    :cond_b
    iget-object v0, p0, Lcn/leancloud/ops/CompoundOperation;->operations:Ljava/util/List;

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcn/leancloud/ops/ObjectFieldOperation;

    invoke-interface {v0}, Lcn/leancloud/ops/ObjectFieldOperation;->encode()Ljava/util/Map;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public apply(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    .line 32
    iget-object v0, p0, Lcn/leancloud/ops/CompoundOperation;->operations:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_17

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcn/leancloud/ops/ObjectFieldOperation;

    .line 33
    invoke-interface {v1, p1}, Lcn/leancloud/ops/ObjectFieldOperation;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    goto :goto_6

    :cond_17
    return-object p1
.end method

.method public checkCircleReference(Ljava/util/Map;)Z
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Lcn/leancloud/LCObject;",
            "Ljava/lang/Boolean;",
            ">;)Z"
        }
    .end annotation

    .line 25
    iget-object v0, p0, Lcn/leancloud/ops/CompoundOperation;->operations:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    :cond_7
    move v2, v1

    :goto_8
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1e

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcn/leancloud/ops/ObjectFieldOperation;

    if-nez v2, :cond_1c

    .line 26
    invoke-interface {v3, p1}, Lcn/leancloud/ops/ObjectFieldOperation;->checkCircleReference(Ljava/util/Map;)Z

    move-result v2

    if-eqz v2, :cond_7

    :cond_1c
    const/4 v2, 0x1

    goto :goto_8

    :cond_1e
    return v2
.end method

.method public encode()Ljava/util/Map;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .line 71
    invoke-direct {p0}, Lcn/leancloud/ops/CompoundOperation;->encodeHeadOp()Ljava/util/Map;

    move-result-object v0

    return-object v0
.end method

.method public encodeRestOp(Lcn/leancloud/LCObject;)Ljava/util/List;
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcn/leancloud/LCObject;",
            ")",
            "Ljava/util/List<",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;>;"
        }
    .end annotation

    .line 44
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    if-nez p1, :cond_8

    return-object v0

    .line 48
    :cond_8
    invoke-virtual {p1}, Lcn/leancloud/LCObject;->getRequestRawEndpoint()Ljava/lang/String;

    move-result-object v1

    .line 49
    invoke-virtual {p1}, Lcn/leancloud/LCObject;->getRequestMethod()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x1

    .line 50
    :goto_11
    iget-object v4, p0, Lcn/leancloud/ops/CompoundOperation;->operations:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    if-ge v3, v4, :cond_35

    .line 51
    iget-object v4, p0, Lcn/leancloud/ops/CompoundOperation;->operations:Ljava/util/List;

    invoke-interface {v4, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcn/leancloud/ops/ObjectFieldOperation;

    .line 52
    invoke-interface {v4}, Lcn/leancloud/ops/ObjectFieldOperation;->encode()Ljava/util/Map;

    move-result-object v4

    .line 54
    invoke-virtual {p1}, Lcn/leancloud/LCObject;->getObjectId()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5, v1, v2, v4}, Lcn/leancloud/ops/Utils;->makeCompletedRequest(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)Ljava/util/Map;

    move-result-object v4

    if-eqz v4, :cond_32

    .line 56
    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_32
    add-int/lit8 v3, v3, 0x1

    goto :goto_11

    :cond_35
    return-object v0
.end method

.method public getSubOperations()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcn/leancloud/ops/ObjectFieldOperation;",
            ">;"
        }
    .end annotation

    .line 19
    iget-object v0, p0, Lcn/leancloud/ops/CompoundOperation;->operations:Ljava/util/List;

    return-object v0
.end method

.method protected mergeWithPrevious(Lcn/leancloud/ops/ObjectFieldOperation;)Lcn/leancloud/ops/ObjectFieldOperation;
    .registers 3

    .line 39
    iget-object v0, p0, Lcn/leancloud/ops/CompoundOperation;->operations:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object p0
.end method
