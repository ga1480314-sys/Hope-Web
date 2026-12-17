###### Class cn.leancloud.gson.GsonObject (cn.leancloud.gson.GsonObject)
.class public Lcn/leancloud/gson/GsonObject;
.super Lcn/leancloud/json/JSONObject;
.source "GsonObject.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcn/leancloud/gson/GsonObject$InnerEntry;
    }
.end annotation


# instance fields
.field private gsonObject:Lcom/google/gson/JsonObject;


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 55
    invoke-direct {p0}, Lcn/leancloud/json/JSONObject;-><init>()V

    .line 56
    new-instance v0, Lcom/google/gson/JsonObject;

    invoke-direct {v0}, Lcom/google/gson/JsonObject;-><init>()V

    iput-object v0, p0, Lcn/leancloud/gson/GsonObject;->gsonObject:Lcom/google/gson/JsonObject;

    return-void
.end method

.method public constructor <init>(Lcom/google/gson/JsonObject;)V
    .registers 2

    .line 17
    invoke-direct {p0}, Lcn/leancloud/json/JSONObject;-><init>()V

    .line 18
    iput-object p1, p0, Lcn/leancloud/gson/GsonObject;->gsonObject:Lcom/google/gson/JsonObject;

    return-void
.end method

.method public constructor <init>(Ljava/util/Map;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    .line 21
    invoke-direct {p0}, Lcn/leancloud/json/JSONObject;-><init>()V

    .line 22
    new-instance v0, Lcom/google/gson/JsonObject;

    invoke-direct {v0}, Lcom/google/gson/JsonObject;-><init>()V

    iput-object v0, p0, Lcn/leancloud/gson/GsonObject;->gsonObject:Lcom/google/gson/JsonObject;

    if-eqz p1, :cond_34

    .line 24
    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_14
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_34

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    .line 25
    iget-object v1, p0, Lcn/leancloud/gson/GsonObject;->gsonObject:Lcom/google/gson/JsonObject;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lcn/leancloud/gson/GsonWrapper;->toJsonElement(Ljava/lang/Object;)Lcom/google/gson/JsonElement;

    move-result-object v0

    invoke-virtual {v1, v2, v0}, Lcom/google/gson/JsonObject;->add(Ljava/lang/String;Lcom/google/gson/JsonElement;)V

    goto :goto_14

    :cond_34
    return-void
.end method


# virtual methods
.method public clear()V
    .registers 3

    .line 324
    iget-object v0, p0, Lcn/leancloud/gson/GsonObject;->gsonObject:Lcom/google/gson/JsonObject;

    invoke-virtual {v0}, Lcom/google/gson/JsonObject;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1a

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 325
    invoke-virtual {p0, v1}, Lcn/leancloud/gson/GsonObject;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_a

    :cond_1a
    return-void
.end method

.method public clone()Ljava/lang/Object;
    .registers 3

    .line 360
    new-instance v0, Lcn/leancloud/gson/GsonObject;

    iget-object v1, p0, Lcn/leancloud/gson/GsonObject;->gsonObject:Lcom/google/gson/JsonObject;

    invoke-virtual {v1}, Lcom/google/gson/JsonObject;->deepCopy()Lcom/google/gson/JsonObject;

    move-result-object v1

    invoke-direct {v0, v1}, Lcn/leancloud/gson/GsonObject;-><init>(Lcom/google/gson/JsonObject;)V

    return-object v0
.end method

.method public containsKey(Ljava/lang/Object;)Z
    .registers 3

    .line 72
    iget-object v0, p0, Lcn/leancloud/gson/GsonObject;->gsonObject:Lcom/google/gson/JsonObject;

    check-cast p1, Ljava/lang/String;

    invoke-virtual {v0, p1}, Lcom/google/gson/JsonObject;->has(Ljava/lang/String;)Z

    move-result p1

    return p1
.end method

.method public containsValue(Ljava/lang/Object;)Z
    .registers 4

    .line 76
    invoke-virtual {p0}, Lcn/leancloud/gson/GsonObject;->values()Ljava/util/Collection;

    move-result-object v0

    .line 77
    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_8
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1a

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    .line 78
    invoke-virtual {v1, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_8

    const/4 p1, 0x1

    return p1

    :cond_1a
    const/4 p1, 0x0

    return p1
.end method

.method public entrySet()Ljava/util/Set;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/util/Map$Entry<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;>;"
        }
    .end annotation

    .line 350
    iget-object v0, p0, Lcn/leancloud/gson/GsonObject;->gsonObject:Lcom/google/gson/JsonObject;

    invoke-virtual {v0}, Lcom/google/gson/JsonObject;->entrySet()Ljava/util/Set;

    move-result-object v0

    .line 351
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    .line 352
    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_f
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_30

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    .line 353
    new-instance v3, Lcn/leancloud/gson/GsonObject$InnerEntry;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/google/gson/JsonElement;

    invoke-direct {v3, v4, v2}, Lcn/leancloud/gson/GsonObject$InnerEntry;-><init>(Ljava/lang/String;Lcom/google/gson/JsonElement;)V

    invoke-interface {v1, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_f

    :cond_30
    return-object v1
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 4

    const/4 v0, 0x0

    if-nez p1, :cond_4

    return v0

    :cond_4
    if-ne p0, p1, :cond_8

    const/4 p1, 0x1

    return p1

    .line 386
    :cond_8
    instance-of v1, p1, Lcn/leancloud/gson/GsonObject;

    if-nez v1, :cond_d

    return v0

    .line 389
    :cond_d
    iget-object v0, p0, Lcn/leancloud/gson/GsonObject;->gsonObject:Lcom/google/gson/JsonObject;

    check-cast p1, Lcn/leancloud/gson/GsonObject;

    iget-object p1, p1, Lcn/leancloud/gson/GsonObject;->gsonObject:Lcom/google/gson/JsonObject;

    invoke-virtual {v0, p1}, Lcom/google/gson/JsonObject;->equals(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public fluentClear()Lcn/leancloud/json/JSONObject;
    .registers 1

    .line 330
    invoke-virtual {p0}, Lcn/leancloud/gson/GsonObject;->clear()V

    return-object p0
.end method

.method public fluentPut(Ljava/lang/String;Ljava/lang/Object;)Lcn/leancloud/json/JSONObject;
    .registers 4

    .line 307
    invoke-static {p2}, Lcn/leancloud/gson/GsonWrapper;->toJsonElement(Ljava/lang/Object;)Lcom/google/gson/JsonElement;

    move-result-object p2

    .line 308
    iget-object v0, p0, Lcn/leancloud/gson/GsonObject;->gsonObject:Lcom/google/gson/JsonObject;

    invoke-virtual {v0, p1, p2}, Lcom/google/gson/JsonObject;->add(Ljava/lang/String;Lcom/google/gson/JsonElement;)V

    return-object p0
.end method

.method public fluentPutAll(Ljava/util/Map;)Lcn/leancloud/json/JSONObject;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "+",
            "Ljava/lang/String;",
            "+",
            "Ljava/lang/Object;",
            ">;)",
            "Lcn/leancloud/json/JSONObject;"
        }
    .end annotation

    .line 319
    invoke-virtual {p0, p1}, Lcn/leancloud/gson/GsonObject;->putAll(Ljava/util/Map;)V

    return-object p0
.end method

.method public get(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    .line 86
    iget-object v0, p0, Lcn/leancloud/gson/GsonObject;->gsonObject:Lcom/google/gson/JsonObject;

    check-cast p1, Ljava/lang/String;

    invoke-virtual {v0, p1}, Lcom/google/gson/JsonObject;->get(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object p1

    .line 87
    invoke-static {p1}, Lcn/leancloud/gson/GsonWrapper;->toJavaObject(Lcom/google/gson/JsonElement;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public getBigDecimal(Ljava/lang/String;)Ljava/math/BigDecimal;
    .registers 3

    .line 255
    iget-object v0, p0, Lcn/leancloud/gson/GsonObject;->gsonObject:Lcom/google/gson/JsonObject;

    invoke-virtual {v0, p1}, Lcom/google/gson/JsonObject;->has(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_b

    .line 256
    sget-object p1, Ljava/math/BigDecimal;->ZERO:Ljava/math/BigDecimal;

    return-object p1

    .line 258
    :cond_b
    iget-object v0, p0, Lcn/leancloud/gson/GsonObject;->gsonObject:Lcom/google/gson/JsonObject;

    invoke-virtual {v0, p1}, Lcom/google/gson/JsonObject;->get(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object p1

    .line 259
    invoke-virtual {p1}, Lcom/google/gson/JsonElement;->isJsonPrimitive()Z

    move-result v0

    if-nez v0, :cond_1a

    .line 260
    sget-object p1, Ljava/math/BigDecimal;->ZERO:Ljava/math/BigDecimal;

    return-object p1

    .line 262
    :cond_1a
    invoke-virtual {p1}, Lcom/google/gson/JsonElement;->getAsBigDecimal()Ljava/math/BigDecimal;

    move-result-object p1

    return-object p1
.end method

.method public getBigInteger(Ljava/lang/String;)Ljava/math/BigInteger;
    .registers 3

    .line 265
    iget-object v0, p0, Lcn/leancloud/gson/GsonObject;->gsonObject:Lcom/google/gson/JsonObject;

    invoke-virtual {v0, p1}, Lcom/google/gson/JsonObject;->has(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_b

    .line 266
    sget-object p1, Ljava/math/BigInteger;->ZERO:Ljava/math/BigInteger;

    return-object p1

    .line 268
    :cond_b
    iget-object v0, p0, Lcn/leancloud/gson/GsonObject;->gsonObject:Lcom/google/gson/JsonObject;

    invoke-virtual {v0, p1}, Lcom/google/gson/JsonObject;->get(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object p1

    .line 269
    invoke-virtual {p1}, Lcom/google/gson/JsonElement;->isJsonPrimitive()Z

    move-result v0

    if-nez v0, :cond_1a

    .line 270
    sget-object p1, Ljava/math/BigInteger;->ZERO:Ljava/math/BigInteger;

    return-object p1

    .line 272
    :cond_1a
    invoke-virtual {p1}, Lcom/google/gson/JsonElement;->getAsBigInteger()Ljava/math/BigInteger;

    move-result-object p1

    return-object p1
.end method

.method public getBoolean(Ljava/lang/String;)Ljava/lang/Boolean;
    .registers 4

    .line 149
    iget-object v0, p0, Lcn/leancloud/gson/GsonObject;->gsonObject:Lcom/google/gson/JsonObject;

    invoke-virtual {v0, p1}, Lcom/google/gson/JsonObject;->has(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x0

    .line 150
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    if-nez v0, :cond_e

    return-object v1

    .line 152
    :cond_e
    iget-object v0, p0, Lcn/leancloud/gson/GsonObject;->gsonObject:Lcom/google/gson/JsonObject;

    invoke-virtual {v0, p1}, Lcom/google/gson/JsonObject;->get(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object p1

    .line 153
    invoke-virtual {p1}, Lcom/google/gson/JsonElement;->isJsonPrimitive()Z

    move-result v0

    if-nez v0, :cond_1b

    return-object v1

    .line 156
    :cond_1b
    invoke-virtual {p1}, Lcom/google/gson/JsonElement;->getAsBoolean()Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1
.end method

.method public getBooleanValue(Ljava/lang/String;)Z
    .registers 2

    .line 168
    invoke-virtual {p0, p1}, Lcn/leancloud/gson/GsonObject;->getBoolean(Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    return p1
.end method

.method public getByte(Ljava/lang/String;)Ljava/lang/Byte;
    .registers 4

    .line 172
    iget-object v0, p0, Lcn/leancloud/gson/GsonObject;->gsonObject:Lcom/google/gson/JsonObject;

    invoke-virtual {v0, p1}, Lcom/google/gson/JsonObject;->has(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x0

    .line 173
    invoke-static {v1}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v1

    if-nez v0, :cond_e

    return-object v1

    .line 175
    :cond_e
    iget-object v0, p0, Lcn/leancloud/gson/GsonObject;->gsonObject:Lcom/google/gson/JsonObject;

    invoke-virtual {v0, p1}, Lcom/google/gson/JsonObject;->get(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object p1

    .line 176
    invoke-virtual {p1}, Lcom/google/gson/JsonElement;->isJsonPrimitive()Z

    move-result v0

    if-nez v0, :cond_1b

    return-object v1

    .line 179
    :cond_1b
    invoke-virtual {p1}, Lcom/google/gson/JsonElement;->getAsByte()B

    move-result p1

    invoke-static {p1}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p1

    return-object p1
.end method

.method public getByteValue(Ljava/lang/String;)B
    .registers 2

    .line 183
    invoke-virtual {p0, p1}, Lcn/leancloud/gson/GsonObject;->getByte(Ljava/lang/String;)Ljava/lang/Byte;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Byte;->byteValue()B

    move-result p1

    return p1
.end method

.method public getBytes(Ljava/lang/String;)[B
    .registers 2

    .line 160
    invoke-virtual {p0, p1}, Lcn/leancloud/gson/GsonObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_8

    const/4 p1, 0x0

    return-object p1

    .line 164
    :cond_8
    invoke-virtual {p1}, Ljava/lang/String;->getBytes()[B

    move-result-object p1

    return-object p1
.end method

.method public getDate(Ljava/lang/String;)Ljava/util/Date;
    .registers 3

    .line 285
    const-class v0, Ljava/lang/Object;

    invoke-virtual {p0, p1, v0}, Lcn/leancloud/gson/GsonObject;->getObject(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    .line 286
    invoke-static {p1}, Lcn/leancloud/gson/GsonWrapper;->castToDate(Ljava/lang/Object;)Ljava/util/Date;

    move-result-object p1

    return-object p1
.end method

.method public getDouble(Ljava/lang/String;)Ljava/lang/Double;
    .registers 5

    .line 242
    iget-object v0, p0, Lcn/leancloud/gson/GsonObject;->gsonObject:Lcom/google/gson/JsonObject;

    invoke-virtual {v0, p1}, Lcom/google/gson/JsonObject;->has(Ljava/lang/String;)Z

    move-result v0

    const-wide/16 v1, 0x0

    .line 243
    invoke-static {v1, v2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v1

    if-nez v0, :cond_f

    return-object v1

    .line 245
    :cond_f
    iget-object v0, p0, Lcn/leancloud/gson/GsonObject;->gsonObject:Lcom/google/gson/JsonObject;

    invoke-virtual {v0, p1}, Lcom/google/gson/JsonObject;->get(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object p1

    .line 246
    invoke-virtual {p1}, Lcom/google/gson/JsonElement;->isJsonPrimitive()Z

    move-result v0

    if-nez v0, :cond_1c

    return-object v1

    .line 249
    :cond_1c
    invoke-virtual {p1}, Lcom/google/gson/JsonElement;->getAsDouble()D

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p1

    return-object p1
.end method

.method public getDoubleValue(Ljava/lang/String;)D
    .registers 4

    .line 252
    invoke-virtual {p0, p1}, Lcn/leancloud/gson/GsonObject;->getDouble(Ljava/lang/String;)Ljava/lang/Double;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v0

    return-wide v0
.end method

.method public getFloat(Ljava/lang/String;)Ljava/lang/Float;
    .registers 4

    .line 229
    iget-object v0, p0, Lcn/leancloud/gson/GsonObject;->gsonObject:Lcom/google/gson/JsonObject;

    invoke-virtual {v0, p1}, Lcom/google/gson/JsonObject;->has(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x0

    .line 230
    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    if-nez v0, :cond_e

    return-object v1

    .line 232
    :cond_e
    iget-object v0, p0, Lcn/leancloud/gson/GsonObject;->gsonObject:Lcom/google/gson/JsonObject;

    invoke-virtual {v0, p1}, Lcom/google/gson/JsonObject;->get(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object p1

    .line 233
    invoke-virtual {p1}, Lcom/google/gson/JsonElement;->isJsonPrimitive()Z

    move-result v0

    if-nez v0, :cond_1b

    return-object v1

    .line 236
    :cond_1b
    invoke-virtual {p1}, Lcom/google/gson/JsonElement;->getAsFloat()F

    move-result p1

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    return-object p1
.end method

.method public getFloatValue(Ljava/lang/String;)F
    .registers 2

    .line 239
    invoke-virtual {p0, p1}, Lcn/leancloud/gson/GsonObject;->getFloat(Ljava/lang/String;)Ljava/lang/Float;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    return p1
.end method

.method public getInnerMap()Ljava/util/Map;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .line 364
    new-instance v0, Ljava/util/HashMap;

    iget-object v1, p0, Lcn/leancloud/gson/GsonObject;->gsonObject:Lcom/google/gson/JsonObject;

    invoke-virtual {v1}, Lcom/google/gson/JsonObject;->size()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/HashMap;-><init>(I)V

    .line 365
    iget-object v1, p0, Lcn/leancloud/gson/GsonObject;->gsonObject:Lcom/google/gson/JsonObject;

    invoke-virtual {v1}, Lcom/google/gson/JsonObject;->entrySet()Ljava/util/Set;

    move-result-object v1

    .line 366
    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_15
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_33

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    .line 367
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/google/gson/JsonElement;

    invoke-static {v2}, Lcn/leancloud/gson/GsonWrapper;->toJavaObject(Lcom/google/gson/JsonElement;)Ljava/lang/Object;

    move-result-object v2

    invoke-interface {v0, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_15

    :cond_33
    return-object v0
.end method

.method public getIntValue(Ljava/lang/String;)I
    .registers 2

    .line 212
    invoke-virtual {p0, p1}, Lcn/leancloud/gson/GsonObject;->getInteger(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    return p1
.end method

.method public getInteger(Ljava/lang/String;)Ljava/lang/Integer;
    .registers 4

    .line 201
    iget-object v0, p0, Lcn/leancloud/gson/GsonObject;->gsonObject:Lcom/google/gson/JsonObject;

    invoke-virtual {v0, p1}, Lcom/google/gson/JsonObject;->has(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x0

    .line 202
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    if-nez v0, :cond_e

    return-object v1

    .line 204
    :cond_e
    iget-object v0, p0, Lcn/leancloud/gson/GsonObject;->gsonObject:Lcom/google/gson/JsonObject;

    invoke-virtual {v0, p1}, Lcom/google/gson/JsonObject;->get(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object p1

    .line 205
    invoke-virtual {p1}, Lcom/google/gson/JsonElement;->isJsonPrimitive()Z

    move-result v0

    if-nez v0, :cond_1b

    return-object v1

    .line 208
    :cond_1b
    invoke-virtual {p1}, Lcom/google/gson/JsonElement;->getAsInt()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    return-object p1
.end method

.method public getJSONArray(Ljava/lang/String;)Lcn/leancloud/json/JSONArray;
    .registers 4

    .line 102
    iget-object v0, p0, Lcn/leancloud/gson/GsonObject;->gsonObject:Lcom/google/gson/JsonObject;

    invoke-virtual {v0, p1}, Lcom/google/gson/JsonObject;->has(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_a

    return-object v1

    .line 105
    :cond_a
    iget-object v0, p0, Lcn/leancloud/gson/GsonObject;->gsonObject:Lcom/google/gson/JsonObject;

    invoke-virtual {v0, p1}, Lcom/google/gson/JsonObject;->get(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object p1

    .line 106
    invoke-virtual {p1}, Lcom/google/gson/JsonElement;->isJsonArray()Z

    move-result v0

    if-nez v0, :cond_17

    return-object v1

    .line 109
    :cond_17
    new-instance v0, Lcn/leancloud/gson/GsonArray;

    invoke-virtual {p1}, Lcom/google/gson/JsonElement;->getAsJsonArray()Lcom/google/gson/JsonArray;

    move-result-object p1

    invoke-direct {v0, p1}, Lcn/leancloud/gson/GsonArray;-><init>(Lcom/google/gson/JsonArray;)V

    return-object v0
.end method

.method public getJSONObject(Ljava/lang/String;)Lcn/leancloud/json/JSONObject;
    .registers 4

    .line 91
    iget-object v0, p0, Lcn/leancloud/gson/GsonObject;->gsonObject:Lcom/google/gson/JsonObject;

    invoke-virtual {v0, p1}, Lcom/google/gson/JsonObject;->has(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_a

    return-object v1

    .line 94
    :cond_a
    iget-object v0, p0, Lcn/leancloud/gson/GsonObject;->gsonObject:Lcom/google/gson/JsonObject;

    invoke-virtual {v0, p1}, Lcom/google/gson/JsonObject;->get(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object p1

    .line 95
    invoke-virtual {p1}, Lcom/google/gson/JsonElement;->isJsonObject()Z

    move-result v0

    if-nez v0, :cond_17

    return-object v1

    .line 98
    :cond_17
    new-instance v0, Lcn/leancloud/gson/GsonObject;

    invoke-virtual {p1}, Lcom/google/gson/JsonElement;->getAsJsonObject()Lcom/google/gson/JsonObject;

    move-result-object p1

    invoke-direct {v0, p1}, Lcn/leancloud/gson/GsonObject;-><init>(Lcom/google/gson/JsonObject;)V

    return-object v0
.end method

.method public getLong(Ljava/lang/String;)Ljava/lang/Long;
    .registers 5

    .line 216
    iget-object v0, p0, Lcn/leancloud/gson/GsonObject;->gsonObject:Lcom/google/gson/JsonObject;

    invoke-virtual {v0, p1}, Lcom/google/gson/JsonObject;->has(Ljava/lang/String;)Z

    move-result v0

    const-wide/16 v1, 0x0

    .line 217
    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    if-nez v0, :cond_f

    return-object v1

    .line 219
    :cond_f
    iget-object v0, p0, Lcn/leancloud/gson/GsonObject;->gsonObject:Lcom/google/gson/JsonObject;

    invoke-virtual {v0, p1}, Lcom/google/gson/JsonObject;->get(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object p1

    .line 220
    invoke-virtual {p1}, Lcom/google/gson/JsonElement;->isJsonPrimitive()Z

    move-result v0

    if-nez v0, :cond_1c

    return-object v1

    .line 223
    :cond_1c
    invoke-virtual {p1}, Lcom/google/gson/JsonElement;->getAsLong()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public getLongValue(Ljava/lang/String;)J
    .registers 4

    .line 226
    invoke-virtual {p0, p1}, Lcn/leancloud/gson/GsonObject;->getLong(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    return-wide v0
.end method

.method public getObject(Ljava/lang/String;Lcn/leancloud/json/TypeReference;)Ljava/lang/Object;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/String;",
            "Lcn/leancloud/json/TypeReference;",
            ")TT;"
        }
    .end annotation

    if-nez p2, :cond_4

    const/4 p2, 0x0

    goto :goto_8

    .line 145
    :cond_4
    invoke-virtual {p2}, Lcn/leancloud/json/TypeReference;->getType()Ljava/lang/reflect/Type;

    move-result-object p2

    :goto_8
    invoke-virtual {p0, p1, p2}, Lcn/leancloud/gson/GsonObject;->getObject(Ljava/lang/String;Ljava/lang/reflect/Type;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public getObject(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/String;",
            "Ljava/lang/Class<",
            "TT;>;)TT;"
        }
    .end annotation

    .line 113
    iget-object v0, p0, Lcn/leancloud/gson/GsonObject;->gsonObject:Lcom/google/gson/JsonObject;

    invoke-virtual {v0, p1}, Lcom/google/gson/JsonObject;->has(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_a

    return-object v1

    .line 116
    :cond_a
    iget-object v0, p0, Lcn/leancloud/gson/GsonObject;->gsonObject:Lcom/google/gson/JsonObject;

    invoke-virtual {v0, p1}, Lcom/google/gson/JsonObject;->get(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object p1

    .line 117
    invoke-virtual {p1}, Lcom/google/gson/JsonElement;->isJsonNull()Z

    move-result v0

    if-eqz v0, :cond_17

    return-object v1

    .line 120
    :cond_17
    invoke-static {p1, p2}, Lcn/leancloud/gson/GsonWrapper;->toJavaObject(Lcom/google/gson/JsonElement;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public getObject(Ljava/lang/String;Ljava/lang/reflect/Type;)Ljava/lang/Object;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/String;",
            "Ljava/lang/reflect/Type;",
            ")TT;"
        }
    .end annotation

    .line 134
    :try_start_0
    instance-of v0, p2, Ljava/lang/Class;

    if-eqz v0, :cond_b

    .line 135
    check-cast p2, Ljava/lang/Class;

    .line 136
    invoke-virtual {p0, p1, p2}, Lcn/leancloud/gson/GsonObject;->getObject(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1
    :try_end_a
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_a} :catch_b

    return-object p1

    :catch_b
    :cond_b
    const/4 p1, 0x0

    return-object p1
.end method

.method public getRawObject()Lcom/google/gson/JsonObject;
    .registers 2

    .line 60
    iget-object v0, p0, Lcn/leancloud/gson/GsonObject;->gsonObject:Lcom/google/gson/JsonObject;

    return-object v0
.end method

.method public getShort(Ljava/lang/String;)Ljava/lang/Short;
    .registers 4

    .line 187
    iget-object v0, p0, Lcn/leancloud/gson/GsonObject;->gsonObject:Lcom/google/gson/JsonObject;

    invoke-virtual {v0, p1}, Lcom/google/gson/JsonObject;->has(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x0

    .line 188
    invoke-static {v1}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object v1

    if-nez v0, :cond_e

    return-object v1

    .line 190
    :cond_e
    iget-object v0, p0, Lcn/leancloud/gson/GsonObject;->gsonObject:Lcom/google/gson/JsonObject;

    invoke-virtual {v0, p1}, Lcom/google/gson/JsonObject;->get(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object p1

    .line 191
    invoke-virtual {p1}, Lcom/google/gson/JsonElement;->isJsonPrimitive()Z

    move-result v0

    if-nez v0, :cond_1b

    return-object v1

    .line 194
    :cond_1b
    invoke-virtual {p1}, Lcom/google/gson/JsonElement;->getAsShort()S

    move-result p1

    invoke-static {p1}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object p1

    return-object p1
.end method

.method public getShortValue(Ljava/lang/String;)S
    .registers 2

    .line 197
    invoke-virtual {p0, p1}, Lcn/leancloud/gson/GsonObject;->getShort(Ljava/lang/String;)Ljava/lang/Short;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Short;->shortValue()S

    move-result p1

    return p1
.end method

.method public getSqlDate(Ljava/lang/String;)Ljava/sql/Date;
    .registers 3

    .line 290
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    const-string v0, "getSqlDate is not supported."

    invoke-direct {p1, v0}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public getString(Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .line 275
    iget-object v0, p0, Lcn/leancloud/gson/GsonObject;->gsonObject:Lcom/google/gson/JsonObject;

    invoke-virtual {v0, p1}, Lcom/google/gson/JsonObject;->has(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_a

    return-object v1

    .line 278
    :cond_a
    iget-object v0, p0, Lcn/leancloud/gson/GsonObject;->gsonObject:Lcom/google/gson/JsonObject;

    invoke-virtual {v0, p1}, Lcom/google/gson/JsonObject;->get(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object p1

    .line 279
    invoke-virtual {p1}, Lcom/google/gson/JsonElement;->isJsonPrimitive()Z

    move-result v0

    if-nez v0, :cond_17

    return-object v1

    .line 282
    :cond_17
    invoke-virtual {p1}, Lcom/google/gson/JsonElement;->getAsString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public getTimestamp(Ljava/lang/String;)Ljava/sql/Timestamp;
    .registers 3

    .line 293
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    const-string v0, "getTimestamp is not supported."

    invoke-direct {p1, v0}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public hashCode()I
    .registers 2

    .line 377
    iget-object v0, p0, Lcn/leancloud/gson/GsonObject;->gsonObject:Lcom/google/gson/JsonObject;

    invoke-virtual {v0}, Lcom/google/gson/JsonObject;->hashCode()I

    move-result v0

    return v0
.end method

.method public isEmpty()Z
    .registers 2

    .line 68
    iget-object v0, p0, Lcn/leancloud/gson/GsonObject;->gsonObject:Lcom/google/gson/JsonObject;

    invoke-virtual {v0}, Lcom/google/gson/JsonObject;->size()I

    move-result v0

    if-gtz v0, :cond_a

    const/4 v0, 0x1

    goto :goto_b

    :cond_a
    const/4 v0, 0x0

    :goto_b
    return v0
.end method

.method public keySet()Ljava/util/Set;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 339
    iget-object v0, p0, Lcn/leancloud/gson/GsonObject;->gsonObject:Lcom/google/gson/JsonObject;

    invoke-virtual {v0}, Lcom/google/gson/JsonObject;->keySet()Ljava/util/Set;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    .line 14
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1, p2}, Lcn/leancloud/gson/GsonObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 5

    .line 297
    instance-of v0, p2, Lcn/leancloud/gson/GsonObject;

    if-eqz v0, :cond_11

    .line 298
    iget-object v0, p0, Lcn/leancloud/gson/GsonObject;->gsonObject:Lcom/google/gson/JsonObject;

    move-object v1, p2

    check-cast v1, Lcn/leancloud/gson/GsonObject;

    invoke-virtual {v1}, Lcn/leancloud/gson/GsonObject;->getRawObject()Lcom/google/gson/JsonObject;

    move-result-object v1

    invoke-virtual {v0, p1, v1}, Lcom/google/gson/JsonObject;->add(Ljava/lang/String;Lcom/google/gson/JsonElement;)V

    goto :goto_1a

    .line 300
    :cond_11
    invoke-static {p2}, Lcn/leancloud/gson/GsonWrapper;->toJsonElement(Ljava/lang/Object;)Lcom/google/gson/JsonElement;

    move-result-object v0

    .line 301
    iget-object v1, p0, Lcn/leancloud/gson/GsonObject;->gsonObject:Lcom/google/gson/JsonObject;

    invoke-virtual {v1, p1, v0}, Lcom/google/gson/JsonObject;->add(Ljava/lang/String;Lcom/google/gson/JsonElement;)V

    :goto_1a
    return-object p2
.end method

.method public putAll(Ljava/util/Map;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "+",
            "Ljava/lang/String;",
            "+",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    .line 313
    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_8
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_22

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    .line 314
    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p0, v1, v0}, Lcn/leancloud/gson/GsonObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_8

    :cond_22
    return-void
.end method

.method public remove(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    .line 335
    iget-object v0, p0, Lcn/leancloud/gson/GsonObject;->gsonObject:Lcom/google/gson/JsonObject;

    check-cast p1, Ljava/lang/String;

    invoke-virtual {v0, p1}, Lcom/google/gson/JsonObject;->remove(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object p1

    return-object p1
.end method

.method public size()I
    .registers 2

    .line 64
    iget-object v0, p0, Lcn/leancloud/gson/GsonObject;->gsonObject:Lcom/google/gson/JsonObject;

    invoke-virtual {v0}, Lcom/google/gson/JsonObject;->size()I

    move-result v0

    return v0
.end method

.method public toJSONString()Ljava/lang/String;
    .registers 2

    .line 393
    iget-object v0, p0, Lcn/leancloud/gson/GsonObject;->gsonObject:Lcom/google/gson/JsonObject;

    invoke-virtual {v0}, Lcom/google/gson/JsonObject;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public toJavaObject(Ljava/lang/Class;)Ljava/lang/Object;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/Class<",
            "TT;>;)TT;"
        }
    .end annotation

    .line 373
    iget-object v0, p0, Lcn/leancloud/gson/GsonObject;->gsonObject:Lcom/google/gson/JsonObject;

    invoke-static {v0, p1}, Lcn/leancloud/gson/GsonWrapper;->toJavaObject(Lcom/google/gson/JsonElement;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public values()Ljava/util/Collection;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Collection<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .line 343
    new-instance v0, Ljava/util/ArrayList;

    invoke-virtual {p0}, Lcn/leancloud/gson/GsonObject;->size()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 344
    invoke-virtual {p0}, Lcn/leancloud/gson/GsonObject;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_11
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_25

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    .line 345
    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_11

    :cond_25
    return-object v0
.end method

###### Class cn.leancloud.gson.GsonObject.InnerEntry (cn.leancloud.gson.GsonObject$InnerEntry)
.class Lcn/leancloud/gson/GsonObject$InnerEntry;
.super Ljava/lang/Object;
.source "GsonObject.java"

# interfaces
.implements Ljava/util/Map$Entry;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcn/leancloud/gson/GsonObject;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "InnerEntry"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Map$Entry<",
        "Ljava/lang/String;",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation


# instance fields
.field private key:Ljava/lang/String;

.field private value:Ljava/lang/Object;


# direct methods
.method constructor <init>(Ljava/lang/String;Lcom/google/gson/JsonElement;)V
    .registers 3

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 34
    iput-object p1, p0, Lcn/leancloud/gson/GsonObject$InnerEntry;->key:Ljava/lang/String;

    .line 35
    invoke-static {p2}, Lcn/leancloud/gson/GsonWrapper;->toJavaObject(Lcom/google/gson/JsonElement;)Ljava/lang/Object;

    move-result-object p1

    iput-object p1, p0, Lcn/leancloud/gson/GsonObject$InnerEntry;->value:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public bridge synthetic getKey()Ljava/lang/Object;
    .registers 2

    .line 30
    invoke-virtual {p0}, Lcn/leancloud/gson/GsonObject$InnerEntry;->getKey()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getKey()Ljava/lang/String;
    .registers 2

    .line 40
    iget-object v0, p0, Lcn/leancloud/gson/GsonObject$InnerEntry;->key:Ljava/lang/String;

    return-object v0
.end method

.method public getValue()Ljava/lang/Object;
    .registers 2

    .line 45
    iget-object v0, p0, Lcn/leancloud/gson/GsonObject$InnerEntry;->value:Ljava/lang/Object;

    return-object v0
.end method

.method public setValue(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 50
    iput-object p1, p0, Lcn/leancloud/gson/GsonObject$InnerEntry;->value:Ljava/lang/Object;

    return-object p1
.end method
