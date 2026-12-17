###### Class cn.leancloud.upload.FileUploadToken (cn.leancloud.upload.FileUploadToken)
.class public Lcn/leancloud/upload/FileUploadToken;
.super Ljava/lang/Object;
.source "FileUploadToken.java"


# instance fields
.field private bucket:Ljava/lang/String;
    .annotation runtime Lcn/leancloud/annotation/JsonField;
        value = "bucket"
    .end annotation
.end field

.field private key:Ljava/lang/String;

.field private objectId:Ljava/lang/String;

.field private provider:Ljava/lang/String;

.field private token:Ljava/lang/String;

.field private uploadUrl:Ljava/lang/String;
    .annotation runtime Lcn/leancloud/annotation/JsonField;
        value = "upload_url"
    .end annotation
.end field

.field private url:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 7
    iput-object v0, p0, Lcn/leancloud/upload/FileUploadToken;->bucket:Ljava/lang/String;

    .line 10
    iput-object v0, p0, Lcn/leancloud/upload/FileUploadToken;->objectId:Ljava/lang/String;

    .line 12
    iput-object v0, p0, Lcn/leancloud/upload/FileUploadToken;->uploadUrl:Ljava/lang/String;

    .line 15
    iput-object v0, p0, Lcn/leancloud/upload/FileUploadToken;->provider:Ljava/lang/String;

    .line 17
    iput-object v0, p0, Lcn/leancloud/upload/FileUploadToken;->token:Ljava/lang/String;

    .line 19
    iput-object v0, p0, Lcn/leancloud/upload/FileUploadToken;->url:Ljava/lang/String;

    .line 21
    iput-object v0, p0, Lcn/leancloud/upload/FileUploadToken;->key:Ljava/lang/String;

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

    if-eqz p1, :cond_5d

    .line 98
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-eq v2, v3, :cond_12

    goto :goto_5d

    .line 99
    :cond_12
    check-cast p1, Lcn/leancloud/upload/FileUploadToken;

    .line 100
    iget-object v2, p0, Lcn/leancloud/upload/FileUploadToken;->bucket:Ljava/lang/String;

    iget-object v3, p1, Lcn/leancloud/upload/FileUploadToken;->bucket:Ljava/lang/String;

    invoke-static {v2, v3}, Lcn/leancloud/utils/LCUtils;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_5b

    iget-object v2, p0, Lcn/leancloud/upload/FileUploadToken;->objectId:Ljava/lang/String;

    iget-object v3, p1, Lcn/leancloud/upload/FileUploadToken;->objectId:Ljava/lang/String;

    .line 101
    invoke-static {v2, v3}, Lcn/leancloud/utils/LCUtils;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_5b

    iget-object v2, p0, Lcn/leancloud/upload/FileUploadToken;->uploadUrl:Ljava/lang/String;

    iget-object v3, p1, Lcn/leancloud/upload/FileUploadToken;->uploadUrl:Ljava/lang/String;

    .line 102
    invoke-static {v2, v3}, Lcn/leancloud/utils/LCUtils;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_5b

    iget-object v2, p0, Lcn/leancloud/upload/FileUploadToken;->provider:Ljava/lang/String;

    iget-object v3, p1, Lcn/leancloud/upload/FileUploadToken;->provider:Ljava/lang/String;

    .line 103
    invoke-static {v2, v3}, Lcn/leancloud/utils/LCUtils;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_5b

    iget-object v2, p0, Lcn/leancloud/upload/FileUploadToken;->token:Ljava/lang/String;

    iget-object v3, p1, Lcn/leancloud/upload/FileUploadToken;->token:Ljava/lang/String;

    .line 104
    invoke-static {v2, v3}, Lcn/leancloud/utils/LCUtils;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_5b

    iget-object v2, p0, Lcn/leancloud/upload/FileUploadToken;->url:Ljava/lang/String;

    iget-object v3, p1, Lcn/leancloud/upload/FileUploadToken;->url:Ljava/lang/String;

    .line 105
    invoke-static {v2, v3}, Lcn/leancloud/utils/LCUtils;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_5b

    iget-object v2, p0, Lcn/leancloud/upload/FileUploadToken;->key:Ljava/lang/String;

    iget-object p1, p1, Lcn/leancloud/upload/FileUploadToken;->key:Ljava/lang/String;

    .line 106
    invoke-static {v2, p1}, Lcn/leancloud/utils/LCUtils;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_5b

    goto :goto_5c

    :cond_5b
    move v0, v1

    :goto_5c
    return v0

    :cond_5d
    :goto_5d
    return v1
.end method

.method public getBucket()Ljava/lang/String;
    .registers 2

    .line 27
    iget-object v0, p0, Lcn/leancloud/upload/FileUploadToken;->bucket:Ljava/lang/String;

    return-object v0
.end method

.method public getKey()Ljava/lang/String;
    .registers 2

    .line 75
    iget-object v0, p0, Lcn/leancloud/upload/FileUploadToken;->key:Ljava/lang/String;

    return-object v0
.end method

.method public getObjectId()Ljava/lang/String;
    .registers 2

    .line 35
    iget-object v0, p0, Lcn/leancloud/upload/FileUploadToken;->objectId:Ljava/lang/String;

    return-object v0
.end method

.method public getProvider()Ljava/lang/String;
    .registers 2

    .line 51
    iget-object v0, p0, Lcn/leancloud/upload/FileUploadToken;->provider:Ljava/lang/String;

    return-object v0
.end method

.method public getToken()Ljava/lang/String;
    .registers 2

    .line 59
    iget-object v0, p0, Lcn/leancloud/upload/FileUploadToken;->token:Ljava/lang/String;

    return-object v0
.end method

.method public getUploadUrl()Ljava/lang/String;
    .registers 2

    .line 43
    iget-object v0, p0, Lcn/leancloud/upload/FileUploadToken;->uploadUrl:Ljava/lang/String;

    return-object v0
.end method

.method public getUrl()Ljava/lang/String;
    .registers 2

    .line 67
    iget-object v0, p0, Lcn/leancloud/upload/FileUploadToken;->url:Ljava/lang/String;

    return-object v0
.end method

.method public hashCode()I
    .registers 4

    const/4 v0, 0x7

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    .line 111
    iget-object v2, p0, Lcn/leancloud/upload/FileUploadToken;->bucket:Ljava/lang/String;

    aput-object v2, v0, v1

    const/4 v1, 0x1

    iget-object v2, p0, Lcn/leancloud/upload/FileUploadToken;->objectId:Ljava/lang/String;

    aput-object v2, v0, v1

    const/4 v1, 0x2

    iget-object v2, p0, Lcn/leancloud/upload/FileUploadToken;->uploadUrl:Ljava/lang/String;

    aput-object v2, v0, v1

    const/4 v1, 0x3

    iget-object v2, p0, Lcn/leancloud/upload/FileUploadToken;->provider:Ljava/lang/String;

    aput-object v2, v0, v1

    const/4 v1, 0x4

    iget-object v2, p0, Lcn/leancloud/upload/FileUploadToken;->token:Ljava/lang/String;

    aput-object v2, v0, v1

    const/4 v1, 0x5

    iget-object v2, p0, Lcn/leancloud/upload/FileUploadToken;->url:Ljava/lang/String;

    aput-object v2, v0, v1

    const/4 v1, 0x6

    iget-object v2, p0, Lcn/leancloud/upload/FileUploadToken;->key:Ljava/lang/String;

    aput-object v2, v0, v1

    invoke-static {v0}, Lcn/leancloud/utils/LCUtils;->hash([Ljava/lang/Object;)I

    move-result v0

    return v0
.end method

.method public setBucket(Ljava/lang/String;)V
    .registers 2

    .line 31
    iput-object p1, p0, Lcn/leancloud/upload/FileUploadToken;->bucket:Ljava/lang/String;

    return-void
.end method

.method public setKey(Ljava/lang/String;)V
    .registers 2

    .line 79
    iput-object p1, p0, Lcn/leancloud/upload/FileUploadToken;->key:Ljava/lang/String;

    return-void
.end method

.method public setObjectId(Ljava/lang/String;)V
    .registers 2

    .line 39
    iput-object p1, p0, Lcn/leancloud/upload/FileUploadToken;->objectId:Ljava/lang/String;

    return-void
.end method

.method public setProvider(Ljava/lang/String;)V
    .registers 2

    .line 55
    iput-object p1, p0, Lcn/leancloud/upload/FileUploadToken;->provider:Ljava/lang/String;

    return-void
.end method

.method public setToken(Ljava/lang/String;)V
    .registers 2

    .line 63
    iput-object p1, p0, Lcn/leancloud/upload/FileUploadToken;->token:Ljava/lang/String;

    return-void
.end method

.method public setUploadUrl(Ljava/lang/String;)V
    .registers 2

    .line 47
    iput-object p1, p0, Lcn/leancloud/upload/FileUploadToken;->uploadUrl:Ljava/lang/String;

    return-void
.end method

.method public setUrl(Ljava/lang/String;)V
    .registers 2

    .line 71
    iput-object p1, p0, Lcn/leancloud/upload/FileUploadToken;->url:Ljava/lang/String;

    return-void
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 84
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "FileUploadToken{bucket=\'"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcn/leancloud/upload/FileUploadToken;->bucket:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\', objectId=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcn/leancloud/upload/FileUploadToken;->objectId:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\', uploadUrl=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcn/leancloud/upload/FileUploadToken;->uploadUrl:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\', provider=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcn/leancloud/upload/FileUploadToken;->provider:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\', token=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcn/leancloud/upload/FileUploadToken;->token:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\', url=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcn/leancloud/upload/FileUploadToken;->url:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\', key=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcn/leancloud/upload/FileUploadToken;->key:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\'}"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
