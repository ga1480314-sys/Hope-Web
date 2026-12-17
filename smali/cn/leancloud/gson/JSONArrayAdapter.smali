###### Class cn.leancloud.gson.JSONArrayAdapter (cn.leancloud.gson.JSONArrayAdapter)
.class public Lcn/leancloud/gson/JSONArrayAdapter;
.super Lcom/google/gson/TypeAdapter;
.source "JSONArrayAdapter.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/google/gson/TypeAdapter<",
        "Lcn/leancloud/json/JSONArray;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 12
    invoke-direct {p0}, Lcom/google/gson/TypeAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public read(Lcom/google/gson/stream/JsonReader;)Lcn/leancloud/json/JSONArray;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 23
    const-class v0, Lcom/google/gson/JsonElement;

    invoke-static {v0}, Lcn/leancloud/gson/GsonWrapper;->getAdapter(Ljava/lang/Class;)Lcom/google/gson/TypeAdapter;

    move-result-object v0

    .line 24
    invoke-virtual {v0, p1}, Lcom/google/gson/TypeAdapter;->read(Lcom/google/gson/stream/JsonReader;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/google/gson/JsonElement;

    .line 25
    new-instance v0, Lcn/leancloud/gson/GsonArray;

    check-cast p1, Lcom/google/gson/JsonArray;

    invoke-direct {v0, p1}, Lcn/leancloud/gson/GsonArray;-><init>(Lcom/google/gson/JsonArray;)V

    return-object v0
.end method

.method public bridge synthetic read(Lcom/google/gson/stream/JsonReader;)Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 12
    invoke-virtual {p0, p1}, Lcn/leancloud/gson/JSONArrayAdapter;->read(Lcom/google/gson/stream/JsonReader;)Lcn/leancloud/json/JSONArray;

    move-result-object p1

    return-object p1
.end method

.method public write(Lcom/google/gson/stream/JsonWriter;Lcn/leancloud/json/JSONArray;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 14
    instance-of v0, p2, Lcn/leancloud/gson/GsonArray;

    if-eqz v0, :cond_14

    .line 15
    const-class v0, Lcom/google/gson/JsonElement;

    invoke-static {v0}, Lcn/leancloud/gson/GsonWrapper;->getAdapter(Ljava/lang/Class;)Lcom/google/gson/TypeAdapter;

    move-result-object v0

    .line 16
    check-cast p2, Lcn/leancloud/gson/GsonArray;

    invoke-virtual {p2}, Lcn/leancloud/gson/GsonArray;->getRawObject()Lcom/google/gson/JsonArray;

    move-result-object p2

    invoke-virtual {v0, p1, p2}, Lcom/google/gson/TypeAdapter;->write(Lcom/google/gson/stream/JsonWriter;Ljava/lang/Object;)V

    goto :goto_17

    .line 18
    :cond_14
    invoke-virtual {p1}, Lcom/google/gson/stream/JsonWriter;->nullValue()Lcom/google/gson/stream/JsonWriter;

    :goto_17
    return-void
.end method

.method public bridge synthetic write(Lcom/google/gson/stream/JsonWriter;Ljava/lang/Object;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 12
    check-cast p2, Lcn/leancloud/json/JSONArray;

    invoke-virtual {p0, p1, p2}, Lcn/leancloud/gson/JSONArrayAdapter;->write(Lcom/google/gson/stream/JsonWriter;Lcn/leancloud/json/JSONArray;)V

    return-void
.end method
