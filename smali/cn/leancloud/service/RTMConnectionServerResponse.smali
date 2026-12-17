###### Class cn.leancloud.service.RTMConnectionServerResponse (cn.leancloud.service.RTMConnectionServerResponse)
.class public Lcn/leancloud/service/RTMConnectionServerResponse;
.super Ljava/lang/Object;
.source "RTMConnectionServerResponse.java"


# instance fields
.field private groupId:Ljava/lang/String;

.field private groupUrl:Ljava/lang/String;

.field private secondary:Ljava/lang/String;

.field private server:Ljava/lang/String;

.field private ttl:J


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getGroupId()Ljava/lang/String;
    .registers 2

    .line 11
    iget-object v0, p0, Lcn/leancloud/service/RTMConnectionServerResponse;->groupId:Ljava/lang/String;

    return-object v0
.end method

.method public getGroupUrl()Ljava/lang/String;
    .registers 2

    .line 43
    iget-object v0, p0, Lcn/leancloud/service/RTMConnectionServerResponse;->groupUrl:Ljava/lang/String;

    return-object v0
.end method

.method public getSecondary()Ljava/lang/String;
    .registers 2

    .line 27
    iget-object v0, p0, Lcn/leancloud/service/RTMConnectionServerResponse;->secondary:Ljava/lang/String;

    return-object v0
.end method

.method public getServer()Ljava/lang/String;
    .registers 2

    .line 19
    iget-object v0, p0, Lcn/leancloud/service/RTMConnectionServerResponse;->server:Ljava/lang/String;

    return-object v0
.end method

.method public getTtl()J
    .registers 3

    .line 35
    iget-wide v0, p0, Lcn/leancloud/service/RTMConnectionServerResponse;->ttl:J

    return-wide v0
.end method

.method public setGroupId(Ljava/lang/String;)V
    .registers 2

    .line 15
    iput-object p1, p0, Lcn/leancloud/service/RTMConnectionServerResponse;->groupId:Ljava/lang/String;

    return-void
.end method

.method public setGroupUrl(Ljava/lang/String;)V
    .registers 2

    .line 47
    iput-object p1, p0, Lcn/leancloud/service/RTMConnectionServerResponse;->groupUrl:Ljava/lang/String;

    return-void
.end method

.method public setSecondary(Ljava/lang/String;)V
    .registers 2

    .line 31
    iput-object p1, p0, Lcn/leancloud/service/RTMConnectionServerResponse;->secondary:Ljava/lang/String;

    return-void
.end method

.method public setServer(Ljava/lang/String;)V
    .registers 2

    .line 23
    iput-object p1, p0, Lcn/leancloud/service/RTMConnectionServerResponse;->server:Ljava/lang/String;

    return-void
.end method

.method public setTtl(J)V
    .registers 3

    .line 39
    iput-wide p1, p0, Lcn/leancloud/service/RTMConnectionServerResponse;->ttl:J

    return-void
.end method
