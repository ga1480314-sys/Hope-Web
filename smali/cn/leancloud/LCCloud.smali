###### Class cn.leancloud.LCCloud (cn.leancloud.LCCloud)
.class public Lcn/leancloud/LCCloud;
.super Ljava/lang/Object;
.source "LCCloud.java"


# static fields
.field private static isProduction:Z = true


# direct methods
.method static constructor <clinit>()V
    .registers 0

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 150
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static callFunctionInBackground(Lcn/leancloud/LCUser;Ljava/lang/String;Ljava/util/Map;)Lio/reactivex/Observable;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Lcn/leancloud/LCUser;",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)",
            "Lio/reactivex/Observable<",
            "TT;>;"
        }
    .end annotation

    .line 48
    invoke-static {}, Lcn/leancloud/core/PaasClient;->getStorageClient()Lcn/leancloud/core/StorageClient;

    move-result-object v0

    invoke-static {p2}, Lcn/leancloud/ops/Utils;->getParsedMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object p2

    invoke-virtual {v0, p0, p1, p2}, Lcn/leancloud/core/StorageClient;->callFunction(Lcn/leancloud/LCUser;Ljava/lang/String;Ljava/util/Map;)Lio/reactivex/Observable;

    move-result-object p0

    return-object p0
.end method

.method public static callFunctionInBackground(Ljava/lang/String;Ljava/util/Map;)Lio/reactivex/Observable;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)",
            "Lio/reactivex/Observable<",
            "TT;>;"
        }
    .end annotation

    const/4 v0, 0x0

    .line 33
    invoke-static {v0, p0, p1}, Lcn/leancloud/LCCloud;->callFunctionInBackground(Lcn/leancloud/LCUser;Ljava/lang/String;Ljava/util/Map;)Lio/reactivex/Observable;

    move-result-object p0

    return-object p0
.end method

.method public static callFunctionWithCacheInBackground(Lcn/leancloud/LCUser;Ljava/lang/String;Ljava/util/Map;Lcn/leancloud/LCQuery$CachePolicy;JLjava/lang/Class;)Lio/reactivex/Observable;
    .registers 15
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Lcn/leancloud/LCUser;",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;",
            "Lcn/leancloud/LCQuery$CachePolicy;",
            "J",
            "Ljava/lang/Class<",
            "TT;>;)",
            "Lio/reactivex/Observable<",
            "TT;>;"
        }
    .end annotation

    .line 84
    invoke-static {}, Lcn/leancloud/core/PaasClient;->getStorageClient()Lcn/leancloud/core/StorageClient;

    move-result-object v0

    .line 85
    invoke-static {p2}, Lcn/leancloud/ops/Utils;->getParsedMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v3

    move-object v1, p0

    move-object v2, p1

    move-object v4, p3

    move-wide v5, p4

    move-object v7, p6

    .line 84
    invoke-virtual/range {v0 .. v7}, Lcn/leancloud/core/StorageClient;->callFunctionWithCachePolicy(Lcn/leancloud/LCUser;Ljava/lang/String;Ljava/util/Map;Lcn/leancloud/LCQuery$CachePolicy;JLjava/lang/Class;)Lio/reactivex/Observable;

    move-result-object p0

    return-object p0
.end method

.method public static callFunctionWithCacheInBackground(Ljava/lang/String;Ljava/util/Map;Lcn/leancloud/LCQuery$CachePolicy;JLjava/lang/Class;)Lio/reactivex/Observable;
    .registers 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;",
            "Lcn/leancloud/LCQuery$CachePolicy;",
            "J",
            "Ljava/lang/Class<",
            "TT;>;)",
            "Lio/reactivex/Observable<",
            "TT;>;"
        }
    .end annotation

    const/4 v0, 0x0

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-wide v4, p3

    move-object v6, p5

    .line 64
    invoke-static/range {v0 .. v6}, Lcn/leancloud/LCCloud;->callFunctionWithCacheInBackground(Lcn/leancloud/LCUser;Ljava/lang/String;Ljava/util/Map;Lcn/leancloud/LCQuery$CachePolicy;JLjava/lang/Class;)Lio/reactivex/Observable;

    move-result-object p0

    return-object p0
.end method

.method public static callRPCInBackground(Lcn/leancloud/LCUser;Ljava/lang/String;Ljava/lang/Object;)Lio/reactivex/Observable;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Lcn/leancloud/LCUser;",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ")",
            "Lio/reactivex/Observable<",
            "TT;>;"
        }
    .end annotation

    .line 110
    invoke-static {}, Lcn/leancloud/core/PaasClient;->getStorageClient()Lcn/leancloud/core/StorageClient;

    move-result-object v0

    invoke-static {p2}, Lcn/leancloud/ops/Utils;->getParsedObject(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    invoke-virtual {v0, p0, p1, p2}, Lcn/leancloud/core/StorageClient;->callRPC(Lcn/leancloud/LCUser;Ljava/lang/String;Ljava/lang/Object;)Lio/reactivex/Observable;

    move-result-object p0

    return-object p0
.end method

.method public static callRPCInBackground(Ljava/lang/String;Ljava/lang/Object;)Lio/reactivex/Observable;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ")",
            "Lio/reactivex/Observable<",
            "TT;>;"
        }
    .end annotation

    const/4 v0, 0x0

    .line 96
    invoke-static {v0, p0, p1}, Lcn/leancloud/LCCloud;->callRPCInBackground(Lcn/leancloud/LCUser;Ljava/lang/String;Ljava/lang/Object;)Lio/reactivex/Observable;

    move-result-object p0

    return-object p0
.end method

.method public static callRPCWithCacheInBackground(Lcn/leancloud/LCUser;Ljava/lang/String;Ljava/util/Map;Lcn/leancloud/LCQuery$CachePolicy;JLjava/lang/Class;)Lio/reactivex/Observable;
    .registers 15
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Lcn/leancloud/LCUser;",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;",
            "Lcn/leancloud/LCQuery$CachePolicy;",
            "J",
            "Ljava/lang/Class<",
            "TT;>;)",
            "Lio/reactivex/Observable<",
            "TT;>;"
        }
    .end annotation

    .line 146
    invoke-static {}, Lcn/leancloud/core/PaasClient;->getStorageClient()Lcn/leancloud/core/StorageClient;

    move-result-object v0

    .line 147
    invoke-static {p2}, Lcn/leancloud/ops/Utils;->getParsedMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v3

    move-object v1, p0

    move-object v2, p1

    move-object v4, p3

    move-wide v5, p4

    move-object v7, p6

    .line 146
    invoke-virtual/range {v0 .. v7}, Lcn/leancloud/core/StorageClient;->callRPCWithCachePolicy(Lcn/leancloud/LCUser;Ljava/lang/String;Ljava/util/Map;Lcn/leancloud/LCQuery$CachePolicy;JLjava/lang/Class;)Lio/reactivex/Observable;

    move-result-object p0

    return-object p0
.end method

.method public static callRPCWithCacheInBackground(Ljava/lang/String;Ljava/util/Map;Lcn/leancloud/LCQuery$CachePolicy;JLjava/lang/Class;)Lio/reactivex/Observable;
    .registers 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;",
            "Lcn/leancloud/LCQuery$CachePolicy;",
            "J",
            "Ljava/lang/Class<",
            "TT;>;)",
            "Lio/reactivex/Observable<",
            "TT;>;"
        }
    .end annotation

    const/4 v0, 0x0

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-wide v4, p3

    move-object v6, p5

    .line 126
    invoke-static/range {v0 .. v6}, Lcn/leancloud/LCCloud;->callRPCWithCacheInBackground(Lcn/leancloud/LCUser;Ljava/lang/String;Ljava/util/Map;Lcn/leancloud/LCQuery$CachePolicy;JLjava/lang/Class;)Lio/reactivex/Observable;

    move-result-object p0

    return-object p0
.end method

.method public static isProductionMode()Z
    .registers 1

    .line 23
    sget-boolean v0, Lcn/leancloud/LCCloud;->isProduction:Z

    return v0
.end method

.method public static setProductionMode(Z)V
    .registers 1

    .line 16
    sput-boolean p0, Lcn/leancloud/LCCloud;->isProduction:Z

    return-void
.end method
