###### Class cn.leancloud.ops.AddUniqueOperation (cn.leancloud.ops.AddUniqueOperation)
.class public Lcn/leancloud/ops/AddUniqueOperation;
.super Lcn/leancloud/ops/AddOperation;
.source "AddUniqueOperation.java"


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/Object;)V
    .registers 3

    .line 13
    invoke-direct {p0, p1, p2}, Lcn/leancloud/ops/AddOperation;-><init>(Ljava/lang/String;Ljava/lang/Object;)V

    const-string p1, "AddUnique"

    .line 14
    iput-object p1, p0, Lcn/leancloud/ops/AddUniqueOperation;->op:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public apply(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 7

    .line 19
    invoke-super {p0, p1}, Lcn/leancloud/ops/AddOperation;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    if-eqz p1, :cond_50

    .line 21
    instance-of v0, p1, Ljava/util/List;

    if-nez v0, :cond_e

    instance-of v1, p1, Lcn/leancloud/json/JSONArray;

    if-eqz v1, :cond_50

    :cond_e
    const/4 v1, 0x0

    if-eqz v0, :cond_2e

    .line 23
    check-cast p1, Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->toArray()[Ljava/lang/Object;

    move-result-object p1

    .line 24
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 25
    array-length v2, p1

    :goto_1d
    if-ge v1, v2, :cond_51

    aget-object v3, p1, v1

    .line 26
    invoke-interface {v0, v3}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_28

    goto :goto_2b

    .line 29
    :cond_28
    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_2b
    add-int/lit8 v1, v1, 0x1

    goto :goto_1d

    .line 32
    :cond_2e
    check-cast p1, Lcn/leancloud/json/JSONArray;

    invoke-virtual {p1}, Lcn/leancloud/json/JSONArray;->toArray()[Ljava/lang/Object;

    move-result-object v0

    .line 33
    invoke-virtual {p1}, Lcn/leancloud/json/JSONArray;->clear()V

    .line 34
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 35
    array-length v2, v0

    :goto_3d
    if-ge v1, v2, :cond_4e

    aget-object v3, v0, v1

    .line 36
    invoke-interface {p1, v3}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_48

    goto :goto_4b

    .line 39
    :cond_48
    invoke-interface {p1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_4b
    add-int/lit8 v1, v1, 0x1

    goto :goto_3d

    :cond_4e
    move-object v0, p1

    goto :goto_51

    :cond_50
    const/4 v0, 0x0

    :cond_51
    :goto_51
    return-object v0
.end method
