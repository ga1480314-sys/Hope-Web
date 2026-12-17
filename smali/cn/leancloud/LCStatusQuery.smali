###### Class cn.leancloud.LCStatusQuery (cn.leancloud.LCStatusQuery)
.class public Lcn/leancloud/LCStatusQuery;
.super Lcn/leancloud/LCQuery;
.source "LCStatusQuery.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcn/leancloud/LCStatusQuery$PaginationDirection;,
        Lcn/leancloud/LCStatusQuery$SourceType;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcn/leancloud/LCQuery<",
        "Lcn/leancloud/LCStatus;",
        ">;"
    }
.end annotation


# instance fields
.field private inboxType:Ljava/lang/String;

.field private iterator:Lcn/leancloud/StatusIterator;

.field private owner:Lcn/leancloud/LCUser;

.field private source:Lcn/leancloud/LCUser;

.field private sourceType:Lcn/leancloud/LCStatusQuery$SourceType;


# direct methods
.method protected constructor <init>(Lcn/leancloud/LCStatusQuery$SourceType;)V
    .registers 4

    const-string v0, "_Status"

    .line 40
    const-class v1, Lcn/leancloud/LCStatus;

    invoke-direct {p0, v0, v1}, Lcn/leancloud/LCQuery;-><init>(Ljava/lang/String;Ljava/lang/Class;)V

    const/4 v0, 0x0

    .line 32
    iput-object v0, p0, Lcn/leancloud/LCStatusQuery;->source:Lcn/leancloud/LCUser;

    .line 33
    iput-object v0, p0, Lcn/leancloud/LCStatusQuery;->owner:Lcn/leancloud/LCUser;

    .line 34
    iput-object v0, p0, Lcn/leancloud/LCStatusQuery;->inboxType:Ljava/lang/String;

    .line 41
    iput-object p1, p0, Lcn/leancloud/LCStatusQuery;->sourceType:Lcn/leancloud/LCStatusQuery$SourceType;

    .line 42
    new-instance v0, Lcn/leancloud/StatusIterator;

    invoke-direct {v0, p1}, Lcn/leancloud/StatusIterator;-><init>(Lcn/leancloud/LCStatusQuery$SourceType;)V

    iput-object v0, p0, Lcn/leancloud/LCStatusQuery;->iterator:Lcn/leancloud/StatusIterator;

    return-void
.end method

.method static synthetic access$000(Lcn/leancloud/LCStatusQuery;)Lcn/leancloud/StatusIterator;
    .registers 1

    .line 14
    iget-object p0, p0, Lcn/leancloud/LCStatusQuery;->iterator:Lcn/leancloud/StatusIterator;

    return-object p0
.end method

.method private assembleParameters(Z)Ljava/util/Map;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z)",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 127
    sget-object v0, Lcn/leancloud/LCStatusQuery$SourceType;->OWNED:Lcn/leancloud/LCStatusQuery$SourceType;

    iget-object v1, p0, Lcn/leancloud/LCStatusQuery;->sourceType:Lcn/leancloud/LCStatusQuery$SourceType;

    const-string/jumbo v2, "source"

    const-string v3, "inboxType"

    if-ne v0, v1, :cond_3b

    .line 129
    iget-object v0, p0, Lcn/leancloud/LCStatusQuery;->inboxType:Ljava/lang/String;

    invoke-static {v0}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_18

    .line 130
    iget-object v0, p0, Lcn/leancloud/LCStatusQuery;->inboxType:Ljava/lang/String;

    invoke-virtual {p0, v3, v0}, Lcn/leancloud/LCStatusQuery;->whereEqualTo(Ljava/lang/String;Ljava/lang/Object;)Lcn/leancloud/LCQuery;

    .line 132
    :cond_18
    iget-object v0, p0, Lcn/leancloud/LCStatusQuery;->source:Lcn/leancloud/LCUser;

    if-eqz v0, :cond_1f

    .line 133
    invoke-virtual {p0, v2, v0}, Lcn/leancloud/LCStatusQuery;->whereEqualTo(Ljava/lang/String;Ljava/lang/Object;)Lcn/leancloud/LCQuery;

    :cond_1f
    if-eqz p1, :cond_27

    .line 136
    iget-object v0, p0, Lcn/leancloud/LCStatusQuery;->iterator:Lcn/leancloud/StatusIterator;

    invoke-virtual {v0, p0}, Lcn/leancloud/StatusIterator;->fillConditions(Lcn/leancloud/LCQuery;)V

    goto :goto_50

    .line 138
    :cond_27
    sget-object v0, Lcn/leancloud/LCStatusQuery$PaginationDirection;->NEW_TO_OLD:Lcn/leancloud/LCStatusQuery$PaginationDirection;

    iget-object v1, p0, Lcn/leancloud/LCStatusQuery;->iterator:Lcn/leancloud/StatusIterator;

    invoke-virtual {v1}, Lcn/leancloud/StatusIterator;->getDirection()Lcn/leancloud/LCStatusQuery$PaginationDirection;

    move-result-object v1

    const-string v4, "createdAt"

    if-ne v0, v1, :cond_37

    .line 139
    invoke-virtual {p0, v4}, Lcn/leancloud/LCStatusQuery;->addDescendingOrder(Ljava/lang/String;)Lcn/leancloud/LCQuery;

    goto :goto_50

    .line 141
    :cond_37
    invoke-virtual {p0, v4}, Lcn/leancloud/LCStatusQuery;->addAscendingOrder(Ljava/lang/String;)Lcn/leancloud/LCQuery;

    goto :goto_50

    :cond_3b
    if-nez p1, :cond_50

    .line 145
    sget-object v0, Lcn/leancloud/LCStatusQuery$PaginationDirection;->NEW_TO_OLD:Lcn/leancloud/LCStatusQuery$PaginationDirection;

    iget-object v1, p0, Lcn/leancloud/LCStatusQuery;->iterator:Lcn/leancloud/StatusIterator;

    invoke-virtual {v1}, Lcn/leancloud/StatusIterator;->getDirection()Lcn/leancloud/LCStatusQuery$PaginationDirection;

    move-result-object v1

    const-string v4, "messageId"

    if-ne v0, v1, :cond_4d

    .line 146
    invoke-virtual {p0, v4}, Lcn/leancloud/LCStatusQuery;->addDescendingOrder(Ljava/lang/String;)Lcn/leancloud/LCQuery;

    goto :goto_50

    .line 148
    :cond_4d
    invoke-virtual {p0, v4}, Lcn/leancloud/LCStatusQuery;->addAscendingOrder(Ljava/lang/String;)Lcn/leancloud/LCQuery;

    .line 152
    :cond_50
    :goto_50
    invoke-super {p0}, Lcn/leancloud/LCQuery;->assembleParameters()Ljava/util/Map;

    move-result-object v0

    .line 153
    iget-object v1, p0, Lcn/leancloud/LCStatusQuery;->owner:Lcn/leancloud/LCUser;

    const/4 v4, 0x0

    if-eqz v1, :cond_81

    if-eqz p1, :cond_60

    .line 155
    iget-object p1, p0, Lcn/leancloud/LCStatusQuery;->iterator:Lcn/leancloud/StatusIterator;

    invoke-virtual {p1, v0}, Lcn/leancloud/StatusIterator;->fillConditions(Ljava/util/Map;)V

    .line 157
    :cond_60
    iget-object p1, p0, Lcn/leancloud/LCStatusQuery;->inboxType:Ljava/lang/String;

    invoke-static {p1}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_6d

    .line 160
    iget-object p1, p0, Lcn/leancloud/LCStatusQuery;->inboxType:Ljava/lang/String;

    invoke-interface {v0, v3, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 162
    :cond_6d
    iget-object p1, p0, Lcn/leancloud/LCStatusQuery;->owner:Lcn/leancloud/LCUser;

    invoke-static {p1, v4}, Lcn/leancloud/ops/Utils;->mapFromAVObject(Lcn/leancloud/LCObject;Z)Ljava/util/Map;

    move-result-object p1

    invoke-static {p1}, Lcn/leancloud/json/JSONObject$Builder;->create(Ljava/util/Map;)Lcn/leancloud/json/JSONObject;

    move-result-object p1

    invoke-virtual {p1}, Lcn/leancloud/json/JSONObject;->toJSONString()Ljava/lang/String;

    move-result-object p1

    const-string v1, "owner"

    .line 163
    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_9a

    .line 164
    :cond_81
    sget-object p1, Lcn/leancloud/LCStatusQuery$SourceType;->OWNED:Lcn/leancloud/LCStatusQuery$SourceType;

    iget-object v1, p0, Lcn/leancloud/LCStatusQuery;->sourceType:Lcn/leancloud/LCStatusQuery$SourceType;

    if-eq p1, v1, :cond_9a

    iget-object p1, p0, Lcn/leancloud/LCStatusQuery;->source:Lcn/leancloud/LCUser;

    if-eqz p1, :cond_9a

    .line 165
    invoke-static {p1, v4}, Lcn/leancloud/ops/Utils;->mapFromAVObject(Lcn/leancloud/LCObject;Z)Ljava/util/Map;

    move-result-object p1

    invoke-static {p1}, Lcn/leancloud/json/JSONObject$Builder;->create(Ljava/util/Map;)Lcn/leancloud/json/JSONObject;

    move-result-object p1

    invoke-virtual {p1}, Lcn/leancloud/json/JSONObject;->toJSONString()Ljava/lang/String;

    move-result-object p1

    .line 166
    invoke-interface {v0, v2, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 168
    :cond_9a
    :goto_9a
    invoke-virtual {p0}, Lcn/leancloud/LCStatusQuery;->getPageSize()I

    move-result p1

    if-lez p1, :cond_ad

    .line 169
    invoke-virtual {p0}, Lcn/leancloud/LCStatusQuery;->getPageSize()I

    move-result p1

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    const-string v1, "limit"

    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_ad
    return-object v0
.end method

.method private internalFindInBackground(Lcn/leancloud/LCUser;IZ)Lio/reactivex/Observable;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcn/leancloud/LCUser;",
            "IZ)",
            "Lio/reactivex/Observable<",
            "Ljava/util/List<",
            "Lcn/leancloud/LCStatus;",
            ">;>;"
        }
    .end annotation

    .line 184
    iget-object v0, p0, Lcn/leancloud/LCStatusQuery;->owner:Lcn/leancloud/LCUser;

    if-nez v0, :cond_14

    iget-object v1, p0, Lcn/leancloud/LCStatusQuery;->source:Lcn/leancloud/LCUser;

    if-nez v1, :cond_14

    const-string/jumbo p1, "source or owner is null, please initialize correctly."

    .line 185
    invoke-static {p1}, Lcn/leancloud/utils/ErrorUtils;->illegalArgument(Ljava/lang/String;)Lcn/leancloud/LCException;

    move-result-object p1

    invoke-static {p1}, Lio/reactivex/Observable;->error(Ljava/lang/Throwable;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1

    :cond_14
    if-eqz v0, :cond_25

    .line 187
    invoke-virtual {v0}, Lcn/leancloud/LCUser;->isAuthenticated()Z

    move-result v0

    if-nez v0, :cond_25

    .line 188
    invoke-static {}, Lcn/leancloud/utils/ErrorUtils;->sessionMissingException()Lcn/leancloud/LCException;

    move-result-object p1

    invoke-static {p1}, Lio/reactivex/Observable;->error(Ljava/lang/Throwable;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1

    :cond_25
    if-eqz p3, :cond_2d

    const/4 p3, 0x1

    .line 192
    invoke-direct {p0, p3}, Lcn/leancloud/LCStatusQuery;->assembleParameters(Z)Ljava/util/Map;

    move-result-object p3

    goto :goto_31

    .line 194
    :cond_2d
    invoke-virtual {p0}, Lcn/leancloud/LCStatusQuery;->assembleParameters()Ljava/util/Map;

    move-result-object p3

    :goto_31
    if-lez p2, :cond_3c

    const-string v0, "limit"

    .line 197
    invoke-static {p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p2

    invoke-interface {p3, v0, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 200
    :cond_3c
    iget-object p2, p0, Lcn/leancloud/LCStatusQuery;->owner:Lcn/leancloud/LCUser;

    if-eqz p2, :cond_52

    .line 201
    invoke-static {}, Lcn/leancloud/core/PaasClient;->getStorageClient()Lcn/leancloud/core/StorageClient;

    move-result-object p2

    invoke-virtual {p2, p1, p3}, Lcn/leancloud/core/StorageClient;->queryInbox(Lcn/leancloud/LCUser;Ljava/util/Map;)Lio/reactivex/Observable;

    move-result-object p1

    new-instance p2, Lcn/leancloud/LCStatusQuery$1;

    invoke-direct {p2, p0}, Lcn/leancloud/LCStatusQuery$1;-><init>(Lcn/leancloud/LCStatusQuery;)V

    invoke-virtual {p1, p2}, Lio/reactivex/Observable;->map(Lio/reactivex/functions/Function;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1

    .line 214
    :cond_52
    invoke-static {}, Lcn/leancloud/core/PaasClient;->getStorageClient()Lcn/leancloud/core/StorageClient;

    move-result-object p2

    invoke-virtual {p2, p1, p3}, Lcn/leancloud/core/StorageClient;->queryStatus(Lcn/leancloud/LCUser;Ljava/util/Map;)Lio/reactivex/Observable;

    move-result-object p1

    new-instance p2, Lcn/leancloud/LCStatusQuery$2;

    invoke-direct {p2, p0}, Lcn/leancloud/LCStatusQuery$2;-><init>(Lcn/leancloud/LCStatusQuery;)V

    invoke-virtual {p1, p2}, Lio/reactivex/Observable;->map(Lio/reactivex/functions/Function;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1
.end method


# virtual methods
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

    const/4 v0, 0x0

    .line 123
    invoke-direct {p0, v0}, Lcn/leancloud/LCStatusQuery;->assembleParameters(Z)Ljava/util/Map;

    move-result-object v0

    return-object v0
.end method

.method public countInBackground()Lio/reactivex/Observable;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lio/reactivex/Observable<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 243
    iget-object v0, p0, Lcn/leancloud/LCStatusQuery;->owner:Lcn/leancloud/LCUser;

    if-nez v0, :cond_14

    iget-object v1, p0, Lcn/leancloud/LCStatusQuery;->source:Lcn/leancloud/LCUser;

    if-nez v1, :cond_14

    const-string/jumbo v0, "source or owner is null, please initialize correctly."

    .line 244
    invoke-static {v0}, Lcn/leancloud/utils/ErrorUtils;->illegalArgument(Ljava/lang/String;)Lcn/leancloud/LCException;

    move-result-object v0

    invoke-static {v0}, Lio/reactivex/Observable;->error(Ljava/lang/Throwable;)Lio/reactivex/Observable;

    move-result-object v0

    return-object v0

    :cond_14
    if-eqz v0, :cond_21

    const-string v0, "countInBackground doesn\'t work for inbox query, please use unreadCountInBackground."

    .line 247
    invoke-static {v0}, Lcn/leancloud/utils/ErrorUtils;->invalidStateException(Ljava/lang/String;)Lcn/leancloud/LCException;

    move-result-object v0

    invoke-static {v0}, Lio/reactivex/Observable;->error(Ljava/lang/Throwable;)Lio/reactivex/Observable;

    move-result-object v0

    return-object v0

    .line 251
    :cond_21
    invoke-virtual {p0}, Lcn/leancloud/LCStatusQuery;->assembleParameters()Ljava/util/Map;

    move-result-object v0

    const-string v1, "count"

    const-string v2, "1"

    .line 252
    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "limit"

    const-string v2, "0"

    .line 253
    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 254
    invoke-static {}, Lcn/leancloud/core/PaasClient;->getStorageClient()Lcn/leancloud/core/StorageClient;

    move-result-object v1

    const/4 v2, 0x0

    const-string v3, "_Status"

    invoke-virtual {v1, v2, v3, v0}, Lcn/leancloud/core/StorageClient;->queryCount(Lcn/leancloud/LCUser;Ljava/lang/String;Ljava/util/Map;)Lio/reactivex/Observable;

    move-result-object v0

    return-object v0
.end method

.method protected findInBackground(I)Lio/reactivex/Observable;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Lio/reactivex/Observable<",
            "Ljava/util/List<",
            "Lcn/leancloud/LCStatus;",
            ">;>;"
        }
    .end annotation

    const/4 v0, 0x0

    .line 176
    invoke-virtual {p0, v0, p1}, Lcn/leancloud/LCStatusQuery;->findInBackground(Lcn/leancloud/LCUser;I)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1
.end method

.method protected findInBackground(Lcn/leancloud/LCUser;I)Lio/reactivex/Observable;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcn/leancloud/LCUser;",
            "I)",
            "Lio/reactivex/Observable<",
            "Ljava/util/List<",
            "Lcn/leancloud/LCStatus;",
            ">;>;"
        }
    .end annotation

    const/4 v0, 0x0

    .line 179
    invoke-direct {p0, p1, p2, v0}, Lcn/leancloud/LCStatusQuery;->internalFindInBackground(Lcn/leancloud/LCUser;IZ)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1
.end method

.method public getMaxId()J
    .registers 3

    .line 67
    iget-object v0, p0, Lcn/leancloud/LCStatusQuery;->iterator:Lcn/leancloud/StatusIterator;

    invoke-virtual {v0}, Lcn/leancloud/StatusIterator;->getMaxId()J

    move-result-wide v0

    return-wide v0
.end method

.method public getPageSize()I
    .registers 2

    .line 83
    iget-object v0, p0, Lcn/leancloud/LCStatusQuery;->iterator:Lcn/leancloud/StatusIterator;

    invoke-virtual {v0}, Lcn/leancloud/StatusIterator;->getPageSize()I

    move-result v0

    return v0
.end method

.method public getSinceId()J
    .registers 3

    .line 59
    iget-object v0, p0, Lcn/leancloud/LCStatusQuery;->iterator:Lcn/leancloud/StatusIterator;

    invoke-virtual {v0}, Lcn/leancloud/StatusIterator;->getSinceId()J

    move-result-wide v0

    return-wide v0
.end method

.method public nextInBackground()Lio/reactivex/Observable;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lio/reactivex/Observable<",
            "Ljava/util/List<",
            "Lcn/leancloud/LCStatus;",
            ">;>;"
        }
    .end annotation

    const/4 v0, 0x0

    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 234
    invoke-direct {p0, v2, v0, v1}, Lcn/leancloud/LCStatusQuery;->internalFindInBackground(Lcn/leancloud/LCUser;IZ)Lio/reactivex/Observable;

    move-result-object v0

    return-object v0
.end method

.method public setDirection(Lcn/leancloud/LCStatusQuery$PaginationDirection;)V
    .registers 3

    .line 99
    iget-object v0, p0, Lcn/leancloud/LCStatusQuery;->iterator:Lcn/leancloud/StatusIterator;

    invoke-virtual {v0, p1}, Lcn/leancloud/StatusIterator;->setDirection(Lcn/leancloud/LCStatusQuery$PaginationDirection;)V

    return-void
.end method

.method setInboxType(Ljava/lang/String;)V
    .registers 2

    .line 114
    iput-object p1, p0, Lcn/leancloud/LCStatusQuery;->inboxType:Ljava/lang/String;

    return-void
.end method

.method public setMaxId(J)V
    .registers 4

    .line 75
    iget-object v0, p0, Lcn/leancloud/LCStatusQuery;->iterator:Lcn/leancloud/StatusIterator;

    invoke-virtual {v0, p1, p2}, Lcn/leancloud/StatusIterator;->setMaxId(J)V

    return-void
.end method

.method setOwner(Lcn/leancloud/LCUser;)V
    .registers 3

    .line 107
    iput-object p1, p0, Lcn/leancloud/LCStatusQuery;->owner:Lcn/leancloud/LCUser;

    if-eqz p1, :cond_e

    .line 109
    invoke-virtual {p0}, Lcn/leancloud/LCStatusQuery;->getInclude()Ljava/util/List;

    move-result-object p1

    const-string/jumbo v0, "source"

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_e
    return-void
.end method

.method public setPageSize(I)V
    .registers 3

    .line 91
    iget-object v0, p0, Lcn/leancloud/LCStatusQuery;->iterator:Lcn/leancloud/StatusIterator;

    invoke-virtual {v0, p1}, Lcn/leancloud/StatusIterator;->setPageSize(I)V

    return-void
.end method

.method public setSinceId(J)V
    .registers 4

    .line 51
    iget-object v0, p0, Lcn/leancloud/LCStatusQuery;->iterator:Lcn/leancloud/StatusIterator;

    invoke-virtual {v0, p1, p2}, Lcn/leancloud/StatusIterator;->setSinceId(J)V

    return-void
.end method

.method setSource(Lcn/leancloud/LCUser;)V
    .registers 2

    .line 103
    iput-object p1, p0, Lcn/leancloud/LCStatusQuery;->source:Lcn/leancloud/LCUser;

    return-void
.end method

.method public unreadCountInBackground()Lio/reactivex/Observable;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lio/reactivex/Observable<",
            "Lcn/leancloud/json/JSONObject;",
            ">;"
        }
    .end annotation

    .line 263
    iget-object v0, p0, Lcn/leancloud/LCStatusQuery;->owner:Lcn/leancloud/LCUser;

    if-eqz v0, :cond_28

    invoke-virtual {v0}, Lcn/leancloud/LCUser;->isAuthenticated()Z

    move-result v0

    if-nez v0, :cond_b

    goto :goto_28

    .line 266
    :cond_b
    invoke-virtual {p0}, Lcn/leancloud/LCStatusQuery;->assembleParameters()Ljava/util/Map;

    move-result-object v0

    const-string v1, "count"

    const-string v2, "1"

    .line 267
    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "limit"

    const-string v2, "0"

    .line 268
    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 269
    invoke-static {}, Lcn/leancloud/core/PaasClient;->getStorageClient()Lcn/leancloud/core/StorageClient;

    move-result-object v1

    iget-object v2, p0, Lcn/leancloud/LCStatusQuery;->owner:Lcn/leancloud/LCUser;

    invoke-virtual {v1, v2, v0}, Lcn/leancloud/core/StorageClient;->getInboxCount(Lcn/leancloud/LCUser;Ljava/util/Map;)Lio/reactivex/Observable;

    move-result-object v0

    return-object v0

    .line 264
    :cond_28
    :goto_28
    invoke-static {}, Lcn/leancloud/utils/ErrorUtils;->sessionMissingException()Lcn/leancloud/LCException;

    move-result-object v0

    invoke-static {v0}, Lio/reactivex/Observable;->error(Ljava/lang/Throwable;)Lio/reactivex/Observable;

    move-result-object v0

    return-object v0
.end method

###### Class cn.leancloud.LCStatusQuery.AnonymousClass1 (cn.leancloud.LCStatusQuery$1)
.class Lcn/leancloud/LCStatusQuery$1;
.super Ljava/lang/Object;
.source "LCStatusQuery.java"

# interfaces
.implements Lio/reactivex/functions/Function;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/leancloud/LCStatusQuery;->internalFindInBackground(Lcn/leancloud/LCUser;IZ)Lio/reactivex/Observable;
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
        "Lcn/leancloud/LCStatus;",
        ">;",
        "Ljava/util/List<",
        "Lcn/leancloud/LCStatus;",
        ">;>;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcn/leancloud/LCStatusQuery;


# direct methods
.method constructor <init>(Lcn/leancloud/LCStatusQuery;)V
    .registers 2

    .line 201
    iput-object p1, p0, Lcn/leancloud/LCStatusQuery$1;->this$0:Lcn/leancloud/LCStatusQuery;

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

    .line 201
    check-cast p1, Ljava/util/List;

    invoke-virtual {p0, p1}, Lcn/leancloud/LCStatusQuery$1;->apply(Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public apply(Ljava/util/List;)Ljava/util/List;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcn/leancloud/LCStatus;",
            ">;)",
            "Ljava/util/List<",
            "Lcn/leancloud/LCStatus;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    if-eqz p1, :cond_24

    .line 204
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x1

    if-ge v0, v1, :cond_a

    goto :goto_24

    .line 207
    :cond_a
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_e
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_24

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcn/leancloud/LCStatus;

    .line 208
    iget-object v2, p0, Lcn/leancloud/LCStatusQuery$1;->this$0:Lcn/leancloud/LCStatusQuery;

    invoke-static {v2}, Lcn/leancloud/LCStatusQuery;->access$000(Lcn/leancloud/LCStatusQuery;)Lcn/leancloud/StatusIterator;

    move-result-object v2

    invoke-virtual {v2, v1}, Lcn/leancloud/StatusIterator;->encounter(Lcn/leancloud/LCStatus;)V

    goto :goto_e

    :cond_24
    :goto_24
    return-object p1
.end method

###### Class cn.leancloud.LCStatusQuery.AnonymousClass2 (cn.leancloud.LCStatusQuery$2)
.class Lcn/leancloud/LCStatusQuery$2;
.super Ljava/lang/Object;
.source "LCStatusQuery.java"

# interfaces
.implements Lio/reactivex/functions/Function;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/leancloud/LCStatusQuery;->internalFindInBackground(Lcn/leancloud/LCUser;IZ)Lio/reactivex/Observable;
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
        "Lcn/leancloud/LCStatus;",
        ">;",
        "Ljava/util/List<",
        "Lcn/leancloud/LCStatus;",
        ">;>;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcn/leancloud/LCStatusQuery;


# direct methods
.method constructor <init>(Lcn/leancloud/LCStatusQuery;)V
    .registers 2

    .line 214
    iput-object p1, p0, Lcn/leancloud/LCStatusQuery$2;->this$0:Lcn/leancloud/LCStatusQuery;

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

    .line 214
    check-cast p1, Ljava/util/List;

    invoke-virtual {p0, p1}, Lcn/leancloud/LCStatusQuery$2;->apply(Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public apply(Ljava/util/List;)Ljava/util/List;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcn/leancloud/LCStatus;",
            ">;)",
            "Ljava/util/List<",
            "Lcn/leancloud/LCStatus;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    if-eqz p1, :cond_24

    .line 217
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x1

    if-ge v0, v1, :cond_a

    goto :goto_24

    .line 220
    :cond_a
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_e
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_24

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcn/leancloud/LCStatus;

    .line 221
    iget-object v2, p0, Lcn/leancloud/LCStatusQuery$2;->this$0:Lcn/leancloud/LCStatusQuery;

    invoke-static {v2}, Lcn/leancloud/LCStatusQuery;->access$000(Lcn/leancloud/LCStatusQuery;)Lcn/leancloud/StatusIterator;

    move-result-object v2

    invoke-virtual {v2, v1}, Lcn/leancloud/StatusIterator;->encounter(Lcn/leancloud/LCStatus;)V

    goto :goto_e

    :cond_24
    :goto_24
    return-object p1
.end method

###### Class cn.leancloud.LCStatusQuery.PaginationDirection (cn.leancloud.LCStatusQuery$PaginationDirection)
.class public final enum Lcn/leancloud/LCStatusQuery$PaginationDirection;
.super Ljava/lang/Enum;
.source "LCStatusQuery.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcn/leancloud/LCStatusQuery;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "PaginationDirection"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcn/leancloud/LCStatusQuery$PaginationDirection;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcn/leancloud/LCStatusQuery$PaginationDirection;

.field public static final enum NEW_TO_OLD:Lcn/leancloud/LCStatusQuery$PaginationDirection;

.field public static final enum OLD_TO_NEW:Lcn/leancloud/LCStatusQuery$PaginationDirection;


# instance fields
.field value:I


# direct methods
.method static constructor <clinit>()V
    .registers 5

    .line 21
    new-instance v0, Lcn/leancloud/LCStatusQuery$PaginationDirection;

    const-string v1, "NEW_TO_OLD"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2}, Lcn/leancloud/LCStatusQuery$PaginationDirection;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcn/leancloud/LCStatusQuery$PaginationDirection;->NEW_TO_OLD:Lcn/leancloud/LCStatusQuery$PaginationDirection;

    .line 22
    new-instance v1, Lcn/leancloud/LCStatusQuery$PaginationDirection;

    const-string v3, "OLD_TO_NEW"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4, v4}, Lcn/leancloud/LCStatusQuery$PaginationDirection;-><init>(Ljava/lang/String;II)V

    sput-object v1, Lcn/leancloud/LCStatusQuery$PaginationDirection;->OLD_TO_NEW:Lcn/leancloud/LCStatusQuery$PaginationDirection;

    const/4 v3, 0x2

    new-array v3, v3, [Lcn/leancloud/LCStatusQuery$PaginationDirection;

    aput-object v0, v3, v2

    aput-object v1, v3, v4

    .line 20
    sput-object v3, Lcn/leancloud/LCStatusQuery$PaginationDirection;->$VALUES:[Lcn/leancloud/LCStatusQuery$PaginationDirection;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)V"
        }
    .end annotation

    .line 23
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 24
    iput p3, p0, Lcn/leancloud/LCStatusQuery$PaginationDirection;->value:I

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcn/leancloud/LCStatusQuery$PaginationDirection;
    .registers 2

    .line 20
    const-class v0, Lcn/leancloud/LCStatusQuery$PaginationDirection;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcn/leancloud/LCStatusQuery$PaginationDirection;

    return-object p0
.end method

.method public static values()[Lcn/leancloud/LCStatusQuery$PaginationDirection;
    .registers 1

    .line 20
    sget-object v0, Lcn/leancloud/LCStatusQuery$PaginationDirection;->$VALUES:[Lcn/leancloud/LCStatusQuery$PaginationDirection;

    invoke-virtual {v0}, [Lcn/leancloud/LCStatusQuery$PaginationDirection;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcn/leancloud/LCStatusQuery$PaginationDirection;

    return-object v0
.end method


# virtual methods
.method public value()I
    .registers 2

    .line 27
    iget v0, p0, Lcn/leancloud/LCStatusQuery$PaginationDirection;->value:I

    return v0
.end method

###### Class cn.leancloud.LCStatusQuery.SourceType (cn.leancloud.LCStatusQuery$SourceType)
.class public final enum Lcn/leancloud/LCStatusQuery$SourceType;
.super Ljava/lang/Enum;
.source "LCStatusQuery.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcn/leancloud/LCStatusQuery;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "SourceType"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcn/leancloud/LCStatusQuery$SourceType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcn/leancloud/LCStatusQuery$SourceType;

.field public static final enum INBOX:Lcn/leancloud/LCStatusQuery$SourceType;

.field public static final enum OWNED:Lcn/leancloud/LCStatusQuery$SourceType;


# direct methods
.method static constructor <clinit>()V
    .registers 5

    .line 16
    new-instance v0, Lcn/leancloud/LCStatusQuery$SourceType;

    const-string v1, "INBOX"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcn/leancloud/LCStatusQuery$SourceType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcn/leancloud/LCStatusQuery$SourceType;->INBOX:Lcn/leancloud/LCStatusQuery$SourceType;

    .line 17
    new-instance v1, Lcn/leancloud/LCStatusQuery$SourceType;

    const-string v3, "OWNED"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Lcn/leancloud/LCStatusQuery$SourceType;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lcn/leancloud/LCStatusQuery$SourceType;->OWNED:Lcn/leancloud/LCStatusQuery$SourceType;

    const/4 v3, 0x2

    new-array v3, v3, [Lcn/leancloud/LCStatusQuery$SourceType;

    aput-object v0, v3, v2

    aput-object v1, v3, v4

    .line 15
    sput-object v3, Lcn/leancloud/LCStatusQuery$SourceType;->$VALUES:[Lcn/leancloud/LCStatusQuery$SourceType;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 15
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcn/leancloud/LCStatusQuery$SourceType;
    .registers 2

    .line 15
    const-class v0, Lcn/leancloud/LCStatusQuery$SourceType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcn/leancloud/LCStatusQuery$SourceType;

    return-object p0
.end method

.method public static values()[Lcn/leancloud/LCStatusQuery$SourceType;
    .registers 1

    .line 15
    sget-object v0, Lcn/leancloud/LCStatusQuery$SourceType;->$VALUES:[Lcn/leancloud/LCStatusQuery$SourceType;

    invoke-virtual {v0}, [Lcn/leancloud/LCStatusQuery$SourceType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcn/leancloud/LCStatusQuery$SourceType;

    return-object v0
.end method
