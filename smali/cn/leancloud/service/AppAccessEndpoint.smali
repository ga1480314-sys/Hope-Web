###### Class cn.leancloud.service.AppAccessEndpoint (cn.leancloud.service.AppAccessEndpoint)
.class public Lcn/leancloud/service/AppAccessEndpoint;
.super Ljava/lang/Object;
.source "AppAccessEndpoint.java"


# instance fields
.field private apiServer:Ljava/lang/String;
    .annotation runtime Lcn/leancloud/annotation/JsonField;
        value = "api_server"
    .end annotation
.end field

.field private engineServer:Ljava/lang/String;
    .annotation runtime Lcn/leancloud/annotation/JsonField;
        value = "engine_server"
    .end annotation
.end field

.field private pushServer:Ljava/lang/String;
    .annotation runtime Lcn/leancloud/annotation/JsonField;
        value = "push_server"
    .end annotation
.end field

.field private rtmRouterServer:Ljava/lang/String;
    .annotation runtime Lcn/leancloud/annotation/JsonField;
        value = "rtm_router_server"
    .end annotation
.end field

.field private statsServer:Ljava/lang/String;
    .annotation runtime Lcn/leancloud/annotation/JsonField;
        value = "stats_server"
    .end annotation
.end field

.field private ttl:J


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public freezeEndpoint(Lcn/leancloud/core/LeanService;Ljava/lang/String;)V
    .registers 4

    .line 110
    sget-object v0, Lcn/leancloud/service/AppAccessEndpoint$1;->$SwitchMap$cn$leancloud$core$LeanService:[I

    invoke-virtual {p1}, Lcn/leancloud/core/LeanService;->ordinal()I

    move-result p1

    aget p1, v0, p1

    const/4 v0, 0x1

    if-eq p1, v0, :cond_28

    const/4 v0, 0x2

    if-eq p1, v0, :cond_24

    const/4 v0, 0x3

    if-eq p1, v0, :cond_20

    const/4 v0, 0x4

    if-eq p1, v0, :cond_1c

    const/4 v0, 0x5

    if-eq p1, v0, :cond_18

    goto :goto_2b

    .line 124
    :cond_18
    invoke-virtual {p0, p2}, Lcn/leancloud/service/AppAccessEndpoint;->setStatsServer(Ljava/lang/String;)V

    goto :goto_2b

    .line 121
    :cond_1c
    invoke-virtual {p0, p2}, Lcn/leancloud/service/AppAccessEndpoint;->setRtmRouterServer(Ljava/lang/String;)V

    goto :goto_2b

    .line 118
    :cond_20
    invoke-virtual {p0, p2}, Lcn/leancloud/service/AppAccessEndpoint;->setPushServer(Ljava/lang/String;)V

    goto :goto_2b

    .line 115
    :cond_24
    invoke-virtual {p0, p2}, Lcn/leancloud/service/AppAccessEndpoint;->setEngineServer(Ljava/lang/String;)V

    goto :goto_2b

    .line 112
    :cond_28
    invoke-virtual {p0, p2}, Lcn/leancloud/service/AppAccessEndpoint;->setApiServer(Ljava/lang/String;)V

    :goto_2b
    return-void
.end method

.method public getApiServer()Ljava/lang/String;
    .registers 2

    .line 58
    iget-object v0, p0, Lcn/leancloud/service/AppAccessEndpoint;->apiServer:Ljava/lang/String;

    return-object v0
.end method

.method public getEngineServer()Ljava/lang/String;
    .registers 2

    .line 66
    iget-object v0, p0, Lcn/leancloud/service/AppAccessEndpoint;->engineServer:Ljava/lang/String;

    return-object v0
.end method

.method public getPushServer()Ljava/lang/String;
    .registers 2

    .line 42
    iget-object v0, p0, Lcn/leancloud/service/AppAccessEndpoint;->pushServer:Ljava/lang/String;

    return-object v0
.end method

.method public getRtmRouterServer()Ljava/lang/String;
    .registers 2

    .line 50
    iget-object v0, p0, Lcn/leancloud/service/AppAccessEndpoint;->rtmRouterServer:Ljava/lang/String;

    return-object v0
.end method

.method public getServerHost(Lcn/leancloud/core/LeanService;)Ljava/lang/String;
    .registers 3

    .line 75
    sget-object v0, Lcn/leancloud/service/AppAccessEndpoint$1;->$SwitchMap$cn$leancloud$core$LeanService:[I

    invoke-virtual {p1}, Lcn/leancloud/core/LeanService;->ordinal()I

    move-result p1

    aget p1, v0, p1

    const/4 v0, 0x1

    if-eq p1, v0, :cond_2e

    const/4 v0, 0x2

    if-eq p1, v0, :cond_29

    const/4 v0, 0x3

    if-eq p1, v0, :cond_24

    const/4 v0, 0x4

    if-eq p1, v0, :cond_1f

    const/4 v0, 0x5

    if-eq p1, v0, :cond_1a

    const-string p1, ""

    goto :goto_32

    .line 89
    :cond_1a
    invoke-virtual {p0}, Lcn/leancloud/service/AppAccessEndpoint;->getStatsServer()Ljava/lang/String;

    move-result-object p1

    goto :goto_32

    .line 86
    :cond_1f
    invoke-virtual {p0}, Lcn/leancloud/service/AppAccessEndpoint;->getRtmRouterServer()Ljava/lang/String;

    move-result-object p1

    goto :goto_32

    .line 83
    :cond_24
    invoke-virtual {p0}, Lcn/leancloud/service/AppAccessEndpoint;->getPushServer()Ljava/lang/String;

    move-result-object p1

    goto :goto_32

    .line 80
    :cond_29
    invoke-virtual {p0}, Lcn/leancloud/service/AppAccessEndpoint;->getEngineServer()Ljava/lang/String;

    move-result-object p1

    goto :goto_32

    .line 77
    :cond_2e
    invoke-virtual {p0}, Lcn/leancloud/service/AppAccessEndpoint;->getApiServer()Ljava/lang/String;

    move-result-object p1

    :goto_32
    return-object p1
.end method

.method public getStatsServer()Ljava/lang/String;
    .registers 2

    .line 34
    iget-object v0, p0, Lcn/leancloud/service/AppAccessEndpoint;->statsServer:Ljava/lang/String;

    return-object v0
.end method

.method public getTtl()J
    .registers 3

    .line 26
    iget-wide v0, p0, Lcn/leancloud/service/AppAccessEndpoint;->ttl:J

    return-wide v0
.end method

.method public hasSpecifiedEndpoint()Z
    .registers 2

    .line 96
    iget-object v0, p0, Lcn/leancloud/service/AppAccessEndpoint;->apiServer:Ljava/lang/String;

    invoke-static {v0}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_23

    iget-object v0, p0, Lcn/leancloud/service/AppAccessEndpoint;->engineServer:Ljava/lang/String;

    invoke-static {v0}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_23

    iget-object v0, p0, Lcn/leancloud/service/AppAccessEndpoint;->pushServer:Ljava/lang/String;

    invoke-static {v0}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_23

    iget-object v0, p0, Lcn/leancloud/service/AppAccessEndpoint;->rtmRouterServer:Ljava/lang/String;

    .line 97
    invoke-static {v0}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_21

    goto :goto_23

    :cond_21
    const/4 v0, 0x0

    goto :goto_24

    :cond_23
    :goto_23
    const/4 v0, 0x1

    :goto_24
    return v0
.end method

.method public reset()V
    .registers 3

    const-wide/16 v0, 0x0

    .line 101
    iput-wide v0, p0, Lcn/leancloud/service/AppAccessEndpoint;->ttl:J

    const/4 v0, 0x0

    .line 102
    iput-object v0, p0, Lcn/leancloud/service/AppAccessEndpoint;->apiServer:Ljava/lang/String;

    .line 103
    iput-object v0, p0, Lcn/leancloud/service/AppAccessEndpoint;->engineServer:Ljava/lang/String;

    .line 104
    iput-object v0, p0, Lcn/leancloud/service/AppAccessEndpoint;->pushServer:Ljava/lang/String;

    .line 105
    iput-object v0, p0, Lcn/leancloud/service/AppAccessEndpoint;->rtmRouterServer:Ljava/lang/String;

    .line 106
    iput-object v0, p0, Lcn/leancloud/service/AppAccessEndpoint;->statsServer:Ljava/lang/String;

    return-void
.end method

.method public setApiServer(Ljava/lang/String;)V
    .registers 2

    .line 62
    iput-object p1, p0, Lcn/leancloud/service/AppAccessEndpoint;->apiServer:Ljava/lang/String;

    return-void
.end method

.method public setEngineServer(Ljava/lang/String;)V
    .registers 2

    .line 70
    iput-object p1, p0, Lcn/leancloud/service/AppAccessEndpoint;->engineServer:Ljava/lang/String;

    return-void
.end method

.method public setPushServer(Ljava/lang/String;)V
    .registers 2

    .line 46
    iput-object p1, p0, Lcn/leancloud/service/AppAccessEndpoint;->pushServer:Ljava/lang/String;

    return-void
.end method

.method public setRtmRouterServer(Ljava/lang/String;)V
    .registers 2

    .line 54
    iput-object p1, p0, Lcn/leancloud/service/AppAccessEndpoint;->rtmRouterServer:Ljava/lang/String;

    return-void
.end method

.method public setStatsServer(Ljava/lang/String;)V
    .registers 2

    .line 38
    iput-object p1, p0, Lcn/leancloud/service/AppAccessEndpoint;->statsServer:Ljava/lang/String;

    return-void
.end method

.method public setTtl(J)V
    .registers 3

    .line 30
    iput-wide p1, p0, Lcn/leancloud/service/AppAccessEndpoint;->ttl:J

    return-void
.end method

###### Class cn.leancloud.service.AppAccessEndpoint.AnonymousClass1 (cn.leancloud.service.AppAccessEndpoint$1)
.class synthetic Lcn/leancloud/service/AppAccessEndpoint$1;
.super Ljava/lang/Object;
.source "AppAccessEndpoint.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcn/leancloud/service/AppAccessEndpoint;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1008
    name = null
.end annotation


# static fields
.field static final synthetic $SwitchMap$cn$leancloud$core$LeanService:[I


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .line 75
    invoke-static {}, Lcn/leancloud/core/LeanService;->values()[Lcn/leancloud/core/LeanService;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    sput-object v0, Lcn/leancloud/service/AppAccessEndpoint$1;->$SwitchMap$cn$leancloud$core$LeanService:[I

    :try_start_9
    sget-object v1, Lcn/leancloud/core/LeanService;->API:Lcn/leancloud/core/LeanService;

    invoke-virtual {v1}, Lcn/leancloud/core/LeanService;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_12
    .catch Ljava/lang/NoSuchFieldError; {:try_start_9 .. :try_end_12} :catch_12

    :catch_12
    :try_start_12
    sget-object v0, Lcn/leancloud/service/AppAccessEndpoint$1;->$SwitchMap$cn$leancloud$core$LeanService:[I

    sget-object v1, Lcn/leancloud/core/LeanService;->ENGINE:Lcn/leancloud/core/LeanService;

    invoke-virtual {v1}, Lcn/leancloud/core/LeanService;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_1d
    .catch Ljava/lang/NoSuchFieldError; {:try_start_12 .. :try_end_1d} :catch_1d

    :catch_1d
    :try_start_1d
    sget-object v0, Lcn/leancloud/service/AppAccessEndpoint$1;->$SwitchMap$cn$leancloud$core$LeanService:[I

    sget-object v1, Lcn/leancloud/core/LeanService;->PUSH:Lcn/leancloud/core/LeanService;

    invoke-virtual {v1}, Lcn/leancloud/core/LeanService;->ordinal()I

    move-result v1

    const/4 v2, 0x3

    aput v2, v0, v1
    :try_end_28
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1d .. :try_end_28} :catch_28

    :catch_28
    :try_start_28
    sget-object v0, Lcn/leancloud/service/AppAccessEndpoint$1;->$SwitchMap$cn$leancloud$core$LeanService:[I

    sget-object v1, Lcn/leancloud/core/LeanService;->RTM:Lcn/leancloud/core/LeanService;

    invoke-virtual {v1}, Lcn/leancloud/core/LeanService;->ordinal()I

    move-result v1

    const/4 v2, 0x4

    aput v2, v0, v1
    :try_end_33
    .catch Ljava/lang/NoSuchFieldError; {:try_start_28 .. :try_end_33} :catch_33

    :catch_33
    :try_start_33
    sget-object v0, Lcn/leancloud/service/AppAccessEndpoint$1;->$SwitchMap$cn$leancloud$core$LeanService:[I

    sget-object v1, Lcn/leancloud/core/LeanService;->STATS:Lcn/leancloud/core/LeanService;

    invoke-virtual {v1}, Lcn/leancloud/core/LeanService;->ordinal()I

    move-result v1

    const/4 v2, 0x5

    aput v2, v0, v1
    :try_end_3e
    .catch Ljava/lang/NoSuchFieldError; {:try_start_33 .. :try_end_3e} :catch_3e

    :catch_3e
    return-void
.end method
