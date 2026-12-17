###### Class cn.leancloud.LCStatus (cn.leancloud.LCStatus)
.class public Lcn/leancloud/LCStatus;
.super Lcn/leancloud/LCObject;
.source "LCStatus.java"


# annotations
.annotation runtime Lcn/leancloud/annotation/LCClassName;
    value = "_Status"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcn/leancloud/LCStatus$INBOX_TYPE;
    }
.end annotation


# static fields
.field public static final ATTR_IMAGE:Ljava/lang/String; = "image"

.field public static final ATTR_INBOX_TYPE:Ljava/lang/String; = "inboxType"

.field public static final ATTR_MESSAGE:Ljava/lang/String; = "message"

.field public static final ATTR_MESSAGE_ID:Ljava/lang/String; = "messageId"

.field public static final ATTR_OWNER:Ljava/lang/String; = "owner"

.field public static final ATTR_SOURCE:Ljava/lang/String; = "source"

.field public static final CLASS_NAME:Ljava/lang/String; = "_Status"

.field public static final INVALID_MESSAGE_ID:I


# direct methods
.method public constructor <init>()V
    .registers 2

    const-string v0, "_Status"

    .line 84
    invoke-direct {p0, v0}, Lcn/leancloud/LCObject;-><init>(Ljava/lang/String;)V

    const/4 v0, 0x1

    .line 85
    iput-boolean v0, p0, Lcn/leancloud/LCStatus;->totallyOverwrite:Z

    const-string/jumbo v0, "statuses"

    .line 86
    iput-object v0, p0, Lcn/leancloud/LCStatus;->endpointClassName:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Lcn/leancloud/LCObject;)V
    .registers 2

    .line 94
    invoke-direct {p0, p1}, Lcn/leancloud/LCObject;-><init>(Lcn/leancloud/LCObject;)V

    const-string p1, "_Status"

    .line 95
    invoke-virtual {p0, p1}, Lcn/leancloud/LCStatus;->setClassName(Ljava/lang/String;)V

    return-void
.end method

.method private static checkCurrentUserAuthenticated()Z
    .registers 1

    .line 457
    invoke-static {}, Lcn/leancloud/LCUser;->getCurrentUser()Lcn/leancloud/LCUser;

    move-result-object v0

    .line 458
    invoke-static {v0}, Lcn/leancloud/LCStatus;->checkUserAuthenticated(Lcn/leancloud/LCUser;)Z

    move-result v0

    return v0
.end method

.method private static checkUserAuthenticated(Lcn/leancloud/LCUser;)Z
    .registers 1

    if-eqz p0, :cond_a

    .line 462
    invoke-virtual {p0}, Lcn/leancloud/LCUser;->isAuthenticated()Z

    move-result p0

    if-eqz p0, :cond_a

    const/4 p0, 0x1

    return p0

    :cond_a
    const/4 p0, 0x0

    return p0
.end method

.method public static createStatus(Ljava/lang/String;Ljava/lang/String;)Lcn/leancloud/LCStatus;
    .registers 3

    .line 61
    new-instance v0, Lcn/leancloud/LCStatus;

    invoke-direct {v0}, Lcn/leancloud/LCStatus;-><init>()V

    .line 62
    invoke-virtual {v0, p0}, Lcn/leancloud/LCStatus;->setImageUrl(Ljava/lang/String;)V

    .line 63
    invoke-virtual {v0, p1}, Lcn/leancloud/LCStatus;->setMessage(Ljava/lang/String;)V

    return-object v0
.end method

.method public static createStatusWithData(Ljava/util/Map;)Lcn/leancloud/LCStatus;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)",
            "Lcn/leancloud/LCStatus;"
        }
    .end annotation

    .line 74
    new-instance v0, Lcn/leancloud/LCStatus;

    invoke-direct {v0}, Lcn/leancloud/LCStatus;-><init>()V

    .line 75
    invoke-virtual {v0, p0}, Lcn/leancloud/LCStatus;->resetServerData(Ljava/util/Map;)V

    return-object v0
.end method

.method public static deleteInBackground(Lcn/leancloud/LCStatus;)Lio/reactivex/Observable;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcn/leancloud/LCStatus;",
            ")",
            "Lio/reactivex/Observable<",
            "Lcn/leancloud/types/LCNull;",
            ">;"
        }
    .end annotation

    .line 227
    invoke-static {}, Lcn/leancloud/LCUser;->currentUser()Lcn/leancloud/LCUser;

    move-result-object v0

    invoke-static {v0, p0}, Lcn/leancloud/LCStatus;->deleteInBackground(Lcn/leancloud/LCUser;Lcn/leancloud/LCStatus;)Lio/reactivex/Observable;

    move-result-object p0

    return-object p0
.end method

.method public static deleteInBackground(Lcn/leancloud/LCUser;Lcn/leancloud/LCStatus;)Lio/reactivex/Observable;
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcn/leancloud/LCUser;",
            "Lcn/leancloud/LCStatus;",
            ")",
            "Lio/reactivex/Observable<",
            "Lcn/leancloud/types/LCNull;",
            ">;"
        }
    .end annotation

    .line 239
    invoke-static {p0}, Lcn/leancloud/LCStatus;->checkUserAuthenticated(Lcn/leancloud/LCUser;)Z

    move-result v0

    if-nez v0, :cond_f

    .line 240
    invoke-static {}, Lcn/leancloud/utils/ErrorUtils;->sessionMissingException()Lcn/leancloud/LCException;

    move-result-object p0

    invoke-static {p0}, Lio/reactivex/Observable;->error(Ljava/lang/Throwable;)Lio/reactivex/Observable;

    move-result-object p0

    return-object p0

    .line 243
    :cond_f
    invoke-virtual {p0}, Lcn/leancloud/LCUser;->getObjectId()Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v1, "source"

    .line 246
    invoke-virtual {p1, v1}, Lcn/leancloud/LCStatus;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    .line 247
    instance-of v2, v1, Lcn/leancloud/LCObject;

    const-string v3, "objectId"

    if-eqz v2, :cond_23

    .line 248
    check-cast v1, Lcn/leancloud/LCObject;

    goto :goto_50

    .line 249
    :cond_23
    instance-of v2, v1, Lcn/leancloud/json/JSONObject;

    const-string v4, "className"

    if-eqz v2, :cond_38

    .line 250
    check-cast v1, Lcn/leancloud/json/JSONObject;

    .line 251
    invoke-virtual {v1, v4}, Lcn/leancloud/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 252
    invoke-virtual {v1, v3}, Lcn/leancloud/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 251
    invoke-static {v2, v1}, Lcn/leancloud/LCObject;->createWithoutData(Ljava/lang/String;Ljava/lang/String;)Lcn/leancloud/LCObject;

    move-result-object v1

    goto :goto_50

    .line 253
    :cond_38
    instance-of v2, v1, Ljava/util/HashMap;

    if-eqz v2, :cond_4f

    .line 254
    check-cast v1, Ljava/util/HashMap;

    .line 255
    invoke-virtual {v1, v4}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 256
    invoke-virtual {v1, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 255
    invoke-static {v2, v1}, Lcn/leancloud/LCObject;->createWithoutData(Ljava/lang/String;Ljava/lang/String;)Lcn/leancloud/LCObject;

    move-result-object v1

    goto :goto_50

    :cond_4f
    const/4 v1, 0x0

    .line 259
    :goto_50
    invoke-virtual {p1}, Lcn/leancloud/LCStatus;->getObjectId()Ljava/lang/String;

    move-result-object v2

    .line 260
    invoke-virtual {p1}, Lcn/leancloud/LCStatus;->getMessageId()J

    move-result-wide v4

    if-eqz v1, :cond_7c

    .line 262
    invoke-virtual {v1, v3}, Lcn/leancloud/LCObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7c

    .line 263
    invoke-static {v2}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_73

    .line 264
    invoke-static {}, Lcn/leancloud/utils/ErrorUtils;->invalidObjectIdException()Lcn/leancloud/LCException;

    move-result-object p0

    invoke-static {p0}, Lio/reactivex/Observable;->error(Ljava/lang/Throwable;)Lio/reactivex/Observable;

    move-result-object p0

    return-object p0

    .line 266
    :cond_73
    invoke-static {}, Lcn/leancloud/core/PaasClient;->getStorageClient()Lcn/leancloud/core/StorageClient;

    move-result-object p1

    invoke-virtual {p1, p0, v2}, Lcn/leancloud/core/StorageClient;->deleteStatus(Lcn/leancloud/LCUser;Ljava/lang/String;)Lio/reactivex/Observable;

    move-result-object p0

    return-object p0

    :cond_7c
    const-wide/16 v0, 0x0

    cmp-long v0, v0, v4

    if-nez v0, :cond_8b

    .line 270
    invoke-static {}, Lcn/leancloud/utils/ErrorUtils;->invalidObjectIdException()Lcn/leancloud/LCException;

    move-result-object p0

    invoke-static {p0}, Lio/reactivex/Observable;->error(Ljava/lang/Throwable;)Lio/reactivex/Observable;

    move-result-object p0

    return-object p0

    :cond_8b
    const/4 v0, 0x0

    .line 272
    invoke-static {p0, v0}, Lcn/leancloud/ops/Utils;->mapFromAVObject(Lcn/leancloud/LCObject;Z)Ljava/util/Map;

    move-result-object v0

    invoke-static {v0}, Lcn/leancloud/json/JSON;->toJSONString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 273
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    const-string v2, "messageId"

    .line 274
    invoke-static {v4, v5}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v1, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v2, "inboxType"

    .line 275
    invoke-virtual {p1}, Lcn/leancloud/LCStatus;->getInboxType()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v1, v2, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string p1, "owner"

    .line 276
    invoke-interface {v1, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 277
    invoke-static {}, Lcn/leancloud/core/PaasClient;->getStorageClient()Lcn/leancloud/core/StorageClient;

    move-result-object p1

    invoke-virtual {p1, p0, v1}, Lcn/leancloud/core/StorageClient;->deleteInboxStatus(Lcn/leancloud/LCUser;Ljava/util/Map;)Lio/reactivex/Observable;

    move-result-object p0

    return-object p0
.end method

.method private generateFollowerQuery(Ljava/lang/String;)Lcn/leancloud/LCQuery;
    .registers 5

    .line 333
    new-instance v0, Lcn/leancloud/LCUser;

    invoke-direct {v0}, Lcn/leancloud/LCUser;-><init>()V

    .line 334
    invoke-virtual {v0, p1}, Lcn/leancloud/LCUser;->setObjectId(Ljava/lang/String;)V

    .line 336
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    const-string v1, "follower"

    .line 337
    invoke-interface {p1, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 339
    new-instance v1, Lcn/leancloud/LCQuery;

    const-string v2, "_Follower"

    invoke-direct {v1, v2}, Lcn/leancloud/LCQuery;-><init>(Ljava/lang/String;)V

    const/4 v2, 0x0

    .line 340
    invoke-static {v0, v2}, Lcn/leancloud/ops/Utils;->mapFromAVObject(Lcn/leancloud/LCObject;Z)Ljava/util/Map;

    move-result-object v0

    const-string/jumbo v2, "user"

    invoke-virtual {v1, v2, v0}, Lcn/leancloud/LCQuery;->whereEqualTo(Ljava/lang/String;Ljava/lang/Object;)Lcn/leancloud/LCQuery;

    .line 341
    invoke-virtual {v1, p1}, Lcn/leancloud/LCQuery;->selectKeys(Ljava/util/Collection;)Lcn/leancloud/LCQuery;

    return-object v1
.end method

.method public static getStatusWithIdInBackground(Lcn/leancloud/LCUser;Ljava/lang/String;)Lio/reactivex/Observable;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcn/leancloud/LCUser;",
            "Ljava/lang/String;",
            ")",
            "Lio/reactivex/Observable<",
            "Lcn/leancloud/LCStatus;",
            ">;"
        }
    .end annotation

    .line 301
    invoke-static {}, Lcn/leancloud/core/PaasClient;->getStorageClient()Lcn/leancloud/core/StorageClient;

    move-result-object v0

    invoke-virtual {v0, p0, p1}, Lcn/leancloud/core/StorageClient;->fetchStatus(Lcn/leancloud/LCUser;Ljava/lang/String;)Lio/reactivex/Observable;

    move-result-object p0

    return-object p0
.end method

.method public static getStatusWithIdInBackground(Ljava/lang/String;)Lio/reactivex/Observable;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Lio/reactivex/Observable<",
            "Lcn/leancloud/LCStatus;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x0

    .line 289
    invoke-static {v0, p0}, Lcn/leancloud/LCStatus;->getStatusWithIdInBackground(Lcn/leancloud/LCUser;Ljava/lang/String;)Lio/reactivex/Observable;

    move-result-object p0

    return-object p0
.end method

.method public static inboxQuery(Lcn/leancloud/LCUser;Ljava/lang/String;)Lcn/leancloud/LCStatusQuery;
    .registers 4

    .line 419
    new-instance v0, Lcn/leancloud/LCStatusQuery;

    sget-object v1, Lcn/leancloud/LCStatusQuery$SourceType;->INBOX:Lcn/leancloud/LCStatusQuery$SourceType;

    invoke-direct {v0, v1}, Lcn/leancloud/LCStatusQuery;-><init>(Lcn/leancloud/LCStatusQuery$SourceType;)V

    .line 420
    invoke-virtual {v0, p0}, Lcn/leancloud/LCStatusQuery;->setOwner(Lcn/leancloud/LCUser;)V

    .line 421
    sget-object p0, Lcn/leancloud/LCStatusQuery$PaginationDirection;->NEW_TO_OLD:Lcn/leancloud/LCStatusQuery$PaginationDirection;

    invoke-virtual {v0, p0}, Lcn/leancloud/LCStatusQuery;->setDirection(Lcn/leancloud/LCStatusQuery$PaginationDirection;)V

    .line 422
    invoke-virtual {v0, p1}, Lcn/leancloud/LCStatusQuery;->setInboxType(Ljava/lang/String;)V

    return-object v0
.end method

.method private sendInBackground(Lcn/leancloud/LCUser;Ljava/lang/String;Lcn/leancloud/LCQuery;)Lio/reactivex/Observable;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcn/leancloud/LCUser;",
            "Ljava/lang/String;",
            "Lcn/leancloud/LCQuery;",
            ")",
            "Lio/reactivex/Observable<",
            "Lcn/leancloud/LCStatus;",
            ">;"
        }
    .end annotation

    .line 375
    invoke-static {p1}, Lcn/leancloud/LCStatus;->checkUserAuthenticated(Lcn/leancloud/LCUser;)Z

    move-result v0

    if-nez v0, :cond_f

    .line 376
    invoke-static {}, Lcn/leancloud/utils/ErrorUtils;->sessionMissingException()Lcn/leancloud/LCException;

    move-result-object p1

    invoke-static {p1}, Lio/reactivex/Observable;->error(Ljava/lang/Throwable;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1

    .line 378
    :cond_f
    invoke-virtual {p0, p1}, Lcn/leancloud/LCStatus;->setSource(Lcn/leancloud/LCObject;)V

    .line 380
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    const-string v1, "data"

    .line 381
    iget-object v2, p0, Lcn/leancloud/LCStatus;->serverData:Ljava/util/concurrent/ConcurrentMap;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "inboxType"

    .line 382
    invoke-interface {v0, v1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 384
    invoke-virtual {p3}, Lcn/leancloud/LCQuery;->assembleJsonParam()Ljava/util/Map;

    move-result-object p2

    const-string p3, "query"

    .line 385
    invoke-interface {v0, p3, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 386
    invoke-static {}, Lcn/leancloud/core/PaasClient;->getStorageClient()Lcn/leancloud/core/StorageClient;

    move-result-object p2

    invoke-virtual {p2, p1, v0}, Lcn/leancloud/core/StorageClient;->postStatus(Lcn/leancloud/LCUser;Ljava/util/Map;)Lio/reactivex/Observable;

    move-result-object p1

    new-instance p2, Lcn/leancloud/LCStatus$1;

    invoke-direct {p2, p0}, Lcn/leancloud/LCStatus$1;-><init>(Lcn/leancloud/LCStatus;)V

    invoke-virtual {p1, p2}, Lio/reactivex/Observable;->map(Lio/reactivex/functions/Function;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1
.end method

.method private sendInBackground(Ljava/lang/String;Lcn/leancloud/LCQuery;)Lio/reactivex/Observable;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lcn/leancloud/LCQuery;",
            ")",
            "Lio/reactivex/Observable<",
            "Lcn/leancloud/LCStatus;",
            ">;"
        }
    .end annotation

    .line 371
    invoke-static {}, Lcn/leancloud/LCUser;->currentUser()Lcn/leancloud/LCUser;

    move-result-object v0

    invoke-direct {p0, v0, p1, p2}, Lcn/leancloud/LCStatus;->sendInBackground(Lcn/leancloud/LCUser;Ljava/lang/String;Lcn/leancloud/LCQuery;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1
.end method

.method public static statusQuery(Lcn/leancloud/LCUser;)Lcn/leancloud/LCStatusQuery;
    .registers 3

    .line 403
    new-instance v0, Lcn/leancloud/LCStatusQuery;

    sget-object v1, Lcn/leancloud/LCStatusQuery$SourceType;->OWNED:Lcn/leancloud/LCStatusQuery$SourceType;

    invoke-direct {v0, v1}, Lcn/leancloud/LCStatusQuery;-><init>(Lcn/leancloud/LCStatusQuery$SourceType;)V

    .line 404
    invoke-virtual {v0, p0}, Lcn/leancloud/LCStatusQuery;->setSource(Lcn/leancloud/LCUser;)V

    .line 405
    sget-object p0, Lcn/leancloud/LCStatusQuery$PaginationDirection;->NEW_TO_OLD:Lcn/leancloud/LCStatusQuery$PaginationDirection;

    invoke-virtual {v0, p0}, Lcn/leancloud/LCStatusQuery;->setDirection(Lcn/leancloud/LCStatusQuery$PaginationDirection;)V

    .line 406
    sget-object p0, Lcn/leancloud/LCStatus$INBOX_TYPE;->TIMELINE:Lcn/leancloud/LCStatus$INBOX_TYPE;

    invoke-virtual {p0}, Lcn/leancloud/LCStatus$INBOX_TYPE;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcn/leancloud/LCStatusQuery;->setInboxType(Ljava/lang/String;)V

    return-object v0
.end method


# virtual methods
.method public add(Ljava/lang/String;Ljava/lang/Object;)V
    .registers 3
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 475
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p1}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p1
.end method

.method public addAll(Ljava/lang/String;Ljava/util/Collection;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Collection<",
            "*>;)V"
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 502
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p1}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p1
.end method

.method public addAllUnique(Ljava/lang/String;Ljava/util/Collection;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Collection<",
            "*>;)V"
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 511
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p1}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p1
.end method

.method public addUnique(Ljava/lang/String;Ljava/lang/Object;)V
    .registers 3
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 520
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p1}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p1
.end method

.method public deleteInBackground()Lio/reactivex/Observable;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lio/reactivex/Observable<",
            "Lcn/leancloud/types/LCNull;",
            ">;"
        }
    .end annotation

    .line 217
    invoke-static {p0}, Lcn/leancloud/LCStatus;->deleteInBackground(Lcn/leancloud/LCStatus;)Lio/reactivex/Observable;

    move-result-object v0

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    const/4 v1, 0x0

    if-nez p1, :cond_8

    return v1

    .line 438
    :cond_8
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-eq v2, v3, :cond_13

    return v1

    .line 441
    :cond_13
    iget-object v2, p0, Lcn/leancloud/LCStatus;->objectId:Ljava/lang/String;

    invoke-static {v2}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1c

    return v1

    .line 444
    :cond_1c
    check-cast p1, Lcn/leancloud/LCStatus;

    .line 445
    iget-object v2, p0, Lcn/leancloud/LCStatus;->objectId:Ljava/lang/String;

    iget-object p1, p1, Lcn/leancloud/LCStatus;->objectId:Ljava/lang/String;

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_29

    return v1

    :cond_29
    return v0
.end method

.method public fetch()Lcn/leancloud/LCObject;
    .registers 2
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 529
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method public fetch(Ljava/lang/String;)Lcn/leancloud/LCObject;
    .registers 2
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 538
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p1}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p1
.end method

.method public fetchIfNeeded()Lcn/leancloud/LCObject;
    .registers 2
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 565
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method public fetchIfNeededInBackground()Lio/reactivex/Observable;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lio/reactivex/Observable<",
            "Lcn/leancloud/LCObject;",
            ">;"
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 574
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method public fetchInBackground()Lio/reactivex/Observable;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lio/reactivex/Observable<",
            "Lcn/leancloud/LCObject;",
            ">;"
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 583
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method public fetchInBackground(Ljava/lang/String;)Lio/reactivex/Observable;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Lio/reactivex/Observable<",
            "Lcn/leancloud/LCObject;",
            ">;"
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 601
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p1}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p1
.end method

.method public get(Ljava/lang/String;)Ljava/lang/Object;
    .registers 3

    .line 197
    iget-object v0, p0, Lcn/leancloud/LCStatus;->serverData:Ljava/util/concurrent/ConcurrentMap;

    invoke-interface {v0, p1}, Ljava/util/concurrent/ConcurrentMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public declared-synchronized getACL()Lcn/leancloud/LCACL;
    .registers 2
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    monitor-enter p0

    .line 484
    :try_start_1
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
    :try_end_7
    .catchall {:try_start_1 .. :try_end_7} :catchall_7

    :catchall_7
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public getImageUrl()Ljava/lang/String;
    .registers 2

    const-string v0, "image"

    .line 111
    invoke-virtual {p0, v0}, Lcn/leancloud/LCStatus;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getInboxType()Ljava/lang/String;
    .registers 2

    const-string v0, "inboxType"

    .line 149
    invoke-virtual {p0, v0}, Lcn/leancloud/LCStatus;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getMessage()Ljava/lang/String;
    .registers 2

    const-string v0, "message"

    .line 127
    invoke-virtual {p0, v0}, Lcn/leancloud/LCStatus;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getMessageId()J
    .registers 3

    const-string v0, "messageId"

    .line 137
    invoke-virtual {p0, v0}, Lcn/leancloud/LCStatus;->getLong(Ljava/lang/String;)J

    move-result-wide v0

    return-wide v0
.end method

.method public getSource()Lcn/leancloud/LCUser;
    .registers 2

    const-string/jumbo v0, "source"

    .line 158
    invoke-virtual {p0, v0}, Lcn/leancloud/LCStatus;->getLCObject(Ljava/lang/String;)Lcn/leancloud/LCObject;

    move-result-object v0

    check-cast v0, Lcn/leancloud/LCUser;

    return-object v0
.end method

.method public hashCode()I
    .registers 4

    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    .line 453
    invoke-virtual {p0}, Lcn/leancloud/LCStatus;->getClassName()Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v1

    const/4 v1, 0x1

    invoke-virtual {p0}, Lcn/leancloud/LCStatus;->getObjectId()Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v1

    invoke-static {v0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result v0

    return v0
.end method

.method public isFetchWhenSave()Z
    .registers 2
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    const/4 v0, 0x0

    return v0
.end method

.method public put(Ljava/lang/String;Ljava/lang/Object;)V
    .registers 4

    .line 187
    iget-object v0, p0, Lcn/leancloud/LCStatus;->serverData:Ljava/util/concurrent/ConcurrentMap;

    invoke-interface {v0, p1, p2}, Ljava/util/concurrent/ConcurrentMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public refresh()V
    .registers 2
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 547
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method public refresh(Ljava/lang/String;)V
    .registers 2
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 556
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p1}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p1
.end method

.method public refreshInBackground()Lio/reactivex/Observable;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lio/reactivex/Observable<",
            "Lcn/leancloud/LCObject;",
            ">;"
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 592
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method public remove(Ljava/lang/String;)V
    .registers 3

    .line 207
    iget-object v0, p0, Lcn/leancloud/LCStatus;->serverData:Ljava/util/concurrent/ConcurrentMap;

    invoke-interface {v0, p1}, Ljava/util/concurrent/ConcurrentMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public save()V
    .registers 2
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 610
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method public saveEventually()V
    .registers 2
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 628
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method public saveInBackground()Lio/reactivex/Observable;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lio/reactivex/Observable<",
            "+",
            "Lcn/leancloud/LCObject;",
            ">;"
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 619
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method public sendPrivatelyInBackground(Ljava/lang/String;)Lio/reactivex/Observable;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Lio/reactivex/Observable<",
            "Lcn/leancloud/LCStatus;",
            ">;"
        }
    .end annotation

    .line 365
    invoke-static {}, Lcn/leancloud/LCUser;->getQuery()Lcn/leancloud/LCQuery;

    move-result-object v0

    const-string v1, "objectId"

    .line 366
    invoke-virtual {v0, v1, p1}, Lcn/leancloud/LCQuery;->whereEqualTo(Ljava/lang/String;Ljava/lang/Object;)Lcn/leancloud/LCQuery;

    .line 367
    sget-object p1, Lcn/leancloud/LCStatus$INBOX_TYPE;->PRIVATE:Lcn/leancloud/LCStatus$INBOX_TYPE;

    invoke-virtual {p1}, Lcn/leancloud/LCStatus$INBOX_TYPE;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1, v0}, Lcn/leancloud/LCStatus;->sendInBackground(Ljava/lang/String;Lcn/leancloud/LCQuery;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1
.end method

.method public sendToFollowersInBackground()Lio/reactivex/Observable;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lio/reactivex/Observable<",
            "Lcn/leancloud/LCStatus;",
            ">;"
        }
    .end annotation

    .line 329
    sget-object v0, Lcn/leancloud/LCStatus$INBOX_TYPE;->TIMELINE:Lcn/leancloud/LCStatus$INBOX_TYPE;

    invoke-virtual {v0}, Lcn/leancloud/LCStatus$INBOX_TYPE;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcn/leancloud/LCStatus;->sendToFollowersInBackground(Ljava/lang/String;)Lio/reactivex/Observable;

    move-result-object v0

    return-object v0
.end method

.method public sendToFollowersInBackground(Ljava/lang/String;)Lio/reactivex/Observable;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Lio/reactivex/Observable<",
            "Lcn/leancloud/LCStatus;",
            ">;"
        }
    .end annotation

    .line 351
    invoke-static {}, Lcn/leancloud/LCStatus;->checkCurrentUserAuthenticated()Z

    move-result v0

    if-nez v0, :cond_f

    .line 352
    invoke-static {}, Lcn/leancloud/utils/ErrorUtils;->sessionMissingException()Lcn/leancloud/LCException;

    move-result-object p1

    invoke-static {p1}, Lio/reactivex/Observable;->error(Ljava/lang/Throwable;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1

    .line 354
    :cond_f
    invoke-static {}, Lcn/leancloud/LCUser;->currentUser()Lcn/leancloud/LCUser;

    move-result-object v0

    invoke-virtual {v0}, Lcn/leancloud/LCUser;->getObjectId()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcn/leancloud/LCStatus;->generateFollowerQuery(Ljava/lang/String;)Lcn/leancloud/LCQuery;

    move-result-object v0

    .line 355
    invoke-direct {p0, p1, v0}, Lcn/leancloud/LCStatus;->sendInBackground(Ljava/lang/String;Lcn/leancloud/LCQuery;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1
.end method

.method public sendToUsersInBackground(Lcn/leancloud/LCQuery;)Lio/reactivex/Observable;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcn/leancloud/LCQuery;",
            ")",
            "Lio/reactivex/Observable<",
            "Lcn/leancloud/LCStatus;",
            ">;"
        }
    .end annotation

    .line 311
    sget-object v0, Lcn/leancloud/LCStatus$INBOX_TYPE;->TIMELINE:Lcn/leancloud/LCStatus$INBOX_TYPE;

    invoke-virtual {v0}, Lcn/leancloud/LCStatus$INBOX_TYPE;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0, p1}, Lcn/leancloud/LCStatus;->sendToUsersInBackground(Ljava/lang/String;Lcn/leancloud/LCQuery;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1
.end method

.method public sendToUsersInBackground(Ljava/lang/String;Lcn/leancloud/LCQuery;)Lio/reactivex/Observable;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lcn/leancloud/LCQuery;",
            ")",
            "Lio/reactivex/Observable<",
            "Lcn/leancloud/LCStatus;",
            ">;"
        }
    .end annotation

    .line 321
    invoke-direct {p0, p1, p2}, Lcn/leancloud/LCStatus;->sendInBackground(Ljava/lang/String;Lcn/leancloud/LCQuery;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1
.end method

.method public declared-synchronized setACL(Lcn/leancloud/LCACL;)V
    .registers 2
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    monitor-enter p0

    .line 493
    :try_start_1
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p1}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p1
    :try_end_7
    .catchall {:try_start_1 .. :try_end_7} :catchall_7

    :catchall_7
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public setFetchWhenSave(Z)V
    .registers 2
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 646
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p1}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p1
.end method

.method public setImageUrl(Ljava/lang/String;)V
    .registers 3

    const-string v0, "image"

    .line 103
    invoke-virtual {p0, v0, p1}, Lcn/leancloud/LCStatus;->put(Ljava/lang/String;Ljava/lang/Object;)V

    return-void
.end method

.method public setInboxType(Ljava/lang/String;)V
    .registers 3

    .line 174
    invoke-static {p1}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_b

    const-string v0, "inboxType"

    .line 175
    invoke-virtual {p0, v0, p1}, Lcn/leancloud/LCStatus;->put(Ljava/lang/String;Ljava/lang/Object;)V

    :cond_b
    return-void
.end method

.method public setMessage(Ljava/lang/String;)V
    .registers 3

    const-string v0, "message"

    .line 119
    invoke-virtual {p0, v0, p1}, Lcn/leancloud/LCStatus;->put(Ljava/lang/String;Ljava/lang/Object;)V

    return-void
.end method

.method protected setMessageId(J)V
    .registers 4

    const-string v0, "messageId"

    .line 141
    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-virtual {p0, v0, p1}, Lcn/leancloud/LCStatus;->put(Ljava/lang/String;Ljava/lang/Object;)V

    return-void
.end method

.method public setSource(Lcn/leancloud/LCObject;)V
    .registers 3

    const/4 v0, 0x0

    .line 166
    invoke-static {p1, v0}, Lcn/leancloud/ops/Utils;->mapFromAVObject(Lcn/leancloud/LCObject;Z)Ljava/util/Map;

    move-result-object p1

    const-string/jumbo v0, "source"

    invoke-virtual {p0, v0, p1}, Lcn/leancloud/LCStatus;->put(Ljava/lang/String;Ljava/lang/Object;)V

    return-void
.end method

.method public toObject()Lcn/leancloud/LCObject;
    .registers 3

    const-string v0, "_Status"

    .line 427
    iget-object v1, p0, Lcn/leancloud/LCStatus;->objectId:Ljava/lang/String;

    invoke-static {v0, v1}, Lcn/leancloud/LCObject;->createWithoutData(Ljava/lang/String;Ljava/lang/String;)Lcn/leancloud/LCObject;

    move-result-object v0

    return-object v0
.end method

###### Class cn.leancloud.LCStatus.AnonymousClass1 (cn.leancloud.LCStatus$1)
.class Lcn/leancloud/LCStatus$1;
.super Ljava/lang/Object;
.source "LCStatus.java"

# interfaces
.implements Lio/reactivex/functions/Function;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/leancloud/LCStatus;->sendInBackground(Lcn/leancloud/LCUser;Ljava/lang/String;Lcn/leancloud/LCQuery;)Lio/reactivex/Observable;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lio/reactivex/functions/Function<",
        "Lcn/leancloud/LCStatus;",
        "Lcn/leancloud/LCStatus;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcn/leancloud/LCStatus;


# direct methods
.method constructor <init>(Lcn/leancloud/LCStatus;)V
    .registers 2

    .line 386
    iput-object p1, p0, Lcn/leancloud/LCStatus$1;->this$0:Lcn/leancloud/LCStatus;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public apply(Lcn/leancloud/LCStatus;)Lcn/leancloud/LCStatus;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 389
    iget-object v0, p0, Lcn/leancloud/LCStatus$1;->this$0:Lcn/leancloud/LCStatus;

    const/4 v1, 0x1

    invoke-virtual {v0, p1, v1}, Lcn/leancloud/LCStatus;->mergeRawData(Lcn/leancloud/LCObject;Z)V

    return-object p1
.end method

.method public bridge synthetic apply(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 386
    check-cast p1, Lcn/leancloud/LCStatus;

    invoke-virtual {p0, p1}, Lcn/leancloud/LCStatus$1;->apply(Lcn/leancloud/LCStatus;)Lcn/leancloud/LCStatus;

    move-result-object p1

    return-object p1
.end method

###### Class cn.leancloud.LCStatus.INBOX_TYPE (cn.leancloud.LCStatus$INBOX_TYPE)
.class public final enum Lcn/leancloud/LCStatus$INBOX_TYPE;
.super Ljava/lang/Enum;
.source "LCStatus.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcn/leancloud/LCStatus;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "INBOX_TYPE"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcn/leancloud/LCStatus$INBOX_TYPE;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcn/leancloud/LCStatus$INBOX_TYPE;

.field public static final enum PRIVATE:Lcn/leancloud/LCStatus$INBOX_TYPE;

.field public static final enum TIMELINE:Lcn/leancloud/LCStatus$INBOX_TYPE;


# instance fields
.field private type:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 6

    .line 41
    new-instance v0, Lcn/leancloud/LCStatus$INBOX_TYPE;

    const-string v1, "default"

    const-string v2, "TIMELINE"

    const/4 v3, 0x0

    invoke-direct {v0, v2, v3, v1}, Lcn/leancloud/LCStatus$INBOX_TYPE;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcn/leancloud/LCStatus$INBOX_TYPE;->TIMELINE:Lcn/leancloud/LCStatus$INBOX_TYPE;

    new-instance v1, Lcn/leancloud/LCStatus$INBOX_TYPE;

    const-string v2, "private"

    const-string v4, "PRIVATE"

    const/4 v5, 0x1

    invoke-direct {v1, v4, v5, v2}, Lcn/leancloud/LCStatus$INBOX_TYPE;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v1, Lcn/leancloud/LCStatus$INBOX_TYPE;->PRIVATE:Lcn/leancloud/LCStatus$INBOX_TYPE;

    const/4 v2, 0x2

    new-array v2, v2, [Lcn/leancloud/LCStatus$INBOX_TYPE;

    aput-object v0, v2, v3

    aput-object v1, v2, v5

    .line 40
    sput-object v2, Lcn/leancloud/LCStatus$INBOX_TYPE;->$VALUES:[Lcn/leancloud/LCStatus$INBOX_TYPE;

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

    .line 44
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 45
    iput-object p3, p0, Lcn/leancloud/LCStatus$INBOX_TYPE;->type:Ljava/lang/String;

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcn/leancloud/LCStatus$INBOX_TYPE;
    .registers 2

    .line 40
    const-class v0, Lcn/leancloud/LCStatus$INBOX_TYPE;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcn/leancloud/LCStatus$INBOX_TYPE;

    return-object p0
.end method

.method public static values()[Lcn/leancloud/LCStatus$INBOX_TYPE;
    .registers 1

    .line 40
    sget-object v0, Lcn/leancloud/LCStatus$INBOX_TYPE;->$VALUES:[Lcn/leancloud/LCStatus$INBOX_TYPE;

    invoke-virtual {v0}, [Lcn/leancloud/LCStatus$INBOX_TYPE;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcn/leancloud/LCStatus$INBOX_TYPE;

    return-object v0
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .registers 2

    .line 50
    iget-object v0, p0, Lcn/leancloud/LCStatus$INBOX_TYPE;->type:Ljava/lang/String;

    return-object v0
.end method
