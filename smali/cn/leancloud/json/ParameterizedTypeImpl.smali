###### Class cn.leancloud.json.ParameterizedTypeImpl (cn.leancloud.json.ParameterizedTypeImpl)
.class public Lcn/leancloud/json/ParameterizedTypeImpl;
.super Ljava/lang/Object;
.source "ParameterizedTypeImpl.java"

# interfaces
.implements Ljava/lang/reflect/ParameterizedType;


# instance fields
.field private final actualTypeArguments:[Ljava/lang/reflect/Type;

.field private final ownerType:Ljava/lang/reflect/Type;

.field private final rawType:Ljava/lang/reflect/Type;


# direct methods
.method public constructor <init>([Ljava/lang/reflect/Type;Ljava/lang/reflect/Type;Ljava/lang/reflect/Type;)V
    .registers 4

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 13
    iput-object p1, p0, Lcn/leancloud/json/ParameterizedTypeImpl;->actualTypeArguments:[Ljava/lang/reflect/Type;

    .line 14
    iput-object p2, p0, Lcn/leancloud/json/ParameterizedTypeImpl;->ownerType:Ljava/lang/reflect/Type;

    .line 15
    iput-object p3, p0, Lcn/leancloud/json/ParameterizedTypeImpl;->rawType:Ljava/lang/reflect/Type;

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

    if-eqz p1, :cond_4e

    .line 33
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-ne v2, v3, :cond_4e

    .line 34
    check-cast p1, Lcn/leancloud/json/ParameterizedTypeImpl;

    .line 35
    iget-object v2, p0, Lcn/leancloud/json/ParameterizedTypeImpl;->actualTypeArguments:[Ljava/lang/reflect/Type;

    iget-object v3, p1, Lcn/leancloud/json/ParameterizedTypeImpl;->actualTypeArguments:[Ljava/lang/reflect/Type;

    invoke-static {v2, v3}, Ljava/util/Arrays;->equals([Ljava/lang/Object;[Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1e

    return v1

    .line 38
    :cond_1e
    iget-object v2, p0, Lcn/leancloud/json/ParameterizedTypeImpl;->ownerType:Ljava/lang/reflect/Type;

    if-eqz v2, :cond_3a

    .line 39
    iget-object v3, p1, Lcn/leancloud/json/ParameterizedTypeImpl;->ownerType:Ljava/lang/reflect/Type;

    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4e

    .line 40
    iget-object v2, p0, Lcn/leancloud/json/ParameterizedTypeImpl;->rawType:Ljava/lang/reflect/Type;

    iget-object p1, p1, Lcn/leancloud/json/ParameterizedTypeImpl;->rawType:Ljava/lang/reflect/Type;

    if-eqz v2, :cond_35

    invoke-virtual {v2, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    goto :goto_39

    :cond_35
    if-nez p1, :cond_38

    goto :goto_39

    :cond_38
    move v0, v1

    :goto_39
    return v0

    .line 42
    :cond_3a
    iget-object v2, p1, Lcn/leancloud/json/ParameterizedTypeImpl;->ownerType:Ljava/lang/reflect/Type;

    if-nez v2, :cond_4e

    .line 43
    iget-object v2, p0, Lcn/leancloud/json/ParameterizedTypeImpl;->rawType:Ljava/lang/reflect/Type;

    iget-object p1, p1, Lcn/leancloud/json/ParameterizedTypeImpl;->rawType:Ljava/lang/reflect/Type;

    if-eqz v2, :cond_49

    invoke-virtual {v2, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    goto :goto_4d

    :cond_49
    if-nez p1, :cond_4c

    goto :goto_4d

    :cond_4c
    move v0, v1

    :goto_4d
    return v0

    :cond_4e
    return v1
.end method

.method public getActualTypeArguments()[Ljava/lang/reflect/Type;
    .registers 2

    .line 19
    iget-object v0, p0, Lcn/leancloud/json/ParameterizedTypeImpl;->actualTypeArguments:[Ljava/lang/reflect/Type;

    return-object v0
.end method

.method public getOwnerType()Ljava/lang/reflect/Type;
    .registers 2

    .line 23
    iget-object v0, p0, Lcn/leancloud/json/ParameterizedTypeImpl;->ownerType:Ljava/lang/reflect/Type;

    return-object v0
.end method

.method public getRawType()Ljava/lang/reflect/Type;
    .registers 2

    .line 27
    iget-object v0, p0, Lcn/leancloud/json/ParameterizedTypeImpl;->rawType:Ljava/lang/reflect/Type;

    return-object v0
.end method

.method public hashCode()I
    .registers 4

    .line 54
    iget-object v0, p0, Lcn/leancloud/json/ParameterizedTypeImpl;->actualTypeArguments:[Ljava/lang/reflect/Type;

    const/4 v1, 0x0

    if-eqz v0, :cond_a

    invoke-static {v0}, Ljava/util/Arrays;->hashCode([Ljava/lang/Object;)I

    move-result v0

    goto :goto_b

    :cond_a
    move v0, v1

    :goto_b
    mul-int/lit8 v0, v0, 0x1f

    .line 55
    iget-object v2, p0, Lcn/leancloud/json/ParameterizedTypeImpl;->ownerType:Ljava/lang/reflect/Type;

    if-eqz v2, :cond_16

    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    goto :goto_17

    :cond_16
    move v2, v1

    :goto_17
    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    .line 56
    iget-object v2, p0, Lcn/leancloud/json/ParameterizedTypeImpl;->rawType:Ljava/lang/reflect/Type;

    if-eqz v2, :cond_22

    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v1

    :cond_22
    add-int/2addr v0, v1

    return v0
.end method
