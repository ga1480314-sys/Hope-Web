###### Class cn.leancloud.query.QueryOperation (cn.leancloud.query.QueryOperation)
.class public Lcn/leancloud/query/QueryOperation;
.super Ljava/lang/Object;
.source "QueryOperation.java"


# static fields
.field public static final AND_OP:Ljava/lang/String; = "$and"

.field public static final EQUAL_OP:Ljava/lang/String; = "__eq"

.field public static final OR_OP:Ljava/lang/String; = "$or"


# instance fields
.field private key:Ljava/lang/String;

.field private op:Ljava/lang/String;

.field private value:Ljava/lang/Object;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V
    .registers 4

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 16
    iput-object p1, p0, Lcn/leancloud/query/QueryOperation;->key:Ljava/lang/String;

    .line 17
    iput-object p2, p0, Lcn/leancloud/query/QueryOperation;->op:Ljava/lang/String;

    .line 18
    iput-object p3, p0, Lcn/leancloud/query/QueryOperation;->value:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    const/4 v1, 0x0

    if-nez p1, :cond_8

    return v1

    .line 88
    :cond_8
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-eq v2, v3, :cond_13

    return v1

    .line 89
    :cond_13
    check-cast p1, Lcn/leancloud/query/QueryOperation;

    .line 90
    iget-object v2, p0, Lcn/leancloud/query/QueryOperation;->key:Ljava/lang/String;

    if-nez v2, :cond_1e

    .line 91
    iget-object v2, p1, Lcn/leancloud/query/QueryOperation;->key:Ljava/lang/String;

    if-eqz v2, :cond_27

    return v1

    .line 92
    :cond_1e
    iget-object v3, p1, Lcn/leancloud/query/QueryOperation;->key:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_27

    return v1

    .line 93
    :cond_27
    iget-object v2, p0, Lcn/leancloud/query/QueryOperation;->op:Ljava/lang/String;

    if-nez v2, :cond_30

    .line 94
    iget-object v2, p1, Lcn/leancloud/query/QueryOperation;->op:Ljava/lang/String;

    if-eqz v2, :cond_39

    return v1

    .line 95
    :cond_30
    iget-object v3, p1, Lcn/leancloud/query/QueryOperation;->op:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_39

    return v1

    .line 96
    :cond_39
    iget-object v2, p0, Lcn/leancloud/query/QueryOperation;->value:Ljava/lang/Object;

    if-nez v2, :cond_42

    .line 97
    iget-object p1, p1, Lcn/leancloud/query/QueryOperation;->value:Ljava/lang/Object;

    if-eqz p1, :cond_4b

    return v1

    .line 98
    :cond_42
    iget-object p1, p1, Lcn/leancloud/query/QueryOperation;->value:Ljava/lang/Object;

    invoke-virtual {v2, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_4b

    return v1

    :cond_4b
    return v0
.end method

.method public getKey()Ljava/lang/String;
    .registers 2

    .line 22
    iget-object v0, p0, Lcn/leancloud/query/QueryOperation;->key:Ljava/lang/String;

    return-object v0
.end method

.method public getOp()Ljava/lang/String;
    .registers 2

    .line 30
    iget-object v0, p0, Lcn/leancloud/query/QueryOperation;->op:Ljava/lang/String;

    return-object v0
.end method

.method public getValue()Ljava/lang/Object;
    .registers 2

    .line 26
    iget-object v0, p0, Lcn/leancloud/query/QueryOperation;->value:Ljava/lang/Object;

    return-object v0
.end method

.method public hashCode()I
    .registers 5

    .line 78
    iget-object v0, p0, Lcn/leancloud/query/QueryOperation;->key:Ljava/lang/String;

    const/4 v1, 0x0

    if-nez v0, :cond_7

    move v0, v1

    goto :goto_b

    :cond_7
    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    :goto_b
    const/16 v2, 0x1f

    add-int/2addr v0, v2

    mul-int/2addr v0, v2

    .line 79
    iget-object v3, p0, Lcn/leancloud/query/QueryOperation;->op:Ljava/lang/String;

    if-nez v3, :cond_15

    move v3, v1

    goto :goto_19

    :cond_15
    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    move-result v3

    :goto_19
    add-int/2addr v0, v3

    mul-int/2addr v0, v2

    .line 80
    iget-object v2, p0, Lcn/leancloud/query/QueryOperation;->value:Ljava/lang/Object;

    if-nez v2, :cond_20

    goto :goto_24

    :cond_20
    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v1

    :goto_24
    add-int/2addr v0, v1

    return v0
.end method

.method public sameOp(Lcn/leancloud/query/QueryOperation;)Z
    .registers 5

    const/4 v0, 0x0

    if-nez p1, :cond_4

    return v0

    .line 57
    :cond_4
    iget-object v1, p0, Lcn/leancloud/query/QueryOperation;->key:Ljava/lang/String;

    if-eqz v1, :cond_13

    iget-object v2, p1, Lcn/leancloud/query/QueryOperation;->key:Ljava/lang/String;

    if-eqz v2, :cond_13

    .line 58
    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1a

    return v0

    :cond_13
    if-nez v1, :cond_32

    .line 61
    iget-object v1, p1, Lcn/leancloud/query/QueryOperation;->key:Ljava/lang/String;

    if-eqz v1, :cond_1a

    goto :goto_32

    .line 64
    :cond_1a
    iget-object v1, p0, Lcn/leancloud/query/QueryOperation;->op:Ljava/lang/String;

    if-eqz v1, :cond_29

    iget-object v2, p1, Lcn/leancloud/query/QueryOperation;->op:Ljava/lang/String;

    if-eqz v2, :cond_29

    .line 65
    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_30

    return v0

    :cond_29
    if-nez v1, :cond_32

    .line 68
    iget-object p1, p1, Lcn/leancloud/query/QueryOperation;->op:Ljava/lang/String;

    if-eqz p1, :cond_30

    goto :goto_32

    :cond_30
    const/4 p1, 0x1

    return p1

    :cond_32
    :goto_32
    return v0
.end method

.method public toResult()Ljava/lang/Object;
    .registers 4

    .line 38
    iget-object v0, p0, Lcn/leancloud/query/QueryOperation;->op:Ljava/lang/String;

    if-eqz v0, :cond_24

    const-string v1, "__eq"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_24

    iget-object v0, p0, Lcn/leancloud/query/QueryOperation;->op:Ljava/lang/String;

    const-string v1, "$or"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_17

    goto :goto_24

    .line 41
    :cond_17
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 42
    iget-object v1, p0, Lcn/leancloud/query/QueryOperation;->op:Ljava/lang/String;

    iget-object v2, p0, Lcn/leancloud/query/QueryOperation;->value:Ljava/lang/Object;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v0

    .line 39
    :cond_24
    :goto_24
    iget-object v0, p0, Lcn/leancloud/query/QueryOperation;->value:Ljava/lang/Object;

    return-object v0
.end method

.method public toResult(Ljava/lang/String;)Ljava/lang/Object;
    .registers 4

    .line 48
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 49
    invoke-virtual {p0}, Lcn/leancloud/query/QueryOperation;->toResult()Ljava/lang/Object;

    move-result-object v1

    invoke-interface {v0, p1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v0
.end method
