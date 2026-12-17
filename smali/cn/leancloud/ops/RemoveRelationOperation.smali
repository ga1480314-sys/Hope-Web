###### Class cn.leancloud.ops.RemoveRelationOperation (cn.leancloud.ops.RemoveRelationOperation)
.class public Lcn/leancloud/ops/RemoveRelationOperation;
.super Lcn/leancloud/ops/BaseOperation;
.source "RemoveRelationOperation.java"


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/Object;)V
    .registers 6

    const/4 v0, 0x0

    const/4 v1, 0x0

    const-string v2, "RemoveRelation"

    .line 9
    invoke-direct {p0, v2, p1, v0, v1}, Lcn/leancloud/ops/BaseOperation;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;Z)V

    .line 10
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcn/leancloud/ops/RemoveRelationOperation;->value:Ljava/lang/Object;

    if-nez p2, :cond_11

    return-void

    .line 14
    :cond_11
    instance-of p1, p2, Ljava/util/Collection;

    if-nez p1, :cond_1d

    .line 15
    iget-object p1, p0, Lcn/leancloud/ops/RemoveRelationOperation;->value:Ljava/lang/Object;

    check-cast p1, Ljava/util/List;

    invoke-interface {p1, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_26

    .line 17
    :cond_1d
    iget-object p1, p0, Lcn/leancloud/ops/RemoveRelationOperation;->value:Ljava/lang/Object;

    check-cast p1, Ljava/util/List;

    check-cast p2, Ljava/util/Collection;

    invoke-interface {p1, p2}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    :goto_26
    return-void
.end method


# virtual methods
.method public apply(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 5

    if-nez p1, :cond_7

    .line 23
    invoke-virtual {p0}, Lcn/leancloud/ops/RemoveRelationOperation;->getValue()Ljava/lang/Object;

    move-result-object p1

    return-object p1

    .line 24
    :cond_7
    instance-of v0, p1, Ljava/util/List;

    if-nez v0, :cond_2d

    instance-of v0, p1, Lcn/leancloud/json/JSONArray;

    if-eqz v0, :cond_10

    goto :goto_2d

    .line 31
    :cond_10
    sget-object v0, Lcn/leancloud/ops/RemoveRelationOperation;->LOGGER:Lcn/leancloud/LCLogger;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "cannot apply AddOperation on non list attribute. targetValueType="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcn/leancloud/LCLogger;->w(Ljava/lang/String;)V

    goto :goto_46

    .line 25
    :cond_2d
    :goto_2d
    iget-object v0, p0, Lcn/leancloud/ops/RemoveRelationOperation;->value:Ljava/lang/Object;

    instance-of v0, v0, Ljava/util/List;

    if-eqz v0, :cond_3e

    .line 26
    move-object v0, p1

    check-cast v0, Ljava/util/Collection;

    iget-object v1, p0, Lcn/leancloud/ops/RemoveRelationOperation;->value:Ljava/lang/Object;

    check-cast v1, Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/Collection;->removeAll(Ljava/util/Collection;)Z

    goto :goto_46

    .line 28
    :cond_3e
    move-object v0, p1

    check-cast v0, Ljava/util/Collection;

    iget-object v1, p0, Lcn/leancloud/ops/RemoveRelationOperation;->value:Ljava/lang/Object;

    invoke-interface {v0, v1}, Ljava/util/Collection;->remove(Ljava/lang/Object;)Z

    :goto_46
    return-object p1
.end method

.method public encode()Ljava/util/Map;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .line 54
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    const-string v1, "__op"

    .line 55
    invoke-virtual {p0}, Lcn/leancloud/ops/RemoveRelationOperation;->getOperation()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 56
    invoke-virtual {p0}, Lcn/leancloud/ops/RemoveRelationOperation;->getValue()Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Lcn/leancloud/ops/RemoveRelationOperation;->encodeObject(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    const-string v2, "objects"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 58
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    .line 59
    invoke-virtual {p0}, Lcn/leancloud/ops/RemoveRelationOperation;->getField()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v1
.end method

.method protected mergeWithPrevious(Lcn/leancloud/ops/ObjectFieldOperation;)Lcn/leancloud/ops/ObjectFieldOperation;
    .registers 6

    .line 37
    instance-of v0, p1, Lcn/leancloud/ops/SetOperation;

    if-nez v0, :cond_3f

    instance-of v0, p1, Lcn/leancloud/ops/DeleteOperation;

    if-eqz v0, :cond_9

    goto :goto_3f

    .line 39
    :cond_9
    instance-of v0, p1, Lcn/leancloud/ops/RemoveRelationOperation;

    if-eqz v0, :cond_1a

    .line 40
    iget-object v0, p0, Lcn/leancloud/ops/RemoveRelationOperation;->value:Ljava/lang/Object;

    check-cast p1, Lcn/leancloud/ops/RemoveRelationOperation;

    iget-object p1, p1, Lcn/leancloud/ops/RemoveRelationOperation;->value:Ljava/lang/Object;

    invoke-virtual {p0, v0, p1}, Lcn/leancloud/ops/RemoveRelationOperation;->concatCollections(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    iput-object p1, p0, Lcn/leancloud/ops/RemoveRelationOperation;->value:Ljava/lang/Object;

    return-object p0

    .line 42
    :cond_1a
    instance-of v0, p1, Lcn/leancloud/ops/AddRelationOperation;

    if-eqz v0, :cond_2f

    .line 43
    new-instance v0, Lcn/leancloud/ops/CompoundOperation;

    iget-object v1, p0, Lcn/leancloud/ops/RemoveRelationOperation;->field:Ljava/lang/String;

    const/4 v2, 0x2

    new-array v2, v2, [Lcn/leancloud/ops/ObjectFieldOperation;

    const/4 v3, 0x0

    aput-object p1, v2, v3

    const/4 p1, 0x1

    aput-object p0, v2, p1

    invoke-direct {v0, v1, v2}, Lcn/leancloud/ops/CompoundOperation;-><init>(Ljava/lang/String;[Lcn/leancloud/ops/ObjectFieldOperation;)V

    return-object v0

    .line 44
    :cond_2f
    instance-of v0, p1, Lcn/leancloud/ops/CompoundOperation;

    if-eqz v0, :cond_3a

    .line 45
    check-cast p1, Lcn/leancloud/ops/CompoundOperation;

    invoke-virtual {p1, p0}, Lcn/leancloud/ops/CompoundOperation;->mergeWithPrevious(Lcn/leancloud/ops/ObjectFieldOperation;)Lcn/leancloud/ops/ObjectFieldOperation;

    move-result-object p1

    return-object p1

    .line 47
    :cond_3a
    invoke-virtual {p0, p0, p1}, Lcn/leancloud/ops/RemoveRelationOperation;->reportIllegalOperations(Lcn/leancloud/ops/ObjectFieldOperation;Lcn/leancloud/ops/ObjectFieldOperation;)V

    .line 48
    sget-object p1, Lcn/leancloud/ops/NullOperation;->gInstance:Lcn/leancloud/ops/NullOperation;

    :cond_3f
    :goto_3f
    return-object p1
.end method
