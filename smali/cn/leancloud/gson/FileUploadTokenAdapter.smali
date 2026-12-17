###### Class cn.leancloud.gson.FileUploadTokenAdapter (cn.leancloud.gson.FileUploadTokenAdapter)
.class public Lcn/leancloud/gson/FileUploadTokenAdapter;
.super Lcom/google/gson/TypeAdapter;
.source "FileUploadTokenAdapter.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/google/gson/TypeAdapter<",
        "Lcn/leancloud/upload/FileUploadToken;",
        ">;"
    }
.end annotation

.annotation runtime Ljava/lang/Deprecated;
.end annotation


# static fields
.field private static final FIELD_BUCKET:Ljava/lang/String; = "bucket"

.field private static final FIELD_KEY:Ljava/lang/String; = "key"

.field private static final FIELD_OBJECTID:Ljava/lang/String; = "objectId"

.field private static final FIELD_PROVIDER:Ljava/lang/String; = "provider"

.field private static final FIELD_TOKEN:Ljava/lang/String; = "token"

.field private static final FIELD_UPLOAD_URL:Ljava/lang/String; = "upload_url"

.field private static final FIELD_URL:Ljava/lang/String; = "url"


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 11
    invoke-direct {p0}, Lcom/google/gson/TypeAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public read(Lcom/google/gson/stream/JsonReader;)Lcn/leancloud/upload/FileUploadToken;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 34
    new-instance v0, Lcn/leancloud/upload/FileUploadToken;

    invoke-direct {v0}, Lcn/leancloud/upload/FileUploadToken;-><init>()V

    .line 35
    invoke-virtual {p1}, Lcom/google/gson/stream/JsonReader;->beginObject()V

    const/4 v1, 0x0

    .line 38
    :cond_9
    :goto_9
    invoke-virtual {p1}, Lcom/google/gson/stream/JsonReader;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_77

    .line 39
    invoke-virtual {p1}, Lcom/google/gson/stream/JsonReader;->peek()Lcom/google/gson/stream/JsonToken;

    move-result-object v2

    .line 40
    sget-object v3, Lcom/google/gson/stream/JsonToken;->NAME:Lcom/google/gson/stream/JsonToken;

    invoke-virtual {v2, v3}, Lcom/google/gson/stream/JsonToken;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1f

    .line 41
    invoke-virtual {p1}, Lcom/google/gson/stream/JsonReader;->nextName()Ljava/lang/String;

    move-result-object v1

    .line 43
    :cond_1f
    invoke-virtual {p1}, Lcom/google/gson/stream/JsonReader;->peek()Lcom/google/gson/stream/JsonToken;

    .line 44
    invoke-virtual {p1}, Lcom/google/gson/stream/JsonReader;->nextString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "bucket"

    .line 45
    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_31

    .line 46
    invoke-virtual {v0, v2}, Lcn/leancloud/upload/FileUploadToken;->setBucket(Ljava/lang/String;)V

    :cond_31
    const-string v3, "objectId"

    .line 48
    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3c

    .line 49
    invoke-virtual {v0, v2}, Lcn/leancloud/upload/FileUploadToken;->setObjectId(Ljava/lang/String;)V

    :cond_3c
    const-string/jumbo v3, "upload_url"

    .line 51
    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_48

    .line 52
    invoke-virtual {v0, v2}, Lcn/leancloud/upload/FileUploadToken;->setUploadUrl(Ljava/lang/String;)V

    :cond_48
    const-string v3, "provider"

    .line 54
    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_53

    .line 55
    invoke-virtual {v0, v2}, Lcn/leancloud/upload/FileUploadToken;->setProvider(Ljava/lang/String;)V

    :cond_53
    const-string/jumbo v3, "token"

    .line 57
    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_5f

    .line 58
    invoke-virtual {v0, v2}, Lcn/leancloud/upload/FileUploadToken;->setToken(Ljava/lang/String;)V

    :cond_5f
    const-string/jumbo v3, "url"

    .line 60
    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_6b

    .line 61
    invoke-virtual {v0, v2}, Lcn/leancloud/upload/FileUploadToken;->setUrl(Ljava/lang/String;)V

    :cond_6b
    const-string v3, "key"

    .line 63
    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_9

    .line 64
    invoke-virtual {v0, v2}, Lcn/leancloud/upload/FileUploadToken;->setKey(Ljava/lang/String;)V

    goto :goto_9

    .line 67
    :cond_77
    invoke-virtual {p1}, Lcom/google/gson/stream/JsonReader;->endObject()V

    return-object v0
.end method

.method public bridge synthetic read(Lcom/google/gson/stream/JsonReader;)Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 10
    invoke-virtual {p0, p1}, Lcn/leancloud/gson/FileUploadTokenAdapter;->read(Lcom/google/gson/stream/JsonReader;)Lcn/leancloud/upload/FileUploadToken;

    move-result-object p1

    return-object p1
.end method

.method public write(Lcom/google/gson/stream/JsonWriter;Lcn/leancloud/upload/FileUploadToken;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 21
    invoke-virtual {p1}, Lcom/google/gson/stream/JsonWriter;->beginObject()Lcom/google/gson/stream/JsonWriter;

    const-string v0, "bucket"

    .line 22
    invoke-virtual {p1, v0}, Lcom/google/gson/stream/JsonWriter;->name(Ljava/lang/String;)Lcom/google/gson/stream/JsonWriter;

    move-result-object v0

    invoke-virtual {p2}, Lcn/leancloud/upload/FileUploadToken;->getBucket()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/google/gson/stream/JsonWriter;->value(Ljava/lang/String;)Lcom/google/gson/stream/JsonWriter;

    const-string v0, "objectId"

    .line 23
    invoke-virtual {p1, v0}, Lcom/google/gson/stream/JsonWriter;->name(Ljava/lang/String;)Lcom/google/gson/stream/JsonWriter;

    move-result-object v0

    invoke-virtual {p2}, Lcn/leancloud/upload/FileUploadToken;->getObjectId()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/google/gson/stream/JsonWriter;->value(Ljava/lang/String;)Lcom/google/gson/stream/JsonWriter;

    const-string/jumbo v0, "upload_url"

    .line 24
    invoke-virtual {p1, v0}, Lcom/google/gson/stream/JsonWriter;->name(Ljava/lang/String;)Lcom/google/gson/stream/JsonWriter;

    move-result-object v0

    invoke-virtual {p2}, Lcn/leancloud/upload/FileUploadToken;->getUploadUrl()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/google/gson/stream/JsonWriter;->value(Ljava/lang/String;)Lcom/google/gson/stream/JsonWriter;

    const-string v0, "provider"

    .line 25
    invoke-virtual {p1, v0}, Lcom/google/gson/stream/JsonWriter;->name(Ljava/lang/String;)Lcom/google/gson/stream/JsonWriter;

    move-result-object v0

    invoke-virtual {p2}, Lcn/leancloud/upload/FileUploadToken;->getProvider()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/google/gson/stream/JsonWriter;->value(Ljava/lang/String;)Lcom/google/gson/stream/JsonWriter;

    const-string/jumbo v0, "token"

    .line 26
    invoke-virtual {p1, v0}, Lcom/google/gson/stream/JsonWriter;->name(Ljava/lang/String;)Lcom/google/gson/stream/JsonWriter;

    move-result-object v0

    invoke-virtual {p2}, Lcn/leancloud/upload/FileUploadToken;->getToken()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/google/gson/stream/JsonWriter;->value(Ljava/lang/String;)Lcom/google/gson/stream/JsonWriter;

    const-string/jumbo v0, "url"

    .line 27
    invoke-virtual {p1, v0}, Lcom/google/gson/stream/JsonWriter;->name(Ljava/lang/String;)Lcom/google/gson/stream/JsonWriter;

    move-result-object v0

    invoke-virtual {p2}, Lcn/leancloud/upload/FileUploadToken;->getUrl()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/google/gson/stream/JsonWriter;->value(Ljava/lang/String;)Lcom/google/gson/stream/JsonWriter;

    const-string v0, "key"

    .line 28
    invoke-virtual {p1, v0}, Lcom/google/gson/stream/JsonWriter;->name(Ljava/lang/String;)Lcom/google/gson/stream/JsonWriter;

    move-result-object v0

    invoke-virtual {p2}, Lcn/leancloud/upload/FileUploadToken;->getKey()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Lcom/google/gson/stream/JsonWriter;->value(Ljava/lang/String;)Lcom/google/gson/stream/JsonWriter;

    .line 29
    invoke-virtual {p1}, Lcom/google/gson/stream/JsonWriter;->endObject()Lcom/google/gson/stream/JsonWriter;

    .line 30
    invoke-virtual {p1}, Lcom/google/gson/stream/JsonWriter;->flush()V

    return-void
.end method

.method public bridge synthetic write(Lcom/google/gson/stream/JsonWriter;Ljava/lang/Object;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 10
    check-cast p2, Lcn/leancloud/upload/FileUploadToken;

    invoke-virtual {p0, p1, p2}, Lcn/leancloud/gson/FileUploadTokenAdapter;->write(Lcom/google/gson/stream/JsonWriter;Lcn/leancloud/upload/FileUploadToken;)V

    return-void
.end method
