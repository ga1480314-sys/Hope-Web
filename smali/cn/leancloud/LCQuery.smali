###### Class cn.leancloud.LCQuery (cn.leancloud.LCQuery)
.class public Lcn/leancloud/LCQuery;
.super Ljava/lang/Object;
.source "LCQuery.java"

# interfaces
.implements Ljava/lang/Cloneable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcn/leancloud/LCQuery$CachePolicy;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Lcn/leancloud/LCObject;",
        ">",
        "Ljava/lang/Object;",
        "Ljava/lang/Cloneable;"
    }
.end annotation


# static fields
.field private static final LOGGER:Lcn/leancloud/LCLogger;


# instance fields
.field private cachePolicy:Lcn/leancloud/LCQuery$CachePolicy;

.field private className:Ljava/lang/String;

.field private clazz:Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "TT;>;"
        }
    .end annotation
.end field

.field conditions:Lcn/leancloud/query/QueryConditions;

.field private endPoint:Ljava/lang/String;

.field private isRunning:Ljava/lang/Boolean;

.field private maxCacheAge:J


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 19
    const-class v0, Lcn/leancloud/LCQuery;

    invoke-static {v0}, Lcn/leancloud/utils/LogUtil;->getLogger(Ljava/lang/Class;)Lcn/leancloud/LCLogger;

    move-result-object v0

    sput-object v0, Lcn/leancloud/LCQuery;->LOGGER:Lcn/leancloud/LCLogger;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .registers 3

    const/4 v0, 0x0

    .line 43
    invoke-direct {p0, p1, v0}, Lcn/leancloud/LCQuery;-><init>(Ljava/lang/String;Ljava/lang/Class;)V

    return-void
.end method

.method constructor <init>(Ljava/lang/String;Ljava/lang/Class;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/Class<",
            "TT;>;)V"
        }
    .end annotation

    .line 62
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 31
    sget-object v0, Lcn/leancloud/LCQuery$CachePolicy;->IGNORE_CACHE:Lcn/leancloud/LCQuery$CachePolicy;

    iput-object v0, p0, Lcn/leancloud/LCQuery;->cachePolicy:Lcn/leancloud/LCQuery$CachePolicy;

    const-wide/16 v0, -0x1

    .line 32
    iput-wide v0, p0, Lcn/leancloud/LCQuery;->maxCacheAge:J

    .line 63
    invoke-static {p1}, Lcn/leancloud/Transformer;->checkClassName(Ljava/lang/String;)V

    .line 64
    iput-object p1, p0, Lcn/leancloud/LCQuery;->className:Ljava/lang/String;

    .line 65
    iput-object p2, p0, Lcn/leancloud/LCQuery;->clazz:Ljava/lang/Class;

    .line 66
    new-instance p1, Lcn/leancloud/query/QueryConditions;

    invoke-direct {p1}, Lcn/leancloud/query/QueryConditions;-><init>()V

    iput-object p1, p0, Lcn/leancloud/LCQuery;->conditions:Lcn/leancloud/query/QueryConditions;

    return-void
.end method

.method constructor <init>(Ljava/lang/String;Ljava/lang/Class;Ljava/lang/String;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/Class<",
            "TT;>;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 70
    invoke-direct {p0, p1, p2}, Lcn/leancloud/LCQuery;-><init>(Ljava/lang/String;Ljava/lang/Class;)V

    .line 71
    iput-object p3, p0, Lcn/leancloud/LCQuery;->endPoint:Ljava/lang/String;

    return-void
.end method

.method static synthetic access$000()Lcn/leancloud/LCLogger;
    .registers 1

    .line 18
    sget-object v0, Lcn/leancloud/LCQuery;->LOGGER:Lcn/leancloud/LCLogger;

    return-object v0
.end method

.method private addAndItems(Lcn/leancloud/LCQuery;)Lcn/leancloud/LCQuery;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcn/leancloud/LCQuery;",
            ")",
            "Lcn/leancloud/LCQuery<",
            "TT;>;"
        }
    .end annotation

    .line 512
    iget-object v0, p0, Lcn/leancloud/LCQuery;->conditions:Lcn/leancloud/query/QueryConditions;

    iget-object p1, p1, Lcn/leancloud/LCQuery;->conditions:Lcn/leancloud/query/QueryConditions;

    invoke-virtual {v0, p1}, Lcn/leancloud/query/QueryConditions;->addAndItems(Lcn/leancloud/query/QueryConditions;)V

    return-object p0
.end method

.method private addOrItems(Lcn/leancloud/query/QueryOperation;)Lcn/leancloud/LCQuery;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcn/leancloud/query/QueryOperation;",
            ")",
            "Lcn/leancloud/LCQuery<",
            "TT;>;"
        }
    .end annotation

    .line 507
    iget-object v0, p0, Lcn/leancloud/LCQuery;->conditions:Lcn/leancloud/query/QueryConditions;

    invoke-virtual {v0, p1}, Lcn/leancloud/query/QueryConditions;->addOrItems(Lcn/leancloud/query/QueryOperation;)V

    return-object p0
.end method

.method public static and(Ljava/util/List;)Lcn/leancloud/LCQuery;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Lcn/leancloud/LCObject;",
            ">(",
            "Ljava/util/List<",
            "Lcn/leancloud/LCQuery<",
            "TT;>;>;)",
            "Lcn/leancloud/LCQuery<",
            "TT;>;"
        }
    .end annotation

    if-eqz p0, :cond_55

    .line 893
    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_55

    const/4 v0, 0x0

    .line 896
    invoke-interface {p0, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcn/leancloud/LCQuery;

    invoke-virtual {v1}, Lcn/leancloud/LCQuery;->getClassName()Ljava/lang/String;

    move-result-object v1

    .line 898
    new-instance v2, Lcn/leancloud/LCQuery;

    invoke-direct {v2, v1}, Lcn/leancloud/LCQuery;-><init>(Ljava/lang/String;)V

    .line 899
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v3

    const/4 v4, 0x1

    if-le v3, v4, :cond_45

    .line 900
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_23
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_54

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcn/leancloud/LCQuery;

    .line 901
    invoke-virtual {v0}, Lcn/leancloud/LCQuery;->getClassName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3d

    .line 904
    invoke-direct {v2, v0}, Lcn/leancloud/LCQuery;->addAndItems(Lcn/leancloud/LCQuery;)Lcn/leancloud/LCQuery;

    goto :goto_23

    .line 902
    :cond_3d
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "All queries must be for the same class"

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 907
    :cond_45
    invoke-interface {p0, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcn/leancloud/LCQuery;

    iget-object p0, p0, Lcn/leancloud/LCQuery;->conditions:Lcn/leancloud/query/QueryConditions;

    invoke-virtual {p0}, Lcn/leancloud/query/QueryConditions;->getWhere()Ljava/util/Map;

    move-result-object p0

    invoke-virtual {v2, p0}, Lcn/leancloud/LCQuery;->setWhere(Ljava/util/Map;)Lcn/leancloud/LCQuery;

    :cond_54
    return-object v2

    .line 894
    :cond_55
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "queries must be non-empty."

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static clearAllCachedResults()V
    .registers 1

    .line 217
    invoke-static {}, Lcn/leancloud/cache/QueryResultCache;->getInstance()Lcn/leancloud/cache/QueryResultCache;

    move-result-object v0

    invoke-virtual {v0}, Lcn/leancloud/cache/QueryResultCache;->clearAllCachedFiles()V

    return-void
.end method

.method public static getQuery(Ljava/lang/Class;)Lcn/leancloud/LCQuery;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Lcn/leancloud/LCObject;",
            ">(",
            "Ljava/lang/Class<",
            "TT;>;)",
            "Lcn/leancloud/LCQuery<",
            "TT;>;"
        }
    .end annotation

    .line 94
    new-instance v0, Lcn/leancloud/LCQuery;

    invoke-static {p0}, Lcn/leancloud/Transformer;->getSubClassName(Ljava/lang/Class;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1, p0}, Lcn/leancloud/LCQuery;-><init>(Ljava/lang/String;Ljava/lang/Class;)V

    return-object v0
.end method

.method public static getQuery(Ljava/lang/String;)Lcn/leancloud/LCQuery;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Lcn/leancloud/LCObject;",
            ">(",
            "Ljava/lang/String;",
            ")",
            "Lcn/leancloud/LCQuery<",
            "TT;>;"
        }
    .end annotation

    .line 83
    new-instance v0, Lcn/leancloud/LCQuery;

    invoke-direct {v0, p0}, Lcn/leancloud/LCQuery;-><init>(Ljava/lang/String;)V

    return-object v0
.end method

.method public static or(Ljava/util/List;)Lcn/leancloud/LCQuery;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Lcn/leancloud/LCObject;",
            ">(",
            "Ljava/util/List<",
            "Lcn/leancloud/LCQuery<",
            "TT;>;>;)",
            "Lcn/leancloud/LCQuery<",
            "TT;>;"
        }
    .end annotation

    if-eqz p0, :cond_62

    .line 864
    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_62

    const/4 v0, 0x0

    .line 867
    invoke-interface {p0, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcn/leancloud/LCQuery;

    invoke-virtual {v1}, Lcn/leancloud/LCQuery;->getClassName()Ljava/lang/String;

    move-result-object v1

    .line 869
    new-instance v2, Lcn/leancloud/LCQuery;

    invoke-direct {v2, v1}, Lcn/leancloud/LCQuery;-><init>(Ljava/lang/String;)V

    .line 870
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v3

    const/4 v4, 0x1

    if-le v3, v4, :cond_52

    .line 871
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_23
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_61

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcn/leancloud/LCQuery;

    .line 872
    invoke-virtual {v0}, Lcn/leancloud/LCQuery;->getClassName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_4a

    .line 875
    new-instance v3, Lcn/leancloud/query/QueryOperation;

    iget-object v0, v0, Lcn/leancloud/LCQuery;->conditions:Lcn/leancloud/query/QueryConditions;

    .line 876
    invoke-virtual {v0}, Lcn/leancloud/query/QueryConditions;->compileWhereOperationMap()Ljava/util/Map;

    move-result-object v0

    const-string v4, "$or"

    invoke-direct {v3, v4, v4, v0}, Lcn/leancloud/query/QueryOperation;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    .line 875
    invoke-direct {v2, v3}, Lcn/leancloud/LCQuery;->addOrItems(Lcn/leancloud/query/QueryOperation;)Lcn/leancloud/LCQuery;

    goto :goto_23

    .line 873
    :cond_4a
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "All queries must be for the same class"

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 879
    :cond_52
    invoke-interface {p0, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcn/leancloud/LCQuery;

    iget-object p0, p0, Lcn/leancloud/LCQuery;->conditions:Lcn/leancloud/query/QueryConditions;

    invoke-virtual {p0}, Lcn/leancloud/query/QueryConditions;->getWhere()Ljava/util/Map;

    move-result-object p0

    invoke-virtual {v2, p0}, Lcn/leancloud/LCQuery;->setWhere(Ljava/util/Map;)Lcn/leancloud/LCQuery;

    :cond_61
    return-object v2

    .line 865
    :cond_62
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "queries must be non-empty."

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method


# virtual methods
.method public addAscendingOrder(Ljava/lang/String;)Lcn/leancloud/LCQuery;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Lcn/leancloud/LCQuery<",
            "TT;>;"
        }
    .end annotation

    .line 333
    iget-object v0, p0, Lcn/leancloud/LCQuery;->conditions:Lcn/leancloud/query/QueryConditions;

    invoke-virtual {v0, p1}, Lcn/leancloud/query/QueryConditions;->addAscendingOrder(Ljava/lang/String;)V

    return-object p0
.end method

.method public addDescendingOrder(Ljava/lang/String;)Lcn/leancloud/LCQuery;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Lcn/leancloud/LCQuery<",
            "TT;>;"
        }
    .end annotation

    .line 345
    iget-object v0, p0, Lcn/leancloud/LCQuery;->conditions:Lcn/leancloud/query/QueryConditions;

    invoke-virtual {v0, p1}, Lcn/leancloud/query/QueryConditions;->addDescendingOrder(Ljava/lang/String;)V

    return-object p0
.end method

.method protected addWhereItem(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)Lcn/leancloud/LCQuery;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ")",
            "Lcn/leancloud/LCQuery<",
            "TT;>;"
        }
    .end annotation

    .line 517
    iget-object v0, p0, Lcn/leancloud/LCQuery;->conditions:Lcn/leancloud/query/QueryConditions;

    invoke-virtual {v0, p1, p2, p3}, Lcn/leancloud/query/QueryConditions;->addWhereItem(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    return-object p0
.end method

.method protected assembleJsonParam()Ljava/util/Map;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .line 1152
    iget-object v0, p0, Lcn/leancloud/LCQuery;->conditions:Lcn/leancloud/query/QueryConditions;

    invoke-virtual {v0}, Lcn/leancloud/query/QueryConditions;->assembleJsonParam()Ljava/util/Map;

    move-result-object v0

    const-string v1, "className"

    .line 1153
    invoke-virtual {p0}, Lcn/leancloud/LCQuery;->getClassName()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v0
.end method

.method public assembleParameters()Ljava/util/Map;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 1147
    iget-object v0, p0, Lcn/leancloud/LCQuery;->conditions:Lcn/leancloud/query/QueryConditions;

    invoke-virtual {v0}, Lcn/leancloud/query/QueryConditions;->assembleParameters()Ljava/util/Map;

    .line 1148
    iget-object v0, p0, Lcn/leancloud/LCQuery;->conditions:Lcn/leancloud/query/QueryConditions;

    invoke-virtual {v0}, Lcn/leancloud/query/QueryConditions;->getParameters()Ljava/util/Map;

    move-result-object v0

    return-object v0
.end method

.method public clearCachedResult()V
    .registers 4

    .line 225
    invoke-virtual {p0}, Lcn/leancloud/LCQuery;->assembleParameters()Ljava/util/Map;

    move-result-object v0

    .line 226
    invoke-virtual {p0}, Lcn/leancloud/LCQuery;->getClassName()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v0}, Lcn/leancloud/cache/QueryResultCache;->generateKeyForQueryCondition(Ljava/lang/String;Ljava/util/Map;)Ljava/lang/String;

    move-result-object v1

    .line 227
    invoke-static {}, Lcn/leancloud/cache/QueryResultCache;->getInstance()Lcn/leancloud/cache/QueryResultCache;

    move-result-object v2

    invoke-virtual {v2, v1}, Lcn/leancloud/cache/QueryResultCache;->clearCachedFile(Ljava/lang/String;)V

    const-string v1, "limit"

    const-string v2, "1"

    .line 230
    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 231
    invoke-virtual {p0}, Lcn/leancloud/LCQuery;->getClassName()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v0}, Lcn/leancloud/cache/QueryResultCache;->generateKeyForQueryCondition(Ljava/lang/String;Ljava/util/Map;)Ljava/lang/String;

    move-result-object v0

    .line 232
    invoke-static {}, Lcn/leancloud/cache/QueryResultCache;->getInstance()Lcn/leancloud/cache/QueryResultCache;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcn/leancloud/cache/QueryResultCache;->clearCachedFile(Ljava/lang/String;)V

    return-void
.end method

.method public clone()Lcn/leancloud/LCQuery;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/CloneNotSupportedException;
        }
    .end annotation

    .line 52
    invoke-super {p0}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcn/leancloud/LCQuery;

    const/4 v1, 0x0

    .line 54
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    iput-object v1, v0, Lcn/leancloud/LCQuery;->isRunning:Ljava/lang/Boolean;

    .line 55
    iget-object v1, p0, Lcn/leancloud/LCQuery;->cachePolicy:Lcn/leancloud/LCQuery$CachePolicy;

    iput-object v1, v0, Lcn/leancloud/LCQuery;->cachePolicy:Lcn/leancloud/LCQuery$CachePolicy;

    .line 56
    iget-wide v1, p0, Lcn/leancloud/LCQuery;->maxCacheAge:J

    iput-wide v1, v0, Lcn/leancloud/LCQuery;->maxCacheAge:J

    .line 57
    iget-object v1, p0, Lcn/leancloud/LCQuery;->endPoint:Ljava/lang/String;

    iput-object v1, v0, Lcn/leancloud/LCQuery;->endPoint:Ljava/lang/String;

    .line 58
    iget-object v1, p0, Lcn/leancloud/LCQuery;->conditions:Lcn/leancloud/query/QueryConditions;

    if-eqz v1, :cond_22

    invoke-virtual {v1}, Lcn/leancloud/query/QueryConditions;->clone()Lcn/leancloud/query/QueryConditions;

    move-result-object v1

    goto :goto_23

    :cond_22
    const/4 v1, 0x0

    :goto_23
    iput-object v1, v0, Lcn/leancloud/LCQuery;->conditions:Lcn/leancloud/query/QueryConditions;

    return-object v0
.end method

.method public bridge synthetic clone()Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/CloneNotSupportedException;
        }
    .end annotation

    .line 18
    invoke-virtual {p0}, Lcn/leancloud/LCQuery;->clone()Lcn/leancloud/LCQuery;

    move-result-object v0

    return-object v0
.end method

.method public count()I
    .registers 2

    const/4 v0, 0x0

    .line 1065
    invoke-virtual {p0, v0}, Lcn/leancloud/LCQuery;->count(Lcn/leancloud/LCUser;)I

    move-result v0

    return v0
.end method

.method public count(Lcn/leancloud/LCUser;)I
    .registers 2

    .line 1076
    invoke-virtual {p0, p1}, Lcn/leancloud/LCQuery;->countInBackground(Lcn/leancloud/LCUser;)Lio/reactivex/Observable;

    move-result-object p1

    invoke-virtual {p1}, Lio/reactivex/Observable;->blockingFirst()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    return p1
.end method

.method public countInBackground()Lio/reactivex/Observable;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lio/reactivex/Observable<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x0

    .line 1084
    invoke-virtual {p0, v0}, Lcn/leancloud/LCQuery;->countInBackground(Lcn/leancloud/LCUser;)Lio/reactivex/Observable;

    move-result-object v0

    return-object v0
.end method

.method public countInBackground(Lcn/leancloud/LCUser;)Lio/reactivex/Observable;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcn/leancloud/LCUser;",
            ")",
            "Lio/reactivex/Observable<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 1095
    invoke-virtual {p0}, Lcn/leancloud/LCQuery;->assembleParameters()Ljava/util/Map;

    move-result-object v0

    const-string v1, "count"

    const-string v2, "1"

    .line 1096
    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "limit"

    const-string v2, "0"

    .line 1097
    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1098
    invoke-static {}, Lcn/leancloud/core/PaasClient;->getStorageClient()Lcn/leancloud/core/StorageClient;

    move-result-object v1

    invoke-virtual {p0}, Lcn/leancloud/LCQuery;->getClassName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, p1, v2, v0}, Lcn/leancloud/core/StorageClient;->queryCount(Lcn/leancloud/LCUser;Ljava/lang/String;Ljava/util/Map;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1
.end method

.method public deleteAll()V
    .registers 2

    const/4 v0, 0x0

    .line 1105
    invoke-virtual {p0, v0}, Lcn/leancloud/LCQuery;->deleteAll(Lcn/leancloud/LCUser;)V

    return-void
.end method

.method public deleteAll(Lcn/leancloud/LCUser;)V
    .registers 2

    .line 1115
    invoke-virtual {p0, p1}, Lcn/leancloud/LCQuery;->deleteAllInBackground(Lcn/leancloud/LCUser;)Lio/reactivex/Observable;

    move-result-object p1

    invoke-virtual {p1}, Lio/reactivex/Observable;->blockingSubscribe()V

    return-void
.end method

.method public deleteAllInBackground()Lio/reactivex/Observable;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lio/reactivex/Observable<",
            "Lcn/leancloud/types/LCNull;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x0

    .line 1123
    invoke-virtual {p0, v0}, Lcn/leancloud/LCQuery;->deleteAllInBackground(Lcn/leancloud/LCUser;)Lio/reactivex/Observable;

    move-result-object v0

    return-object v0
.end method

.method public deleteAllInBackground(Lcn/leancloud/LCUser;)Lio/reactivex/Observable;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcn/leancloud/LCUser;",
            ")",
            "Lio/reactivex/Observable<",
            "Lcn/leancloud/types/LCNull;",
            ">;"
        }
    .end annotation

    .line 1134
    invoke-virtual {p0, p1}, Lcn/leancloud/LCQuery;->findInBackground(Lcn/leancloud/LCUser;)Lio/reactivex/Observable;

    move-result-object p1

    new-instance v0, Lcn/leancloud/LCQuery$4;

    invoke-direct {v0, p0}, Lcn/leancloud/LCQuery$4;-><init>(Lcn/leancloud/LCQuery;)V

    invoke-virtual {p1, v0}, Lio/reactivex/Observable;->flatMap(Lio/reactivex/functions/Function;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1
.end method

.method public find()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "TT;>;"
        }
    .end annotation

    .line 927
    invoke-virtual {p0}, Lcn/leancloud/LCQuery;->findInBackground()Lio/reactivex/Observable;

    move-result-object v0

    invoke-virtual {v0}, Lio/reactivex/Observable;->blockingLast()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    return-object v0
.end method

.method public findInBackground()Lio/reactivex/Observable;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lio/reactivex/Observable<",
            "Ljava/util/List<",
            "TT;>;>;"
        }
    .end annotation

    const/4 v0, 0x0

    .line 935
    invoke-virtual {p0, v0}, Lcn/leancloud/LCQuery;->findInBackground(Lcn/leancloud/LCUser;)Lio/reactivex/Observable;

    move-result-object v0

    return-object v0
.end method

.method public findInBackground(Lcn/leancloud/LCUser;)Lio/reactivex/Observable;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcn/leancloud/LCUser;",
            ")",
            "Lio/reactivex/Observable<",
            "Ljava/util/List<",
            "TT;>;>;"
        }
    .end annotation

    const/4 v0, 0x0

    .line 946
    invoke-virtual {p0, p1, v0}, Lcn/leancloud/LCQuery;->findInBackground(Lcn/leancloud/LCUser;I)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1
.end method

.method protected findInBackground(Lcn/leancloud/LCUser;I)Lio/reactivex/Observable;
    .registers 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcn/leancloud/LCUser;",
            "I)",
            "Lio/reactivex/Observable<",
            "Ljava/util/List<",
            "TT;>;>;"
        }
    .end annotation

    .line 950
    invoke-virtual {p0}, Lcn/leancloud/LCQuery;->assembleParameters()Ljava/util/Map;

    move-result-object v4

    if-lez p2, :cond_f

    const-string v0, "limit"

    .line 952
    invoke-static {p2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object p2

    invoke-interface {v4, v0, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 954
    :cond_f
    sget-object p2, Lcn/leancloud/LCQuery;->LOGGER:Lcn/leancloud/LCLogger;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Query: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Lcn/leancloud/LCLogger;->d(Ljava/lang/String;)V

    .line 955
    invoke-static {}, Lcn/leancloud/core/PaasClient;->getStorageClient()Lcn/leancloud/core/StorageClient;

    move-result-object v0

    invoke-virtual {p0}, Lcn/leancloud/LCQuery;->getClassName()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcn/leancloud/LCQuery;->endPoint:Ljava/lang/String;

    iget-object v5, p0, Lcn/leancloud/LCQuery;->cachePolicy:Lcn/leancloud/LCQuery$CachePolicy;

    iget-wide v6, p0, Lcn/leancloud/LCQuery;->maxCacheAge:J

    move-object v1, p1

    invoke-virtual/range {v0 .. v7}, Lcn/leancloud/core/StorageClient;->queryObjects(Lcn/leancloud/LCUser;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Lcn/leancloud/LCQuery$CachePolicy;J)Lio/reactivex/Observable;

    move-result-object p1

    new-instance p2, Lcn/leancloud/LCQuery$1;

    invoke-direct {p2, p0}, Lcn/leancloud/LCQuery$1;-><init>(Lcn/leancloud/LCQuery;)V

    .line 956
    invoke-virtual {p1, p2}, Lio/reactivex/Observable;->map(Lio/reactivex/functions/Function;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1
.end method

.method public get(Ljava/lang/String;)Lcn/leancloud/LCObject;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")TT;"
        }
    .end annotation

    .line 975
    invoke-virtual {p0, p1}, Lcn/leancloud/LCQuery;->getInBackground(Ljava/lang/String;)Lio/reactivex/Observable;

    move-result-object p1

    invoke-virtual {p1}, Lio/reactivex/Observable;->blockingFirst()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcn/leancloud/LCObject;

    return-object p1
.end method

.method public getCachePolicy()Lcn/leancloud/LCQuery$CachePolicy;
    .registers 2

    .line 160
    iget-object v0, p0, Lcn/leancloud/LCQuery;->cachePolicy:Lcn/leancloud/LCQuery$CachePolicy;

    return-object v0
.end method

.method public getClassName()Ljava/lang/String;
    .registers 2

    .line 142
    iget-object v0, p0, Lcn/leancloud/LCQuery;->className:Ljava/lang/String;

    return-object v0
.end method

.method getClazz()Ljava/lang/Class;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/lang/Class<",
            "TT;>;"
        }
    .end annotation

    .line 98
    iget-object v0, p0, Lcn/leancloud/LCQuery;->clazz:Ljava/lang/Class;

    return-object v0
.end method

.method public getFirst()Lcn/leancloud/LCObject;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    const/4 v0, 0x0

    .line 1017
    invoke-virtual {p0, v0}, Lcn/leancloud/LCQuery;->getFirst(Lcn/leancloud/LCUser;)Lcn/leancloud/LCObject;

    move-result-object v0

    return-object v0
.end method

.method public getFirst(Lcn/leancloud/LCUser;)Lcn/leancloud/LCObject;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcn/leancloud/LCUser;",
            ")TT;"
        }
    .end annotation

    .line 1029
    :try_start_0
    invoke-virtual {p0, p1}, Lcn/leancloud/LCQuery;->getFirstInBackground(Lcn/leancloud/LCUser;)Lio/reactivex/Observable;

    move-result-object p1

    invoke-virtual {p1}, Lio/reactivex/Observable;->blockingFirst()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcn/leancloud/LCObject;
    :try_end_a
    .catch Ljava/util/NoSuchElementException; {:try_start_0 .. :try_end_a} :catch_b

    return-object p1

    :catch_b
    const/4 p1, 0x0

    return-object p1
.end method

.method public getFirstInBackground()Lio/reactivex/Observable;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lio/reactivex/Observable<",
            "TT;>;"
        }
    .end annotation

    const/4 v0, 0x0

    .line 1040
    invoke-virtual {p0, v0}, Lcn/leancloud/LCQuery;->getFirstInBackground(Lcn/leancloud/LCUser;)Lio/reactivex/Observable;

    move-result-object v0

    return-object v0
.end method

.method public getFirstInBackground(Lcn/leancloud/LCUser;)Lio/reactivex/Observable;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcn/leancloud/LCUser;",
            ")",
            "Lio/reactivex/Observable<",
            "TT;>;"
        }
    .end annotation

    const/4 v0, 0x1

    .line 1051
    invoke-virtual {p0, p1, v0}, Lcn/leancloud/LCQuery;->findInBackground(Lcn/leancloud/LCUser;I)Lio/reactivex/Observable;

    move-result-object p1

    new-instance v0, Lcn/leancloud/LCQuery$3;

    invoke-direct {v0, p0}, Lcn/leancloud/LCQuery$3;-><init>(Lcn/leancloud/LCQuery;)V

    invoke-virtual {p1, v0}, Lio/reactivex/Observable;->flatMap(Lio/reactivex/functions/Function;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1
.end method

.method public getInBackground(Lcn/leancloud/LCUser;Ljava/lang/String;)Lio/reactivex/Observable;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcn/leancloud/LCUser;",
            "Ljava/lang/String;",
            ")",
            "Lio/reactivex/Observable<",
            "TT;>;"
        }
    .end annotation

    .line 996
    invoke-virtual {p0}, Lcn/leancloud/LCQuery;->getInclude()Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_13

    .line 998
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    if-lez v1, :cond_13

    const-string v1, ","

    .line 999
    invoke-static {v1, v0}, Lcn/leancloud/utils/StringUtil;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object v0

    goto :goto_14

    :cond_13
    const/4 v0, 0x0

    .line 1001
    :goto_14
    invoke-static {}, Lcn/leancloud/core/PaasClient;->getStorageClient()Lcn/leancloud/core/StorageClient;

    move-result-object v1

    invoke-virtual {p0}, Lcn/leancloud/LCQuery;->getClassName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, p1, v2, p2, v0}, Lcn/leancloud/core/StorageClient;->fetchObject(Lcn/leancloud/LCUser;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lio/reactivex/Observable;

    move-result-object p1

    new-instance p2, Lcn/leancloud/LCQuery$2;

    invoke-direct {p2, p0}, Lcn/leancloud/LCQuery$2;-><init>(Lcn/leancloud/LCQuery;)V

    .line 1002
    invoke-virtual {p1, p2}, Lio/reactivex/Observable;->map(Lio/reactivex/functions/Function;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1
.end method

.method public getInBackground(Ljava/lang/String;)Lio/reactivex/Observable;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Lio/reactivex/Observable<",
            "TT;>;"
        }
    .end annotation

    const/4 v0, 0x0

    .line 984
    invoke-virtual {p0, v0, p1}, Lcn/leancloud/LCQuery;->getInBackground(Lcn/leancloud/LCUser;Ljava/lang/String;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1
.end method

.method getInclude()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 106
    iget-object v0, p0, Lcn/leancloud/LCQuery;->conditions:Lcn/leancloud/query/QueryConditions;

    invoke-virtual {v0}, Lcn/leancloud/query/QueryConditions;->getInclude()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public getLimit()I
    .registers 2

    .line 240
    iget-object v0, p0, Lcn/leancloud/LCQuery;->conditions:Lcn/leancloud/query/QueryConditions;

    invoke-virtual {v0}, Lcn/leancloud/query/QueryConditions;->getLimit()I

    move-result v0

    return v0
.end method

.method public getMaxCacheAge()J
    .registers 3

    .line 199
    iget-wide v0, p0, Lcn/leancloud/LCQuery;->maxCacheAge:J

    return-wide v0
.end method

.method public getOrder()Ljava/lang/String;
    .registers 2

    .line 301
    iget-object v0, p0, Lcn/leancloud/LCQuery;->conditions:Lcn/leancloud/query/QueryConditions;

    invoke-virtual {v0}, Lcn/leancloud/query/QueryConditions;->getOrder()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method getParameters()Ljava/util/Map;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 122
    iget-object v0, p0, Lcn/leancloud/LCQuery;->conditions:Lcn/leancloud/query/QueryConditions;

    invoke-virtual {v0}, Lcn/leancloud/query/QueryConditions;->getParameters()Ljava/util/Map;

    move-result-object v0

    return-object v0
.end method

.method public getPolicy()Lcn/leancloud/LCQuery$CachePolicy;
    .registers 2

    .line 179
    iget-object v0, p0, Lcn/leancloud/LCQuery;->cachePolicy:Lcn/leancloud/LCQuery$CachePolicy;

    return-object v0
.end method

.method getSelectedKeys()Ljava/util/Set;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 114
    iget-object v0, p0, Lcn/leancloud/LCQuery;->conditions:Lcn/leancloud/query/QueryConditions;

    invoke-virtual {v0}, Lcn/leancloud/query/QueryConditions;->getSelectedKeys()Ljava/util/Set;

    move-result-object v0

    return-object v0
.end method

.method public getSkip()I
    .registers 2

    .line 281
    iget-object v0, p0, Lcn/leancloud/LCQuery;->conditions:Lcn/leancloud/query/QueryConditions;

    invoke-virtual {v0}, Lcn/leancloud/query/QueryConditions;->getSkip()I

    move-result v0

    return v0
.end method

.method getWhere()Ljava/util/Map;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcn/leancloud/query/QueryOperation;",
            ">;>;"
        }
    .end annotation

    .line 130
    iget-object v0, p0, Lcn/leancloud/LCQuery;->conditions:Lcn/leancloud/query/QueryConditions;

    invoke-virtual {v0}, Lcn/leancloud/query/QueryConditions;->getWhere()Ljava/util/Map;

    move-result-object v0

    return-object v0
.end method

.method public hasCachedResult()Z
    .registers 6

    .line 918
    invoke-virtual {p0}, Lcn/leancloud/LCQuery;->assembleParameters()Ljava/util/Map;

    move-result-object v0

    .line 919
    invoke-static {}, Lcn/leancloud/core/PaasClient;->getStorageClient()Lcn/leancloud/core/StorageClient;

    move-result-object v1

    invoke-virtual {p0}, Lcn/leancloud/LCQuery;->getClassName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0}, Lcn/leancloud/LCQuery;->getMaxCacheAge()J

    move-result-wide v3

    invoke-virtual {v1, v2, v0, v3, v4}, Lcn/leancloud/core/StorageClient;->hasCachedResult(Ljava/lang/String;Ljava/util/Map;J)Z

    move-result v0

    return v0
.end method

.method public include(Ljava/lang/String;)Lcn/leancloud/LCQuery;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Lcn/leancloud/LCQuery<",
            "TT;>;"
        }
    .end annotation

    .line 375
    iget-object v0, p0, Lcn/leancloud/LCQuery;->conditions:Lcn/leancloud/query/QueryConditions;

    invoke-virtual {v0, p1}, Lcn/leancloud/query/QueryConditions;->include(Ljava/lang/String;)V

    return-object p0
.end method

.method public includeACL(Z)Lcn/leancloud/LCQuery;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z)",
            "Lcn/leancloud/LCQuery<",
            "TT;>;"
        }
    .end annotation

    .line 363
    iget-object v0, p0, Lcn/leancloud/LCQuery;->conditions:Lcn/leancloud/query/QueryConditions;

    invoke-virtual {v0, p1}, Lcn/leancloud/query/QueryConditions;->includeACL(Z)V

    return-object p0
.end method

.method public isIncludeACL()Z
    .registers 2

    .line 354
    iget-object v0, p0, Lcn/leancloud/LCQuery;->conditions:Lcn/leancloud/query/QueryConditions;

    invoke-virtual {v0}, Lcn/leancloud/query/QueryConditions;->isIncludeACL()Z

    move-result v0

    return v0
.end method

.method public limit(I)Lcn/leancloud/LCQuery;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Lcn/leancloud/LCQuery<",
            "TT;>;"
        }
    .end annotation

    .line 262
    invoke-virtual {p0, p1}, Lcn/leancloud/LCQuery;->setLimit(I)Lcn/leancloud/LCQuery;

    return-object p0
.end method

.method public order(Ljava/lang/String;)Lcn/leancloud/LCQuery;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Lcn/leancloud/LCQuery<",
            "TT;>;"
        }
    .end annotation

    .line 321
    invoke-virtual {p0, p1}, Lcn/leancloud/LCQuery;->setOrder(Ljava/lang/String;)Lcn/leancloud/LCQuery;

    return-object p0
.end method

.method public orderByAscending(Ljava/lang/String;)Lcn/leancloud/LCQuery;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Lcn/leancloud/LCQuery<",
            "TT;>;"
        }
    .end annotation

    .line 398
    iget-object v0, p0, Lcn/leancloud/LCQuery;->conditions:Lcn/leancloud/query/QueryConditions;

    invoke-virtual {v0, p1}, Lcn/leancloud/query/QueryConditions;->orderByAscending(Ljava/lang/String;)V

    return-object p0
.end method

.method public orderByDescending(Ljava/lang/String;)Lcn/leancloud/LCQuery;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Lcn/leancloud/LCQuery<",
            "TT;>;"
        }
    .end annotation

    .line 409
    iget-object v0, p0, Lcn/leancloud/LCQuery;->conditions:Lcn/leancloud/query/QueryConditions;

    invoke-virtual {v0, p1}, Lcn/leancloud/query/QueryConditions;->orderByDescending(Ljava/lang/String;)V

    return-object p0
.end method

.method public selectKeys(Ljava/util/Collection;)Lcn/leancloud/LCQuery;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "Ljava/lang/String;",
            ">;)",
            "Lcn/leancloud/LCQuery<",
            "TT;>;"
        }
    .end annotation

    .line 387
    iget-object v0, p0, Lcn/leancloud/LCQuery;->conditions:Lcn/leancloud/query/QueryConditions;

    invoke-virtual {v0, p1}, Lcn/leancloud/query/QueryConditions;->selectKeys(Ljava/util/Collection;)V

    return-object p0
.end method

.method public setCachePolicy(Lcn/leancloud/LCQuery$CachePolicy;)Lcn/leancloud/LCQuery;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcn/leancloud/LCQuery$CachePolicy;",
            ")",
            "Lcn/leancloud/LCQuery<",
            "TT;>;"
        }
    .end annotation

    .line 170
    iput-object p1, p0, Lcn/leancloud/LCQuery;->cachePolicy:Lcn/leancloud/LCQuery$CachePolicy;

    return-object p0
.end method

.method public setClassName(Ljava/lang/String;)Lcn/leancloud/LCQuery;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Lcn/leancloud/LCQuery<",
            "TT;>;"
        }
    .end annotation

    .line 151
    iput-object p1, p0, Lcn/leancloud/LCQuery;->className:Ljava/lang/String;

    return-object p0
.end method

.method setClazz(Ljava/lang/Class;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "TT;>;)V"
        }
    .end annotation

    .line 102
    iput-object p1, p0, Lcn/leancloud/LCQuery;->clazz:Ljava/lang/Class;

    return-void
.end method

.method setEndPoint(Ljava/lang/String;)V
    .registers 2

    .line 134
    iput-object p1, p0, Lcn/leancloud/LCQuery;->endPoint:Ljava/lang/String;

    return-void
.end method

.method setInclude(Ljava/util/List;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 110
    iget-object v0, p0, Lcn/leancloud/LCQuery;->conditions:Lcn/leancloud/query/QueryConditions;

    invoke-virtual {v0, p1}, Lcn/leancloud/query/QueryConditions;->setInclude(Ljava/util/List;)V

    return-void
.end method

.method public setLimit(I)Lcn/leancloud/LCQuery;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Lcn/leancloud/LCQuery<",
            "TT;>;"
        }
    .end annotation

    .line 252
    iget-object v0, p0, Lcn/leancloud/LCQuery;->conditions:Lcn/leancloud/query/QueryConditions;

    invoke-virtual {v0, p1}, Lcn/leancloud/query/QueryConditions;->setLimit(I)V

    return-object p0
.end method

.method public setMaxCacheAge(J)Lcn/leancloud/LCQuery;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J)",
            "Lcn/leancloud/LCQuery<",
            "TT;>;"
        }
    .end annotation

    .line 209
    iput-wide p1, p0, Lcn/leancloud/LCQuery;->maxCacheAge:J

    return-object p0
.end method

.method public setOrder(Ljava/lang/String;)Lcn/leancloud/LCQuery;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Lcn/leancloud/LCQuery<",
            "TT;>;"
        }
    .end annotation

    .line 311
    iget-object v0, p0, Lcn/leancloud/LCQuery;->conditions:Lcn/leancloud/query/QueryConditions;

    invoke-virtual {v0, p1}, Lcn/leancloud/query/QueryConditions;->setOrder(Ljava/lang/String;)V

    return-object p0
.end method

.method setParameters(Ljava/util/Map;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 126
    iget-object v0, p0, Lcn/leancloud/LCQuery;->conditions:Lcn/leancloud/query/QueryConditions;

    invoke-virtual {v0, p1}, Lcn/leancloud/query/QueryConditions;->setParameters(Ljava/util/Map;)V

    return-void
.end method

.method public setPolicy(Lcn/leancloud/LCQuery$CachePolicy;)Lcn/leancloud/LCQuery;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcn/leancloud/LCQuery$CachePolicy;",
            ")",
            "Lcn/leancloud/LCQuery<",
            "TT;>;"
        }
    .end annotation

    .line 189
    iput-object p1, p0, Lcn/leancloud/LCQuery;->cachePolicy:Lcn/leancloud/LCQuery$CachePolicy;

    return-object p0
.end method

.method setSelectedKeys(Ljava/util/Set;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 118
    iget-object v0, p0, Lcn/leancloud/LCQuery;->conditions:Lcn/leancloud/query/QueryConditions;

    invoke-virtual {v0, p1}, Lcn/leancloud/query/QueryConditions;->setSelectedKeys(Ljava/util/Set;)V

    return-void
.end method

.method public setSkip(I)Lcn/leancloud/LCQuery;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Lcn/leancloud/LCQuery<",
            "TT;>;"
        }
    .end annotation

    .line 292
    iget-object v0, p0, Lcn/leancloud/LCQuery;->conditions:Lcn/leancloud/query/QueryConditions;

    invoke-virtual {v0, p1}, Lcn/leancloud/query/QueryConditions;->setSkip(I)V

    return-object p0
.end method

.method setWhere(Ljava/util/Map;)Lcn/leancloud/LCQuery;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcn/leancloud/query/QueryOperation;",
            ">;>;)",
            "Lcn/leancloud/LCQuery<",
            "TT;>;"
        }
    .end annotation

    .line 852
    iget-object v0, p0, Lcn/leancloud/LCQuery;->conditions:Lcn/leancloud/query/QueryConditions;

    invoke-virtual {v0, p1}, Lcn/leancloud/query/QueryConditions;->setWhere(Ljava/util/Map;)V

    return-object p0
.end method

.method public skip(I)Lcn/leancloud/LCQuery;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Lcn/leancloud/LCQuery<",
            "TT;>;"
        }
    .end annotation

    .line 272
    invoke-virtual {p0, p1}, Lcn/leancloud/LCQuery;->setSkip(I)Lcn/leancloud/LCQuery;

    return-object p0
.end method

.method public whereContainedIn(Ljava/lang/String;Ljava/util/Collection;)Lcn/leancloud/LCQuery;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Collection<",
            "+",
            "Ljava/lang/Object;",
            ">;)",
            "Lcn/leancloud/LCQuery<",
            "TT;>;"
        }
    .end annotation

    .line 422
    iget-object v0, p0, Lcn/leancloud/LCQuery;->conditions:Lcn/leancloud/query/QueryConditions;

    invoke-virtual {v0, p1, p2}, Lcn/leancloud/query/QueryConditions;->whereContainedIn(Ljava/lang/String;Ljava/util/Collection;)V

    return-object p0
.end method

.method public whereContains(Ljava/lang/String;Ljava/lang/String;)Lcn/leancloud/LCQuery;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Lcn/leancloud/LCQuery<",
            "TT;>;"
        }
    .end annotation

    .line 435
    iget-object v0, p0, Lcn/leancloud/LCQuery;->conditions:Lcn/leancloud/query/QueryConditions;

    invoke-virtual {v0, p1, p2}, Lcn/leancloud/query/QueryConditions;->whereContains(Ljava/lang/String;Ljava/lang/String;)V

    return-object p0
.end method

.method public whereContainsAll(Ljava/lang/String;Ljava/util/Collection;)Lcn/leancloud/LCQuery;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Collection<",
            "*>;)",
            "Lcn/leancloud/LCQuery<",
            "TT;>;"
        }
    .end annotation

    .line 463
    iget-object v0, p0, Lcn/leancloud/LCQuery;->conditions:Lcn/leancloud/query/QueryConditions;

    invoke-virtual {v0, p1, p2}, Lcn/leancloud/query/QueryConditions;->whereContainsAll(Ljava/lang/String;Ljava/util/Collection;)V

    return-object p0
.end method

.method public whereDoesNotExist(Ljava/lang/String;)Lcn/leancloud/LCQuery;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Lcn/leancloud/LCQuery<",
            "TT;>;"
        }
    .end annotation

    .line 474
    iget-object v0, p0, Lcn/leancloud/LCQuery;->conditions:Lcn/leancloud/query/QueryConditions;

    invoke-virtual {v0, p1}, Lcn/leancloud/query/QueryConditions;->whereDoesNotExist(Ljava/lang/String;)V

    return-object p0
.end method

.method public whereDoesNotMatchKeyInQuery(Ljava/lang/String;Ljava/lang/String;Lcn/leancloud/LCQuery;)Lcn/leancloud/LCQuery;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Lcn/leancloud/LCQuery<",
            "*>;)",
            "Lcn/leancloud/LCQuery<",
            "TT;>;"
        }
    .end annotation

    const-string v0, "className"

    .line 825
    iget-object v1, p3, Lcn/leancloud/LCQuery;->className:Ljava/lang/String;

    invoke-static {v0, v1}, Lcn/leancloud/utils/LCUtils;->createMap(Ljava/lang/String;Ljava/lang/Object;)Ljava/util/Map;

    move-result-object v0

    .line 826
    iget-object p3, p3, Lcn/leancloud/LCQuery;->conditions:Lcn/leancloud/query/QueryConditions;

    invoke-virtual {p3}, Lcn/leancloud/query/QueryConditions;->compileWhereOperationMap()Ljava/util/Map;

    move-result-object p3

    const-string/jumbo v1, "where"

    invoke-interface {v0, v1, p3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string p3, "query"

    .line 828
    invoke-static {p3, v0}, Lcn/leancloud/utils/LCUtils;->createMap(Ljava/lang/String;Ljava/lang/Object;)Ljava/util/Map;

    move-result-object p3

    const-string v0, "key"

    .line 829
    invoke-interface {p3, v0, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string p2, "$dontSelect"

    .line 831
    invoke-virtual {p0, p1, p2, p3}, Lcn/leancloud/LCQuery;->addWhereItem(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)Lcn/leancloud/LCQuery;

    return-object p0
.end method

.method public whereDoesNotMatchQuery(Ljava/lang/String;Lcn/leancloud/LCQuery;)Lcn/leancloud/LCQuery;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lcn/leancloud/LCQuery<",
            "*>;)",
            "Lcn/leancloud/LCQuery<",
            "TT;>;"
        }
    .end annotation

    const-string v0, "className"

    .line 844
    iget-object v1, p2, Lcn/leancloud/LCQuery;->className:Ljava/lang/String;

    invoke-static {v0, v1}, Lcn/leancloud/utils/LCUtils;->createMap(Ljava/lang/String;Ljava/lang/Object;)Ljava/util/Map;

    move-result-object v0

    .line 845
    iget-object p2, p2, Lcn/leancloud/LCQuery;->conditions:Lcn/leancloud/query/QueryConditions;

    invoke-virtual {p2}, Lcn/leancloud/query/QueryConditions;->compileWhereOperationMap()Ljava/util/Map;

    move-result-object p2

    const-string/jumbo v1, "where"

    invoke-interface {v0, v1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string p2, "$notInQuery"

    .line 847
    invoke-virtual {p0, p1, p2, v0}, Lcn/leancloud/LCQuery;->addWhereItem(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)Lcn/leancloud/LCQuery;

    return-object p0
.end method

.method public whereEndsWith(Ljava/lang/String;Ljava/lang/String;)Lcn/leancloud/LCQuery;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Lcn/leancloud/LCQuery<",
            "TT;>;"
        }
    .end annotation

    .line 489
    iget-object v0, p0, Lcn/leancloud/LCQuery;->conditions:Lcn/leancloud/query/QueryConditions;

    invoke-virtual {v0, p1, p2}, Lcn/leancloud/query/QueryConditions;->whereEndsWith(Ljava/lang/String;Ljava/lang/String;)V

    return-object p0
.end method

.method public whereEqualTo(Ljava/lang/String;Ljava/lang/Object;)Lcn/leancloud/LCQuery;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ")",
            "Lcn/leancloud/LCQuery<",
            "TT;>;"
        }
    .end annotation

    .line 502
    iget-object v0, p0, Lcn/leancloud/LCQuery;->conditions:Lcn/leancloud/query/QueryConditions;

    invoke-virtual {v0, p1, p2}, Lcn/leancloud/query/QueryConditions;->whereEqualTo(Ljava/lang/String;Ljava/lang/Object;)V

    return-object p0
.end method

.method public whereExists(Ljava/lang/String;)Lcn/leancloud/LCQuery;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Lcn/leancloud/LCQuery<",
            "TT;>;"
        }
    .end annotation

    .line 528
    iget-object v0, p0, Lcn/leancloud/LCQuery;->conditions:Lcn/leancloud/query/QueryConditions;

    invoke-virtual {v0, p1}, Lcn/leancloud/query/QueryConditions;->whereExists(Ljava/lang/String;)V

    return-object p0
.end method

.method public whereGreaterThan(Ljava/lang/String;Ljava/lang/Object;)Lcn/leancloud/LCQuery;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ")",
            "Lcn/leancloud/LCQuery<",
            "TT;>;"
        }
    .end annotation

    .line 541
    iget-object v0, p0, Lcn/leancloud/LCQuery;->conditions:Lcn/leancloud/query/QueryConditions;

    invoke-virtual {v0, p1, p2}, Lcn/leancloud/query/QueryConditions;->whereGreaterThan(Ljava/lang/String;Ljava/lang/Object;)V

    return-object p0
.end method

.method public whereGreaterThanOrEqualTo(Ljava/lang/String;Ljava/lang/Object;)Lcn/leancloud/LCQuery;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ")",
            "Lcn/leancloud/LCQuery<",
            "TT;>;"
        }
    .end annotation

    .line 554
    iget-object v0, p0, Lcn/leancloud/LCQuery;->conditions:Lcn/leancloud/query/QueryConditions;

    invoke-virtual {v0, p1, p2}, Lcn/leancloud/query/QueryConditions;->whereGreaterThanOrEqualTo(Ljava/lang/String;Ljava/lang/Object;)V

    return-object p0
.end method

.method public whereLessThan(Ljava/lang/String;Ljava/lang/Object;)Lcn/leancloud/LCQuery;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ")",
            "Lcn/leancloud/LCQuery<",
            "TT;>;"
        }
    .end annotation

    .line 567
    iget-object v0, p0, Lcn/leancloud/LCQuery;->conditions:Lcn/leancloud/query/QueryConditions;

    invoke-virtual {v0, p1, p2}, Lcn/leancloud/query/QueryConditions;->whereLessThan(Ljava/lang/String;Ljava/lang/Object;)V

    return-object p0
.end method

.method public whereLessThanOrEqualTo(Ljava/lang/String;Ljava/lang/Object;)Lcn/leancloud/LCQuery;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ")",
            "Lcn/leancloud/LCQuery<",
            "TT;>;"
        }
    .end annotation

    .line 580
    iget-object v0, p0, Lcn/leancloud/LCQuery;->conditions:Lcn/leancloud/query/QueryConditions;

    invoke-virtual {v0, p1, p2}, Lcn/leancloud/query/QueryConditions;->whereLessThanOrEqualTo(Ljava/lang/String;Ljava/lang/Object;)V

    return-object p0
.end method

.method public whereMatches(Ljava/lang/String;Ljava/lang/String;)Lcn/leancloud/LCQuery;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Lcn/leancloud/LCQuery<",
            "TT;>;"
        }
    .end annotation

    .line 593
    iget-object v0, p0, Lcn/leancloud/LCQuery;->conditions:Lcn/leancloud/query/QueryConditions;

    invoke-virtual {v0, p1, p2}, Lcn/leancloud/query/QueryConditions;->whereMatches(Ljava/lang/String;Ljava/lang/String;)V

    return-object p0
.end method

.method public whereMatches(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcn/leancloud/LCQuery;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Lcn/leancloud/LCQuery<",
            "TT;>;"
        }
    .end annotation

    .line 608
    iget-object v0, p0, Lcn/leancloud/LCQuery;->conditions:Lcn/leancloud/query/QueryConditions;

    invoke-virtual {v0, p1, p2, p3}, Lcn/leancloud/query/QueryConditions;->whereMatches(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-object p0
.end method

.method public whereMatchesKeyInQuery(Ljava/lang/String;Ljava/lang/String;Lcn/leancloud/LCQuery;)Lcn/leancloud/LCQuery;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Lcn/leancloud/LCQuery<",
            "*>;)",
            "Lcn/leancloud/LCQuery<",
            "TT;>;"
        }
    .end annotation

    .line 783
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    const-string v1, "className"

    .line 784
    invoke-virtual {p3}, Lcn/leancloud/LCQuery;->getClassName()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 785
    iget-object v1, p3, Lcn/leancloud/LCQuery;->conditions:Lcn/leancloud/query/QueryConditions;

    invoke-virtual {v1}, Lcn/leancloud/query/QueryConditions;->compileWhereOperationMap()Ljava/util/Map;

    move-result-object v1

    const-string/jumbo v2, "where"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 786
    iget-object v1, p3, Lcn/leancloud/LCQuery;->conditions:Lcn/leancloud/query/QueryConditions;

    invoke-virtual {v1}, Lcn/leancloud/query/QueryConditions;->getSkip()I

    move-result v1

    if-lez v1, :cond_31

    iget-object v1, p3, Lcn/leancloud/LCQuery;->conditions:Lcn/leancloud/query/QueryConditions;

    invoke-virtual {v1}, Lcn/leancloud/query/QueryConditions;->getSkip()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "skip"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 787
    :cond_31
    iget-object v1, p3, Lcn/leancloud/LCQuery;->conditions:Lcn/leancloud/query/QueryConditions;

    invoke-virtual {v1}, Lcn/leancloud/query/QueryConditions;->getLimit()I

    move-result v1

    if-lez v1, :cond_48

    iget-object v1, p3, Lcn/leancloud/LCQuery;->conditions:Lcn/leancloud/query/QueryConditions;

    invoke-virtual {v1}, Lcn/leancloud/query/QueryConditions;->getLimit()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "limit"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 788
    :cond_48
    invoke-virtual {p3}, Lcn/leancloud/LCQuery;->getOrder()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_5b

    const-string v1, "order"

    invoke-virtual {p3}, Lcn/leancloud/LCQuery;->getOrder()Ljava/lang/String;

    move-result-object p3

    invoke-interface {v0, v1, p3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 790
    :cond_5b
    new-instance p3, Ljava/util/HashMap;

    invoke-direct {p3}, Ljava/util/HashMap;-><init>()V

    const-string v1, "query"

    .line 791
    invoke-interface {p3, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v0, "key"

    .line 792
    invoke-interface {p3, v0, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string p2, "$select"

    .line 793
    invoke-virtual {p0, p1, p2, p3}, Lcn/leancloud/LCQuery;->addWhereItem(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)Lcn/leancloud/LCQuery;

    move-result-object p1

    return-object p1
.end method

.method public whereMatchesQuery(Ljava/lang/String;Lcn/leancloud/LCQuery;)Lcn/leancloud/LCQuery;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lcn/leancloud/LCQuery<",
            "*>;)",
            "Lcn/leancloud/LCQuery<",
            "TT;>;"
        }
    .end annotation

    .line 805
    iget-object v0, p2, Lcn/leancloud/LCQuery;->conditions:Lcn/leancloud/query/QueryConditions;

    .line 806
    invoke-virtual {v0}, Lcn/leancloud/query/QueryConditions;->compileWhereOperationMap()Ljava/util/Map;

    move-result-object v0

    const-string/jumbo v1, "where"

    invoke-static {v1, v0}, Lcn/leancloud/utils/LCUtils;->createMap(Ljava/lang/String;Ljava/lang/Object;)Ljava/util/Map;

    move-result-object v0

    const-string v1, "className"

    .line 807
    iget-object v2, p2, Lcn/leancloud/LCQuery;->className:Ljava/lang/String;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 808
    iget-object v1, p2, Lcn/leancloud/LCQuery;->conditions:Lcn/leancloud/query/QueryConditions;

    invoke-virtual {v1}, Lcn/leancloud/query/QueryConditions;->getSkip()I

    move-result v1

    if-lez v1, :cond_2b

    iget-object v1, p2, Lcn/leancloud/LCQuery;->conditions:Lcn/leancloud/query/QueryConditions;

    invoke-virtual {v1}, Lcn/leancloud/query/QueryConditions;->getSkip()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "skip"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 809
    :cond_2b
    iget-object v1, p2, Lcn/leancloud/LCQuery;->conditions:Lcn/leancloud/query/QueryConditions;

    invoke-virtual {v1}, Lcn/leancloud/query/QueryConditions;->getLimit()I

    move-result v1

    if-lez v1, :cond_42

    iget-object v1, p2, Lcn/leancloud/LCQuery;->conditions:Lcn/leancloud/query/QueryConditions;

    invoke-virtual {v1}, Lcn/leancloud/query/QueryConditions;->getLimit()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "limit"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 810
    :cond_42
    invoke-virtual {p2}, Lcn/leancloud/LCQuery;->getOrder()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_55

    const-string v1, "order"

    invoke-virtual {p2}, Lcn/leancloud/LCQuery;->getOrder()Ljava/lang/String;

    move-result-object p2

    invoke-interface {v0, v1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_55
    const-string p2, "$inQuery"

    .line 811
    invoke-virtual {p0, p1, p2, v0}, Lcn/leancloud/LCQuery;->addWhereItem(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)Lcn/leancloud/LCQuery;

    return-object p0
.end method

.method public whereNear(Ljava/lang/String;Lcn/leancloud/types/LCGeoPoint;)Lcn/leancloud/LCQuery;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lcn/leancloud/types/LCGeoPoint;",
            ")",
            "Lcn/leancloud/LCQuery<",
            "TT;>;"
        }
    .end annotation

    .line 621
    iget-object v0, p0, Lcn/leancloud/LCQuery;->conditions:Lcn/leancloud/query/QueryConditions;

    invoke-virtual {v0, p1, p2}, Lcn/leancloud/query/QueryConditions;->whereNear(Ljava/lang/String;Lcn/leancloud/types/LCGeoPoint;)V

    return-object p0
.end method

.method public whereNotContainedIn(Ljava/lang/String;Ljava/util/Collection;)Lcn/leancloud/LCQuery;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Collection<",
            "+",
            "Ljava/lang/Object;",
            ">;)",
            "Lcn/leancloud/LCQuery<",
            "TT;>;"
        }
    .end annotation

    .line 634
    iget-object v0, p0, Lcn/leancloud/LCQuery;->conditions:Lcn/leancloud/query/QueryConditions;

    invoke-virtual {v0, p1, p2}, Lcn/leancloud/query/QueryConditions;->whereNotContainedIn(Ljava/lang/String;Ljava/util/Collection;)V

    return-object p0
.end method

.method public whereNotEqualTo(Ljava/lang/String;Ljava/lang/Object;)Lcn/leancloud/LCQuery;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ")",
            "Lcn/leancloud/LCQuery<",
            "TT;>;"
        }
    .end annotation

    .line 647
    iget-object v0, p0, Lcn/leancloud/LCQuery;->conditions:Lcn/leancloud/query/QueryConditions;

    invoke-virtual {v0, p1, p2}, Lcn/leancloud/query/QueryConditions;->whereNotEqualTo(Ljava/lang/String;Ljava/lang/Object;)V

    return-object p0
.end method

.method public whereSizeEqual(Ljava/lang/String;I)Lcn/leancloud/LCQuery;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "I)",
            "Lcn/leancloud/LCQuery<",
            "TT;>;"
        }
    .end annotation

    .line 448
    iget-object v0, p0, Lcn/leancloud/LCQuery;->conditions:Lcn/leancloud/query/QueryConditions;

    invoke-virtual {v0, p1, p2}, Lcn/leancloud/query/QueryConditions;->whereSizeEqual(Ljava/lang/String;I)V

    return-object p0
.end method

.method public whereStartsWith(Ljava/lang/String;Ljava/lang/String;)Lcn/leancloud/LCQuery;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Lcn/leancloud/LCQuery<",
            "TT;>;"
        }
    .end annotation

    .line 660
    iget-object v0, p0, Lcn/leancloud/LCQuery;->conditions:Lcn/leancloud/query/QueryConditions;

    invoke-virtual {v0, p1, p2}, Lcn/leancloud/query/QueryConditions;->whereStartsWith(Ljava/lang/String;Ljava/lang/String;)V

    return-object p0
.end method

.method public whereWithinGeoBox(Ljava/lang/String;Lcn/leancloud/types/LCGeoPoint;Lcn/leancloud/types/LCGeoPoint;)Lcn/leancloud/LCQuery;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lcn/leancloud/types/LCGeoPoint;",
            "Lcn/leancloud/types/LCGeoPoint;",
            ")",
            "Lcn/leancloud/LCQuery<",
            "TT;>;"
        }
    .end annotation

    .line 674
    iget-object v0, p0, Lcn/leancloud/LCQuery;->conditions:Lcn/leancloud/query/QueryConditions;

    invoke-virtual {v0, p1, p2, p3}, Lcn/leancloud/query/QueryConditions;->whereWithinGeoBox(Ljava/lang/String;Lcn/leancloud/types/LCGeoPoint;Lcn/leancloud/types/LCGeoPoint;)V

    return-object p0
.end method

.method public whereWithinKilometers(Ljava/lang/String;Lcn/leancloud/types/LCGeoPoint;D)Lcn/leancloud/LCQuery;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lcn/leancloud/types/LCGeoPoint;",
            "D)",
            "Lcn/leancloud/LCQuery<",
            "TT;>;"
        }
    .end annotation

    .line 688
    iget-object v0, p0, Lcn/leancloud/LCQuery;->conditions:Lcn/leancloud/query/QueryConditions;

    invoke-virtual {v0, p1, p2, p3, p4}, Lcn/leancloud/query/QueryConditions;->whereWithinKilometers(Ljava/lang/String;Lcn/leancloud/types/LCGeoPoint;D)V

    return-object p0
.end method

.method public whereWithinKilometers(Ljava/lang/String;Lcn/leancloud/types/LCGeoPoint;DD)Lcn/leancloud/LCQuery;
    .registers 14
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lcn/leancloud/types/LCGeoPoint;",
            "DD)",
            "Lcn/leancloud/LCQuery<",
            "TT;>;"
        }
    .end annotation

    .line 706
    iget-object v0, p0, Lcn/leancloud/LCQuery;->conditions:Lcn/leancloud/query/QueryConditions;

    move-object v1, p1

    move-object v2, p2

    move-wide v3, p3

    move-wide v5, p5

    invoke-virtual/range {v0 .. v6}, Lcn/leancloud/query/QueryConditions;->whereWithinKilometers(Ljava/lang/String;Lcn/leancloud/types/LCGeoPoint;DD)V

    return-object p0
.end method

.method public whereWithinMiles(Ljava/lang/String;Lcn/leancloud/types/LCGeoPoint;D)Lcn/leancloud/LCQuery;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lcn/leancloud/types/LCGeoPoint;",
            "D)",
            "Lcn/leancloud/LCQuery<",
            "TT;>;"
        }
    .end annotation

    .line 719
    iget-object v0, p0, Lcn/leancloud/LCQuery;->conditions:Lcn/leancloud/query/QueryConditions;

    invoke-virtual {v0, p1, p2, p3, p4}, Lcn/leancloud/query/QueryConditions;->whereWithinMiles(Ljava/lang/String;Lcn/leancloud/types/LCGeoPoint;D)V

    return-object p0
.end method

.method public whereWithinMiles(Ljava/lang/String;Lcn/leancloud/types/LCGeoPoint;DD)Lcn/leancloud/LCQuery;
    .registers 14
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lcn/leancloud/types/LCGeoPoint;",
            "DD)",
            "Lcn/leancloud/LCQuery<",
            "TT;>;"
        }
    .end annotation

    .line 737
    iget-object v0, p0, Lcn/leancloud/LCQuery;->conditions:Lcn/leancloud/query/QueryConditions;

    move-object v1, p1

    move-object v2, p2

    move-wide v3, p3

    move-wide v5, p5

    invoke-virtual/range {v0 .. v6}, Lcn/leancloud/query/QueryConditions;->whereWithinMiles(Ljava/lang/String;Lcn/leancloud/types/LCGeoPoint;DD)V

    return-object p0
.end method

.method public whereWithinRadians(Ljava/lang/String;Lcn/leancloud/types/LCGeoPoint;D)Lcn/leancloud/LCQuery;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lcn/leancloud/types/LCGeoPoint;",
            "D)",
            "Lcn/leancloud/LCQuery<",
            "TT;>;"
        }
    .end annotation

    .line 752
    iget-object v0, p0, Lcn/leancloud/LCQuery;->conditions:Lcn/leancloud/query/QueryConditions;

    invoke-virtual {v0, p1, p2, p3, p4}, Lcn/leancloud/query/QueryConditions;->whereWithinRadians(Ljava/lang/String;Lcn/leancloud/types/LCGeoPoint;D)V

    return-object p0
.end method

.method public whereWithinRadians(Ljava/lang/String;Lcn/leancloud/types/LCGeoPoint;DD)Lcn/leancloud/LCQuery;
    .registers 14
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lcn/leancloud/types/LCGeoPoint;",
            "DD)",
            "Lcn/leancloud/LCQuery<",
            "TT;>;"
        }
    .end annotation

    .line 769
    iget-object v0, p0, Lcn/leancloud/LCQuery;->conditions:Lcn/leancloud/query/QueryConditions;

    move-object v1, p1

    move-object v2, p2

    move-wide v3, p3

    move-wide v5, p5

    invoke-virtual/range {v0 .. v6}, Lcn/leancloud/query/QueryConditions;->whereWithinRadians(Ljava/lang/String;Lcn/leancloud/types/LCGeoPoint;DD)V

    return-object p0
.end method

###### Class cn.leancloud.LCQuery.AnonymousClass1 (cn.leancloud.LCQuery$1)
.class Lcn/leancloud/LCQuery$1;
.super Ljava/lang/Object;
.source "LCQuery.java"

# interfaces
.implements Lio/reactivex/functions/Function;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/leancloud/LCQuery;->findInBackground(Lcn/leancloud/LCUser;I)Lio/reactivex/Observable;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lio/reactivex/functions/Function<",
        "Ljava/util/List<",
        "Lcn/leancloud/LCObject;",
        ">;",
        "Ljava/util/List<",
        "TT;>;>;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcn/leancloud/LCQuery;


# direct methods
.method constructor <init>(Lcn/leancloud/LCQuery;)V
    .registers 2

    .line 956
    iput-object p1, p0, Lcn/leancloud/LCQuery$1;->this$0:Lcn/leancloud/LCQuery;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic apply(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 956
    check-cast p1, Ljava/util/List;

    invoke-virtual {p0, p1}, Lcn/leancloud/LCQuery$1;->apply(Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public apply(Ljava/util/List;)Ljava/util/List;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcn/leancloud/LCObject;",
            ">;)",
            "Ljava/util/List<",
            "TT;>;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 958
    invoke-static {}, Lcn/leancloud/LCQuery;->access$000()Lcn/leancloud/LCLogger;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "invoke within AVQuery.findInBackground(). resultSize="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcn/leancloud/LCLogger;->d(Ljava/lang/String;)V

    .line 959
    new-instance v0, Ljava/util/ArrayList;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 960
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_27
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_41

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcn/leancloud/LCObject;

    .line 961
    iget-object v2, p0, Lcn/leancloud/LCQuery$1;->this$0:Lcn/leancloud/LCQuery;

    invoke-virtual {v2}, Lcn/leancloud/LCQuery;->getClassName()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcn/leancloud/Transformer;->transform(Lcn/leancloud/LCObject;Ljava/lang/String;)Lcn/leancloud/LCObject;

    move-result-object v1

    .line 962
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_27

    :cond_41
    return-object v0
.end method

###### Class cn.leancloud.LCQuery.AnonymousClass2 (cn.leancloud.LCQuery$2)
.class Lcn/leancloud/LCQuery$2;
.super Ljava/lang/Object;
.source "LCQuery.java"

# interfaces
.implements Lio/reactivex/functions/Function;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/leancloud/LCQuery;->getInBackground(Lcn/leancloud/LCUser;Ljava/lang/String;)Lio/reactivex/Observable;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lio/reactivex/functions/Function<",
        "Lcn/leancloud/LCObject;",
        "TT;>;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcn/leancloud/LCQuery;


# direct methods
.method constructor <init>(Lcn/leancloud/LCQuery;)V
    .registers 2

    .line 1002
    iput-object p1, p0, Lcn/leancloud/LCQuery$2;->this$0:Lcn/leancloud/LCQuery;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public apply(Lcn/leancloud/LCObject;)Lcn/leancloud/LCObject;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcn/leancloud/LCObject;",
            ")TT;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    if-eqz p1, :cond_17

    .line 1004
    invoke-virtual {p1}, Lcn/leancloud/LCObject;->getObjectId()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_17

    .line 1007
    iget-object v0, p0, Lcn/leancloud/LCQuery$2;->this$0:Lcn/leancloud/LCQuery;

    invoke-virtual {v0}, Lcn/leancloud/LCQuery;->getClassName()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcn/leancloud/Transformer;->transform(Lcn/leancloud/LCObject;Ljava/lang/String;)Lcn/leancloud/LCObject;

    move-result-object p1

    return-object p1

    .line 1005
    :cond_17
    new-instance p1, Lcn/leancloud/LCException;

    const/16 v0, 0x65

    const-string v1, "Object is not found."

    invoke-direct {p1, v0, v1}, Lcn/leancloud/LCException;-><init>(ILjava/lang/String;)V

    throw p1
.end method

.method public bridge synthetic apply(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 1002
    check-cast p1, Lcn/leancloud/LCObject;

    invoke-virtual {p0, p1}, Lcn/leancloud/LCQuery$2;->apply(Lcn/leancloud/LCObject;)Lcn/leancloud/LCObject;

    move-result-object p1

    return-object p1
.end method

###### Class cn.leancloud.LCQuery.AnonymousClass3 (cn.leancloud.LCQuery$3)
.class Lcn/leancloud/LCQuery$3;
.super Ljava/lang/Object;
.source "LCQuery.java"

# interfaces
.implements Lio/reactivex/functions/Function;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/leancloud/LCQuery;->getFirstInBackground(Lcn/leancloud/LCUser;)Lio/reactivex/Observable;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lio/reactivex/functions/Function<",
        "Ljava/util/List<",
        "TT;>;",
        "Lio/reactivex/ObservableSource<",
        "TT;>;>;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcn/leancloud/LCQuery;


# direct methods
.method constructor <init>(Lcn/leancloud/LCQuery;)V
    .registers 2

    .line 1051
    iput-object p1, p0, Lcn/leancloud/LCQuery$3;->this$0:Lcn/leancloud/LCQuery;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public apply(Ljava/util/List;)Lio/reactivex/ObservableSource;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "TT;>;)",
            "Lio/reactivex/ObservableSource<",
            "TT;>;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 1054
    invoke-static {}, Lcn/leancloud/LCQuery;->access$000()Lcn/leancloud/LCLogger;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "flatMap: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcn/leancloud/LCLogger;->d(Ljava/lang/String;)V

    .line 1055
    invoke-static {p1}, Lio/reactivex/Observable;->fromIterable(Ljava/lang/Iterable;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic apply(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 1051
    check-cast p1, Ljava/util/List;

    invoke-virtual {p0, p1}, Lcn/leancloud/LCQuery$3;->apply(Ljava/util/List;)Lio/reactivex/ObservableSource;

    move-result-object p1

    return-object p1
.end method

###### Class cn.leancloud.LCQuery.AnonymousClass4 (cn.leancloud.LCQuery$4)
.class Lcn/leancloud/LCQuery$4;
.super Ljava/lang/Object;
.source "LCQuery.java"

# interfaces
.implements Lio/reactivex/functions/Function;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/leancloud/LCQuery;->deleteAllInBackground(Lcn/leancloud/LCUser;)Lio/reactivex/Observable;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lio/reactivex/functions/Function<",
        "Ljava/util/List<",
        "TT;>;",
        "Lio/reactivex/ObservableSource<",
        "Lcn/leancloud/types/LCNull;",
        ">;>;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcn/leancloud/LCQuery;


# direct methods
.method constructor <init>(Lcn/leancloud/LCQuery;)V
    .registers 2

    .line 1134
    iput-object p1, p0, Lcn/leancloud/LCQuery$4;->this$0:Lcn/leancloud/LCQuery;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public apply(Ljava/util/List;)Lio/reactivex/ObservableSource;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "TT;>;)",
            "Lio/reactivex/ObservableSource<",
            "Lcn/leancloud/types/LCNull;",
            ">;"
        }
    .end annotation

    .line 1137
    invoke-static {p1}, Lcn/leancloud/LCObject;->deleteAllInBackground(Ljava/util/Collection;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic apply(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 1134
    check-cast p1, Ljava/util/List;

    invoke-virtual {p0, p1}, Lcn/leancloud/LCQuery$4;->apply(Ljava/util/List;)Lio/reactivex/ObservableSource;

    move-result-object p1

    return-object p1
.end method

###### Class cn.leancloud.LCQuery.CachePolicy (cn.leancloud.LCQuery$CachePolicy)
.class public final enum Lcn/leancloud/LCQuery$CachePolicy;
.super Ljava/lang/Enum;
.source "LCQuery.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcn/leancloud/LCQuery;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "CachePolicy"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcn/leancloud/LCQuery$CachePolicy;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcn/leancloud/LCQuery$CachePolicy;

.field public static final enum CACHE_ELSE_NETWORK:Lcn/leancloud/LCQuery$CachePolicy;

.field public static final enum CACHE_ONLY:Lcn/leancloud/LCQuery$CachePolicy;

.field public static final enum CACHE_THEN_NETWORK:Lcn/leancloud/LCQuery$CachePolicy;

.field public static final enum IGNORE_CACHE:Lcn/leancloud/LCQuery$CachePolicy;

.field public static final enum NETWORK_ELSE_CACHE:Lcn/leancloud/LCQuery$CachePolicy;

.field public static final enum NETWORK_ONLY:Lcn/leancloud/LCQuery$CachePolicy;


# direct methods
.method static constructor <clinit>()V
    .registers 13

    .line 22
    new-instance v0, Lcn/leancloud/LCQuery$CachePolicy;

    const-string v1, "CACHE_ELSE_NETWORK"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcn/leancloud/LCQuery$CachePolicy;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcn/leancloud/LCQuery$CachePolicy;->CACHE_ELSE_NETWORK:Lcn/leancloud/LCQuery$CachePolicy;

    new-instance v1, Lcn/leancloud/LCQuery$CachePolicy;

    const-string v3, "CACHE_ONLY"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Lcn/leancloud/LCQuery$CachePolicy;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lcn/leancloud/LCQuery$CachePolicy;->CACHE_ONLY:Lcn/leancloud/LCQuery$CachePolicy;

    new-instance v3, Lcn/leancloud/LCQuery$CachePolicy;

    const-string v5, "CACHE_THEN_NETWORK"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Lcn/leancloud/LCQuery$CachePolicy;-><init>(Ljava/lang/String;I)V

    sput-object v3, Lcn/leancloud/LCQuery$CachePolicy;->CACHE_THEN_NETWORK:Lcn/leancloud/LCQuery$CachePolicy;

    new-instance v5, Lcn/leancloud/LCQuery$CachePolicy;

    const-string v7, "IGNORE_CACHE"

    const/4 v8, 0x3

    invoke-direct {v5, v7, v8}, Lcn/leancloud/LCQuery$CachePolicy;-><init>(Ljava/lang/String;I)V

    sput-object v5, Lcn/leancloud/LCQuery$CachePolicy;->IGNORE_CACHE:Lcn/leancloud/LCQuery$CachePolicy;

    new-instance v7, Lcn/leancloud/LCQuery$CachePolicy;

    const-string v9, "NETWORK_ELSE_CACHE"

    const/4 v10, 0x4

    invoke-direct {v7, v9, v10}, Lcn/leancloud/LCQuery$CachePolicy;-><init>(Ljava/lang/String;I)V

    sput-object v7, Lcn/leancloud/LCQuery$CachePolicy;->NETWORK_ELSE_CACHE:Lcn/leancloud/LCQuery$CachePolicy;

    .line 23
    new-instance v9, Lcn/leancloud/LCQuery$CachePolicy;

    const-string v11, "NETWORK_ONLY"

    const/4 v12, 0x5

    invoke-direct {v9, v11, v12}, Lcn/leancloud/LCQuery$CachePolicy;-><init>(Ljava/lang/String;I)V

    sput-object v9, Lcn/leancloud/LCQuery$CachePolicy;->NETWORK_ONLY:Lcn/leancloud/LCQuery$CachePolicy;

    const/4 v11, 0x6

    new-array v11, v11, [Lcn/leancloud/LCQuery$CachePolicy;

    aput-object v0, v11, v2

    aput-object v1, v11, v4

    aput-object v3, v11, v6

    aput-object v5, v11, v8

    aput-object v7, v11, v10

    aput-object v9, v11, v12

    .line 21
    sput-object v11, Lcn/leancloud/LCQuery$CachePolicy;->$VALUES:[Lcn/leancloud/LCQuery$CachePolicy;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 21
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcn/leancloud/LCQuery$CachePolicy;
    .registers 2

    .line 21
    const-class v0, Lcn/leancloud/LCQuery$CachePolicy;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcn/leancloud/LCQuery$CachePolicy;

    return-object p0
.end method

.method public static values()[Lcn/leancloud/LCQuery$CachePolicy;
    .registers 1

    .line 21
    sget-object v0, Lcn/leancloud/LCQuery$CachePolicy;->$VALUES:[Lcn/leancloud/LCQuery$CachePolicy;

    invoke-virtual {v0}, [Lcn/leancloud/LCQuery$CachePolicy;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcn/leancloud/LCQuery$CachePolicy;

    return-object v0
.end method
