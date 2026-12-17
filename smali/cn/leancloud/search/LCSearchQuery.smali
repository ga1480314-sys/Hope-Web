###### Class cn.leancloud.search.LCSearchQuery (cn.leancloud.search.LCSearchQuery)
.class public Lcn/leancloud/search/LCSearchQuery;
.super Ljava/lang/Object;
.source "LCSearchQuery.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Lcn/leancloud/LCObject;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# static fields
.field public static final AVSEARCH_APP_URL:Ljava/lang/String; = "app_url_avoscloud_"

.field public static final AVSEARCH_DEEP_LINK:Ljava/lang/String; = "deep_link_avoscloud_"

.field public static final AVSEARCH_HIGHTLIGHT:Ljava/lang/String; = "highlight_avoscloud_"

.field public static final DATA_EXTRA_SEARCH_KEY:Ljava/lang/String; = "com.avos.avoscloud.search.key"

.field private static final LOGGER:Lcn/leancloud/LCLogger;

.field private static final URL:Ljava/lang/String; = "search/select"


# instance fields
.field private className:Ljava/lang/String;

.field clazz:Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "TT;>;"
        }
    .end annotation
.end field

.field private fields:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private hightlights:Ljava/lang/String;

.field private hits:I

.field private include:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private limit:I

.field private order:Ljava/lang/String;

.field private queryString:Ljava/lang/String;

.field private sid:Ljava/lang/String;

.field private skip:I

.field private sortBuilder:Lcn/leancloud/search/LCSearchSortBuilder;

.field private titleAttribute:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 16
    const-class v0, Lcn/leancloud/search/LCSearchQuery;

    invoke-static {v0}, Lcn/leancloud/utils/LogUtil;->getLogger(Ljava/lang/Class;)Lcn/leancloud/LCLogger;

    move-result-object v0

    sput-object v0, Lcn/leancloud/search/LCSearchQuery;->LOGGER:Lcn/leancloud/LCLogger;

    return-void
.end method

.method public constructor <init>()V
    .registers 2

    const/4 v0, 0x0

    .line 57
    invoke-direct {p0, v0}, Lcn/leancloud/search/LCSearchQuery;-><init>(Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .registers 3

    const/4 v0, 0x0

    .line 61
    invoke-direct {p0, p1, v0}, Lcn/leancloud/search/LCSearchQuery;-><init>(Ljava/lang/String;Ljava/lang/Class;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/Class;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/Class<",
            "TT;>;)V"
        }
    .end annotation

    .line 64
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x64

    .line 24
    iput v0, p0, Lcn/leancloud/search/LCSearchQuery;->limit:I

    const/4 v0, 0x0

    .line 25
    iput v0, p0, Lcn/leancloud/search/LCSearchQuery;->skip:I

    const/4 v0, 0x0

    .line 26
    iput-object v0, p0, Lcn/leancloud/search/LCSearchQuery;->hightlights:Ljava/lang/String;

    .line 65
    iput-object p1, p0, Lcn/leancloud/search/LCSearchQuery;->queryString:Ljava/lang/String;

    .line 66
    iput-object p2, p0, Lcn/leancloud/search/LCSearchQuery;->clazz:Ljava/lang/Class;

    .line 67
    new-instance p1, Ljava/util/LinkedList;

    invoke-direct {p1}, Ljava/util/LinkedList;-><init>()V

    iput-object p1, p0, Lcn/leancloud/search/LCSearchQuery;->include:Ljava/util/List;

    if-nez p2, :cond_23

    .line 69
    const-class p1, Lcn/leancloud/LCObject;

    invoke-static {p1}, Lcn/leancloud/Transformer;->getSubClassName(Ljava/lang/Class;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcn/leancloud/search/LCSearchQuery;->className:Ljava/lang/String;

    goto :goto_29

    .line 71
    :cond_23
    invoke-static {p2}, Lcn/leancloud/Transformer;->getSubClassName(Ljava/lang/Class;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcn/leancloud/search/LCSearchQuery;->className:Ljava/lang/String;

    :goto_29
    return-void
.end method

.method static synthetic access$000(Lcn/leancloud/search/LCSearchQuery;Lcn/leancloud/search/LCSearchResponse;)Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 15
    invoke-direct {p0, p1}, Lcn/leancloud/search/LCSearchQuery;->processContent(Lcn/leancloud/search/LCSearchResponse;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method private getParameters(Ljava/lang/String;)Ljava/util/Map;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 299
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    const-string v1, "q"

    .line 300
    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 301
    iget-object p1, p0, Lcn/leancloud/search/LCSearchQuery;->sid:Ljava/lang/String;

    invoke-static {p1}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_19

    const-string p1, "sid"

    .line 302
    iget-object v1, p0, Lcn/leancloud/search/LCSearchQuery;->sid:Ljava/lang/String;

    invoke-interface {v0, p1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 304
    :cond_19
    iget-object p1, p0, Lcn/leancloud/search/LCSearchQuery;->hightlights:Ljava/lang/String;

    invoke-static {p1}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result p1

    const-string v1, "highlights"

    if-nez p1, :cond_29

    .line 305
    iget-object p1, p0, Lcn/leancloud/search/LCSearchQuery;->hightlights:Ljava/lang/String;

    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_2e

    :cond_29
    const-string p1, "*"

    .line 307
    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 309
    :goto_2e
    iget-object p1, p0, Lcn/leancloud/search/LCSearchQuery;->fields:Ljava/util/List;

    const-string v1, ","

    if-eqz p1, :cond_45

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    if-lez p1, :cond_45

    .line 310
    iget-object p1, p0, Lcn/leancloud/search/LCSearchQuery;->fields:Ljava/util/List;

    invoke-static {v1, p1}, Lcn/leancloud/utils/StringUtil;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object p1

    const-string v2, "fields"

    invoke-interface {v0, v2, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 312
    :cond_45
    iget p1, p0, Lcn/leancloud/search/LCSearchQuery;->limit:I

    if-lez p1, :cond_52

    const-string v2, "limit"

    .line 313
    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, v2, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 315
    :cond_52
    iget p1, p0, Lcn/leancloud/search/LCSearchQuery;->skip:I

    if-lez p1, :cond_5f

    const-string v2, "skip"

    .line 316
    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, v2, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 318
    :cond_5f
    iget-object p1, p0, Lcn/leancloud/search/LCSearchQuery;->order:Ljava/lang/String;

    invoke-static {p1}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_6e

    const-string p1, "order"

    .line 319
    iget-object v2, p0, Lcn/leancloud/search/LCSearchQuery;->order:Ljava/lang/String;

    invoke-interface {v0, p1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 321
    :cond_6e
    iget-object p1, p0, Lcn/leancloud/search/LCSearchQuery;->sortBuilder:Lcn/leancloud/search/LCSearchSortBuilder;

    if-eqz p1, :cond_80

    .line 322
    invoke-virtual {p1}, Lcn/leancloud/search/LCSearchSortBuilder;->getSortFields()Ljava/util/List;

    move-result-object p1

    invoke-static {p1}, Lcn/leancloud/utils/LCUtils;->jsonStringFromObjectWithNull(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    const-string/jumbo v2, "sort"

    invoke-interface {v0, v2, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 324
    :cond_80
    iget-object p1, p0, Lcn/leancloud/search/LCSearchQuery;->include:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_93

    .line 325
    iget-object p1, p0, Lcn/leancloud/search/LCSearchQuery;->include:Ljava/util/List;

    invoke-static {v1, p1}, Lcn/leancloud/utils/StringUtil;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object p1

    const-string v1, "include"

    .line 326
    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 328
    :cond_93
    iget-object p1, p0, Lcn/leancloud/search/LCSearchQuery;->className:Ljava/lang/String;

    invoke-static {p1}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_a2

    const-string p1, "clazz"

    .line 329
    iget-object v1, p0, Lcn/leancloud/search/LCSearchQuery;->className:Ljava/lang/String;

    invoke-interface {v0, p1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_a2
    return-object v0
.end method

.method private processContent(Lcn/leancloud/search/LCSearchResponse;)Ljava/util/List;
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcn/leancloud/search/LCSearchResponse;",
            ")",
            "Ljava/util/List<",
            "TT;>;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    if-nez p1, :cond_7

    .line 364
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object p1

    return-object p1

    .line 366
    :cond_7
    iget-object v0, p1, Lcn/leancloud/search/LCSearchResponse;->sid:Ljava/lang/String;

    iput-object v0, p0, Lcn/leancloud/search/LCSearchQuery;->sid:Ljava/lang/String;

    .line 367
    iget v0, p1, Lcn/leancloud/search/LCSearchResponse;->hits:I

    iput v0, p0, Lcn/leancloud/search/LCSearchQuery;->hits:I

    .line 368
    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    .line 369
    iget-object p1, p1, Lcn/leancloud/search/LCSearchResponse;->results:[Ljava/util/Map;

    array-length v1, p1

    const/4 v2, 0x0

    :goto_18
    if-ge v2, v1, :cond_8c

    aget-object v3, p1, v2

    if-eqz v3, :cond_89

    .line 370
    invoke-interface {v3}, Ljava/util/Map;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_89

    .line 372
    iget-object v4, p0, Lcn/leancloud/search/LCSearchQuery;->clazz:Ljava/lang/Class;

    if-nez v4, :cond_41

    .line 373
    new-instance v4, Lcn/leancloud/LCObject;

    iget-object v5, p0, Lcn/leancloud/search/LCSearchQuery;->className:Ljava/lang/String;

    invoke-static {v5}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_3b

    const-string v5, "className"

    invoke-interface {v3, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    goto :goto_3d

    :cond_3b
    iget-object v5, p0, Lcn/leancloud/search/LCSearchQuery;->className:Ljava/lang/String;

    :goto_3d
    invoke-direct {v4, v5}, Lcn/leancloud/LCObject;-><init>(Ljava/lang/String;)V

    goto :goto_47

    .line 375
    :cond_41
    invoke-virtual {v4}, Ljava/lang/Class;->newInstance()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcn/leancloud/LCObject;

    :goto_47
    const-string v5, "_highlight"

    .line 377
    invoke-interface {v3, v5}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_5b

    const-string v6, "highlight_avoscloud_"

    .line 378
    invoke-interface {v3, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    invoke-interface {v3, v6, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 379
    invoke-interface {v3, v5}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_5b
    const-string v5, "_app_url"

    .line 381
    invoke-interface {v3, v5}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_6f

    const-string v6, "app_url_avoscloud_"

    .line 382
    invoke-interface {v3, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    invoke-interface {v3, v6, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 383
    invoke-interface {v3, v5}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_6f
    const-string v5, "_deeplink"

    .line 385
    invoke-interface {v3, v5}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_83

    const-string v6, "deep_link_avoscloud_"

    .line 386
    invoke-interface {v3, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    invoke-interface {v3, v6, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 387
    invoke-interface {v3, v5}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 389
    :cond_83
    invoke-virtual {v4, v3}, Lcn/leancloud/LCObject;->resetServerData(Ljava/util/Map;)V

    .line 390
    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_89
    add-int/lit8 v2, v2, 0x1

    goto :goto_18

    :cond_8c
    return-object v0
.end method


# virtual methods
.method public addAscendingOrder(Ljava/lang/String;)Lcn/leancloud/search/LCSearchQuery;
    .registers 5

    .line 134
    iget-object v0, p0, Lcn/leancloud/search/LCSearchQuery;->order:Ljava/lang/String;

    invoke-static {v0}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_d

    .line 135
    invoke-virtual {p0, p1}, Lcn/leancloud/search/LCSearchQuery;->orderByAscending(Ljava/lang/String;)Lcn/leancloud/search/LCSearchQuery;

    move-result-object p1

    return-object p1

    :cond_d
    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    .line 138
    iget-object v2, p0, Lcn/leancloud/search/LCSearchQuery;->order:Ljava/lang/String;

    aput-object v2, v0, v1

    const/4 v1, 0x1

    aput-object p1, v0, v1

    const-string p1, "%s,%s"

    invoke-static {p1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcn/leancloud/search/LCSearchQuery;->order:Ljava/lang/String;

    return-object p0
.end method

.method public addDescendingOrder(Ljava/lang/String;)Lcn/leancloud/search/LCSearchQuery;
    .registers 5

    .line 150
    iget-object v0, p0, Lcn/leancloud/search/LCSearchQuery;->order:Ljava/lang/String;

    invoke-static {v0}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_d

    .line 151
    invoke-virtual {p0, p1}, Lcn/leancloud/search/LCSearchQuery;->orderByDescending(Ljava/lang/String;)Lcn/leancloud/search/LCSearchQuery;

    move-result-object p1

    return-object p1

    :cond_d
    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    .line 154
    iget-object v2, p0, Lcn/leancloud/search/LCSearchQuery;->order:Ljava/lang/String;

    aput-object v2, v0, v1

    const/4 v1, 0x1

    aput-object p1, v0, v1

    const-string p1, "%s,-%s"

    invoke-static {p1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcn/leancloud/search/LCSearchQuery;->order:Ljava/lang/String;

    return-object p0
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

    .line 339
    invoke-virtual {p0, v0}, Lcn/leancloud/search/LCSearchQuery;->findInBackground(Lcn/leancloud/LCUser;)Lio/reactivex/Observable;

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

    .line 350
    iget-object v0, p0, Lcn/leancloud/search/LCSearchQuery;->queryString:Ljava/lang/String;

    invoke-direct {p0, v0}, Lcn/leancloud/search/LCSearchQuery;->getParameters(Ljava/lang/String;)Ljava/util/Map;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lcn/leancloud/search/LCSearchQuery;->getSearchResult(Lcn/leancloud/LCUser;Ljava/util/Map;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1
.end method

.method public getClassName()Ljava/lang/String;
    .registers 2

    .line 81
    iget-object v0, p0, Lcn/leancloud/search/LCSearchQuery;->className:Ljava/lang/String;

    return-object v0
.end method

.method public getFields()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 230
    iget-object v0, p0, Lcn/leancloud/search/LCSearchQuery;->fields:Ljava/util/List;

    return-object v0
.end method

.method public getHightLights()Ljava/lang/String;
    .registers 2

    .line 222
    iget-object v0, p0, Lcn/leancloud/search/LCSearchQuery;->hightlights:Ljava/lang/String;

    return-object v0
.end method

.method public getHits()I
    .registers 2

    .line 291
    iget v0, p0, Lcn/leancloud/search/LCSearchQuery;->hits:I

    return v0
.end method

.method public getLimit()I
    .registers 2

    .line 183
    iget v0, p0, Lcn/leancloud/search/LCSearchQuery;->limit:I

    return v0
.end method

.method public getQueryString()Ljava/lang/String;
    .registers 2

    .line 287
    iget-object v0, p0, Lcn/leancloud/search/LCSearchQuery;->queryString:Ljava/lang/String;

    return-object v0
.end method

.method protected getSearchResult(Lcn/leancloud/LCUser;Ljava/util/Map;)Lio/reactivex/Observable;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcn/leancloud/LCUser;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)",
            "Lio/reactivex/Observable<",
            "Ljava/util/List<",
            "TT;>;>;"
        }
    .end annotation

    .line 354
    invoke-static {}, Lcn/leancloud/core/PaasClient;->getStorageClient()Lcn/leancloud/core/StorageClient;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lcn/leancloud/core/StorageClient;->search(Lcn/leancloud/LCUser;Ljava/util/Map;)Lio/reactivex/Observable;

    move-result-object p1

    new-instance p2, Lcn/leancloud/search/LCSearchQuery$1;

    invoke-direct {p2, p0}, Lcn/leancloud/search/LCSearchQuery$1;-><init>(Lcn/leancloud/search/LCSearchQuery;)V

    invoke-virtual {p1, p2}, Lio/reactivex/Observable;->map(Lio/reactivex/functions/Function;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1
.end method

.method public getSid()Ljava/lang/String;
    .registers 2

    .line 249
    iget-object v0, p0, Lcn/leancloud/search/LCSearchQuery;->sid:Ljava/lang/String;

    return-object v0
.end method

.method public getSkip()I
    .registers 2

    .line 192
    iget v0, p0, Lcn/leancloud/search/LCSearchQuery;->skip:I

    return v0
.end method

.method public getSortBuilder()Lcn/leancloud/search/LCSearchSortBuilder;
    .registers 2

    .line 44
    iget-object v0, p0, Lcn/leancloud/search/LCSearchQuery;->sortBuilder:Lcn/leancloud/search/LCSearchSortBuilder;

    return-object v0
.end method

.method public getTitleAttribute()Ljava/lang/String;
    .registers 2

    .line 267
    iget-object v0, p0, Lcn/leancloud/search/LCSearchQuery;->titleAttribute:Ljava/lang/String;

    return-object v0
.end method

.method public include(Ljava/lang/String;)V
    .registers 3

    .line 295
    iget-object v0, p0, Lcn/leancloud/search/LCSearchQuery;->include:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public order(Ljava/lang/String;)Lcn/leancloud/search/LCSearchQuery;
    .registers 2

    .line 92
    iput-object p1, p0, Lcn/leancloud/search/LCSearchQuery;->order:Ljava/lang/String;

    return-object p0
.end method

.method public orderByAscending(Ljava/lang/String;)Lcn/leancloud/search/LCSearchQuery;
    .registers 6

    .line 103
    iget-object v0, p0, Lcn/leancloud/search/LCSearchQuery;->order:Ljava/lang/String;

    invoke-static {v0}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_17

    new-array v0, v1, [Ljava/lang/Object;

    aput-object p1, v0, v2

    const-string p1, "%s"

    .line 104
    invoke-static {p1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcn/leancloud/search/LCSearchQuery;->order:Ljava/lang/String;

    goto :goto_28

    :cond_17
    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/Object;

    .line 106
    iget-object v3, p0, Lcn/leancloud/search/LCSearchQuery;->order:Ljava/lang/String;

    aput-object v3, v0, v2

    aput-object p1, v0, v1

    const-string p1, "%s,%s"

    invoke-static {p1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcn/leancloud/search/LCSearchQuery;->order:Ljava/lang/String;

    :goto_28
    return-object p0
.end method

.method public orderByDescending(Ljava/lang/String;)Lcn/leancloud/search/LCSearchQuery;
    .registers 6

    .line 118
    iget-object v0, p0, Lcn/leancloud/search/LCSearchQuery;->order:Ljava/lang/String;

    invoke-static {v0}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_17

    new-array v0, v1, [Ljava/lang/Object;

    aput-object p1, v0, v2

    const-string p1, "-%s"

    .line 119
    invoke-static {p1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcn/leancloud/search/LCSearchQuery;->order:Ljava/lang/String;

    goto :goto_28

    :cond_17
    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/Object;

    .line 121
    iget-object v3, p0, Lcn/leancloud/search/LCSearchQuery;->order:Ljava/lang/String;

    aput-object v3, v0, v2

    aput-object p1, v0, v1

    const-string p1, "%s,-%s"

    invoke-static {p1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcn/leancloud/search/LCSearchQuery;->order:Ljava/lang/String;

    :goto_28
    return-object p0
.end method

.method public setClassName(Ljava/lang/String;)V
    .registers 2

    .line 165
    iput-object p1, p0, Lcn/leancloud/search/LCSearchQuery;->className:Ljava/lang/String;

    return-void
.end method

.method public setFields(Ljava/util/List;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 226
    iput-object p1, p0, Lcn/leancloud/search/LCSearchQuery;->fields:Ljava/util/List;

    return-void
.end method

.method public setHightLights(Ljava/lang/String;)V
    .registers 2

    .line 212
    iput-object p1, p0, Lcn/leancloud/search/LCSearchQuery;->hightlights:Ljava/lang/String;

    return-void
.end method

.method public setLimit(I)V
    .registers 2

    .line 174
    iput p1, p0, Lcn/leancloud/search/LCSearchQuery;->limit:I

    return-void
.end method

.method public setQueryString(Ljava/lang/String;)V
    .registers 3

    .line 278
    iget-object v0, p0, Lcn/leancloud/search/LCSearchQuery;->queryString:Ljava/lang/String;

    if-nez v0, :cond_6

    if-eqz p1, :cond_11

    :cond_6
    if-eqz v0, :cond_e

    .line 279
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_11

    :cond_e
    const/4 v0, 0x0

    .line 280
    iput-object v0, p0, Lcn/leancloud/search/LCSearchQuery;->sid:Ljava/lang/String;

    .line 282
    :cond_11
    iput-object p1, p0, Lcn/leancloud/search/LCSearchQuery;->queryString:Ljava/lang/String;

    return-void
.end method

.method public setSid(Ljava/lang/String;)V
    .registers 2

    .line 240
    iput-object p1, p0, Lcn/leancloud/search/LCSearchQuery;->sid:Ljava/lang/String;

    return-void
.end method

.method public setSkip(I)V
    .registers 2

    .line 201
    iput p1, p0, Lcn/leancloud/search/LCSearchQuery;->skip:I

    return-void
.end method

.method public setSortBuilder(Lcn/leancloud/search/LCSearchSortBuilder;)V
    .registers 2

    .line 53
    iput-object p1, p0, Lcn/leancloud/search/LCSearchQuery;->sortBuilder:Lcn/leancloud/search/LCSearchSortBuilder;

    return-void
.end method

.method public setTitleAttribute(Ljava/lang/String;)V
    .registers 2

    .line 258
    iput-object p1, p0, Lcn/leancloud/search/LCSearchQuery;->titleAttribute:Ljava/lang/String;

    return-void
.end method

###### Class cn.leancloud.search.LCSearchQuery.AnonymousClass1 (cn.leancloud.search.LCSearchQuery$1)
.class Lcn/leancloud/search/LCSearchQuery$1;
.super Ljava/lang/Object;
.source "LCSearchQuery.java"

# interfaces
.implements Lio/reactivex/functions/Function;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/leancloud/search/LCSearchQuery;->getSearchResult(Lcn/leancloud/LCUser;Ljava/util/Map;)Lio/reactivex/Observable;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lio/reactivex/functions/Function<",
        "Lcn/leancloud/search/LCSearchResponse;",
        "Ljava/util/List<",
        "TT;>;>;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcn/leancloud/search/LCSearchQuery;


# direct methods
.method constructor <init>(Lcn/leancloud/search/LCSearchQuery;)V
    .registers 2

    .line 354
    iput-object p1, p0, Lcn/leancloud/search/LCSearchQuery$1;->this$0:Lcn/leancloud/search/LCSearchQuery;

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

    .line 354
    check-cast p1, Lcn/leancloud/search/LCSearchResponse;

    invoke-virtual {p0, p1}, Lcn/leancloud/search/LCSearchQuery$1;->apply(Lcn/leancloud/search/LCSearchResponse;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public apply(Lcn/leancloud/search/LCSearchResponse;)Ljava/util/List;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcn/leancloud/search/LCSearchResponse;",
            ")",
            "Ljava/util/List<",
            "TT;>;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 357
    iget-object v0, p0, Lcn/leancloud/search/LCSearchQuery$1;->this$0:Lcn/leancloud/search/LCSearchQuery;

    invoke-static {v0, p1}, Lcn/leancloud/search/LCSearchQuery;->access$000(Lcn/leancloud/search/LCSearchQuery;Lcn/leancloud/search/LCSearchResponse;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method
