###### Class cn.leancloud.LCCloudQuery (cn.leancloud.LCCloudQuery)
.class public Lcn/leancloud/LCCloudQuery;
.super Ljava/lang/Object;
.source "LCCloudQuery.java"


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static executeInBackground(Lcn/leancloud/LCUser;Ljava/lang/String;)Lio/reactivex/Observable;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcn/leancloud/LCUser;",
            "Ljava/lang/String;",
            ")",
            "Lio/reactivex/Observable<",
            "Lcn/leancloud/query/LCCloudQueryResult;",
            ">;"
        }
    .end annotation

    .line 35
    const-class v0, Lcn/leancloud/LCObject;

    invoke-static {p0, p1, v0}, Lcn/leancloud/LCCloudQuery;->executeInBackground(Lcn/leancloud/LCUser;Ljava/lang/String;Ljava/lang/Class;)Lio/reactivex/Observable;

    move-result-object p0

    return-object p0
.end method

.method public static executeInBackground(Lcn/leancloud/LCUser;Ljava/lang/String;Ljava/lang/Class;)Lio/reactivex/Observable;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcn/leancloud/LCUser;",
            "Ljava/lang/String;",
            "Ljava/lang/Class<",
            "+",
            "Lcn/leancloud/LCObject;",
            ">;)",
            "Lio/reactivex/Observable<",
            "Lcn/leancloud/query/LCCloudQueryResult;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x0

    .line 83
    invoke-static {p0, p1, p2, v0}, Lcn/leancloud/LCCloudQuery;->executeInBackground(Lcn/leancloud/LCUser;Ljava/lang/String;Ljava/lang/Class;[Ljava/lang/Object;)Lio/reactivex/Observable;

    move-result-object p0

    return-object p0
.end method

.method public static varargs executeInBackground(Lcn/leancloud/LCUser;Ljava/lang/String;Ljava/lang/Class;[Ljava/lang/Object;)Lio/reactivex/Observable;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Lcn/leancloud/LCObject;",
            ">(",
            "Lcn/leancloud/LCUser;",
            "Ljava/lang/String;",
            "Ljava/lang/Class<",
            "TT;>;[",
            "Ljava/lang/Object;",
            ")",
            "Lio/reactivex/Observable<",
            "Lcn/leancloud/query/LCCloudQueryResult;",
            ">;"
        }
    .end annotation

    .line 112
    invoke-static {p1}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_4f

    if-eqz p2, :cond_46

    .line 118
    new-instance p2, Ljava/util/LinkedList;

    invoke-direct {p2}, Ljava/util/LinkedList;-><init>()V

    if-eqz p3, :cond_1b

    .line 120
    array-length v0, p3

    const/4 v1, 0x0

    :goto_11
    if-ge v1, v0, :cond_1b

    aget-object v2, p3, v1

    .line 121
    invoke-interface {p2, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_11

    .line 124
    :cond_1b
    new-instance p3, Ljava/util/HashMap;

    invoke-direct {p3}, Ljava/util/HashMap;-><init>()V

    const-string v0, "cql"

    .line 125
    invoke-interface {p3, v0, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 126
    invoke-interface {p2}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_34

    const-string p1, "pvalues"

    .line 127
    invoke-static {p2}, Lcn/leancloud/utils/LCUtils;->jsonStringFromObjectWithNull(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-interface {p3, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 129
    :cond_34
    invoke-static {}, Lcn/leancloud/core/PaasClient;->getStorageClient()Lcn/leancloud/core/StorageClient;

    move-result-object p1

    invoke-virtual {p1, p0, p3}, Lcn/leancloud/core/StorageClient;->cloudQuery(Lcn/leancloud/LCUser;Ljava/util/Map;)Lio/reactivex/Observable;

    move-result-object p0

    new-instance p1, Lcn/leancloud/LCCloudQuery$1;

    invoke-direct {p1}, Lcn/leancloud/LCCloudQuery$1;-><init>()V

    invoke-virtual {p0, p1}, Lio/reactivex/Observable;->map(Lio/reactivex/functions/Function;)Lio/reactivex/Observable;

    move-result-object p0

    return-object p0

    .line 116
    :cond_46
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string/jumbo p1, "target class is null"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 113
    :cond_4f
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "cql is empty"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static varargs executeInBackground(Lcn/leancloud/LCUser;Ljava/lang/String;[Ljava/lang/Object;)Lio/reactivex/Observable;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcn/leancloud/LCUser;",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/Object;",
            ")",
            "Lio/reactivex/Observable<",
            "Lcn/leancloud/query/LCCloudQueryResult;",
            ">;"
        }
    .end annotation

    .line 59
    const-class v0, Lcn/leancloud/LCObject;

    invoke-static {p0, p1, v0, p2}, Lcn/leancloud/LCCloudQuery;->executeInBackground(Lcn/leancloud/LCUser;Ljava/lang/String;Ljava/lang/Class;[Ljava/lang/Object;)Lio/reactivex/Observable;

    move-result-object p0

    return-object p0
.end method

.method public static executeInBackground(Ljava/lang/String;)Lio/reactivex/Observable;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Lio/reactivex/Observable<",
            "Lcn/leancloud/query/LCCloudQueryResult;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x0

    .line 23
    invoke-static {v0, p0}, Lcn/leancloud/LCCloudQuery;->executeInBackground(Lcn/leancloud/LCUser;Ljava/lang/String;)Lio/reactivex/Observable;

    move-result-object p0

    return-object p0
.end method

.method public static executeInBackground(Ljava/lang/String;Ljava/lang/Class;)Lio/reactivex/Observable;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/Class<",
            "+",
            "Lcn/leancloud/LCObject;",
            ">;)",
            "Lio/reactivex/Observable<",
            "Lcn/leancloud/query/LCCloudQueryResult;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x0

    .line 69
    invoke-static {v0, p0, p1}, Lcn/leancloud/LCCloudQuery;->executeInBackground(Lcn/leancloud/LCUser;Ljava/lang/String;Ljava/lang/Class;)Lio/reactivex/Observable;

    move-result-object p0

    return-object p0
.end method

.method public static varargs executeInBackground(Ljava/lang/String;Ljava/lang/Class;[Ljava/lang/Object;)Lio/reactivex/Observable;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Lcn/leancloud/LCObject;",
            ">(",
            "Ljava/lang/String;",
            "Ljava/lang/Class<",
            "TT;>;[",
            "Ljava/lang/Object;",
            ")",
            "Lio/reactivex/Observable<",
            "Lcn/leancloud/query/LCCloudQueryResult;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x0

    .line 95
    invoke-static {v0, p0, p1, p2}, Lcn/leancloud/LCCloudQuery;->executeInBackground(Lcn/leancloud/LCUser;Ljava/lang/String;Ljava/lang/Class;[Ljava/lang/Object;)Lio/reactivex/Observable;

    move-result-object p0

    return-object p0
.end method

.method public static varargs executeInBackground(Ljava/lang/String;[Ljava/lang/Object;)Lio/reactivex/Observable;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/Object;",
            ")",
            "Lio/reactivex/Observable<",
            "Lcn/leancloud/query/LCCloudQueryResult;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x0

    .line 45
    invoke-static {v0, p0, p1}, Lcn/leancloud/LCCloudQuery;->executeInBackground(Lcn/leancloud/LCUser;Ljava/lang/String;[Ljava/lang/Object;)Lio/reactivex/Observable;

    move-result-object p0

    return-object p0
.end method

###### Class cn.leancloud.LCCloudQuery.AnonymousClass1 (cn.leancloud.LCCloudQuery$1)
.class final Lcn/leancloud/LCCloudQuery$1;
.super Ljava/lang/Object;
.source "LCCloudQuery.java"

# interfaces
.implements Lio/reactivex/functions/Function;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/leancloud/LCCloudQuery;->executeInBackground(Lcn/leancloud/LCUser;Ljava/lang/String;Ljava/lang/Class;[Ljava/lang/Object;)Lio/reactivex/Observable;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lio/reactivex/functions/Function<",
        "Lcn/leancloud/query/LCQueryResult;",
        "Lcn/leancloud/query/LCCloudQueryResult;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 129
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public apply(Lcn/leancloud/query/LCQueryResult;)Lcn/leancloud/query/LCCloudQueryResult;
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 131
    new-instance v0, Lcn/leancloud/query/LCCloudQueryResult;

    invoke-direct {v0}, Lcn/leancloud/query/LCCloudQueryResult;-><init>()V

    .line 132
    new-instance v1, Ljava/util/ArrayList;

    invoke-virtual {p1}, Lcn/leancloud/query/LCQueryResult;->getCount()I

    move-result v2

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    .line 133
    invoke-virtual {p1}, Lcn/leancloud/query/LCQueryResult;->getResults()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_16
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2e

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcn/leancloud/LCObject;

    .line 134
    invoke-virtual {p1}, Lcn/leancloud/query/LCQueryResult;->getClassName()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lcn/leancloud/Transformer;->transform(Lcn/leancloud/LCObject;Ljava/lang/String;)Lcn/leancloud/LCObject;

    move-result-object v3

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_16

    .line 136
    :cond_2e
    invoke-virtual {v0, v1}, Lcn/leancloud/query/LCCloudQueryResult;->setResults(Ljava/util/List;)V

    .line 137
    invoke-virtual {p1}, Lcn/leancloud/query/LCQueryResult;->getCount()I

    move-result p1

    invoke-virtual {v0, p1}, Lcn/leancloud/query/LCCloudQueryResult;->setCount(I)V

    return-object v0
.end method

.method public bridge synthetic apply(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 129
    check-cast p1, Lcn/leancloud/query/LCQueryResult;

    invoke-virtual {p0, p1}, Lcn/leancloud/LCCloudQuery$1;->apply(Lcn/leancloud/query/LCQueryResult;)Lcn/leancloud/query/LCCloudQueryResult;

    move-result-object p1

    return-object p1
.end method
