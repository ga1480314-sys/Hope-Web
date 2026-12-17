###### Class cn.leancloud.ops.BaseOperation (cn.leancloud.ops.BaseOperation)
.class public abstract Lcn/leancloud/ops/BaseOperation;
.super Ljava/lang/Object;
.source "BaseOperation.java"

# interfaces
.implements Lcn/leancloud/ops/ObjectFieldOperation;


# static fields
.field static final KEY_AMOUNT:Ljava/lang/String; = "amount"

.field public static final KEY_BODY:Ljava/lang/String; = "body"

.field public static final KEY_HTTP_METHOD:Ljava/lang/String; = "method"

.field public static final KEY_INTERNAL_ID:Ljava/lang/String; = "__internalId"

.field static final KEY_OBJECTS:Ljava/lang/String; = "objects"

.field static final KEY_OP:Ljava/lang/String; = "__op"

.field public static final KEY_PATH:Ljava/lang/String; = "path"

.field static final KEY_VALUE:Ljava/lang/String; = "value"

.field static final LOGGER:Lcn/leancloud/LCLogger;


# instance fields
.field protected field:Ljava/lang/String;

.field protected isFinal:Z

.field protected op:Ljava/lang/String;

.field protected value:Ljava/lang/Object;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 15
    const-class v0, Lcn/leancloud/ops/BaseOperation;

    invoke-static {v0}, Lcn/leancloud/utils/LogUtil;->getLogger(Ljava/lang/Class;)Lcn/leancloud/LCLogger;

    move-result-object v0

    sput-object v0, Lcn/leancloud/ops/BaseOperation;->LOGGER:Lcn/leancloud/LCLogger;

    return-void
.end method

.method public constructor <init>()V
    .registers 2

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 25
    iput-object v0, p0, Lcn/leancloud/ops/BaseOperation;->op:Ljava/lang/String;

    .line 26
    iput-object v0, p0, Lcn/leancloud/ops/BaseOperation;->field:Ljava/lang/String;

    .line 27
    iput-object v0, p0, Lcn/leancloud/ops/BaseOperation;->value:Ljava/lang/Object;

    const/4 v0, 0x0

    .line 28
    iput-boolean v0, p0, Lcn/leancloud/ops/BaseOperation;->isFinal:Z

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;Z)V
    .registers 5

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 34
    iput-object p1, p0, Lcn/leancloud/ops/BaseOperation;->op:Ljava/lang/String;

    .line 35
    iput-object p2, p0, Lcn/leancloud/ops/BaseOperation;->field:Ljava/lang/String;

    .line 36
    iput-object p3, p0, Lcn/leancloud/ops/BaseOperation;->value:Ljava/lang/Object;

    .line 37
    iput-boolean p4, p0, Lcn/leancloud/ops/BaseOperation;->isFinal:Z

    return-void
.end method

.method private static checkValueCircleReference(Ljava/util/Map;Ljava/lang/Object;)Z
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Lcn/leancloud/LCObject;",
            "Ljava/lang/Boolean;",
            ">;",
            "Ljava/lang/Object;",
            ")Z"
        }
    .end annotation

    const/4 v0, 0x0

    if-eqz p1, :cond_47

    if-nez p0, :cond_6

    goto :goto_47

    .line 76
    :cond_6
    instance-of v1, p1, Lcn/leancloud/LCObject;

    const/4 v2, 0x1

    if-eqz v1, :cond_2c

    .line 77
    check-cast p1, Lcn/leancloud/LCObject;

    .line 78
    invoke-interface {p0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_20

    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-ne v0, v2, :cond_20

    return v2

    .line 81
    :cond_20
    invoke-virtual {p1, p0}, Lcn/leancloud/LCObject;->hasCircleReference(Ljava/util/Map;)Z

    move-result v0

    .line 82
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-interface {p0, p1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return v0

    .line 85
    :cond_2c
    instance-of v1, p1, Ljava/util/Collection;

    if-eqz v1, :cond_47

    .line 86
    check-cast p1, Ljava/util/Collection;

    .line 87
    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_36
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_47

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    .line 88
    invoke-static {p0, v1}, Lcn/leancloud/ops/BaseOperation;->checkValueCircleReference(Ljava/util/Map;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_36

    return v2

    :cond_47
    :goto_47
    return v0
.end method

.method protected static encodeAVFile(Lcn/leancloud/LCFile;)Ljava/lang/Object;
    .registers 4

    .line 238
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    const-string v1, "__type"

    const-string v2, "_File"

    .line 239
    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "metaData"

    .line 240
    invoke-virtual {p0}, Lcn/leancloud/LCFile;->getMetaData()Ljava/util/Map;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "id"

    .line 241
    invoke-virtual {p0}, Lcn/leancloud/LCFile;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-interface {v0, v1, p0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v0
.end method

.method protected static encodeAVObject(Lcn/leancloud/LCObject;Z)Ljava/lang/Object;
    .registers 5

    .line 212
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    const-string v1, "className"

    .line 213
    invoke-virtual {p0}, Lcn/leancloud/LCObject;->getClassName()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 214
    invoke-virtual {p0}, Lcn/leancloud/LCObject;->getObjectId()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_21

    const-string v1, "objectId"

    .line 215
    invoke-virtual {p0}, Lcn/leancloud/LCObject;->getObjectId()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_21
    const-string v1, "__type"

    if-eqz p1, :cond_41

    const-string p1, "Object"

    .line 218
    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 219
    invoke-virtual {p0}, Lcn/leancloud/LCObject;->getServerData()Ljava/util/concurrent/ConcurrentMap;

    move-result-object p0

    const/4 p1, 0x0

    invoke-static {p0, p1}, Lcn/leancloud/ops/BaseOperation;->encodeMap(Ljava/util/Map;Z)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/Map;

    if-eqz p0, :cond_46

    .line 220
    invoke-interface {p0}, Ljava/util/Map;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_46

    .line 221
    invoke-interface {v0, p0}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    goto :goto_46

    :cond_41
    const-string p0, "Pointer"

    .line 224
    invoke-interface {v0, v1, p0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_46
    :goto_46
    return-object v0
.end method

.method protected static encodeByteArray([B)Ljava/lang/Object;
    .registers 4

    .line 246
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    const-string v1, "__type"

    const-string v2, "Bytes"

    .line 247
    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v1, 0x2

    .line 248
    invoke-static {p0, v1}, Lcn/leancloud/codec/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object p0

    const-string v1, "base64"

    invoke-interface {v0, v1, p0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v0
.end method

.method protected static encodeCollection(Ljava/util/Collection;Z)Ljava/lang/Object;
    .registers 4

    .line 204
    new-instance v0, Ljava/util/ArrayList;

    invoke-interface {p0}, Ljava/util/Collection;->size()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 205
    invoke-interface {p0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_d
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1f

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    .line 206
    invoke-static {v1, p1}, Lcn/leancloud/ops/BaseOperation;->encodeObject(Ljava/lang/Object;Z)Ljava/lang/Object;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_d

    :cond_1f
    return-object v0
.end method

.method public static encodeDate(Ljava/util/Date;)Ljava/util/Map;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Date;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .line 253
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    const-string v1, "__type"

    const-string v2, "Date"

    .line 254
    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "iso"

    .line 255
    invoke-static {p0}, Lcn/leancloud/utils/StringUtil;->stringFromDate(Ljava/util/Date;)Ljava/lang/String;

    move-result-object p0

    invoke-interface {v0, v1, p0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v0
.end method

.method protected static encodeGeoPointer(Lcn/leancloud/types/LCGeoPoint;)Ljava/lang/Object;
    .registers 4

    .line 230
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    const-string v1, "__type"

    const-string v2, "GeoPoint"

    .line 231
    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 232
    invoke-virtual {p0}, Lcn/leancloud/types/LCGeoPoint;->getLatitude()D

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v1

    const-string v2, "latitude"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 233
    invoke-virtual {p0}, Lcn/leancloud/types/LCGeoPoint;->getLongitude()D

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p0

    const-string v1, "longitude"

    invoke-interface {v0, v1, p0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v0
.end method

.method protected static encodeMap(Ljava/util/Map;Z)Ljava/lang/Object;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;Z)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 192
    new-instance v0, Ljava/util/HashMap;

    invoke-interface {p0}, Ljava/util/Map;->size()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/HashMap;-><init>(I)V

    .line 194
    invoke-interface {p0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_11
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2f

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 195
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 196
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    .line 197
    invoke-static {v1, p1}, Lcn/leancloud/ops/BaseOperation;->encodeObject(Ljava/lang/Object;Z)Ljava/lang/Object;

    move-result-object v1

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_11

    :cond_2f
    return-object v0
.end method

.method public static encodeObject(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    const/4 v0, 0x0

    .line 161
    invoke-static {p0, v0}, Lcn/leancloud/ops/BaseOperation;->encodeObject(Ljava/lang/Object;Z)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method protected static encodeObject(Ljava/lang/Object;Z)Ljava/lang/Object;
    .registers 3

    if-nez p0, :cond_4

    const/4 p0, 0x0

    return-object p0

    .line 167
    :cond_4
    instance-of v0, p0, Ljava/util/Map;

    if-eqz v0, :cond_f

    .line 168
    check-cast p0, Ljava/util/Map;

    invoke-static {p0, p1}, Lcn/leancloud/ops/BaseOperation;->encodeMap(Ljava/util/Map;Z)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 169
    :cond_f
    instance-of v0, p0, Ljava/util/Collection;

    if-eqz v0, :cond_1a

    .line 170
    check-cast p0, Ljava/util/Collection;

    invoke-static {p0, p1}, Lcn/leancloud/ops/BaseOperation;->encodeCollection(Ljava/util/Collection;Z)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 171
    :cond_1a
    instance-of v0, p0, Lcn/leancloud/LCObject;

    if-eqz v0, :cond_25

    .line 172
    check-cast p0, Lcn/leancloud/LCObject;

    invoke-static {p0, p1}, Lcn/leancloud/ops/BaseOperation;->encodeAVObject(Lcn/leancloud/LCObject;Z)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 173
    :cond_25
    instance-of p1, p0, Lcn/leancloud/types/LCGeoPoint;

    if-eqz p1, :cond_30

    .line 174
    check-cast p0, Lcn/leancloud/types/LCGeoPoint;

    invoke-static {p0}, Lcn/leancloud/ops/BaseOperation;->encodeGeoPointer(Lcn/leancloud/types/LCGeoPoint;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 175
    :cond_30
    instance-of p1, p0, Lcn/leancloud/LCACL;

    if-eqz p1, :cond_3b

    .line 176
    check-cast p0, Lcn/leancloud/LCACL;

    invoke-virtual {p0}, Lcn/leancloud/LCACL;->toJSONObject()Lcn/leancloud/json/JSONObject;

    move-result-object p0

    return-object p0

    .line 177
    :cond_3b
    instance-of p1, p0, Lcn/leancloud/LCFile;

    if-eqz p1, :cond_46

    .line 178
    check-cast p0, Lcn/leancloud/LCFile;

    invoke-static {p0}, Lcn/leancloud/ops/BaseOperation;->encodeAVFile(Lcn/leancloud/LCFile;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 179
    :cond_46
    instance-of p1, p0, Ljava/util/Date;

    if-eqz p1, :cond_51

    .line 180
    check-cast p0, Ljava/util/Date;

    invoke-static {p0}, Lcn/leancloud/ops/BaseOperation;->encodeDate(Ljava/util/Date;)Ljava/util/Map;

    move-result-object p0

    return-object p0

    .line 181
    :cond_51
    instance-of p1, p0, [B

    if-eqz p1, :cond_5e

    .line 182
    check-cast p0, [B

    check-cast p0, [B

    invoke-static {p0}, Lcn/leancloud/ops/BaseOperation;->encodeByteArray([B)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 183
    :cond_5e
    instance-of p1, p0, Lcn/leancloud/json/JSONObject;

    if-nez p1, :cond_64

    instance-of p1, p0, Lcn/leancloud/json/JSONArray;

    :cond_64
    return-object p0
.end method


# virtual methods
.method public abstract apply(Ljava/lang/Object;)Ljava/lang/Object;
.end method

.method public checkCircleReference(Ljava/util/Map;)Z
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Lcn/leancloud/LCObject;",
            "Ljava/lang/Boolean;",
            ">;)Z"
        }
    .end annotation

    if-nez p1, :cond_4

    const/4 p1, 0x0

    return p1

    .line 69
    :cond_4
    iget-object v0, p0, Lcn/leancloud/ops/BaseOperation;->value:Ljava/lang/Object;

    invoke-static {p1, v0}, Lcn/leancloud/ops/BaseOperation;->checkValueCircleReference(Ljava/util/Map;Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method protected concatCollections(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 5

    if-eqz p1, :cond_51

    if-nez p2, :cond_5

    goto :goto_51

    .line 131
    :cond_5
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 132
    instance-of v1, p1, Ljava/util/Collection;

    if-eqz v1, :cond_14

    .line 133
    check-cast p1, Ljava/util/Collection;

    invoke-interface {v0, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    goto :goto_17

    .line 135
    :cond_14
    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 137
    :goto_17
    instance-of p1, p2, Ljava/util/Collection;

    if-eqz p1, :cond_21

    .line 138
    check-cast p2, Ljava/util/Collection;

    invoke-interface {v0, p2}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    goto :goto_24

    .line 140
    :cond_21
    invoke-interface {v0, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 144
    :goto_24
    :try_start_24
    new-instance p1, Ljava/util/HashSet;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result p2

    invoke-direct {p1, p2}, Ljava/util/HashSet;-><init>(I)V

    .line 145
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_31
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3f

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    .line 146
    invoke-virtual {p1, v1}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    goto :goto_31

    .line 148
    :cond_3f
    invoke-virtual {p1}, Ljava/util/HashSet;->toArray()[Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0
    :try_end_47
    .catch Ljava/lang/Exception; {:try_start_24 .. :try_end_47} :catch_48

    goto :goto_50

    :catch_48
    move-exception p1

    .line 151
    sget-object p2, Lcn/leancloud/ops/BaseOperation;->LOGGER:Lcn/leancloud/LCLogger;

    const-string v1, "failed to concat collections."

    invoke-virtual {p2, v1, p1}, Lcn/leancloud/LCLogger;->w(Ljava/lang/String;Ljava/lang/Throwable;)V

    :goto_50
    return-object v0

    :cond_51
    :goto_51
    if-nez p1, :cond_54

    move-object p1, p2

    :cond_54
    return-object p1
.end method

.method public abstract encode()Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end method

.method public getField()Ljava/lang/String;
    .registers 2

    .line 44
    iget-object v0, p0, Lcn/leancloud/ops/BaseOperation;->field:Ljava/lang/String;

    return-object v0
.end method

.method public getOperation()Ljava/lang/String;
    .registers 2

    .line 41
    iget-object v0, p0, Lcn/leancloud/ops/BaseOperation;->op:Ljava/lang/String;

    return-object v0
.end method

.method public getValue()Ljava/lang/Object;
    .registers 2

    .line 47
    iget-object v0, p0, Lcn/leancloud/ops/BaseOperation;->value:Ljava/lang/Object;

    return-object v0
.end method

.method public isFinal()Z
    .registers 2

    .line 60
    iget-boolean v0, p0, Lcn/leancloud/ops/BaseOperation;->isFinal:Z

    return v0
.end method

.method public merge(Lcn/leancloud/ops/ObjectFieldOperation;)Lcn/leancloud/ops/ObjectFieldOperation;
    .registers 3

    if-eqz p1, :cond_11

    .line 117
    instance-of v0, p1, Lcn/leancloud/ops/NullOperation;

    if-eqz v0, :cond_7

    goto :goto_11

    .line 120
    :cond_7
    iget-boolean v0, p0, Lcn/leancloud/ops/BaseOperation;->isFinal:Z

    if-eqz v0, :cond_c

    return-object p0

    .line 124
    :cond_c
    invoke-virtual {p0, p1}, Lcn/leancloud/ops/BaseOperation;->mergeWithPrevious(Lcn/leancloud/ops/ObjectFieldOperation;)Lcn/leancloud/ops/ObjectFieldOperation;

    move-result-object p1

    return-object p1

    :cond_11
    :goto_11
    return-object p0
.end method

.method protected mergeWithPrevious(Lcn/leancloud/ops/ObjectFieldOperation;)Lcn/leancloud/ops/ObjectFieldOperation;
    .registers 2

    .line 113
    sget-object p1, Lcn/leancloud/ops/NullOperation;->gInstance:Lcn/leancloud/ops/NullOperation;

    return-object p1
.end method

.method protected reportIllegalOperations(Lcn/leancloud/ops/ObjectFieldOperation;Lcn/leancloud/ops/ObjectFieldOperation;)V
    .registers 6

    .line 157
    sget-object v0, Lcn/leancloud/ops/BaseOperation;->LOGGER:Lcn/leancloud/LCLogger;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "illegal operations. current="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, ", prev="

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcn/leancloud/LCLogger;->w(Ljava/lang/String;)V

    return-void
.end method

.method public setField(Ljava/lang/String;)V
    .registers 2

    .line 54
    iput-object p1, p0, Lcn/leancloud/ops/BaseOperation;->field:Ljava/lang/String;

    return-void
.end method

.method public setFinal(Z)V
    .registers 2

    .line 62
    iput-boolean p1, p0, Lcn/leancloud/ops/BaseOperation;->isFinal:Z

    return-void
.end method

.method public setOp(Ljava/lang/String;)V
    .registers 2

    .line 51
    iput-object p1, p0, Lcn/leancloud/ops/BaseOperation;->op:Ljava/lang/String;

    return-void
.end method

.method public setValue(Ljava/lang/Object;)V
    .registers 2

    .line 57
    iput-object p1, p0, Lcn/leancloud/ops/BaseOperation;->value:Ljava/lang/Object;

    return-void
.end method
