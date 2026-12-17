###### Class cn.leancloud.LCLeaderboard (cn.leancloud.LCLeaderboard)
.class public Lcn/leancloud/LCLeaderboard;
.super Ljava/lang/Object;
.source "LCLeaderboard.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcn/leancloud/LCLeaderboard$LCLeaderboardVersionChangeInterval;,
        Lcn/leancloud/LCLeaderboard$LCLeaderboardUpdateStrategy;,
        Lcn/leancloud/LCLeaderboard$LCLeaderboardOrder;
    }
.end annotation


# static fields
.field static final ATTR_EXPIRED_AT:Ljava/lang/String; = "expiredAt"

.field static final ATTR_MEMBER_TYPE:Ljava/lang/String; = "memberType"

.field static final ATTR_ORDER:Ljava/lang/String; = "order"

.field static final ATTR_STATISTIC_NAME:Ljava/lang/String; = "statisticName"

.field static final ATTR_UPDATE_STRATEGY:Ljava/lang/String; = "updateStrategy"

.field static final ATTR_VERSION:Ljava/lang/String; = "version"

.field static final ATTR_VERSION_CHANGE_INTERVAL:Ljava/lang/String; = "versionChangeInterval"

.field public static final INVALID_VERSION:I = -0x1

.field public static final MEMBER_TYPE_ENTITY:Ljava/lang/String; = "_Entity"

.field public static final MEMBER_TYPE_OBJECT:Ljava/lang/String; = "_Object"

.field public static final MEMBER_TYPE_USER:Ljava/lang/String; = "_User"


# instance fields
.field private createdAt:Ljava/util/Date;

.field private memberType:Ljava/lang/String;

.field private nextResetAt:Ljava/util/Date;

.field private order:Lcn/leancloud/LCLeaderboard$LCLeaderboardOrder;

.field private statisticName:Ljava/lang/String;

.field private updateStrategy:Lcn/leancloud/LCLeaderboard$LCLeaderboardUpdateStrategy;

.field private version:I

.field private versionChangeInterval:Lcn/leancloud/LCLeaderboard$LCLeaderboardVersionChangeInterval;


# direct methods
.method protected constructor <init>(Lcn/leancloud/LCObject;)V
    .registers 4

    .line 153
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "_User"

    .line 40
    iput-object v0, p0, Lcn/leancloud/LCLeaderboard;->memberType:Ljava/lang/String;

    const/4 v0, 0x0

    .line 41
    iput-object v0, p0, Lcn/leancloud/LCLeaderboard;->statisticName:Ljava/lang/String;

    .line 42
    sget-object v1, Lcn/leancloud/LCLeaderboard$LCLeaderboardOrder;->Ascending:Lcn/leancloud/LCLeaderboard$LCLeaderboardOrder;

    iput-object v1, p0, Lcn/leancloud/LCLeaderboard;->order:Lcn/leancloud/LCLeaderboard$LCLeaderboardOrder;

    .line 43
    sget-object v1, Lcn/leancloud/LCLeaderboard$LCLeaderboardUpdateStrategy;->Better:Lcn/leancloud/LCLeaderboard$LCLeaderboardUpdateStrategy;

    iput-object v1, p0, Lcn/leancloud/LCLeaderboard;->updateStrategy:Lcn/leancloud/LCLeaderboard$LCLeaderboardUpdateStrategy;

    .line 44
    sget-object v1, Lcn/leancloud/LCLeaderboard$LCLeaderboardVersionChangeInterval;->Never:Lcn/leancloud/LCLeaderboard$LCLeaderboardVersionChangeInterval;

    iput-object v1, p0, Lcn/leancloud/LCLeaderboard;->versionChangeInterval:Lcn/leancloud/LCLeaderboard$LCLeaderboardVersionChangeInterval;

    const/4 v1, -0x1

    .line 45
    iput v1, p0, Lcn/leancloud/LCLeaderboard;->version:I

    .line 46
    iput-object v0, p0, Lcn/leancloud/LCLeaderboard;->nextResetAt:Ljava/util/Date;

    .line 47
    iput-object v0, p0, Lcn/leancloud/LCLeaderboard;->createdAt:Ljava/util/Date;

    if-nez p1, :cond_20

    return-void

    :cond_20
    const-string v0, "memberType"

    .line 157
    invoke-virtual {p1, v0}, Lcn/leancloud/LCObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcn/leancloud/LCLeaderboard;->memberType:Ljava/lang/String;

    const-string/jumbo v0, "statisticName"

    .line 158
    invoke-virtual {p1, v0}, Lcn/leancloud/LCObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcn/leancloud/LCLeaderboard;->statisticName:Ljava/lang/String;

    const-string v0, "order"

    .line 159
    invoke-virtual {p1, v0}, Lcn/leancloud/LCObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 160
    invoke-static {v0}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_48

    .line 161
    const-class v1, Lcn/leancloud/LCLeaderboard$LCLeaderboardOrder;

    invoke-static {v1, v0}, Lcn/leancloud/LCLeaderboard;->lookup(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcn/leancloud/LCLeaderboard$LCLeaderboardOrder;

    invoke-virtual {p0, v0}, Lcn/leancloud/LCLeaderboard;->setOrder(Lcn/leancloud/LCLeaderboard$LCLeaderboardOrder;)V

    :cond_48
    const-string/jumbo v0, "updateStrategy"

    .line 163
    invoke-virtual {p1, v0}, Lcn/leancloud/LCObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 164
    invoke-static {v0}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_60

    .line 165
    const-class v1, Lcn/leancloud/LCLeaderboard$LCLeaderboardUpdateStrategy;

    invoke-static {v1, v0}, Lcn/leancloud/LCLeaderboard;->lookup(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcn/leancloud/LCLeaderboard$LCLeaderboardUpdateStrategy;

    invoke-virtual {p0, v0}, Lcn/leancloud/LCLeaderboard;->setUpdateStrategy(Lcn/leancloud/LCLeaderboard$LCLeaderboardUpdateStrategy;)V

    :cond_60
    const-string/jumbo v0, "versionChangeInterval"

    .line 167
    invoke-virtual {p1, v0}, Lcn/leancloud/LCObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 168
    invoke-static {v0}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_78

    .line 169
    const-class v1, Lcn/leancloud/LCLeaderboard$LCLeaderboardVersionChangeInterval;

    invoke-static {v1, v0}, Lcn/leancloud/LCLeaderboard;->lookup(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcn/leancloud/LCLeaderboard$LCLeaderboardVersionChangeInterval;

    invoke-virtual {p0, v0}, Lcn/leancloud/LCLeaderboard;->setVersionChangeInterval(Lcn/leancloud/LCLeaderboard$LCLeaderboardVersionChangeInterval;)V

    :cond_78
    const-string/jumbo v0, "version"

    .line 171
    invoke-virtual {p1, v0}, Lcn/leancloud/LCObject;->getInt(Ljava/lang/String;)I

    move-result v0

    .line 172
    invoke-virtual {p0, v0}, Lcn/leancloud/LCLeaderboard;->setVersion(I)V

    const-string v0, "expiredAt"

    .line 173
    invoke-virtual {p1, v0}, Lcn/leancloud/LCObject;->getDate(Ljava/lang/String;)Ljava/util/Date;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcn/leancloud/LCLeaderboard;->setNextResetAt(Ljava/util/Date;)V

    .line 174
    invoke-virtual {p1}, Lcn/leancloud/LCObject;->getCreatedAt()Ljava/util/Date;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcn/leancloud/LCLeaderboard;->setCreatedAt(Ljava/util/Date;)V

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;)V
    .registers 4

    .line 135
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "_User"

    .line 40
    iput-object v0, p0, Lcn/leancloud/LCLeaderboard;->memberType:Ljava/lang/String;

    const/4 v0, 0x0

    .line 41
    iput-object v0, p0, Lcn/leancloud/LCLeaderboard;->statisticName:Ljava/lang/String;

    .line 42
    sget-object v1, Lcn/leancloud/LCLeaderboard$LCLeaderboardOrder;->Ascending:Lcn/leancloud/LCLeaderboard$LCLeaderboardOrder;

    iput-object v1, p0, Lcn/leancloud/LCLeaderboard;->order:Lcn/leancloud/LCLeaderboard$LCLeaderboardOrder;

    .line 43
    sget-object v1, Lcn/leancloud/LCLeaderboard$LCLeaderboardUpdateStrategy;->Better:Lcn/leancloud/LCLeaderboard$LCLeaderboardUpdateStrategy;

    iput-object v1, p0, Lcn/leancloud/LCLeaderboard;->updateStrategy:Lcn/leancloud/LCLeaderboard$LCLeaderboardUpdateStrategy;

    .line 44
    sget-object v1, Lcn/leancloud/LCLeaderboard$LCLeaderboardVersionChangeInterval;->Never:Lcn/leancloud/LCLeaderboard$LCLeaderboardVersionChangeInterval;

    iput-object v1, p0, Lcn/leancloud/LCLeaderboard;->versionChangeInterval:Lcn/leancloud/LCLeaderboard$LCLeaderboardVersionChangeInterval;

    const/4 v1, -0x1

    .line 45
    iput v1, p0, Lcn/leancloud/LCLeaderboard;->version:I

    .line 46
    iput-object v0, p0, Lcn/leancloud/LCLeaderboard;->nextResetAt:Ljava/util/Date;

    .line 47
    iput-object v0, p0, Lcn/leancloud/LCLeaderboard;->createdAt:Ljava/util/Date;

    .line 136
    iput-object p1, p0, Lcn/leancloud/LCLeaderboard;->statisticName:Ljava/lang/String;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .registers 5

    .line 139
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "_User"

    .line 40
    iput-object v0, p0, Lcn/leancloud/LCLeaderboard;->memberType:Ljava/lang/String;

    const/4 v0, 0x0

    .line 41
    iput-object v0, p0, Lcn/leancloud/LCLeaderboard;->statisticName:Ljava/lang/String;

    .line 42
    sget-object v1, Lcn/leancloud/LCLeaderboard$LCLeaderboardOrder;->Ascending:Lcn/leancloud/LCLeaderboard$LCLeaderboardOrder;

    iput-object v1, p0, Lcn/leancloud/LCLeaderboard;->order:Lcn/leancloud/LCLeaderboard$LCLeaderboardOrder;

    .line 43
    sget-object v1, Lcn/leancloud/LCLeaderboard$LCLeaderboardUpdateStrategy;->Better:Lcn/leancloud/LCLeaderboard$LCLeaderboardUpdateStrategy;

    iput-object v1, p0, Lcn/leancloud/LCLeaderboard;->updateStrategy:Lcn/leancloud/LCLeaderboard$LCLeaderboardUpdateStrategy;

    .line 44
    sget-object v1, Lcn/leancloud/LCLeaderboard$LCLeaderboardVersionChangeInterval;->Never:Lcn/leancloud/LCLeaderboard$LCLeaderboardVersionChangeInterval;

    iput-object v1, p0, Lcn/leancloud/LCLeaderboard;->versionChangeInterval:Lcn/leancloud/LCLeaderboard$LCLeaderboardVersionChangeInterval;

    const/4 v1, -0x1

    .line 45
    iput v1, p0, Lcn/leancloud/LCLeaderboard;->version:I

    .line 46
    iput-object v0, p0, Lcn/leancloud/LCLeaderboard;->nextResetAt:Ljava/util/Date;

    .line 47
    iput-object v0, p0, Lcn/leancloud/LCLeaderboard;->createdAt:Ljava/util/Date;

    .line 140
    iput-object p1, p0, Lcn/leancloud/LCLeaderboard;->statisticName:Ljava/lang/String;

    .line 141
    iput-object p2, p0, Lcn/leancloud/LCLeaderboard;->memberType:Ljava/lang/String;

    return-void
.end method

.method static convertLeaderboardType4Rank(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    const-string v0, "_User"

    .line 313
    invoke-virtual {v0, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_c

    const-string/jumbo p0, "user"

    goto :goto_19

    :cond_c
    const-string v0, "_Entity"

    .line 315
    invoke-virtual {v0, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_17

    const-string p0, "entity"

    goto :goto_19

    :cond_17
    const-string p0, "object"

    :goto_19
    return-object p0
.end method

.method static convertLeaderboardType4Stats(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    const-string v0, "_User"

    .line 325
    invoke-virtual {v0, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_c

    const-string/jumbo p0, "users"

    goto :goto_19

    :cond_c
    const-string v0, "_Entity"

    .line 327
    invoke-virtual {v0, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_17

    const-string p0, "entities"

    goto :goto_19

    :cond_17
    const-string p0, "objects"

    :goto_19
    return-object p0
.end method

.method public static create(Ljava/lang/String;Lcn/leancloud/LCLeaderboard$LCLeaderboardOrder;Lcn/leancloud/LCLeaderboard$LCLeaderboardUpdateStrategy;Lcn/leancloud/LCLeaderboard$LCLeaderboardVersionChangeInterval;)Lio/reactivex/Observable;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lcn/leancloud/LCLeaderboard$LCLeaderboardOrder;",
            "Lcn/leancloud/LCLeaderboard$LCLeaderboardUpdateStrategy;",
            "Lcn/leancloud/LCLeaderboard$LCLeaderboardVersionChangeInterval;",
            ")",
            "Lio/reactivex/Observable<",
            "Lcn/leancloud/LCLeaderboard;",
            ">;"
        }
    .end annotation

    const-string v0, "_User"

    .line 448
    invoke-static {v0, p0, p1, p2, p3}, Lcn/leancloud/LCLeaderboard;->createWithMemberType(Ljava/lang/String;Ljava/lang/String;Lcn/leancloud/LCLeaderboard$LCLeaderboardOrder;Lcn/leancloud/LCLeaderboard$LCLeaderboardUpdateStrategy;Lcn/leancloud/LCLeaderboard$LCLeaderboardVersionChangeInterval;)Lio/reactivex/Observable;

    move-result-object p0

    return-object p0
.end method

.method public static createWithMemberType(Ljava/lang/String;Ljava/lang/String;Lcn/leancloud/LCLeaderboard$LCLeaderboardOrder;Lcn/leancloud/LCLeaderboard$LCLeaderboardUpdateStrategy;Lcn/leancloud/LCLeaderboard$LCLeaderboardVersionChangeInterval;)Lio/reactivex/Observable;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Lcn/leancloud/LCLeaderboard$LCLeaderboardOrder;",
            "Lcn/leancloud/LCLeaderboard$LCLeaderboardUpdateStrategy;",
            "Lcn/leancloud/LCLeaderboard$LCLeaderboardVersionChangeInterval;",
            ")",
            "Lio/reactivex/Observable<",
            "Lcn/leancloud/LCLeaderboard;",
            ">;"
        }
    .end annotation

    .line 463
    invoke-static {p1}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_12

    .line 464
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "name is empty"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    invoke-static {p0}, Lio/reactivex/Observable;->error(Ljava/lang/Throwable;)Lio/reactivex/Observable;

    move-result-object p0

    return-object p0

    .line 466
    :cond_12
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    const-string/jumbo v1, "statisticName"

    .line 467
    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string p1, "memberType"

    .line 468
    invoke-interface {v0, p1, p0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string p0, "order"

    if-eqz p2, :cond_34

    .line 470
    invoke-virtual {p2}, Lcn/leancloud/LCLeaderboard$LCLeaderboardOrder;->toString()Ljava/lang/String;

    move-result-object p1

    sget-object p2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p1, p2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, p0, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_39

    :cond_34
    const-string p1, "descending"

    .line 472
    invoke-interface {v0, p0, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :goto_39
    const-string/jumbo p0, "updateStrategy"

    if-eqz p3, :cond_4c

    .line 475
    invoke-virtual {p3}, Lcn/leancloud/LCLeaderboard$LCLeaderboardUpdateStrategy;->toString()Ljava/lang/String;

    move-result-object p1

    sget-object p2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p1, p2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, p0, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_51

    :cond_4c
    const-string p1, "better"

    .line 477
    invoke-interface {v0, p0, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :goto_51
    const-string/jumbo p0, "versionChangeInterval"

    if-eqz p4, :cond_64

    .line 480
    invoke-virtual {p4}, Lcn/leancloud/LCLeaderboard$LCLeaderboardVersionChangeInterval;->toString()Ljava/lang/String;

    move-result-object p1

    sget-object p2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p1, p2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, p0, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_6a

    :cond_64
    const-string/jumbo p1, "week"

    .line 482
    invoke-interface {v0, p0, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 484
    :goto_6a
    invoke-static {}, Lcn/leancloud/core/PaasClient;->getStorageClient()Lcn/leancloud/core/StorageClient;

    move-result-object p0

    invoke-virtual {p0, v0}, Lcn/leancloud/core/StorageClient;->createLeaderboard(Ljava/util/Map;)Lio/reactivex/Observable;

    move-result-object p0

    new-instance p1, Lcn/leancloud/LCLeaderboard$1;

    invoke-direct {p1}, Lcn/leancloud/LCLeaderboard$1;-><init>()V

    invoke-virtual {p0, p1}, Lio/reactivex/Observable;->map(Lio/reactivex/functions/Function;)Lio/reactivex/Observable;

    move-result-object p0

    return-object p0
.end method

.method public static createWithoutData(Ljava/lang/String;)Lcn/leancloud/LCLeaderboard;
    .registers 2

    .line 183
    new-instance v0, Lcn/leancloud/LCLeaderboard;

    invoke-direct {v0, p0}, Lcn/leancloud/LCLeaderboard;-><init>(Ljava/lang/String;)V

    return-object v0
.end method

.method public static createWithoutData(Ljava/lang/String;Ljava/lang/String;)Lcn/leancloud/LCLeaderboard;
    .registers 3

    .line 196
    new-instance v0, Lcn/leancloud/LCLeaderboard;

    invoke-direct {v0, p0, p1}, Lcn/leancloud/LCLeaderboard;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method

.method public static fetchByName(Ljava/lang/String;)Lio/reactivex/Observable;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Lio/reactivex/Observable<",
            "Lcn/leancloud/LCLeaderboard;",
            ">;"
        }
    .end annotation

    .line 498
    invoke-static {p0}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_12

    .line 499
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "name is empty"

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    invoke-static {p0}, Lio/reactivex/Observable;->error(Ljava/lang/Throwable;)Lio/reactivex/Observable;

    move-result-object p0

    return-object p0

    .line 501
    :cond_12
    invoke-static {}, Lcn/leancloud/core/PaasClient;->getStorageClient()Lcn/leancloud/core/StorageClient;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcn/leancloud/core/StorageClient;->fetchLeaderboard(Ljava/lang/String;)Lio/reactivex/Observable;

    move-result-object p0

    new-instance v0, Lcn/leancloud/LCLeaderboard$2;

    invoke-direct {v0}, Lcn/leancloud/LCLeaderboard$2;-><init>()V

    invoke-virtual {p0, v0}, Lio/reactivex/Observable;->map(Lio/reactivex/functions/Function;)Lio/reactivex/Observable;

    move-result-object p0

    return-object p0
.end method

.method public static getMemberStatistics(Ljava/lang/String;Ljava/lang/String;)Lio/reactivex/Observable;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Lio/reactivex/Observable<",
            "Lcn/leancloud/LCStatisticResult;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x0

    .line 265
    invoke-static {p0, p1, v0}, Lcn/leancloud/LCLeaderboard;->getMemberStatistics(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)Lio/reactivex/Observable;

    move-result-object p0

    return-object p0
.end method

.method public static getMemberStatistics(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)Lio/reactivex/Observable;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
            "Lio/reactivex/Observable<",
            "Lcn/leancloud/LCStatisticResult;",
            ">;"
        }
    .end annotation

    .line 280
    invoke-static {p0}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_38

    invoke-static {p1}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_d

    goto :goto_38

    :cond_d
    const-string v0, "_User"

    .line 283
    invoke-virtual {v0, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1e

    .line 284
    invoke-static {}, Lcn/leancloud/core/PaasClient;->getStorageClient()Lcn/leancloud/core/StorageClient;

    move-result-object p0

    invoke-virtual {p0, p1, p2}, Lcn/leancloud/core/StorageClient;->getUserStatistics(Ljava/lang/String;Ljava/util/List;)Lio/reactivex/Observable;

    move-result-object p0

    return-object p0

    :cond_1e
    const-string v0, "_Entity"

    .line 285
    invoke-virtual {v0, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_2f

    .line 286
    invoke-static {}, Lcn/leancloud/core/PaasClient;->getStorageClient()Lcn/leancloud/core/StorageClient;

    move-result-object p0

    invoke-virtual {p0, p1, p2}, Lcn/leancloud/core/StorageClient;->getEntityStatistics(Ljava/lang/String;Ljava/util/List;)Lio/reactivex/Observable;

    move-result-object p0

    return-object p0

    .line 288
    :cond_2f
    invoke-static {}, Lcn/leancloud/core/PaasClient;->getStorageClient()Lcn/leancloud/core/StorageClient;

    move-result-object p0

    invoke-virtual {p0, p1, p2}, Lcn/leancloud/core/StorageClient;->getObjectStatistics(Ljava/lang/String;Ljava/util/List;)Lio/reactivex/Observable;

    move-result-object p0

    return-object p0

    .line 281
    :cond_38
    :goto_38
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "memberType or memberId is invalid."

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    invoke-static {p0}, Lio/reactivex/Observable;->error(Ljava/lang/Throwable;)Lio/reactivex/Observable;

    move-result-object p0

    return-object p0
.end method

.method public static getUserStatistics(Lcn/leancloud/LCUser;)Lio/reactivex/Observable;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcn/leancloud/LCUser;",
            ")",
            "Lio/reactivex/Observable<",
            "Lcn/leancloud/LCStatisticResult;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x0

    .line 239
    invoke-static {p0, v0}, Lcn/leancloud/LCLeaderboard;->getUserStatistics(Lcn/leancloud/LCUser;Ljava/util/List;)Lio/reactivex/Observable;

    move-result-object p0

    return-object p0
.end method

.method public static getUserStatistics(Lcn/leancloud/LCUser;Ljava/util/List;)Lio/reactivex/Observable;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcn/leancloud/LCUser;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
            "Lio/reactivex/Observable<",
            "Lcn/leancloud/LCStatisticResult;",
            ">;"
        }
    .end annotation

    if-eqz p0, :cond_1a

    .line 249
    invoke-virtual {p0}, Lcn/leancloud/LCUser;->getObjectId()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_d

    goto :goto_1a

    .line 252
    :cond_d
    invoke-static {}, Lcn/leancloud/core/PaasClient;->getStorageClient()Lcn/leancloud/core/StorageClient;

    move-result-object v0

    invoke-virtual {p0}, Lcn/leancloud/LCUser;->getObjectId()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0, p1}, Lcn/leancloud/core/StorageClient;->getUserStatistics(Ljava/lang/String;Ljava/util/List;)Lio/reactivex/Observable;

    move-result-object p0

    return-object p0

    .line 250
    :cond_1a
    :goto_1a
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string/jumbo p1, "user is invalid."

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    invoke-static {p0}, Lio/reactivex/Observable;->error(Ljava/lang/Throwable;)Lio/reactivex/Observable;

    move-result-object p0

    return-object p0
.end method

.method protected static lookup(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Enum<",
            "TT;>;>(",
            "Ljava/lang/Class<",
            "TT;>;",
            "Ljava/lang/String;",
            ")TT;"
        }
    .end annotation

    .line 145
    invoke-virtual {p0}, Ljava/lang/Class;->getEnumConstants()[Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Ljava/lang/Enum;

    array-length v0, p0

    const/4 v1, 0x0

    :goto_8
    if-ge v1, v0, :cond_1a

    aget-object v2, p0, v1

    .line 146
    invoke-virtual {v2}, Ljava/lang/Enum;->name()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_17

    return-object v2

    :cond_17
    add-int/lit8 v1, v1, 0x1

    goto :goto_8

    :cond_1a
    const/4 p0, 0x0

    return-object p0
.end method

.method public static queryGroupStatistics(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)Lio/reactivex/Observable;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
            "Lio/reactivex/Observable<",
            "Lcn/leancloud/LCStatisticResult;",
            ">;"
        }
    .end annotation

    .line 304
    invoke-static {p1}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_12

    .line 305
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "name is empty"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    invoke-static {p0}, Lio/reactivex/Observable;->error(Ljava/lang/Throwable;)Lio/reactivex/Observable;

    move-result-object p0

    return-object p0

    .line 307
    :cond_12
    invoke-static {p0}, Lcn/leancloud/LCLeaderboard;->convertLeaderboardType4Stats(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 308
    invoke-static {}, Lcn/leancloud/core/PaasClient;->getStorageClient()Lcn/leancloud/core/StorageClient;

    move-result-object v0

    invoke-virtual {v0, p0, p1, p2}, Lcn/leancloud/core/StorageClient;->getGroupStatistics(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)Lio/reactivex/Observable;

    move-result-object p0

    return-object p0
.end method

.method public static updateStatistic(Lcn/leancloud/LCUser;Ljava/util/Map;)Lio/reactivex/Observable;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcn/leancloud/LCUser;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Double;",
            ">;)",
            "Lio/reactivex/Observable<",
            "Lcn/leancloud/LCStatisticResult;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x0

    .line 206
    invoke-static {p0, p1, v0}, Lcn/leancloud/LCLeaderboard;->updateStatistic(Lcn/leancloud/LCUser;Ljava/util/Map;Z)Lio/reactivex/Observable;

    move-result-object p0

    return-object p0
.end method

.method public static updateStatistic(Lcn/leancloud/LCUser;Ljava/util/Map;Z)Lio/reactivex/Observable;
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcn/leancloud/LCUser;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Double;",
            ">;Z)",
            "Lio/reactivex/Observable<",
            "Lcn/leancloud/LCStatisticResult;",
            ">;"
        }
    .end annotation

    if-nez p0, :cond_f

    .line 218
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string/jumbo p1, "user is null"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    invoke-static {p0}, Lio/reactivex/Observable;->error(Ljava/lang/Throwable;)Lio/reactivex/Observable;

    move-result-object p0

    return-object p0

    :cond_f
    if-eqz p1, :cond_5c

    .line 220
    invoke-interface {p1}, Ljava/util/Map;->size()I

    move-result v0

    const/4 v1, 0x1

    if-ge v0, v1, :cond_19

    goto :goto_5c

    .line 223
    :cond_19
    new-instance v0, Ljava/util/ArrayList;

    invoke-interface {p1}, Ljava/util/Map;->size()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 224
    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_2a
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_53

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 225
    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    const-string/jumbo v3, "statisticName"

    .line 226
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    invoke-interface {v2, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string/jumbo v3, "statisticValue"

    .line 227
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    invoke-interface {v2, v3, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 228
    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_2a

    .line 230
    :cond_53
    invoke-static {}, Lcn/leancloud/core/PaasClient;->getStorageClient()Lcn/leancloud/core/StorageClient;

    move-result-object p1

    invoke-virtual {p1, p0, v0, p2}, Lcn/leancloud/core/StorageClient;->updateUserStatistics(Lcn/leancloud/LCUser;Ljava/util/List;Z)Lio/reactivex/Observable;

    move-result-object p0

    return-object p0

    .line 221
    :cond_5c
    :goto_5c
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "params is empty"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    invoke-static {p0}, Lio/reactivex/Observable;->error(Ljava/lang/Throwable;)Lio/reactivex/Observable;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public destroy()Lio/reactivex/Observable;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lio/reactivex/Observable<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation

    .line 585
    iget-object v0, p0, Lcn/leancloud/LCLeaderboard;->statisticName:Ljava/lang/String;

    invoke-static {v0}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_15

    .line 586
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string/jumbo v1, "statistic name is empty."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Lio/reactivex/Observable;->error(Ljava/lang/Throwable;)Lio/reactivex/Observable;

    move-result-object v0

    return-object v0

    .line 588
    :cond_15
    invoke-static {}, Lcn/leancloud/core/PaasClient;->getStorageClient()Lcn/leancloud/core/StorageClient;

    move-result-object v0

    iget-object v1, p0, Lcn/leancloud/LCLeaderboard;->statisticName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcn/leancloud/core/StorageClient;->destroyLeaderboard(Ljava/lang/String;)Lio/reactivex/Observable;

    move-result-object v0

    return-object v0
.end method

.method public getAroundInGroupResults(Ljava/util/List;Ljava/lang/String;ILjava/util/List;Ljava/util/List;)Lio/reactivex/Observable;
    .registers 18
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            "I",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
            "Lio/reactivex/Observable<",
            "Lcn/leancloud/LCLeaderboardResult;",
            ">;"
        }
    .end annotation

    move-object v0, p0

    .line 420
    iget-object v1, v0, Lcn/leancloud/LCLeaderboard;->statisticName:Ljava/lang/String;

    invoke-static {v1}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_15

    .line 421
    new-instance v1, Ljava/lang/IllegalArgumentException;

    const-string v2, "name is empty"

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    invoke-static {v1}, Lio/reactivex/Observable;->error(Ljava/lang/Throwable;)Lio/reactivex/Observable;

    move-result-object v1

    return-object v1

    .line 423
    :cond_15
    iget-object v1, v0, Lcn/leancloud/LCLeaderboard;->memberType:Ljava/lang/String;

    invoke-static {v1}, Lcn/leancloud/LCLeaderboard;->convertLeaderboardType4Rank(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 424
    invoke-static {}, Lcn/leancloud/core/PaasClient;->getStorageClient()Lcn/leancloud/core/StorageClient;

    move-result-object v2

    iget-object v4, v0, Lcn/leancloud/LCLeaderboard;->statisticName:Ljava/lang/String;

    const/4 v9, 0x0

    iget v11, v0, Lcn/leancloud/LCLeaderboard;->version:I

    move-object v5, p1

    move-object v6, p2

    move v7, p3

    move-object/from16 v8, p4

    move-object/from16 v10, p5

    invoke-virtual/range {v2 .. v11}, Lcn/leancloud/core/StorageClient;->getLeaderboardAroundInGroupResults(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/lang/String;ILjava/util/List;Ljava/util/List;Ljava/util/List;I)Lio/reactivex/Observable;

    move-result-object v1

    return-object v1
.end method

.method public getAroundResults(Ljava/lang/String;IILjava/util/List;Ljava/util/List;)Lio/reactivex/Observable;
    .registers 18
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "II",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
            "Lio/reactivex/Observable<",
            "Lcn/leancloud/LCLeaderboardResult;",
            ">;"
        }
    .end annotation

    move-object v0, p0

    .line 400
    iget-object v1, v0, Lcn/leancloud/LCLeaderboard;->statisticName:Ljava/lang/String;

    invoke-static {v1}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_15

    .line 401
    new-instance v1, Ljava/lang/IllegalArgumentException;

    const-string v2, "name is empty"

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    invoke-static {v1}, Lio/reactivex/Observable;->error(Ljava/lang/Throwable;)Lio/reactivex/Observable;

    move-result-object v1

    return-object v1

    .line 403
    :cond_15
    iget-object v1, v0, Lcn/leancloud/LCLeaderboard;->memberType:Ljava/lang/String;

    invoke-static {v1}, Lcn/leancloud/LCLeaderboard;->convertLeaderboardType4Rank(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 404
    invoke-static {}, Lcn/leancloud/core/PaasClient;->getStorageClient()Lcn/leancloud/core/StorageClient;

    move-result-object v2

    iget-object v4, v0, Lcn/leancloud/LCLeaderboard;->statisticName:Ljava/lang/String;

    const/4 v9, 0x0

    iget v11, v0, Lcn/leancloud/LCLeaderboard;->version:I

    move-object v5, p1

    move v6, p2

    move v7, p3

    move-object/from16 v8, p4

    move-object/from16 v10, p5

    invoke-virtual/range {v2 .. v11}, Lcn/leancloud/core/StorageClient;->getLeaderboardAroundResults(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IILjava/util/List;Ljava/util/List;Ljava/util/List;I)Lio/reactivex/Observable;

    move-result-object v1

    return-object v1
.end method

.method public getCreatedAt()Ljava/util/Date;
    .registers 2

    .line 102
    iget-object v0, p0, Lcn/leancloud/LCLeaderboard;->createdAt:Ljava/util/Date;

    invoke-virtual {v0}, Ljava/util/Date;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Date;

    return-object v0
.end method

.method public getGroupResults(Ljava/util/List;IILjava/util/List;Ljava/util/List;)Lio/reactivex/Observable;
    .registers 18
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;II",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
            "Lio/reactivex/Observable<",
            "Lcn/leancloud/LCLeaderboardResult;",
            ">;"
        }
    .end annotation

    move-object v0, p0

    .line 380
    iget-object v1, v0, Lcn/leancloud/LCLeaderboard;->statisticName:Ljava/lang/String;

    invoke-static {v1}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_15

    .line 381
    new-instance v1, Ljava/lang/IllegalArgumentException;

    const-string v2, "name is empty"

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    invoke-static {v1}, Lio/reactivex/Observable;->error(Ljava/lang/Throwable;)Lio/reactivex/Observable;

    move-result-object v1

    return-object v1

    .line 383
    :cond_15
    iget-object v1, v0, Lcn/leancloud/LCLeaderboard;->memberType:Ljava/lang/String;

    invoke-static {v1}, Lcn/leancloud/LCLeaderboard;->convertLeaderboardType4Rank(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 384
    invoke-static {}, Lcn/leancloud/core/PaasClient;->getStorageClient()Lcn/leancloud/core/StorageClient;

    move-result-object v2

    iget-object v4, v0, Lcn/leancloud/LCLeaderboard;->statisticName:Ljava/lang/String;

    const/4 v9, 0x0

    iget v11, v0, Lcn/leancloud/LCLeaderboard;->version:I

    move-object v5, p1

    move v6, p2

    move v7, p3

    move-object/from16 v8, p4

    move-object/from16 v10, p5

    invoke-virtual/range {v2 .. v11}, Lcn/leancloud/core/StorageClient;->getLeaderboardGroupResults(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;IILjava/util/List;Ljava/util/List;Ljava/util/List;I)Lio/reactivex/Observable;

    move-result-object v1

    return-object v1
.end method

.method public getNextResetAt()Ljava/util/Date;
    .registers 2

    .line 94
    iget-object v0, p0, Lcn/leancloud/LCLeaderboard;->nextResetAt:Ljava/util/Date;

    invoke-virtual {v0}, Ljava/util/Date;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Date;

    return-object v0
.end method

.method public getOrder()Lcn/leancloud/LCLeaderboard$LCLeaderboardOrder;
    .registers 2

    .line 62
    iget-object v0, p0, Lcn/leancloud/LCLeaderboard;->order:Lcn/leancloud/LCLeaderboard$LCLeaderboardOrder;

    return-object v0
.end method

.method public getResults(IILjava/util/List;Ljava/util/List;)Lio/reactivex/Observable;
    .registers 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
            "Lio/reactivex/Observable<",
            "Lcn/leancloud/LCLeaderboardResult;",
            ">;"
        }
    .end annotation

    const/4 v5, 0x0

    move-object v0, p0

    move v1, p1

    move v2, p2

    move-object v3, p3

    move-object v4, p4

    .line 345
    invoke-virtual/range {v0 .. v5}, Lcn/leancloud/LCLeaderboard;->getResults(IILjava/util/List;Ljava/util/List;Z)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1
.end method

.method public getResults(IILjava/util/List;Ljava/util/List;Z)Lio/reactivex/Observable;
    .registers 18
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;Z)",
            "Lio/reactivex/Observable<",
            "Lcn/leancloud/LCLeaderboardResult;",
            ">;"
        }
    .end annotation

    move-object v0, p0

    .line 360
    iget-object v1, v0, Lcn/leancloud/LCLeaderboard;->statisticName:Ljava/lang/String;

    invoke-static {v1}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_15

    .line 361
    new-instance v1, Ljava/lang/IllegalArgumentException;

    const-string v2, "name is empty"

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    invoke-static {v1}, Lio/reactivex/Observable;->error(Ljava/lang/Throwable;)Lio/reactivex/Observable;

    move-result-object v1

    return-object v1

    .line 363
    :cond_15
    iget-object v1, v0, Lcn/leancloud/LCLeaderboard;->memberType:Ljava/lang/String;

    invoke-static {v1}, Lcn/leancloud/LCLeaderboard;->convertLeaderboardType4Rank(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 364
    invoke-static {}, Lcn/leancloud/core/PaasClient;->getStorageClient()Lcn/leancloud/core/StorageClient;

    move-result-object v2

    iget-object v4, v0, Lcn/leancloud/LCLeaderboard;->statisticName:Ljava/lang/String;

    const/4 v8, 0x0

    iget v10, v0, Lcn/leancloud/LCLeaderboard;->version:I

    move v5, p1

    move v6, p2

    move-object v7, p3

    move-object/from16 v9, p4

    move/from16 v11, p5

    invoke-virtual/range {v2 .. v11}, Lcn/leancloud/core/StorageClient;->getLeaderboardResults(Ljava/lang/String;Ljava/lang/String;IILjava/util/List;Ljava/util/List;Ljava/util/List;IZ)Lio/reactivex/Observable;

    move-result-object v1

    return-object v1
.end method

.method public getStatisticName()Ljava/lang/String;
    .registers 2

    .line 54
    iget-object v0, p0, Lcn/leancloud/LCLeaderboard;->statisticName:Ljava/lang/String;

    return-object v0
.end method

.method public getUpdateStrategy()Lcn/leancloud/LCLeaderboard$LCLeaderboardUpdateStrategy;
    .registers 2

    .line 70
    iget-object v0, p0, Lcn/leancloud/LCLeaderboard;->updateStrategy:Lcn/leancloud/LCLeaderboard$LCLeaderboardUpdateStrategy;

    return-object v0
.end method

.method public getVersion()I
    .registers 2

    .line 86
    iget v0, p0, Lcn/leancloud/LCLeaderboard;->version:I

    return v0
.end method

.method public getVersionChangeInterval()Lcn/leancloud/LCLeaderboard$LCLeaderboardVersionChangeInterval;
    .registers 2

    .line 78
    iget-object v0, p0, Lcn/leancloud/LCLeaderboard;->versionChangeInterval:Lcn/leancloud/LCLeaderboard$LCLeaderboardVersionChangeInterval;

    return-object v0
.end method

.method public queryGroupStatistics(Ljava/util/List;)Lio/reactivex/Observable;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
            "Lio/reactivex/Observable<",
            "Lcn/leancloud/LCStatisticResult;",
            ">;"
        }
    .end annotation

    .line 434
    iget-object v0, p0, Lcn/leancloud/LCLeaderboard;->memberType:Ljava/lang/String;

    iget-object v1, p0, Lcn/leancloud/LCLeaderboard;->statisticName:Ljava/lang/String;

    invoke-static {v0, v1, p1}, Lcn/leancloud/LCLeaderboard;->queryGroupStatistics(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1
.end method

.method public reset()Lio/reactivex/Observable;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lio/reactivex/Observable<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation

    .line 514
    iget-object v0, p0, Lcn/leancloud/LCLeaderboard;->statisticName:Ljava/lang/String;

    invoke-static {v0}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_15

    .line 515
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string/jumbo v1, "statistic name is empty."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Lio/reactivex/Observable;->error(Ljava/lang/Throwable;)Lio/reactivex/Observable;

    move-result-object v0

    return-object v0

    .line 517
    :cond_15
    invoke-static {}, Lcn/leancloud/core/PaasClient;->getStorageClient()Lcn/leancloud/core/StorageClient;

    move-result-object v0

    iget-object v1, p0, Lcn/leancloud/LCLeaderboard;->statisticName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcn/leancloud/core/StorageClient;->resetLeaderboard(Ljava/lang/String;)Lio/reactivex/Observable;

    move-result-object v0

    new-instance v1, Lcn/leancloud/LCLeaderboard$3;

    invoke-direct {v1, p0}, Lcn/leancloud/LCLeaderboard$3;-><init>(Lcn/leancloud/LCLeaderboard;)V

    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->map(Lio/reactivex/functions/Function;)Lio/reactivex/Observable;

    move-result-object v0

    return-object v0
.end method

.method setCreatedAt(Ljava/util/Date;)V
    .registers 2

    .line 132
    iput-object p1, p0, Lcn/leancloud/LCLeaderboard;->createdAt:Ljava/util/Date;

    return-void
.end method

.method setNextResetAt(Ljava/util/Date;)V
    .registers 2

    .line 128
    iput-object p1, p0, Lcn/leancloud/LCLeaderboard;->nextResetAt:Ljava/util/Date;

    return-void
.end method

.method setOrder(Lcn/leancloud/LCLeaderboard$LCLeaderboardOrder;)V
    .registers 2

    if-eqz p1, :cond_4

    .line 107
    iput-object p1, p0, Lcn/leancloud/LCLeaderboard;->order:Lcn/leancloud/LCLeaderboard$LCLeaderboardOrder;

    :cond_4
    return-void
.end method

.method setUpdateStrategy(Lcn/leancloud/LCLeaderboard$LCLeaderboardUpdateStrategy;)V
    .registers 2

    if-eqz p1, :cond_4

    .line 113
    iput-object p1, p0, Lcn/leancloud/LCLeaderboard;->updateStrategy:Lcn/leancloud/LCLeaderboard$LCLeaderboardUpdateStrategy;

    :cond_4
    return-void
.end method

.method public setVersion(I)V
    .registers 2

    .line 124
    iput p1, p0, Lcn/leancloud/LCLeaderboard;->version:I

    return-void
.end method

.method setVersionChangeInterval(Lcn/leancloud/LCLeaderboard$LCLeaderboardVersionChangeInterval;)V
    .registers 2

    if-eqz p1, :cond_4

    .line 119
    iput-object p1, p0, Lcn/leancloud/LCLeaderboard;->versionChangeInterval:Lcn/leancloud/LCLeaderboard$LCLeaderboardVersionChangeInterval;

    :cond_4
    return-void
.end method

.method public updateUpdateStrategy(Lcn/leancloud/LCLeaderboard$LCLeaderboardUpdateStrategy;)Lio/reactivex/Observable;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcn/leancloud/LCLeaderboard$LCLeaderboardUpdateStrategy;",
            ")",
            "Lio/reactivex/Observable<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation

    .line 563
    iget-object v0, p0, Lcn/leancloud/LCLeaderboard;->statisticName:Ljava/lang/String;

    invoke-static {v0}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_15

    .line 564
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string/jumbo v0, "statistic name is empty."

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Lio/reactivex/Observable;->error(Ljava/lang/Throwable;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1

    :cond_15
    if-nez p1, :cond_24

    .line 567
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string/jumbo v0, "strategy is null."

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Lio/reactivex/Observable;->error(Ljava/lang/Throwable;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1

    .line 569
    :cond_24
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 570
    invoke-virtual {p1}, Lcn/leancloud/LCLeaderboard$LCLeaderboardUpdateStrategy;->toString()Ljava/lang/String;

    move-result-object v1

    sget-object v2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v1, v2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    const-string/jumbo v2, "updateStrategy"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 571
    invoke-static {}, Lcn/leancloud/core/PaasClient;->getStorageClient()Lcn/leancloud/core/StorageClient;

    move-result-object v1

    iget-object v2, p0, Lcn/leancloud/LCLeaderboard;->statisticName:Ljava/lang/String;

    invoke-virtual {v1, v2, v0}, Lcn/leancloud/core/StorageClient;->updateLeaderboard(Ljava/lang/String;Ljava/util/Map;)Lio/reactivex/Observable;

    move-result-object v0

    new-instance v1, Lcn/leancloud/LCLeaderboard$5;

    invoke-direct {v1, p0, p1}, Lcn/leancloud/LCLeaderboard$5;-><init>(Lcn/leancloud/LCLeaderboard;Lcn/leancloud/LCLeaderboard$LCLeaderboardUpdateStrategy;)V

    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->map(Lio/reactivex/functions/Function;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1
.end method

.method public updateVersionChangeInterval(Lcn/leancloud/LCLeaderboard$LCLeaderboardVersionChangeInterval;)Lio/reactivex/Observable;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcn/leancloud/LCLeaderboard$LCLeaderboardVersionChangeInterval;",
            ")",
            "Lio/reactivex/Observable<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation

    .line 536
    iget-object v0, p0, Lcn/leancloud/LCLeaderboard;->statisticName:Ljava/lang/String;

    invoke-static {v0}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_15

    .line 537
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string/jumbo v0, "statistic name is empty."

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Lio/reactivex/Observable;->error(Ljava/lang/Throwable;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1

    :cond_15
    if-nez p1, :cond_23

    .line 540
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "interval is null."

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Lio/reactivex/Observable;->error(Ljava/lang/Throwable;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1

    .line 542
    :cond_23
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 543
    invoke-virtual {p1}, Lcn/leancloud/LCLeaderboard$LCLeaderboardVersionChangeInterval;->toString()Ljava/lang/String;

    move-result-object v1

    sget-object v2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v1, v2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    const-string/jumbo v2, "versionChangeInterval"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 544
    invoke-static {}, Lcn/leancloud/core/PaasClient;->getStorageClient()Lcn/leancloud/core/StorageClient;

    move-result-object v1

    iget-object v2, p0, Lcn/leancloud/LCLeaderboard;->statisticName:Ljava/lang/String;

    invoke-virtual {v1, v2, v0}, Lcn/leancloud/core/StorageClient;->updateLeaderboard(Ljava/lang/String;Ljava/util/Map;)Lio/reactivex/Observable;

    move-result-object v0

    new-instance v1, Lcn/leancloud/LCLeaderboard$4;

    invoke-direct {v1, p0, p1}, Lcn/leancloud/LCLeaderboard$4;-><init>(Lcn/leancloud/LCLeaderboard;Lcn/leancloud/LCLeaderboard$LCLeaderboardVersionChangeInterval;)V

    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->map(Lio/reactivex/functions/Function;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1
.end method

###### Class cn.leancloud.LCLeaderboard.AnonymousClass1 (cn.leancloud.LCLeaderboard$1)
.class final Lcn/leancloud/LCLeaderboard$1;
.super Ljava/lang/Object;
.source "LCLeaderboard.java"

# interfaces
.implements Lio/reactivex/functions/Function;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/leancloud/LCLeaderboard;->createWithMemberType(Ljava/lang/String;Ljava/lang/String;Lcn/leancloud/LCLeaderboard$LCLeaderboardOrder;Lcn/leancloud/LCLeaderboard$LCLeaderboardUpdateStrategy;Lcn/leancloud/LCLeaderboard$LCLeaderboardVersionChangeInterval;)Lio/reactivex/Observable;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lio/reactivex/functions/Function<",
        "Lcn/leancloud/LCObject;",
        "Lcn/leancloud/LCLeaderboard;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 484
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public apply(Lcn/leancloud/LCObject;)Lcn/leancloud/LCLeaderboard;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 487
    new-instance v0, Lcn/leancloud/LCLeaderboard;

    invoke-direct {v0, p1}, Lcn/leancloud/LCLeaderboard;-><init>(Lcn/leancloud/LCObject;)V

    return-object v0
.end method

.method public bridge synthetic apply(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 484
    check-cast p1, Lcn/leancloud/LCObject;

    invoke-virtual {p0, p1}, Lcn/leancloud/LCLeaderboard$1;->apply(Lcn/leancloud/LCObject;)Lcn/leancloud/LCLeaderboard;

    move-result-object p1

    return-object p1
.end method

###### Class cn.leancloud.LCLeaderboard.AnonymousClass2 (cn.leancloud.LCLeaderboard$2)
.class final Lcn/leancloud/LCLeaderboard$2;
.super Ljava/lang/Object;
.source "LCLeaderboard.java"

# interfaces
.implements Lio/reactivex/functions/Function;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/leancloud/LCLeaderboard;->fetchByName(Ljava/lang/String;)Lio/reactivex/Observable;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lio/reactivex/functions/Function<",
        "Lcn/leancloud/LCObject;",
        "Lcn/leancloud/LCLeaderboard;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 501
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public apply(Lcn/leancloud/LCObject;)Lcn/leancloud/LCLeaderboard;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 504
    new-instance v0, Lcn/leancloud/LCLeaderboard;

    invoke-direct {v0, p1}, Lcn/leancloud/LCLeaderboard;-><init>(Lcn/leancloud/LCObject;)V

    return-object v0
.end method

.method public bridge synthetic apply(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 501
    check-cast p1, Lcn/leancloud/LCObject;

    invoke-virtual {p0, p1}, Lcn/leancloud/LCLeaderboard$2;->apply(Lcn/leancloud/LCObject;)Lcn/leancloud/LCLeaderboard;

    move-result-object p1

    return-object p1
.end method

###### Class cn.leancloud.LCLeaderboard.AnonymousClass3 (cn.leancloud.LCLeaderboard$3)
.class Lcn/leancloud/LCLeaderboard$3;
.super Ljava/lang/Object;
.source "LCLeaderboard.java"

# interfaces
.implements Lio/reactivex/functions/Function;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/leancloud/LCLeaderboard;->reset()Lio/reactivex/Observable;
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
        "Ljava/lang/Boolean;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcn/leancloud/LCLeaderboard;


# direct methods
.method constructor <init>(Lcn/leancloud/LCLeaderboard;)V
    .registers 2

    .line 517
    iput-object p1, p0, Lcn/leancloud/LCLeaderboard$3;->this$0:Lcn/leancloud/LCLeaderboard;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public apply(Lcn/leancloud/LCObject;)Ljava/lang/Boolean;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 520
    iget-object v0, p0, Lcn/leancloud/LCLeaderboard$3;->this$0:Lcn/leancloud/LCLeaderboard;

    const-string/jumbo v1, "version"

    invoke-virtual {p1, v1}, Lcn/leancloud/LCObject;->getInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcn/leancloud/LCLeaderboard;->setVersion(I)V

    const-string v0, "expiredAt"

    .line 521
    invoke-virtual {p1, v0}, Lcn/leancloud/LCObject;->getDate(Ljava/lang/String;)Ljava/util/Date;

    move-result-object p1

    if-eqz p1, :cond_19

    .line 523
    iget-object v0, p0, Lcn/leancloud/LCLeaderboard$3;->this$0:Lcn/leancloud/LCLeaderboard;

    invoke-virtual {v0, p1}, Lcn/leancloud/LCLeaderboard;->setNextResetAt(Ljava/util/Date;)V

    :cond_19
    const/4 p1, 0x1

    .line 525
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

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

    .line 517
    check-cast p1, Lcn/leancloud/LCObject;

    invoke-virtual {p0, p1}, Lcn/leancloud/LCLeaderboard$3;->apply(Lcn/leancloud/LCObject;)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1
.end method

###### Class cn.leancloud.LCLeaderboard.AnonymousClass4 (cn.leancloud.LCLeaderboard$4)
.class Lcn/leancloud/LCLeaderboard$4;
.super Ljava/lang/Object;
.source "LCLeaderboard.java"

# interfaces
.implements Lio/reactivex/functions/Function;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/leancloud/LCLeaderboard;->updateVersionChangeInterval(Lcn/leancloud/LCLeaderboard$LCLeaderboardVersionChangeInterval;)Lio/reactivex/Observable;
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
        "Ljava/lang/Boolean;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcn/leancloud/LCLeaderboard;

.field final synthetic val$interval:Lcn/leancloud/LCLeaderboard$LCLeaderboardVersionChangeInterval;


# direct methods
.method constructor <init>(Lcn/leancloud/LCLeaderboard;Lcn/leancloud/LCLeaderboard$LCLeaderboardVersionChangeInterval;)V
    .registers 3

    .line 544
    iput-object p1, p0, Lcn/leancloud/LCLeaderboard$4;->this$0:Lcn/leancloud/LCLeaderboard;

    iput-object p2, p0, Lcn/leancloud/LCLeaderboard$4;->val$interval:Lcn/leancloud/LCLeaderboard$LCLeaderboardVersionChangeInterval;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public apply(Lcn/leancloud/LCObject;)Ljava/lang/Boolean;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 547
    iget-object v0, p0, Lcn/leancloud/LCLeaderboard$4;->this$0:Lcn/leancloud/LCLeaderboard;

    iget-object v1, p0, Lcn/leancloud/LCLeaderboard$4;->val$interval:Lcn/leancloud/LCLeaderboard$LCLeaderboardVersionChangeInterval;

    invoke-virtual {v0, v1}, Lcn/leancloud/LCLeaderboard;->setVersionChangeInterval(Lcn/leancloud/LCLeaderboard$LCLeaderboardVersionChangeInterval;)V

    const-string v0, "expiredAt"

    .line 548
    invoke-virtual {p1, v0}, Lcn/leancloud/LCObject;->getDate(Ljava/lang/String;)Ljava/util/Date;

    move-result-object p1

    if-eqz p1, :cond_14

    .line 550
    iget-object v0, p0, Lcn/leancloud/LCLeaderboard$4;->this$0:Lcn/leancloud/LCLeaderboard;

    invoke-virtual {v0, p1}, Lcn/leancloud/LCLeaderboard;->setNextResetAt(Ljava/util/Date;)V

    :cond_14
    const/4 p1, 0x1

    .line 552
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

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

    .line 544
    check-cast p1, Lcn/leancloud/LCObject;

    invoke-virtual {p0, p1}, Lcn/leancloud/LCLeaderboard$4;->apply(Lcn/leancloud/LCObject;)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1
.end method

###### Class cn.leancloud.LCLeaderboard.AnonymousClass5 (cn.leancloud.LCLeaderboard$5)
.class Lcn/leancloud/LCLeaderboard$5;
.super Ljava/lang/Object;
.source "LCLeaderboard.java"

# interfaces
.implements Lio/reactivex/functions/Function;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/leancloud/LCLeaderboard;->updateUpdateStrategy(Lcn/leancloud/LCLeaderboard$LCLeaderboardUpdateStrategy;)Lio/reactivex/Observable;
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
        "Ljava/lang/Boolean;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcn/leancloud/LCLeaderboard;

.field final synthetic val$strategy:Lcn/leancloud/LCLeaderboard$LCLeaderboardUpdateStrategy;


# direct methods
.method constructor <init>(Lcn/leancloud/LCLeaderboard;Lcn/leancloud/LCLeaderboard$LCLeaderboardUpdateStrategy;)V
    .registers 3

    .line 571
    iput-object p1, p0, Lcn/leancloud/LCLeaderboard$5;->this$0:Lcn/leancloud/LCLeaderboard;

    iput-object p2, p0, Lcn/leancloud/LCLeaderboard$5;->val$strategy:Lcn/leancloud/LCLeaderboard$LCLeaderboardUpdateStrategy;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public apply(Lcn/leancloud/LCObject;)Ljava/lang/Boolean;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 574
    iget-object v0, p0, Lcn/leancloud/LCLeaderboard$5;->this$0:Lcn/leancloud/LCLeaderboard;

    iget-object v1, p0, Lcn/leancloud/LCLeaderboard$5;->val$strategy:Lcn/leancloud/LCLeaderboard$LCLeaderboardUpdateStrategy;

    invoke-virtual {v0, v1}, Lcn/leancloud/LCLeaderboard;->setUpdateStrategy(Lcn/leancloud/LCLeaderboard$LCLeaderboardUpdateStrategy;)V

    if-eqz p1, :cond_b

    const/4 p1, 0x1

    goto :goto_c

    :cond_b
    const/4 p1, 0x0

    .line 575
    :goto_c
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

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

    .line 571
    check-cast p1, Lcn/leancloud/LCObject;

    invoke-virtual {p0, p1}, Lcn/leancloud/LCLeaderboard$5;->apply(Lcn/leancloud/LCObject;)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1
.end method

###### Class cn.leancloud.LCLeaderboard.LCLeaderboardOrder (cn.leancloud.LCLeaderboard$LCLeaderboardOrder)
.class public final enum Lcn/leancloud/LCLeaderboard$LCLeaderboardOrder;
.super Ljava/lang/Enum;
.source "LCLeaderboard.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcn/leancloud/LCLeaderboard;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "LCLeaderboardOrder"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcn/leancloud/LCLeaderboard$LCLeaderboardOrder;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcn/leancloud/LCLeaderboard$LCLeaderboardOrder;

.field public static final enum Ascending:Lcn/leancloud/LCLeaderboard$LCLeaderboardOrder;

.field public static final enum Descending:Lcn/leancloud/LCLeaderboard$LCLeaderboardOrder;


# direct methods
.method static constructor <clinit>()V
    .registers 5

    .line 26
    new-instance v0, Lcn/leancloud/LCLeaderboard$LCLeaderboardOrder;

    const-string v1, "Ascending"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcn/leancloud/LCLeaderboard$LCLeaderboardOrder;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcn/leancloud/LCLeaderboard$LCLeaderboardOrder;->Ascending:Lcn/leancloud/LCLeaderboard$LCLeaderboardOrder;

    .line 27
    new-instance v1, Lcn/leancloud/LCLeaderboard$LCLeaderboardOrder;

    const-string v3, "Descending"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Lcn/leancloud/LCLeaderboard$LCLeaderboardOrder;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lcn/leancloud/LCLeaderboard$LCLeaderboardOrder;->Descending:Lcn/leancloud/LCLeaderboard$LCLeaderboardOrder;

    const/4 v3, 0x2

    new-array v3, v3, [Lcn/leancloud/LCLeaderboard$LCLeaderboardOrder;

    aput-object v0, v3, v2

    aput-object v1, v3, v4

    .line 25
    sput-object v3, Lcn/leancloud/LCLeaderboard$LCLeaderboardOrder;->$VALUES:[Lcn/leancloud/LCLeaderboard$LCLeaderboardOrder;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 25
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcn/leancloud/LCLeaderboard$LCLeaderboardOrder;
    .registers 2

    .line 25
    const-class v0, Lcn/leancloud/LCLeaderboard$LCLeaderboardOrder;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcn/leancloud/LCLeaderboard$LCLeaderboardOrder;

    return-object p0
.end method

.method public static values()[Lcn/leancloud/LCLeaderboard$LCLeaderboardOrder;
    .registers 1

    .line 25
    sget-object v0, Lcn/leancloud/LCLeaderboard$LCLeaderboardOrder;->$VALUES:[Lcn/leancloud/LCLeaderboard$LCLeaderboardOrder;

    invoke-virtual {v0}, [Lcn/leancloud/LCLeaderboard$LCLeaderboardOrder;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcn/leancloud/LCLeaderboard$LCLeaderboardOrder;

    return-object v0
.end method

###### Class cn.leancloud.LCLeaderboard.LCLeaderboardUpdateStrategy (cn.leancloud.LCLeaderboard$LCLeaderboardUpdateStrategy)
.class public final enum Lcn/leancloud/LCLeaderboard$LCLeaderboardUpdateStrategy;
.super Ljava/lang/Enum;
.source "LCLeaderboard.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcn/leancloud/LCLeaderboard;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "LCLeaderboardUpdateStrategy"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcn/leancloud/LCLeaderboard$LCLeaderboardUpdateStrategy;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcn/leancloud/LCLeaderboard$LCLeaderboardUpdateStrategy;

.field public static final enum Better:Lcn/leancloud/LCLeaderboard$LCLeaderboardUpdateStrategy;

.field public static final enum Last:Lcn/leancloud/LCLeaderboard$LCLeaderboardUpdateStrategy;

.field public static final enum Sum:Lcn/leancloud/LCLeaderboard$LCLeaderboardUpdateStrategy;


# direct methods
.method static constructor <clinit>()V
    .registers 7

    .line 30
    new-instance v0, Lcn/leancloud/LCLeaderboard$LCLeaderboardUpdateStrategy;

    const-string v1, "Better"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcn/leancloud/LCLeaderboard$LCLeaderboardUpdateStrategy;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcn/leancloud/LCLeaderboard$LCLeaderboardUpdateStrategy;->Better:Lcn/leancloud/LCLeaderboard$LCLeaderboardUpdateStrategy;

    .line 31
    new-instance v1, Lcn/leancloud/LCLeaderboard$LCLeaderboardUpdateStrategy;

    const-string v3, "Last"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Lcn/leancloud/LCLeaderboard$LCLeaderboardUpdateStrategy;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lcn/leancloud/LCLeaderboard$LCLeaderboardUpdateStrategy;->Last:Lcn/leancloud/LCLeaderboard$LCLeaderboardUpdateStrategy;

    .line 32
    new-instance v3, Lcn/leancloud/LCLeaderboard$LCLeaderboardUpdateStrategy;

    const-string v5, "Sum"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Lcn/leancloud/LCLeaderboard$LCLeaderboardUpdateStrategy;-><init>(Ljava/lang/String;I)V

    sput-object v3, Lcn/leancloud/LCLeaderboard$LCLeaderboardUpdateStrategy;->Sum:Lcn/leancloud/LCLeaderboard$LCLeaderboardUpdateStrategy;

    const/4 v5, 0x3

    new-array v5, v5, [Lcn/leancloud/LCLeaderboard$LCLeaderboardUpdateStrategy;

    aput-object v0, v5, v2

    aput-object v1, v5, v4

    aput-object v3, v5, v6

    .line 29
    sput-object v5, Lcn/leancloud/LCLeaderboard$LCLeaderboardUpdateStrategy;->$VALUES:[Lcn/leancloud/LCLeaderboard$LCLeaderboardUpdateStrategy;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 29
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcn/leancloud/LCLeaderboard$LCLeaderboardUpdateStrategy;
    .registers 2

    .line 29
    const-class v0, Lcn/leancloud/LCLeaderboard$LCLeaderboardUpdateStrategy;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcn/leancloud/LCLeaderboard$LCLeaderboardUpdateStrategy;

    return-object p0
.end method

.method public static values()[Lcn/leancloud/LCLeaderboard$LCLeaderboardUpdateStrategy;
    .registers 1

    .line 29
    sget-object v0, Lcn/leancloud/LCLeaderboard$LCLeaderboardUpdateStrategy;->$VALUES:[Lcn/leancloud/LCLeaderboard$LCLeaderboardUpdateStrategy;

    invoke-virtual {v0}, [Lcn/leancloud/LCLeaderboard$LCLeaderboardUpdateStrategy;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcn/leancloud/LCLeaderboard$LCLeaderboardUpdateStrategy;

    return-object v0
.end method

###### Class cn.leancloud.LCLeaderboard.LCLeaderboardVersionChangeInterval (cn.leancloud.LCLeaderboard$LCLeaderboardVersionChangeInterval)
.class public final enum Lcn/leancloud/LCLeaderboard$LCLeaderboardVersionChangeInterval;
.super Ljava/lang/Enum;
.source "LCLeaderboard.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcn/leancloud/LCLeaderboard;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "LCLeaderboardVersionChangeInterval"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcn/leancloud/LCLeaderboard$LCLeaderboardVersionChangeInterval;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcn/leancloud/LCLeaderboard$LCLeaderboardVersionChangeInterval;

.field public static final enum Day:Lcn/leancloud/LCLeaderboard$LCLeaderboardVersionChangeInterval;

.field public static final enum Month:Lcn/leancloud/LCLeaderboard$LCLeaderboardVersionChangeInterval;

.field public static final enum Never:Lcn/leancloud/LCLeaderboard$LCLeaderboardVersionChangeInterval;

.field public static final enum Week:Lcn/leancloud/LCLeaderboard$LCLeaderboardVersionChangeInterval;


# direct methods
.method static constructor <clinit>()V
    .registers 9

    .line 35
    new-instance v0, Lcn/leancloud/LCLeaderboard$LCLeaderboardVersionChangeInterval;

    const-string v1, "Never"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcn/leancloud/LCLeaderboard$LCLeaderboardVersionChangeInterval;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcn/leancloud/LCLeaderboard$LCLeaderboardVersionChangeInterval;->Never:Lcn/leancloud/LCLeaderboard$LCLeaderboardVersionChangeInterval;

    .line 36
    new-instance v1, Lcn/leancloud/LCLeaderboard$LCLeaderboardVersionChangeInterval;

    const-string v3, "Day"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Lcn/leancloud/LCLeaderboard$LCLeaderboardVersionChangeInterval;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lcn/leancloud/LCLeaderboard$LCLeaderboardVersionChangeInterval;->Day:Lcn/leancloud/LCLeaderboard$LCLeaderboardVersionChangeInterval;

    .line 37
    new-instance v3, Lcn/leancloud/LCLeaderboard$LCLeaderboardVersionChangeInterval;

    const-string v5, "Week"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Lcn/leancloud/LCLeaderboard$LCLeaderboardVersionChangeInterval;-><init>(Ljava/lang/String;I)V

    sput-object v3, Lcn/leancloud/LCLeaderboard$LCLeaderboardVersionChangeInterval;->Week:Lcn/leancloud/LCLeaderboard$LCLeaderboardVersionChangeInterval;

    .line 38
    new-instance v5, Lcn/leancloud/LCLeaderboard$LCLeaderboardVersionChangeInterval;

    const-string v7, "Month"

    const/4 v8, 0x3

    invoke-direct {v5, v7, v8}, Lcn/leancloud/LCLeaderboard$LCLeaderboardVersionChangeInterval;-><init>(Ljava/lang/String;I)V

    sput-object v5, Lcn/leancloud/LCLeaderboard$LCLeaderboardVersionChangeInterval;->Month:Lcn/leancloud/LCLeaderboard$LCLeaderboardVersionChangeInterval;

    const/4 v7, 0x4

    new-array v7, v7, [Lcn/leancloud/LCLeaderboard$LCLeaderboardVersionChangeInterval;

    aput-object v0, v7, v2

    aput-object v1, v7, v4

    aput-object v3, v7, v6

    aput-object v5, v7, v8

    .line 34
    sput-object v7, Lcn/leancloud/LCLeaderboard$LCLeaderboardVersionChangeInterval;->$VALUES:[Lcn/leancloud/LCLeaderboard$LCLeaderboardVersionChangeInterval;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 34
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcn/leancloud/LCLeaderboard$LCLeaderboardVersionChangeInterval;
    .registers 2

    .line 34
    const-class v0, Lcn/leancloud/LCLeaderboard$LCLeaderboardVersionChangeInterval;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcn/leancloud/LCLeaderboard$LCLeaderboardVersionChangeInterval;

    return-object p0
.end method

.method public static values()[Lcn/leancloud/LCLeaderboard$LCLeaderboardVersionChangeInterval;
    .registers 1

    .line 34
    sget-object v0, Lcn/leancloud/LCLeaderboard$LCLeaderboardVersionChangeInterval;->$VALUES:[Lcn/leancloud/LCLeaderboard$LCLeaderboardVersionChangeInterval;

    invoke-virtual {v0}, [Lcn/leancloud/LCLeaderboard$LCLeaderboardVersionChangeInterval;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcn/leancloud/LCLeaderboard$LCLeaderboardVersionChangeInterval;

    return-object v0
.end method
