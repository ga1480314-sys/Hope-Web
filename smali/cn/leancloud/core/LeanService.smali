###### Class cn.leancloud.core.LeanService (cn.leancloud.core.LeanService)
.class public final enum Lcn/leancloud/core/LeanService;
.super Ljava/lang/Enum;
.source "LeanService.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcn/leancloud/core/LeanService;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcn/leancloud/core/LeanService;

.field public static final enum API:Lcn/leancloud/core/LeanService;

.field public static final enum ENGINE:Lcn/leancloud/core/LeanService;

.field public static final enum PUSH:Lcn/leancloud/core/LeanService;

.field public static final enum RTM:Lcn/leancloud/core/LeanService;

.field public static final enum STATS:Lcn/leancloud/core/LeanService;


# instance fields
.field private service:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 12

    .line 5
    new-instance v0, Lcn/leancloud/core/LeanService;

    const-string v1, "api"

    const-string v2, "API"

    const/4 v3, 0x0

    invoke-direct {v0, v2, v3, v1}, Lcn/leancloud/core/LeanService;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcn/leancloud/core/LeanService;->API:Lcn/leancloud/core/LeanService;

    new-instance v1, Lcn/leancloud/core/LeanService;

    const-string v2, "push"

    const-string v4, "PUSH"

    const/4 v5, 0x1

    invoke-direct {v1, v4, v5, v2}, Lcn/leancloud/core/LeanService;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v1, Lcn/leancloud/core/LeanService;->PUSH:Lcn/leancloud/core/LeanService;

    new-instance v2, Lcn/leancloud/core/LeanService;

    const-string v4, "rtm"

    const-string v6, "RTM"

    const/4 v7, 0x2

    invoke-direct {v2, v6, v7, v4}, Lcn/leancloud/core/LeanService;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v2, Lcn/leancloud/core/LeanService;->RTM:Lcn/leancloud/core/LeanService;

    new-instance v4, Lcn/leancloud/core/LeanService;

    const-string/jumbo v6, "stats"

    const-string v8, "STATS"

    const/4 v9, 0x3

    invoke-direct {v4, v8, v9, v6}, Lcn/leancloud/core/LeanService;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v4, Lcn/leancloud/core/LeanService;->STATS:Lcn/leancloud/core/LeanService;

    new-instance v6, Lcn/leancloud/core/LeanService;

    const-string v8, "engine"

    const-string v10, "ENGINE"

    const/4 v11, 0x4

    invoke-direct {v6, v10, v11, v8}, Lcn/leancloud/core/LeanService;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v6, Lcn/leancloud/core/LeanService;->ENGINE:Lcn/leancloud/core/LeanService;

    const/4 v8, 0x5

    new-array v8, v8, [Lcn/leancloud/core/LeanService;

    aput-object v0, v8, v3

    aput-object v1, v8, v5

    aput-object v2, v8, v7

    aput-object v4, v8, v9

    aput-object v6, v8, v11

    .line 3
    sput-object v8, Lcn/leancloud/core/LeanService;->$VALUES:[Lcn/leancloud/core/LeanService;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;ILjava/lang/String;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 9
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 10
    iput-object p3, p0, Lcn/leancloud/core/LeanService;->service:Ljava/lang/String;

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcn/leancloud/core/LeanService;
    .registers 2

    .line 3
    const-class v0, Lcn/leancloud/core/LeanService;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcn/leancloud/core/LeanService;

    return-object p0
.end method

.method public static values()[Lcn/leancloud/core/LeanService;
    .registers 1

    .line 3
    sget-object v0, Lcn/leancloud/core/LeanService;->$VALUES:[Lcn/leancloud/core/LeanService;

    invoke-virtual {v0}, [Lcn/leancloud/core/LeanService;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcn/leancloud/core/LeanService;

    return-object v0
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .registers 2

    .line 15
    iget-object v0, p0, Lcn/leancloud/core/LeanService;->service:Ljava/lang/String;

    return-object v0
.end method
