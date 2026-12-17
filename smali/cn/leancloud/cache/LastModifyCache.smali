###### Class cn.leancloud.cache.LastModifyCache (cn.leancloud.cache.LastModifyCache)
.class public Lcn/leancloud/cache/LastModifyCache;
.super Ljava/lang/Object;
.source "LastModifyCache.java"


# static fields
.field private static INSTANCE:Lcn/leancloud/cache/LastModifyCache;


# instance fields
.field private lastModifyEnabled:Z

.field private lastModifyMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 0

    return-void
.end method

.method private constructor <init>()V
    .registers 2

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 16
    iput-boolean v0, p0, Lcn/leancloud/cache/LastModifyCache;->lastModifyEnabled:Z

    .line 17
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    .line 18
    invoke-static {v0}, Ljava/util/Collections;->synchronizedMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v0

    iput-object v0, p0, Lcn/leancloud/cache/LastModifyCache;->lastModifyMap:Ljava/util/Map;

    return-void
.end method

.method public static declared-synchronized getInstance()Lcn/leancloud/cache/LastModifyCache;
    .registers 2

    const-class v0, Lcn/leancloud/cache/LastModifyCache;

    monitor-enter v0

    .line 10
    :try_start_3
    sget-object v1, Lcn/leancloud/cache/LastModifyCache;->INSTANCE:Lcn/leancloud/cache/LastModifyCache;

    if-nez v1, :cond_e

    .line 11
    new-instance v1, Lcn/leancloud/cache/LastModifyCache;

    invoke-direct {v1}, Lcn/leancloud/cache/LastModifyCache;-><init>()V

    sput-object v1, Lcn/leancloud/cache/LastModifyCache;->INSTANCE:Lcn/leancloud/cache/LastModifyCache;

    .line 13
    :cond_e
    sget-object v1, Lcn/leancloud/cache/LastModifyCache;->INSTANCE:Lcn/leancloud/cache/LastModifyCache;
    :try_end_10
    .catchall {:try_start_3 .. :try_end_10} :catchall_12

    monitor-exit v0

    return-object v1

    :catchall_12
    move-exception v1

    monitor-exit v0

    throw v1
.end method


# virtual methods
.method public isLastModifyEnabled()Z
    .registers 2

    .line 24
    iget-boolean v0, p0, Lcn/leancloud/cache/LastModifyCache;->lastModifyEnabled:Z

    return v0
.end method

.method public setLastModifyEnabled(Z)V
    .registers 2

    .line 28
    iput-boolean p1, p0, Lcn/leancloud/cache/LastModifyCache;->lastModifyEnabled:Z

    return-void
.end method
