###### Class cn.leancloud.gson.GsonArray (cn.leancloud.gson.GsonArray)
.class public Lcn/leancloud/gson/GsonArray;
.super Lcn/leancloud/json/JSONArray;
.source "GsonArray.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcn/leancloud/gson/GsonArray$InnerIterator;
    }
.end annotation


# instance fields
.field private gsonArray:Lcom/google/gson/JsonArray;


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 50
    invoke-direct {p0}, Lcn/leancloud/json/JSONArray;-><init>()V

    .line 51
    new-instance v0, Lcom/google/gson/JsonArray;

    invoke-direct {v0}, Lcom/google/gson/JsonArray;-><init>()V

    iput-object v0, p0, Lcn/leancloud/gson/GsonArray;->gsonArray:Lcom/google/gson/JsonArray;

    return-void
.end method

.method public constructor <init>(Lcom/google/gson/JsonArray;)V
    .registers 2

    .line 40
    invoke-direct {p0}, Lcn/leancloud/json/JSONArray;-><init>()V

    .line 41
    iput-object p1, p0, Lcn/leancloud/gson/GsonArray;->gsonArray:Lcom/google/gson/JsonArray;

    return-void
.end method

.method public constructor <init>(Ljava/util/List;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    .line 43
    invoke-direct {p0}, Lcn/leancloud/json/JSONArray;-><init>()V

    .line 44
    new-instance v0, Lcom/google/gson/JsonArray;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    invoke-direct {v0, v1}, Lcom/google/gson/JsonArray;-><init>(I)V

    iput-object v0, p0, Lcn/leancloud/gson/GsonArray;->gsonArray:Lcom/google/gson/JsonArray;

    .line 45
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_12
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_26

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    .line 46
    iget-object v1, p0, Lcn/leancloud/gson/GsonArray;->gsonArray:Lcom/google/gson/JsonArray;

    invoke-static {v0}, Lcn/leancloud/gson/GsonWrapper;->toJsonElement(Ljava/lang/Object;)Lcom/google/gson/JsonElement;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/google/gson/JsonArray;->add(Lcom/google/gson/JsonElement;)V

    goto :goto_12

    :cond_26
    return-void
.end method

.method private getElement(I)Lcom/google/gson/JsonElement;
    .registers 3

    .line 274
    invoke-virtual {p0}, Lcn/leancloud/gson/GsonArray;->size()I

    move-result v0

    if-lt p1, v0, :cond_8

    const/4 p1, 0x0

    return-object p1

    .line 277
    :cond_8
    iget-object v0, p0, Lcn/leancloud/gson/GsonArray;->gsonArray:Lcom/google/gson/JsonArray;

    invoke-virtual {v0, p1}, Lcom/google/gson/JsonArray;->get(I)Lcom/google/gson/JsonElement;

    move-result-object p1

    return-object p1
.end method


# virtual methods
.method public add(ILjava/lang/Object;)V
    .registers 4

    .line 185
    iget-object v0, p0, Lcn/leancloud/gson/GsonArray;->gsonArray:Lcom/google/gson/JsonArray;

    invoke-virtual {v0, p1}, Lcom/google/gson/JsonArray;->get(I)Lcom/google/gson/JsonElement;

    move-result-object p1

    .line 186
    invoke-virtual {p1}, Lcom/google/gson/JsonElement;->isJsonArray()Z

    move-result v0

    if-eqz v0, :cond_15

    .line 187
    check-cast p1, Lcom/google/gson/JsonArray;

    invoke-static {p2}, Lcn/leancloud/gson/GsonWrapper;->toJsonElement(Ljava/lang/Object;)Lcom/google/gson/JsonElement;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/google/gson/JsonArray;->add(Lcom/google/gson/JsonElement;)V

    :cond_15
    return-void
.end method

.method public add(Ljava/lang/Object;)Z
    .registers 3

    .line 92
    iget-object v0, p0, Lcn/leancloud/gson/GsonArray;->gsonArray:Lcom/google/gson/JsonArray;

    invoke-static {p1}, Lcn/leancloud/gson/GsonWrapper;->toJsonElement(Ljava/lang/Object;)Lcom/google/gson/JsonElement;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/google/gson/JsonArray;->add(Lcom/google/gson/JsonElement;)V

    const/4 p1, 0x1

    return p1
.end method

.method public addAll(ILjava/util/Collection;)Z
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/Collection<",
            "+",
            "Ljava/lang/Object;",
            ">;)Z"
        }
    .end annotation

    .line 132
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    const-string p2, "addAll with specified index."

    invoke-direct {p1, p2}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public addAll(Ljava/util/Collection;)Z
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "+",
            "Ljava/lang/Object;",
            ">;)Z"
        }
    .end annotation

    .line 120
    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_4
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_18

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    .line 121
    iget-object v1, p0, Lcn/leancloud/gson/GsonArray;->gsonArray:Lcom/google/gson/JsonArray;

    invoke-static {v0}, Lcn/leancloud/gson/GsonWrapper;->toJsonElement(Ljava/lang/Object;)Lcom/google/gson/JsonElement;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/google/gson/JsonArray;->add(Lcom/google/gson/JsonElement;)V

    goto :goto_4

    :cond_18
    const/4 p1, 0x1

    return p1
.end method

.method public clear()V
    .registers 4

    .line 162
    invoke-virtual {p0}, Lcn/leancloud/gson/GsonArray;->size()I

    move-result v0

    :goto_4
    const/4 v1, 0x1

    if-lt v0, v1, :cond_11

    .line 164
    iget-object v1, p0, Lcn/leancloud/gson/GsonArray;->gsonArray:Lcom/google/gson/JsonArray;

    add-int/lit8 v2, v0, -0x1

    invoke-virtual {v1, v2}, Lcom/google/gson/JsonArray;->remove(I)Lcom/google/gson/JsonElement;

    add-int/lit8 v0, v0, -0x1

    goto :goto_4

    :cond_11
    return-void
.end method

.method public clone()Ljava/lang/Object;
    .registers 3

    .line 410
    new-instance v0, Lcn/leancloud/gson/GsonArray;

    iget-object v1, p0, Lcn/leancloud/gson/GsonArray;->gsonArray:Lcom/google/gson/JsonArray;

    invoke-virtual {v1}, Lcom/google/gson/JsonArray;->deepCopy()Lcom/google/gson/JsonArray;

    move-result-object v1

    invoke-direct {v0, v1}, Lcn/leancloud/gson/GsonArray;-><init>(Lcom/google/gson/JsonArray;)V

    return-object v0
.end method

.method public contains(Ljava/lang/Object;)Z
    .registers 3

    .line 65
    invoke-static {p1}, Lcn/leancloud/gson/GsonWrapper;->toJsonElement(Ljava/lang/Object;)Lcom/google/gson/JsonElement;

    move-result-object p1

    .line 66
    iget-object v0, p0, Lcn/leancloud/gson/GsonArray;->gsonArray:Lcom/google/gson/JsonArray;

    invoke-virtual {v0, p1}, Lcom/google/gson/JsonArray;->contains(Lcom/google/gson/JsonElement;)Z

    move-result p1

    return p1
.end method

.method public containsAll(Ljava/util/Collection;)Z
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "+",
            "Ljava/lang/Object;",
            ">;)Z"
        }
    .end annotation

    .line 111
    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_4
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1c

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    .line 112
    iget-object v1, p0, Lcn/leancloud/gson/GsonArray;->gsonArray:Lcom/google/gson/JsonArray;

    invoke-static {v0}, Lcn/leancloud/gson/GsonWrapper;->toJsonElement(Ljava/lang/Object;)Lcom/google/gson/JsonElement;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/google/gson/JsonArray;->contains(Lcom/google/gson/JsonElement;)Z

    move-result v0

    if-nez v0, :cond_4

    const/4 p1, 0x0

    return p1

    :cond_1c
    const/4 p1, 0x1

    return p1
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 4

    const/4 v0, 0x0

    if-nez p1, :cond_4

    return v0

    :cond_4
    if-ne p1, p0, :cond_8

    const/4 p1, 0x1

    return p1

    .line 420
    :cond_8
    instance-of v1, p1, Lcn/leancloud/gson/GsonArray;

    if-nez v1, :cond_d

    return v0

    .line 424
    :cond_d
    iget-object v0, p0, Lcn/leancloud/gson/GsonArray;->gsonArray:Lcom/google/gson/JsonArray;

    check-cast p1, Lcn/leancloud/gson/GsonArray;

    iget-object p1, p1, Lcn/leancloud/gson/GsonArray;->gsonArray:Lcom/google/gson/JsonArray;

    invoke-virtual {v0, p1}, Lcom/google/gson/JsonArray;->equals(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public fluentAdd(ILjava/lang/Object;)Lcn/leancloud/json/JSONArray;
    .registers 3

    .line 192
    invoke-virtual {p0, p1, p2}, Lcn/leancloud/gson/GsonArray;->add(ILjava/lang/Object;)V

    return-object p0
.end method

.method public fluentAdd(Ljava/lang/Object;)Lcn/leancloud/json/JSONArray;
    .registers 2

    .line 97
    invoke-virtual {p0, p1}, Lcn/leancloud/gson/GsonArray;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public fluentAddAll(ILjava/util/Collection;)Lcn/leancloud/json/JSONArray;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/Collection<",
            "+",
            "Ljava/lang/Object;",
            ">;)",
            "Lcn/leancloud/json/JSONArray;"
        }
    .end annotation

    .line 136
    invoke-virtual {p0, p1, p2}, Lcn/leancloud/gson/GsonArray;->addAll(ILjava/util/Collection;)Z

    return-object p0
.end method

.method public fluentAddAll(Ljava/util/Collection;)Lcn/leancloud/json/JSONArray;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "+",
            "Ljava/lang/Object;",
            ">;)",
            "Lcn/leancloud/json/JSONArray;"
        }
    .end annotation

    .line 127
    invoke-virtual {p0, p1}, Lcn/leancloud/gson/GsonArray;->addAll(Ljava/util/Collection;)Z

    return-object p0
.end method

.method public fluentClear()Lcn/leancloud/json/JSONArray;
    .registers 1

    .line 170
    invoke-virtual {p0}, Lcn/leancloud/gson/GsonArray;->clear()V

    return-object p0
.end method

.method public fluentRemove(I)Lcn/leancloud/json/JSONArray;
    .registers 2

    .line 201
    invoke-virtual {p0, p1}, Lcn/leancloud/gson/GsonArray;->remove(I)Ljava/lang/Object;

    return-object p0
.end method

.method public fluentRemove(Ljava/lang/Object;)Lcn/leancloud/json/JSONArray;
    .registers 2

    .line 106
    invoke-virtual {p0, p1}, Lcn/leancloud/gson/GsonArray;->remove(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public fluentRemoveAll(Ljava/util/Collection;)Lcn/leancloud/json/JSONArray;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "*>;)",
            "Lcn/leancloud/json/JSONArray;"
        }
    .end annotation

    .line 148
    invoke-virtual {p0, p1}, Lcn/leancloud/gson/GsonArray;->removeAll(Ljava/util/Collection;)Z

    return-object p0
.end method

.method public fluentRetainAll(Ljava/util/Collection;)Lcn/leancloud/json/JSONArray;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "*>;)",
            "Lcn/leancloud/json/JSONArray;"
        }
    .end annotation

    .line 157
    invoke-virtual {p0, p1}, Lcn/leancloud/gson/GsonArray;->retainAll(Ljava/util/Collection;)Z

    return-object p0
.end method

.method public fluentSet(ILjava/lang/Object;)Lcn/leancloud/json/JSONArray;
    .registers 3

    .line 180
    invoke-virtual {p0, p1, p2}, Lcn/leancloud/gson/GsonArray;->set(ILjava/lang/Object;)Ljava/lang/Object;

    return-object p0
.end method

.method public get(I)Ljava/lang/Object;
    .registers 2

    .line 242
    invoke-direct {p0, p1}, Lcn/leancloud/gson/GsonArray;->getElement(I)Lcom/google/gson/JsonElement;

    move-result-object p1

    invoke-static {p1}, Lcn/leancloud/gson/GsonWrapper;->toJavaObject(Lcom/google/gson/JsonElement;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public getBigDecimal(I)Ljava/math/BigDecimal;
    .registers 2

    .line 365
    invoke-direct {p0, p1}, Lcn/leancloud/gson/GsonArray;->getElement(I)Lcom/google/gson/JsonElement;

    move-result-object p1

    if-nez p1, :cond_8

    const/4 p1, 0x0

    return-object p1

    .line 369
    :cond_8
    invoke-virtual {p1}, Lcom/google/gson/JsonElement;->getAsBigDecimal()Ljava/math/BigDecimal;

    move-result-object p1

    return-object p1
.end method

.method public getBigInteger(I)Ljava/math/BigInteger;
    .registers 2

    .line 373
    invoke-direct {p0, p1}, Lcn/leancloud/gson/GsonArray;->getElement(I)Lcom/google/gson/JsonElement;

    move-result-object p1

    if-nez p1, :cond_8

    const/4 p1, 0x0

    return-object p1

    .line 377
    :cond_8
    invoke-virtual {p1}, Lcom/google/gson/JsonElement;->getAsBigInteger()Ljava/math/BigInteger;

    move-result-object p1

    return-object p1
.end method

.method public getBoolean(I)Ljava/lang/Boolean;
    .registers 2

    .line 281
    invoke-direct {p0, p1}, Lcn/leancloud/gson/GsonArray;->getElement(I)Lcom/google/gson/JsonElement;

    move-result-object p1

    if-nez p1, :cond_c

    const/4 p1, 0x0

    .line 283
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    .line 285
    :cond_c
    invoke-virtual {p1}, Lcom/google/gson/JsonElement;->getAsBoolean()Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1
.end method

.method public getBooleanValue(I)Z
    .registers 2

    .line 289
    invoke-virtual {p0, p1}, Lcn/leancloud/gson/GsonArray;->getBoolean(I)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    return p1
.end method

.method public getByte(I)Ljava/lang/Byte;
    .registers 2

    .line 293
    invoke-direct {p0, p1}, Lcn/leancloud/gson/GsonArray;->getElement(I)Lcom/google/gson/JsonElement;

    move-result-object p1

    if-nez p1, :cond_c

    const/4 p1, 0x0

    .line 295
    invoke-static {p1}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p1

    return-object p1

    .line 297
    :cond_c
    invoke-virtual {p1}, Lcom/google/gson/JsonElement;->getAsByte()B

    move-result p1

    invoke-static {p1}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p1

    return-object p1
.end method

.method public getByteValue(I)B
    .registers 2

    .line 301
    invoke-virtual {p0, p1}, Lcn/leancloud/gson/GsonArray;->getByte(I)Ljava/lang/Byte;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Byte;->byteValue()B

    move-result p1

    return p1
.end method

.method public getDate(I)Ljava/util/Date;
    .registers 2

    .line 389
    invoke-virtual {p0, p1}, Lcn/leancloud/gson/GsonArray;->get(I)Ljava/lang/Object;

    move-result-object p1

    .line 390
    invoke-static {p1}, Lcn/leancloud/gson/GsonWrapper;->castToDate(Ljava/lang/Object;)Ljava/util/Date;

    move-result-object p1

    return-object p1
.end method

.method public getDouble(I)Ljava/lang/Double;
    .registers 4

    .line 353
    invoke-direct {p0, p1}, Lcn/leancloud/gson/GsonArray;->getElement(I)Lcom/google/gson/JsonElement;

    move-result-object p1

    if-nez p1, :cond_d

    const-wide/16 v0, 0x0

    .line 355
    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p1

    return-object p1

    .line 357
    :cond_d
    invoke-virtual {p1}, Lcom/google/gson/JsonElement;->getAsDouble()D

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p1

    return-object p1
.end method

.method public getDoubleValue(I)D
    .registers 4

    .line 361
    invoke-virtual {p0, p1}, Lcn/leancloud/gson/GsonArray;->getDouble(I)Ljava/lang/Double;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v0

    return-wide v0
.end method

.method public getFloat(I)Ljava/lang/Float;
    .registers 2

    .line 341
    invoke-direct {p0, p1}, Lcn/leancloud/gson/GsonArray;->getElement(I)Lcom/google/gson/JsonElement;

    move-result-object p1

    if-nez p1, :cond_c

    const/4 p1, 0x0

    .line 343
    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    return-object p1

    .line 345
    :cond_c
    invoke-virtual {p1}, Lcom/google/gson/JsonElement;->getAsFloat()F

    move-result p1

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    return-object p1
.end method

.method public getFloatValue(I)F
    .registers 2

    .line 349
    invoke-virtual {p0, p1}, Lcn/leancloud/gson/GsonArray;->getFloat(I)Ljava/lang/Float;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    return p1
.end method

.method public getIntValue(I)I
    .registers 2

    .line 325
    invoke-virtual {p0, p1}, Lcn/leancloud/gson/GsonArray;->getInteger(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    return p1
.end method

.method public getInteger(I)Ljava/lang/Integer;
    .registers 2

    .line 317
    invoke-direct {p0, p1}, Lcn/leancloud/gson/GsonArray;->getElement(I)Lcom/google/gson/JsonElement;

    move-result-object p1

    if-nez p1, :cond_c

    const/4 p1, 0x0

    .line 319
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    return-object p1

    .line 321
    :cond_c
    invoke-virtual {p1}, Lcom/google/gson/JsonElement;->getAsInt()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    return-object p1
.end method

.method public getJSONArray(I)Lcn/leancloud/json/JSONArray;
    .registers 3

    .line 254
    invoke-direct {p0, p1}, Lcn/leancloud/gson/GsonArray;->getElement(I)Lcom/google/gson/JsonElement;

    move-result-object p1

    if-eqz p1, :cond_17

    .line 255
    invoke-virtual {p1}, Lcom/google/gson/JsonElement;->isJsonArray()Z

    move-result v0

    if-nez v0, :cond_d

    goto :goto_17

    .line 258
    :cond_d
    new-instance v0, Lcn/leancloud/gson/GsonArray;

    invoke-virtual {p1}, Lcom/google/gson/JsonElement;->getAsJsonArray()Lcom/google/gson/JsonArray;

    move-result-object p1

    invoke-direct {v0, p1}, Lcn/leancloud/gson/GsonArray;-><init>(Lcom/google/gson/JsonArray;)V

    return-object v0

    :cond_17
    :goto_17
    const/4 p1, 0x0

    return-object p1
.end method

.method public getJSONObject(I)Lcn/leancloud/json/JSONObject;
    .registers 3

    .line 246
    invoke-direct {p0, p1}, Lcn/leancloud/gson/GsonArray;->getElement(I)Lcom/google/gson/JsonElement;

    move-result-object p1

    if-eqz p1, :cond_17

    .line 247
    invoke-virtual {p1}, Lcom/google/gson/JsonElement;->isJsonObject()Z

    move-result v0

    if-nez v0, :cond_d

    goto :goto_17

    .line 250
    :cond_d
    new-instance v0, Lcn/leancloud/gson/GsonObject;

    invoke-virtual {p1}, Lcom/google/gson/JsonElement;->getAsJsonObject()Lcom/google/gson/JsonObject;

    move-result-object p1

    invoke-direct {v0, p1}, Lcn/leancloud/gson/GsonObject;-><init>(Lcom/google/gson/JsonObject;)V

    return-object v0

    :cond_17
    :goto_17
    const/4 p1, 0x0

    return-object p1
.end method

.method public getLong(I)Ljava/lang/Long;
    .registers 4

    .line 329
    invoke-direct {p0, p1}, Lcn/leancloud/gson/GsonArray;->getElement(I)Lcom/google/gson/JsonElement;

    move-result-object p1

    if-nez p1, :cond_d

    const-wide/16 v0, 0x0

    .line 331
    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    return-object p1

    .line 333
    :cond_d
    invoke-virtual {p1}, Lcom/google/gson/JsonElement;->getAsLong()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public getLongValue(I)J
    .registers 4

    .line 337
    invoke-virtual {p0, p1}, Lcn/leancloud/gson/GsonArray;->getLong(I)Ljava/lang/Long;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    return-wide v0
.end method

.method public getObject(ILjava/lang/Class;)Ljava/lang/Object;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(I",
            "Ljava/lang/Class<",
            "TT;>;)TT;"
        }
    .end annotation

    .line 262
    invoke-direct {p0, p1}, Lcn/leancloud/gson/GsonArray;->getElement(I)Lcom/google/gson/JsonElement;

    move-result-object p1

    if-nez p1, :cond_8

    const/4 p1, 0x0

    return-object p1

    .line 266
    :cond_8
    invoke-static {p1, p2}, Lcn/leancloud/gson/GsonWrapper;->toJavaObject(Lcom/google/gson/JsonElement;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public getObject(ILjava/lang/reflect/Type;)Ljava/lang/Object;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(I",
            "Ljava/lang/reflect/Type;",
            ")TT;"
        }
    .end annotation

    .line 270
    invoke-static {p2}, Lcom/google/gson/reflect/TypeToken;->get(Ljava/lang/reflect/Type;)Lcom/google/gson/reflect/TypeToken;

    move-result-object p2

    invoke-virtual {p2}, Lcom/google/gson/reflect/TypeToken;->getRawType()Ljava/lang/Class;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lcn/leancloud/gson/GsonArray;->getObject(ILjava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public getRawObject()Lcom/google/gson/JsonArray;
    .registers 2

    .line 55
    iget-object v0, p0, Lcn/leancloud/gson/GsonArray;->gsonArray:Lcom/google/gson/JsonArray;

    return-object v0
.end method

.method public getShort(I)Ljava/lang/Short;
    .registers 2

    .line 305
    invoke-direct {p0, p1}, Lcn/leancloud/gson/GsonArray;->getElement(I)Lcom/google/gson/JsonElement;

    move-result-object p1

    if-nez p1, :cond_c

    const/4 p1, 0x0

    .line 307
    invoke-static {p1}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object p1

    return-object p1

    .line 309
    :cond_c
    invoke-virtual {p1}, Lcom/google/gson/JsonElement;->getAsShort()S

    move-result p1

    invoke-static {p1}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object p1

    return-object p1
.end method

.method public getShortValue(I)S
    .registers 2

    .line 313
    invoke-virtual {p0, p1}, Lcn/leancloud/gson/GsonArray;->getShort(I)Ljava/lang/Short;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Short;->shortValue()S

    move-result p1

    return p1
.end method

.method public getSqlDate(I)Ljava/sql/Date;
    .registers 3

    .line 394
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    const-string v0, "getSqlDate is not supported."

    invoke-direct {p1, v0}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public getString(I)Ljava/lang/String;
    .registers 2

    .line 381
    invoke-direct {p0, p1}, Lcn/leancloud/gson/GsonArray;->getElement(I)Lcom/google/gson/JsonElement;

    move-result-object p1

    if-nez p1, :cond_8

    const/4 p1, 0x0

    return-object p1

    .line 385
    :cond_8
    invoke-virtual {p1}, Lcom/google/gson/JsonElement;->getAsString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public getTimestamp(I)Ljava/sql/Timestamp;
    .registers 3

    .line 398
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    const-string v0, "getTimestamp is not supported."

    invoke-direct {p1, v0}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public hashCode()I
    .registers 2

    .line 428
    iget-object v0, p0, Lcn/leancloud/gson/GsonArray;->gsonArray:Lcom/google/gson/JsonArray;

    invoke-virtual {v0}, Lcom/google/gson/JsonArray;->hashCode()I

    move-result v0

    return v0
.end method

.method public indexOf(Ljava/lang/Object;)I
    .registers 4

    .line 206
    invoke-static {p1}, Lcn/leancloud/gson/GsonWrapper;->toJsonElement(Ljava/lang/Object;)Lcom/google/gson/JsonElement;

    move-result-object p1

    const/4 v0, 0x0

    .line 207
    :goto_5
    invoke-virtual {p0}, Lcn/leancloud/gson/GsonArray;->size()I

    move-result v1

    if-ge v0, v1, :cond_1b

    .line 208
    iget-object v1, p0, Lcn/leancloud/gson/GsonArray;->gsonArray:Lcom/google/gson/JsonArray;

    invoke-virtual {v1, v0}, Lcom/google/gson/JsonArray;->get(I)Lcom/google/gson/JsonElement;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_18

    return v0

    :cond_18
    add-int/lit8 v0, v0, 0x1

    goto :goto_5

    :cond_1b
    const/4 p1, -0x1

    return p1
.end method

.method public isEmpty()Z
    .registers 2

    .line 62
    invoke-virtual {p0}, Lcn/leancloud/gson/GsonArray;->size()I

    move-result v0

    if-gtz v0, :cond_8

    const/4 v0, 0x1

    goto :goto_9

    :cond_8
    const/4 v0, 0x0

    :goto_9
    return v0
.end method

.method public iterator()Ljava/util/Iterator;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .line 70
    new-instance v0, Lcn/leancloud/gson/GsonArray$InnerIterator;

    iget-object v1, p0, Lcn/leancloud/gson/GsonArray;->gsonArray:Lcom/google/gson/JsonArray;

    invoke-virtual {v1}, Lcom/google/gson/JsonArray;->iterator()Ljava/util/Iterator;

    move-result-object v1

    invoke-direct {v0, v1}, Lcn/leancloud/gson/GsonArray$InnerIterator;-><init>(Ljava/util/Iterator;)V

    return-object v0
.end method

.method public lastIndexOf(Ljava/lang/Object;)I
    .registers 4

    .line 216
    invoke-static {p1}, Lcn/leancloud/gson/GsonWrapper;->toJsonElement(Ljava/lang/Object;)Lcom/google/gson/JsonElement;

    move-result-object p1

    .line 217
    invoke-virtual {p0}, Lcn/leancloud/gson/GsonArray;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    :goto_a
    if-ltz v0, :cond_1c

    .line 218
    iget-object v1, p0, Lcn/leancloud/gson/GsonArray;->gsonArray:Lcom/google/gson/JsonArray;

    invoke-virtual {v1, v0}, Lcom/google/gson/JsonArray;->get(I)Lcom/google/gson/JsonElement;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_19

    return v0

    :cond_19
    add-int/lit8 v0, v0, -0x1

    goto :goto_a

    :cond_1c
    const/4 p1, -0x1

    return p1
.end method

.method public listIterator()Ljava/util/ListIterator;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ListIterator<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .line 226
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "remove"

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public listIterator(I)Ljava/util/ListIterator;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/ListIterator<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .line 230
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    const-string v0, "remove"

    invoke-direct {p1, v0}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public remove(I)Ljava/lang/Object;
    .registers 3

    .line 197
    iget-object v0, p0, Lcn/leancloud/gson/GsonArray;->gsonArray:Lcom/google/gson/JsonArray;

    invoke-virtual {v0, p1}, Lcom/google/gson/JsonArray;->remove(I)Lcom/google/gson/JsonElement;

    move-result-object p1

    return-object p1
.end method

.method public remove(Ljava/lang/Object;)Z
    .registers 3

    .line 102
    iget-object v0, p0, Lcn/leancloud/gson/GsonArray;->gsonArray:Lcom/google/gson/JsonArray;

    invoke-static {p1}, Lcn/leancloud/gson/GsonWrapper;->toJsonElement(Ljava/lang/Object;)Lcom/google/gson/JsonElement;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/google/gson/JsonArray;->remove(Lcom/google/gson/JsonElement;)Z

    move-result p1

    return p1
.end method

.method public removeAll(Ljava/util/Collection;)Z
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "+",
            "Ljava/lang/Object;",
            ">;)Z"
        }
    .end annotation

    .line 141
    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_4
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_18

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    .line 142
    iget-object v1, p0, Lcn/leancloud/gson/GsonArray;->gsonArray:Lcom/google/gson/JsonArray;

    invoke-static {v0}, Lcn/leancloud/gson/GsonWrapper;->toJsonElement(Ljava/lang/Object;)Lcom/google/gson/JsonElement;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/google/gson/JsonArray;->remove(Lcom/google/gson/JsonElement;)Z

    goto :goto_4

    :cond_18
    const/4 p1, 0x1

    return p1
.end method

.method public retainAll(Ljava/util/Collection;)Z
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "*>;)Z"
        }
    .end annotation

    const/4 p1, 0x0

    return p1
.end method

.method public set(ILjava/lang/Object;)Ljava/lang/Object;
    .registers 5

    .line 175
    iget-object v0, p0, Lcn/leancloud/gson/GsonArray;->gsonArray:Lcom/google/gson/JsonArray;

    invoke-static {p2}, Lcn/leancloud/gson/GsonWrapper;->toJsonElement(Ljava/lang/Object;)Lcom/google/gson/JsonElement;

    move-result-object v1

    invoke-virtual {v0, p1, v1}, Lcom/google/gson/JsonArray;->set(ILcom/google/gson/JsonElement;)Lcom/google/gson/JsonElement;

    return-object p2
.end method

.method public size()I
    .registers 2

    .line 58
    iget-object v0, p0, Lcn/leancloud/gson/GsonArray;->gsonArray:Lcom/google/gson/JsonArray;

    invoke-virtual {v0}, Lcom/google/gson/JsonArray;->size()I

    move-result v0

    return v0
.end method

.method public subList(II)Ljava/util/List;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II)",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .line 234
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    :goto_5
    if-ltz p1, :cond_1f

    .line 235
    invoke-virtual {p0}, Lcn/leancloud/gson/GsonArray;->size()I

    move-result v1

    if-ge p1, v1, :cond_1f

    if-ge p1, p2, :cond_1f

    .line 236
    iget-object v1, p0, Lcn/leancloud/gson/GsonArray;->gsonArray:Lcom/google/gson/JsonArray;

    invoke-virtual {v1, p1}, Lcom/google/gson/JsonArray;->get(I)Lcom/google/gson/JsonElement;

    move-result-object v1

    invoke-static {v1}, Lcn/leancloud/gson/GsonWrapper;->toJavaObject(Lcom/google/gson/JsonElement;)Ljava/lang/Object;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 p1, p1, 0x1

    goto :goto_5

    :cond_1f
    return-object v0
.end method

.method public toArray()[Ljava/lang/Object;
    .registers 4

    .line 74
    new-instance v0, Ljava/util/ArrayList;

    invoke-virtual {p0}, Lcn/leancloud/gson/GsonArray;->size()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 75
    invoke-virtual {p0}, Lcn/leancloud/gson/GsonArray;->iterator()Ljava/util/Iterator;

    move-result-object v1

    .line 76
    :goto_d
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1b

    .line 77
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_d

    .line 79
    :cond_1b
    invoke-interface {v0}, Ljava/util/List;->toArray()[Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public toArray([Ljava/lang/Object;)[Ljava/lang/Object;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">([TT;)[TT;"
        }
    .end annotation

    .line 83
    new-instance v0, Ljava/util/ArrayList;

    invoke-virtual {p0}, Lcn/leancloud/gson/GsonArray;->size()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 84
    invoke-virtual {p0}, Lcn/leancloud/gson/GsonArray;->iterator()Ljava/util/Iterator;

    move-result-object v1

    .line 85
    :goto_d
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1b

    .line 86
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_d

    .line 88
    :cond_1b
    invoke-interface {v0, p1}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public toJSONString()Ljava/lang/String;
    .registers 2

    .line 432
    iget-object v0, p0, Lcn/leancloud/gson/GsonArray;->gsonArray:Lcom/google/gson/JsonArray;

    invoke-virtual {v0}, Lcom/google/gson/JsonArray;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public toJavaList(Ljava/lang/Class;)Ljava/util/List;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/Class<",
            "TT;>;)",
            "Ljava/util/List<",
            "TT;>;"
        }
    .end annotation

    .line 402
    new-instance v0, Ljava/util/ArrayList;

    invoke-virtual {p0}, Lcn/leancloud/gson/GsonArray;->size()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    const/4 v1, 0x0

    .line 403
    :goto_a
    invoke-virtual {p0}, Lcn/leancloud/gson/GsonArray;->size()I

    move-result v2

    if-ge v1, v2, :cond_1a

    .line 404
    invoke-virtual {p0, v1, p1}, Lcn/leancloud/gson/GsonArray;->getObject(ILjava/lang/Class;)Ljava/lang/Object;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_a

    :cond_1a
    return-object v0
.end method

###### Class cn.leancloud.gson.GsonArray.InnerIterator (cn.leancloud.gson.GsonArray$InnerIterator)
.class Lcn/leancloud/gson/GsonArray$InnerIterator;
.super Ljava/lang/Object;
.source "GsonArray.java"

# interfaces
.implements Ljava/util/Iterator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcn/leancloud/gson/GsonArray;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "InnerIterator"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Iterator<",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation


# instance fields
.field private gsonIterator:Ljava/util/Iterator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Iterator<",
            "Lcom/google/gson/JsonElement;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/util/Iterator;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Iterator<",
            "Lcom/google/gson/JsonElement;",
            ">;)V"
        }
    .end annotation

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 19
    iput-object p1, p0, Lcn/leancloud/gson/GsonArray$InnerIterator;->gsonIterator:Ljava/util/Iterator;

    return-void
.end method


# virtual methods
.method public hasNext()Z
    .registers 2

    .line 23
    iget-object v0, p0, Lcn/leancloud/gson/GsonArray$InnerIterator;->gsonIterator:Ljava/util/Iterator;

    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    return v0
.end method

.method public next()Ljava/lang/Object;
    .registers 2

    .line 27
    iget-object v0, p0, Lcn/leancloud/gson/GsonArray$InnerIterator;->gsonIterator:Ljava/util/Iterator;

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/google/gson/JsonElement;

    if-nez v0, :cond_c

    const/4 v0, 0x0

    return-object v0

    .line 31
    :cond_c
    invoke-static {v0}, Lcn/leancloud/gson/GsonWrapper;->toJavaObject(Lcom/google/gson/JsonElement;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public remove()V
    .registers 3

    .line 36
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "remove"

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
