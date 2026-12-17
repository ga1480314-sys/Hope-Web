###### Class cn.leancloud.gson.BaseOperationAdapter (cn.leancloud.gson.BaseOperationAdapter)
.class public Lcn/leancloud/gson/BaseOperationAdapter;
.super Lcom/google/gson/TypeAdapter;
.source "BaseOperationAdapter.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/google/gson/TypeAdapter<",
        "Lcn/leancloud/ops/BaseOperation;",
        ">;"
    }
.end annotation


# static fields
.field private static final ATTR_FIELD:Ljava/lang/String; = "field"

.field private static final ATTR_FINAL:Ljava/lang/String; = "final"

.field private static final ATTR_OBJECT:Ljava/lang/String; = "value"

.field private static final ATTR_OP:Ljava/lang/String; = "operation"

.field private static final ATTR_SUBOPS:Ljava/lang/String; = "subOps"


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 21
    invoke-direct {p0}, Lcom/google/gson/TypeAdapter;-><init>()V

    return-void
.end method

.method private getParsedObject(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 6

    .line 54
    instance-of v0, p1, Lcn/leancloud/json/JSONObject;

    if-eqz v0, :cond_1f

    .line 55
    move-object v0, p1

    check-cast v0, Lcn/leancloud/json/JSONObject;

    const-string v1, "className"

    .line 56
    invoke-virtual {v0, v1}, Lcn/leancloud/json/JSONObject;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1e

    .line 58
    :try_start_f
    invoke-static {v0}, Lcn/leancloud/json/JSON;->toJSONString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const-class v1, Lcn/leancloud/LCObject;

    invoke-static {v0, v1}, Lcn/leancloud/json/JSON;->parseObject(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1
    :try_end_19
    .catch Ljava/lang/Exception; {:try_start_f .. :try_end_19} :catch_1a

    return-object p1

    :catch_1a
    move-exception v0

    .line 60
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :cond_1e
    return-object p1

    .line 66
    :cond_1f
    instance-of v0, p1, Ljava/util/Collection;

    if-eqz v0, :cond_3f

    .line 67
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 68
    check-cast p1, Ljava/util/Collection;

    invoke-interface {p1}, Ljava/util/Collection;->toArray()[Ljava/lang/Object;

    move-result-object p1

    array-length v1, p1

    const/4 v2, 0x0

    :goto_30
    if-ge v2, v1, :cond_3e

    aget-object v3, p1, v2

    .line 69
    invoke-direct {p0, v3}, Lcn/leancloud/gson/BaseOperationAdapter;->getParsedObject(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_30

    :cond_3e
    return-object v0

    :cond_3f
    return-object p1
.end method

.method private parseJSONObject(Lcn/leancloud/json/JSONObject;)Ljava/lang/Object;
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Lcn/leancloud/json/JSONObject;",
            ")TT;"
        }
    .end annotation

    const-string v0, "operation"

    .line 78
    invoke-virtual {p1, v0}, Lcn/leancloud/json/JSONObject;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_7b

    const-string v1, "field"

    invoke-virtual {p1, v1}, Lcn/leancloud/json/JSONObject;->containsKey(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_7b

    .line 79
    invoke-virtual {p1, v0}, Lcn/leancloud/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 80
    invoke-virtual {p1, v1}, Lcn/leancloud/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v3, "final"

    .line 81
    invoke-virtual {p1, v3}, Lcn/leancloud/json/JSONObject;->containsKey(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2a

    invoke-virtual {p1, v3}, Lcn/leancloud/json/JSONObject;->getBoolean(Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3

    goto :goto_2b

    :cond_2a
    const/4 v3, 0x0

    .line 83
    :goto_2b
    invoke-static {v0}, Lcn/leancloud/ops/OperationBuilder$OperationType;->valueOf(Ljava/lang/String;)Lcn/leancloud/ops/OperationBuilder$OperationType;

    move-result-object v0

    const-string/jumbo v4, "value"

    .line 85
    invoke-virtual {p1, v4}, Lcn/leancloud/json/JSONObject;->containsKey(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_3c

    invoke-virtual {p1, v4}, Lcn/leancloud/json/JSONObject;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 86
    :cond_3c
    invoke-direct {p0, v2}, Lcn/leancloud/gson/BaseOperationAdapter;->getParsedObject(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 88
    sget-object v4, Lcn/leancloud/ops/OperationBuilder;->gBuilder:Lcn/leancloud/ops/OperationBuilder;

    invoke-virtual {v4, v0, v1, v2}, Lcn/leancloud/ops/OperationBuilder;->create(Lcn/leancloud/ops/OperationBuilder$OperationType;Ljava/lang/String;Ljava/lang/Object;)Lcn/leancloud/ops/BaseOperation;

    move-result-object v0

    .line 89
    invoke-virtual {v0, v3}, Lcn/leancloud/ops/BaseOperation;->setFinal(Z)V

    const-string/jumbo v1, "subOps"

    .line 91
    invoke-virtual {p1, v1}, Lcn/leancloud/json/JSONObject;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_7a

    instance-of v2, v0, Lcn/leancloud/ops/CompoundOperation;

    if-eqz v2, :cond_7a

    .line 92
    invoke-virtual {p1, v1}, Lcn/leancloud/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lcn/leancloud/json/JSONArray;

    move-result-object p1

    const-class v1, Lcn/leancloud/json/JSONObject;

    invoke-virtual {p1, v1}, Lcn/leancloud/json/JSONArray;->toJavaList(Ljava/lang/Class;)Ljava/util/List;

    move-result-object p1

    .line 93
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_64
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_7a

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcn/leancloud/json/JSONObject;

    .line 94
    invoke-direct {p0, v1}, Lcn/leancloud/gson/BaseOperationAdapter;->parseJSONObject(Lcn/leancloud/json/JSONObject;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcn/leancloud/ops/BaseOperation;

    invoke-virtual {v0, v1}, Lcn/leancloud/ops/BaseOperation;->merge(Lcn/leancloud/ops/ObjectFieldOperation;)Lcn/leancloud/ops/ObjectFieldOperation;

    goto :goto_64

    :cond_7a
    return-object v0

    :cond_7b
    return-object v2
.end method


# virtual methods
.method public read(Lcom/google/gson/stream/JsonReader;)Lcn/leancloud/ops/BaseOperation;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 43
    const-class v0, Lcom/google/gson/JsonElement;

    invoke-static {v0}, Lcn/leancloud/gson/GsonWrapper;->getAdapter(Ljava/lang/Class;)Lcom/google/gson/TypeAdapter;

    move-result-object v0

    .line 44
    invoke-virtual {v0, p1}, Lcom/google/gson/TypeAdapter;->read(Lcom/google/gson/stream/JsonReader;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/google/gson/JsonElement;

    .line 45
    invoke-virtual {p1}, Lcom/google/gson/JsonElement;->isJsonObject()Z

    move-result v0

    if-eqz v0, :cond_22

    .line 46
    invoke-virtual {p1}, Lcom/google/gson/JsonElement;->getAsJsonObject()Lcom/google/gson/JsonObject;

    move-result-object p1

    .line 47
    new-instance v0, Lcn/leancloud/gson/GsonObject;

    invoke-direct {v0, p1}, Lcn/leancloud/gson/GsonObject;-><init>(Lcom/google/gson/JsonObject;)V

    invoke-direct {p0, v0}, Lcn/leancloud/gson/BaseOperationAdapter;->parseJSONObject(Lcn/leancloud/json/JSONObject;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcn/leancloud/ops/BaseOperation;

    return-object p1

    :cond_22
    const/4 p1, 0x0

    return-object p1
.end method

.method public bridge synthetic read(Lcom/google/gson/stream/JsonReader;)Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 21
    invoke-virtual {p0, p1}, Lcn/leancloud/gson/BaseOperationAdapter;->read(Lcom/google/gson/stream/JsonReader;)Lcn/leancloud/ops/BaseOperation;

    move-result-object p1

    return-object p1
.end method

.method public write(Lcom/google/gson/stream/JsonWriter;Lcn/leancloud/ops/BaseOperation;)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 29
    new-instance v0, Lcom/google/gson/JsonObject;

    invoke-direct {v0}, Lcom/google/gson/JsonObject;-><init>()V

    const-string v1, "operation"

    .line 30
    invoke-virtual {p2}, Lcn/leancloud/ops/BaseOperation;->getOperation()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/google/gson/JsonObject;->addProperty(Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "field"

    .line 31
    invoke-virtual {p2}, Lcn/leancloud/ops/BaseOperation;->getField()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/google/gson/JsonObject;->addProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 32
    invoke-virtual {p2}, Lcn/leancloud/ops/BaseOperation;->isFinal()Z

    move-result v1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    const-string v2, "final"

    invoke-virtual {v0, v2, v1}, Lcom/google/gson/JsonObject;->addProperty(Ljava/lang/String;Ljava/lang/Boolean;)V

    .line 33
    invoke-virtual {p2}, Lcn/leancloud/ops/BaseOperation;->getValue()Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Lcn/leancloud/gson/GsonWrapper;->toJsonElement(Ljava/lang/Object;)Lcom/google/gson/JsonElement;

    move-result-object v1

    const-string/jumbo v2, "value"

    invoke-virtual {v0, v2, v1}, Lcom/google/gson/JsonObject;->add(Ljava/lang/String;Lcom/google/gson/JsonElement;)V

    .line 34
    instance-of v1, p2, Lcn/leancloud/ops/CompoundOperation;

    if-eqz v1, :cond_46

    .line 35
    check-cast p2, Lcn/leancloud/ops/CompoundOperation;

    invoke-virtual {p2}, Lcn/leancloud/ops/CompoundOperation;->getSubOperations()Ljava/util/List;

    move-result-object p2

    const-string/jumbo v1, "subOps"

    .line 36
    invoke-static {p2}, Lcn/leancloud/gson/GsonWrapper;->toJsonElement(Ljava/lang/Object;)Lcom/google/gson/JsonElement;

    move-result-object p2

    invoke-virtual {v0, v1, p2}, Lcom/google/gson/JsonObject;->add(Ljava/lang/String;Lcom/google/gson/JsonElement;)V

    .line 38
    :cond_46
    const-class p2, Lcom/google/gson/JsonElement;

    invoke-static {p2}, Lcn/leancloud/gson/GsonWrapper;->getAdapter(Ljava/lang/Class;)Lcom/google/gson/TypeAdapter;

    move-result-object p2

    .line 39
    invoke-virtual {p2, p1, v0}, Lcom/google/gson/TypeAdapter;->write(Lcom/google/gson/stream/JsonWriter;Ljava/lang/Object;)V

    return-void
.end method

.method public bridge synthetic write(Lcom/google/gson/stream/JsonWriter;Ljava/lang/Object;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 21
    check-cast p2, Lcn/leancloud/ops/BaseOperation;

    invoke-virtual {p0, p1, p2}, Lcn/leancloud/gson/BaseOperationAdapter;->write(Lcom/google/gson/stream/JsonWriter;Lcn/leancloud/ops/BaseOperation;)V

    return-void
.end method
