###### Class cn.leancloud.ops.Utils (cn.leancloud.ops.Utils)
.class public Lcn/leancloud/ops/Utils;
.super Ljava/lang/Object;
.source "Utils.java"


# static fields
.field private static final typeTag:Ljava/lang/String; = "__type"


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static createArrayOpMap(Ljava/lang/String;Ljava/lang/String;Ljava/util/Collection;)Ljava/util/Map;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/Collection<",
            "*>;)",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .line 179
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    const-string v1, "__op"

    .line 180
    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 181
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 182
    invoke-interface {p2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_13
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_25

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    .line 183
    invoke-static {v1}, Lcn/leancloud/ops/Utils;->getParsedObject(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-interface {p1, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_13

    :cond_25
    const-string p2, "objects"

    .line 185
    invoke-interface {v0, p2, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 186
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    .line 187
    invoke-interface {p1, p0, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object p1
.end method

.method public static createPointerArrayOpMap(Ljava/lang/String;Ljava/lang/String;Ljava/util/Collection;)Ljava/util/Map;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/Collection<",
            "Lcn/leancloud/LCObject;",
            ">;)",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .line 18
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    const-string v1, "__op"

    .line 19
    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 20
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 21
    invoke-interface {p2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_13
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_27

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcn/leancloud/LCObject;

    .line 22
    invoke-static {v1}, Lcn/leancloud/ops/Utils;->mapFromPointerObject(Lcn/leancloud/LCObject;)Ljava/util/Map;

    move-result-object v1

    invoke-interface {p1, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_13

    :cond_27
    const-string p2, "objects"

    .line 24
    invoke-interface {v0, p2, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 25
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    .line 26
    invoke-interface {p1, p0, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object p1
.end method

.method public static dataFromMap(Ljava/util/Map;)[B
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)[B"
        }
    .end annotation

    const-string v0, "base64"

    .line 57
    invoke-interface {p0, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    const/4 v0, 0x2

    .line 58
    invoke-static {p0, v0}, Lcn/leancloud/codec/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object p0

    return-object p0
.end method

.method public static dateFromMap(Ljava/util/Map;)Ljava/util/Date;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)",
            "Ljava/util/Date;"
        }
    .end annotation

    const-string v0, "iso"

    .line 61
    invoke-interface {p0, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    .line 62
    invoke-static {p0}, Lcn/leancloud/utils/StringUtil;->dateFromString(Ljava/lang/String;)Ljava/util/Date;

    move-result-object p0

    return-object p0
.end method

.method public static fileFromMap(Ljava/util/Map;)Lcn/leancloud/LCFile;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)",
            "Lcn/leancloud/LCFile;"
        }
    .end annotation

    .line 197
    new-instance v0, Lcn/leancloud/LCFile;

    const-string v1, ""

    invoke-direct {v0, v1, v1}, Lcn/leancloud/LCFile;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 198
    invoke-virtual {v0, p0}, Lcn/leancloud/LCFile;->resetServerData(Ljava/util/Map;)V

    const-string v1, "metaData"

    .line 199
    invoke-interface {p0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    if-eqz p0, :cond_1f

    .line 200
    instance-of v1, p0, Ljava/util/Map;

    if-eqz v1, :cond_1f

    .line 201
    invoke-virtual {v0}, Lcn/leancloud/LCFile;->getMetaData()Ljava/util/Map;

    move-result-object v1

    check-cast p0, Ljava/util/Map;

    invoke-interface {v1, p0}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    :cond_1f
    return-object v0
.end method

.method public static geoPointFromMap(Ljava/util/Map;)Lcn/leancloud/types/LCGeoPoint;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)",
            "Lcn/leancloud/types/LCGeoPoint;"
        }
    .end annotation

    const-string v0, "latitude"

    .line 43
    invoke-interface {p0, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v0

    const-string v2, "longitude"

    .line 44
    invoke-interface {p0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v2

    .line 45
    new-instance p0, Lcn/leancloud/types/LCGeoPoint;

    invoke-direct {p0, v0, v1, v2, v3}, Lcn/leancloud/types/LCGeoPoint;-><init>(DD)V

    return-object p0
.end method

.method public static getObjectFrom(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 321
    instance-of v0, p0, Ljava/util/Collection;

    if-eqz v0, :cond_b

    .line 322
    check-cast p0, Ljava/util/Collection;

    invoke-static {p0}, Lcn/leancloud/ops/Utils;->getObjectFrom(Ljava/util/Collection;)Ljava/util/List;

    move-result-object p0

    return-object p0

    .line 323
    :cond_b
    instance-of v0, p0, Ljava/util/Map;

    if-nez v0, :cond_15

    instance-of v0, p0, Lcn/leancloud/json/JSONObject;

    if-eqz v0, :cond_14

    goto :goto_15

    :cond_14
    return-object p0

    .line 324
    :cond_15
    :goto_15
    check-cast p0, Ljava/util/Map;

    invoke-static {p0}, Lcn/leancloud/ops/Utils;->getObjectFrom(Ljava/util/Map;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static getObjectFrom(Ljava/util/Map;)Ljava/lang/Object;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    const-string v0, "__type"

    .line 217
    invoke-interface {p0, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    const-string v2, "className"

    if-eqz v1, :cond_dd

    .line 218
    instance-of v3, v1, Ljava/lang/String;

    if-nez v3, :cond_10

    goto/16 :goto_dd

    .line 286
    :cond_10
    invoke-interface {p0, v0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    const-string v0, "Pointer"

    .line 287
    invoke-virtual {v1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_65

    const-string v0, "Object"

    invoke-virtual {v1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_24

    goto :goto_65

    :cond_24
    const-string v0, "GeoPoint"

    .line 306
    invoke-virtual {v1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_31

    .line 307
    invoke-static {p0}, Lcn/leancloud/ops/Utils;->geoPointFromMap(Ljava/util/Map;)Lcn/leancloud/types/LCGeoPoint;

    move-result-object p0

    return-object p0

    :cond_31
    const-string v0, "Bytes"

    .line 308
    invoke-virtual {v1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3e

    .line 309
    invoke-static {p0}, Lcn/leancloud/ops/Utils;->dataFromMap(Ljava/util/Map;)[B

    move-result-object p0

    return-object p0

    :cond_3e
    const-string v0, "Date"

    .line 310
    invoke-virtual {v1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4b

    .line 311
    invoke-static {p0}, Lcn/leancloud/ops/Utils;->dateFromMap(Ljava/util/Map;)Ljava/util/Date;

    move-result-object p0

    return-object p0

    :cond_4b
    const-string v0, "Relation"

    .line 312
    invoke-virtual {v1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_58

    .line 313
    invoke-static {p0}, Lcn/leancloud/ops/Utils;->objectFromRelationMap(Ljava/util/Map;)Lcn/leancloud/LCRelation;

    move-result-object p0

    return-object p0

    :cond_58
    const-string v0, "File"

    .line 314
    invoke-virtual {v1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_64

    .line 315
    invoke-static {p0}, Lcn/leancloud/ops/Utils;->fileFromMap(Ljava/util/Map;)Lcn/leancloud/LCFile;

    move-result-object p0

    :cond_64
    return-object p0

    .line 288
    :cond_65
    :goto_65
    invoke-interface {p0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {v0}, Lcn/leancloud/Transformer;->objectFromClassName(Ljava/lang/String;)Lcn/leancloud/LCObject;

    move-result-object v0

    .line 290
    invoke-interface {p0, v2}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 291
    invoke-interface {p0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_7a
    :goto_7a
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_dc

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 292
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 293
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    .line 294
    instance-of v3, v1, Ljava/lang/String;

    if-nez v3, :cond_d4

    instance-of v3, v1, Ljava/lang/Number;

    if-nez v3, :cond_d4

    instance-of v3, v1, Ljava/lang/Boolean;

    if-nez v3, :cond_d4

    instance-of v3, v1, Ljava/lang/Byte;

    if-nez v3, :cond_d4

    instance-of v3, v1, Ljava/lang/Character;

    if-eqz v3, :cond_a5

    goto :goto_d4

    .line 297
    :cond_a5
    instance-of v3, v1, Ljava/util/Map;

    if-nez v3, :cond_c8

    instance-of v3, v1, Lcn/leancloud/json/JSONObject;

    if-eqz v3, :cond_ae

    goto :goto_c8

    .line 299
    :cond_ae
    instance-of v3, v1, Ljava/util/Collection;

    if-eqz v3, :cond_be

    .line 300
    invoke-virtual {v0}, Lcn/leancloud/LCObject;->getServerData()Ljava/util/concurrent/ConcurrentMap;

    move-result-object v3

    invoke-static {v1}, Lcn/leancloud/ops/Utils;->getObjectFrom(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-interface {v3, v2, v1}, Ljava/util/concurrent/ConcurrentMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_7a

    :cond_be
    if-eqz v1, :cond_7a

    .line 302
    invoke-virtual {v0}, Lcn/leancloud/LCObject;->getServerData()Ljava/util/concurrent/ConcurrentMap;

    move-result-object v3

    invoke-interface {v3, v2, v1}, Ljava/util/concurrent/ConcurrentMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_7a

    .line 298
    :cond_c8
    :goto_c8
    invoke-virtual {v0}, Lcn/leancloud/LCObject;->getServerData()Ljava/util/concurrent/ConcurrentMap;

    move-result-object v3

    invoke-static {v1}, Lcn/leancloud/ops/Utils;->getObjectFrom(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-interface {v3, v2, v1}, Ljava/util/concurrent/ConcurrentMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_7a

    .line 296
    :cond_d4
    :goto_d4
    invoke-virtual {v0}, Lcn/leancloud/LCObject;->getServerData()Ljava/util/concurrent/ConcurrentMap;

    move-result-object v3

    invoke-interface {v3, v2, v1}, Ljava/util/concurrent/ConcurrentMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_7a

    :cond_dc
    return-object v0

    .line 219
    :cond_dd
    :goto_dd
    invoke-interface {p0, v2}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    const-string v1, "@type"

    if-eqz v0, :cond_174

    const-string v0, "serverData"

    invoke-interface {p0, v0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_174

    .line 221
    invoke-interface {p0, v2}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_f8

    .line 222
    invoke-interface {p0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    goto :goto_fc

    :cond_f8
    invoke-interface {p0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    :goto_fc
    check-cast v1, Ljava/lang/String;

    .line 223
    invoke-static {v1}, Lcn/leancloud/Transformer;->objectFromClassName(Ljava/lang/String;)Lcn/leancloud/LCObject;

    move-result-object v1

    .line 224
    invoke-interface {p0, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/Map;

    .line 225
    invoke-interface {p0, v2}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_111

    .line 226
    invoke-interface {p0, v2}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 228
    :cond_111
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 229
    invoke-interface {p0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_11e
    :goto_11e
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_170

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    .line 230
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 231
    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    .line 232
    instance-of v4, v2, Ljava/lang/String;

    if-nez v4, :cond_16c

    instance-of v4, v2, Ljava/lang/Number;

    if-nez v4, :cond_16c

    instance-of v4, v2, Ljava/lang/Boolean;

    if-nez v4, :cond_16c

    instance-of v4, v2, Ljava/lang/Byte;

    if-nez v4, :cond_16c

    instance-of v4, v2, Ljava/lang/Character;

    if-eqz v4, :cond_149

    goto :goto_16c

    .line 235
    :cond_149
    instance-of v4, v2, Ljava/util/Map;

    if-nez v4, :cond_164

    instance-of v4, v2, Lcn/leancloud/json/JSONObject;

    if-eqz v4, :cond_152

    goto :goto_164

    .line 237
    :cond_152
    instance-of v4, v2, Ljava/util/Collection;

    if-eqz v4, :cond_15e

    .line 238
    invoke-static {v2}, Lcn/leancloud/ops/Utils;->getObjectFrom(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-interface {v0, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_11e

    :cond_15e
    if-eqz v2, :cond_11e

    .line 240
    invoke-interface {v0, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_11e

    .line 236
    :cond_164
    :goto_164
    invoke-static {v2}, Lcn/leancloud/ops/Utils;->getObjectFrom(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-interface {v0, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_11e

    .line 234
    :cond_16c
    :goto_16c
    invoke-interface {v0, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_11e

    .line 243
    :cond_170
    invoke-virtual {v1, v0}, Lcn/leancloud/LCObject;->resetServerData(Ljava/util/Map;)V

    return-object v1

    .line 245
    :cond_174
    invoke-interface {p0, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_210

    invoke-interface {p0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    instance-of v0, v0, Ljava/lang/String;

    if-eqz v0, :cond_210

    .line 246
    invoke-interface {p0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    if-eqz v0, :cond_210

    const-string v2, "cn.leancloud."

    .line 247
    invoke-virtual {v0, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_210

    .line 249
    :try_start_192
    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->newInstance()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcn/leancloud/LCObject;

    .line 250
    invoke-interface {p0, v1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 251
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    .line 252
    invoke-interface {p0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_1ac
    :goto_1ac
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1fe

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map$Entry;

    .line 253
    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 254
    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    .line 255
    instance-of v5, v3, Ljava/lang/String;

    if-nez v5, :cond_1fa

    instance-of v5, v3, Ljava/lang/Number;

    if-nez v5, :cond_1fa

    instance-of v5, v3, Ljava/lang/Boolean;

    if-nez v5, :cond_1fa

    instance-of v5, v3, Ljava/lang/Byte;

    if-nez v5, :cond_1fa

    instance-of v5, v3, Ljava/lang/Character;

    if-eqz v5, :cond_1d7

    goto :goto_1fa

    .line 258
    :cond_1d7
    instance-of v5, v3, Ljava/util/Map;

    if-nez v5, :cond_1f2

    instance-of v5, v3, Lcn/leancloud/json/JSONObject;

    if-eqz v5, :cond_1e0

    goto :goto_1f2

    .line 260
    :cond_1e0
    instance-of v5, v3, Ljava/util/Collection;

    if-eqz v5, :cond_1ec

    .line 261
    invoke-static {v3}, Lcn/leancloud/ops/Utils;->getObjectFrom(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    invoke-interface {v1, v4, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1ac

    :cond_1ec
    if-eqz v3, :cond_1ac

    .line 263
    invoke-interface {v1, v4, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1ac

    .line 259
    :cond_1f2
    :goto_1f2
    invoke-static {v3}, Lcn/leancloud/ops/Utils;->getObjectFrom(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    invoke-interface {v1, v4, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1ac

    .line 257
    :cond_1fa
    :goto_1fa
    invoke-interface {v1, v4, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1ac

    .line 266
    :cond_1fe
    invoke-virtual {v0, v1}, Lcn/leancloud/LCObject;->resetServerData(Ljava/util/Map;)V
    :try_end_201
    .catch Ljava/lang/ClassNotFoundException; {:try_start_192 .. :try_end_201} :catch_20c
    .catch Ljava/lang/IllegalAccessException; {:try_start_192 .. :try_end_201} :catch_207
    .catch Ljava/lang/InstantiationException; {:try_start_192 .. :try_end_201} :catch_202

    return-object v0

    :catch_202
    move-exception v0

    .line 273
    invoke-virtual {v0}, Ljava/lang/InstantiationException;->printStackTrace()V

    goto :goto_210

    :catch_207
    move-exception v0

    .line 271
    invoke-virtual {v0}, Ljava/lang/IllegalAccessException;->printStackTrace()V

    goto :goto_210

    :catch_20c
    move-exception v0

    .line 269
    invoke-virtual {v0}, Ljava/lang/ClassNotFoundException;->printStackTrace()V

    .line 277
    :cond_210
    :goto_210
    new-instance v0, Ljava/util/HashMap;

    invoke-interface {p0}, Ljava/util/Map;->size()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/HashMap;-><init>(I)V

    .line 279
    invoke-interface {p0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_221
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_23f

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 280
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 281
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    .line 282
    invoke-static {v1}, Lcn/leancloud/ops/Utils;->getObjectFrom(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_221

    :cond_23f
    return-object v0
.end method

.method public static getObjectFrom(Ljava/util/Collection;)Ljava/util/List;
    .registers 3

    .line 207
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 209
    invoke-interface {p0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_9
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1b

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    .line 210
    invoke-static {v1}, Lcn/leancloud/ops/Utils;->getObjectFrom(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_9

    :cond_1b
    return-object v0
.end method

.method public static getParsedList(Ljava/util/Collection;)Ljava/util/List;
    .registers 3

    .line 125
    new-instance v0, Ljava/util/ArrayList;

    invoke-interface {p0}, Ljava/util/Collection;->size()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 127
    invoke-interface {p0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_d
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1f

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    .line 128
    invoke-static {v1}, Lcn/leancloud/ops/Utils;->getParsedObject(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_d

    :cond_1f
    return-object v0
.end method

.method public static getParsedList(Ljava/util/Collection;Z)Ljava/util/List;
    .registers 4

    if-nez p1, :cond_7

    .line 136
    invoke-static {p0}, Lcn/leancloud/ops/Utils;->getParsedList(Ljava/util/Collection;)Ljava/util/List;

    move-result-object p0

    return-object p0

    .line 138
    :cond_7
    new-instance p1, Ljava/util/ArrayList;

    invoke-interface {p0}, Ljava/util/Collection;->size()I

    move-result v0

    invoke-direct {p1, v0}, Ljava/util/ArrayList;-><init>(I)V

    .line 140
    invoke-interface {p0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_14
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_27

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    const/4 v1, 0x1

    .line 141
    invoke-static {v0, v1}, Lcn/leancloud/ops/Utils;->getParsedObject(Ljava/lang/Object;Z)Ljava/lang/Object;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_14

    :cond_27
    return-object p1
.end method

.method public static getParsedMap(Ljava/util/Map;)Ljava/util/Map;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x0

    .line 109
    invoke-static {p0, v0}, Lcn/leancloud/ops/Utils;->getParsedMap(Ljava/util/Map;Z)Ljava/util/Map;

    move-result-object p0

    return-object p0
.end method

.method public static getParsedMap(Ljava/util/Map;Z)Ljava/util/Map;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;Z)",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .line 113
    new-instance v0, Ljava/util/HashMap;

    invoke-interface {p0}, Ljava/util/Map;->size()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/HashMap;-><init>(I)V

    .line 115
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

    .line 116
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 117
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    .line 118
    invoke-static {v1, p1}, Lcn/leancloud/ops/Utils;->getParsedObject(Ljava/lang/Object;Z)Ljava/lang/Object;

    move-result-object v1

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_11

    :cond_2f
    return-object v0
.end method

.method public static getParsedObject(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    const/4 v0, 0x0

    .line 149
    invoke-static {p0, v0}, Lcn/leancloud/ops/Utils;->getParsedObject(Ljava/lang/Object;Z)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static getParsedObject(Ljava/lang/Object;Z)Ljava/lang/Object;
    .registers 3

    if-nez p0, :cond_4

    const/4 p0, 0x0

    return-object p0

    .line 155
    :cond_4
    instance-of v0, p0, Ljava/util/Map;

    if-eqz v0, :cond_f

    .line 156
    check-cast p0, Ljava/util/Map;

    invoke-static {p0, p1}, Lcn/leancloud/ops/Utils;->getParsedMap(Ljava/util/Map;Z)Ljava/util/Map;

    move-result-object p0

    return-object p0

    .line 157
    :cond_f
    instance-of v0, p0, Ljava/util/Collection;

    if-eqz v0, :cond_1a

    .line 158
    check-cast p0, Ljava/util/Collection;

    invoke-static {p0, p1}, Lcn/leancloud/ops/Utils;->getParsedList(Ljava/util/Collection;Z)Ljava/util/List;

    move-result-object p0

    return-object p0

    .line 159
    :cond_1a
    instance-of v0, p0, Lcn/leancloud/LCObject;

    if-eqz v0, :cond_2f

    if-nez p1, :cond_27

    .line 161
    check-cast p0, Lcn/leancloud/LCObject;

    invoke-static {p0}, Lcn/leancloud/ops/Utils;->mapFromPointerObject(Lcn/leancloud/LCObject;)Ljava/util/Map;

    move-result-object p0

    return-object p0

    .line 163
    :cond_27
    check-cast p0, Lcn/leancloud/LCObject;

    const/4 p1, 0x1

    invoke-static {p0, p1}, Lcn/leancloud/ops/Utils;->mapFromAVObject(Lcn/leancloud/LCObject;Z)Ljava/util/Map;

    move-result-object p0

    return-object p0

    .line 165
    :cond_2f
    instance-of p1, p0, Lcn/leancloud/types/LCGeoPoint;

    if-eqz p1, :cond_3a

    .line 166
    check-cast p0, Lcn/leancloud/types/LCGeoPoint;

    invoke-static {p0}, Lcn/leancloud/ops/Utils;->mapFromGeoPoint(Lcn/leancloud/types/LCGeoPoint;)Ljava/util/Map;

    move-result-object p0

    return-object p0

    .line 167
    :cond_3a
    instance-of p1, p0, Ljava/util/Date;

    if-eqz p1, :cond_45

    .line 168
    check-cast p0, Ljava/util/Date;

    invoke-static {p0}, Lcn/leancloud/ops/Utils;->mapFromDate(Ljava/util/Date;)Ljava/util/Map;

    move-result-object p0

    return-object p0

    .line 169
    :cond_45
    instance-of p1, p0, [B

    if-eqz p1, :cond_52

    .line 170
    check-cast p0, [B

    check-cast p0, [B

    invoke-static {p0}, Lcn/leancloud/ops/Utils;->mapFromByteArray([B)Ljava/util/Map;

    move-result-object p0

    return-object p0

    .line 171
    :cond_52
    instance-of p1, p0, Lcn/leancloud/LCFile;

    if-eqz p1, :cond_5c

    .line 172
    check-cast p0, Lcn/leancloud/LCFile;

    invoke-static {p0}, Lcn/leancloud/ops/Utils;->mapFromFile(Lcn/leancloud/LCFile;)Ljava/util/Map;

    move-result-object p0

    :cond_5c
    return-object p0
.end method

.method public static makeCompletedRequest(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)Ljava/util/Map;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    if-eqz p3, :cond_29

    .line 331
    invoke-static {p1}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_29

    invoke-static {p2}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_f

    goto :goto_29

    :cond_f
    const-string v0, "__internalId"

    .line 334
    invoke-interface {p3, v0, p0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 336
    new-instance p0, Ljava/util/HashMap;

    invoke-direct {p0}, Ljava/util/HashMap;-><init>()V

    const-string v0, "body"

    .line 337
    invoke-interface {p0, v0, p3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string p3, "path"

    .line 338
    invoke-interface {p0, p3, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string p1, "method"

    .line 339
    invoke-interface {p0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object p0

    :cond_29
    :goto_29
    const/4 p0, 0x0

    return-object p0
.end method

.method public static mapFromAVObject(Lcn/leancloud/LCObject;Z)Ljava/util/Map;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcn/leancloud/LCObject;",
            "Z)",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .line 89
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    const-string v1, "className"

    .line 90
    invoke-virtual {p0}, Lcn/leancloud/LCObject;->internalClassName()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 92
    invoke-virtual {p0}, Lcn/leancloud/LCObject;->getObjectId()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_21

    const-string v1, "objectId"

    .line 93
    invoke-virtual {p0}, Lcn/leancloud/LCObject;->getObjectId()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_21
    const-string v1, "__type"

    if-nez p1, :cond_2b

    const-string p0, "Pointer"

    .line 96
    invoke-interface {v0, v1, p0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_44

    :cond_2b
    const-string p1, "Object"

    .line 98
    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 100
    invoke-virtual {p0}, Lcn/leancloud/LCObject;->getServerData()Ljava/util/concurrent/ConcurrentMap;

    move-result-object p0

    const/4 p1, 0x0

    invoke-static {p0, p1}, Lcn/leancloud/ops/Utils;->getParsedMap(Ljava/util/Map;Z)Ljava/util/Map;

    move-result-object p0

    if-eqz p0, :cond_44

    .line 101
    invoke-interface {p0}, Ljava/util/Map;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_44

    .line 102
    invoke-interface {v0, p0}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    :cond_44
    :goto_44
    return-object v0
.end method

.method public static mapFromByteArray([B)Ljava/util/Map;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B)",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .line 74
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    const-string v1, "__type"

    const-string v2, "Bytes"

    .line 75
    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v1, 0x2

    .line 76
    invoke-static {p0, v1}, Lcn/leancloud/codec/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object p0

    const-string v1, "base64"

    invoke-interface {v0, v1, p0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v0
.end method

.method public static mapFromDate(Ljava/util/Date;)Ljava/util/Map;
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

    .line 67
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    const-string v1, "__type"

    const-string v2, "Date"

    .line 68
    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "iso"

    .line 69
    invoke-static {p0}, Lcn/leancloud/utils/StringUtil;->stringFromDate(Ljava/util/Date;)Ljava/lang/String;

    move-result-object p0

    invoke-interface {v0, v1, p0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v0
.end method

.method public static mapFromFile(Lcn/leancloud/LCFile;)Ljava/util/Map;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcn/leancloud/LCFile;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .line 81
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    const-string v1, "__type"

    const-string v2, "_File"

    .line 82
    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "metaData"

    .line 83
    invoke-virtual {p0}, Lcn/leancloud/LCFile;->getMetaData()Ljava/util/Map;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "id"

    .line 84
    invoke-virtual {p0}, Lcn/leancloud/LCFile;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-interface {v0, v1, p0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v0
.end method

.method public static mapFromGeoPoint(Lcn/leancloud/types/LCGeoPoint;)Ljava/util/Map;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcn/leancloud/types/LCGeoPoint;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .line 35
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    const-string v1, "__type"

    const-string v2, "GeoPoint"

    .line 36
    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 37
    invoke-virtual {p0}, Lcn/leancloud/types/LCGeoPoint;->getLatitude()D

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v1

    const-string v2, "latitude"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 38
    invoke-virtual {p0}, Lcn/leancloud/types/LCGeoPoint;->getLongitude()D

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p0

    const-string v1, "longitude"

    invoke-interface {v0, v1, p0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v0
.end method

.method public static mapFromPointerObject(Lcn/leancloud/LCObject;)Ljava/util/Map;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcn/leancloud/LCObject;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x0

    .line 31
    invoke-static {p0, v0}, Lcn/leancloud/ops/Utils;->mapFromAVObject(Lcn/leancloud/LCObject;Z)Ljava/util/Map;

    move-result-object p0

    return-object p0
.end method

.method public static objectFromRelationMap(Ljava/util/Map;)Lcn/leancloud/LCRelation;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)",
            "Lcn/leancloud/LCRelation;"
        }
    .end annotation

    const-string v0, "className"

    .line 192
    invoke-interface {p0, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    .line 193
    new-instance v0, Lcn/leancloud/LCRelation;

    invoke-direct {v0, p0}, Lcn/leancloud/LCRelation;-><init>(Ljava/lang/String;)V

    return-object v0
.end method

.method public static parseObjectFromMap(Ljava/util/Map;)Lcn/leancloud/LCObject;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)",
            "Lcn/leancloud/LCObject;"
        }
    .end annotation

    const-string v0, "className"

    .line 50
    invoke-interface {p0, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {v0}, Lcn/leancloud/Transformer;->objectFromClassName(Ljava/lang/String;)Lcn/leancloud/LCObject;

    move-result-object v0

    const-string v1, "__type"

    .line 51
    invoke-interface {p0, v1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 52
    invoke-virtual {v0, p0}, Lcn/leancloud/LCObject;->resetServerData(Ljava/util/Map;)V

    return-object v0
.end method
