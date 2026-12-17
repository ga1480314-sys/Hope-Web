###### Class cn.leancloud.LCUser (cn.leancloud.LCUser)
.class public Lcn/leancloud/LCUser;
.super Lcn/leancloud/LCObject;
.source "LCUser.java"


# annotations
.annotation runtime Lcn/leancloud/annotation/LCClassName;
    value = "_User"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcn/leancloud/LCUser$SNS_PLATFORM;
    }
.end annotation


# static fields
.field public static final ATTR_EMAIL:Ljava/lang/String; = "email"

.field public static final ATTR_MOBILEPHONE:Ljava/lang/String; = "mobilePhoneNumber"

.field private static final ATTR_MOBILEPHONE_VERIFIED:Ljava/lang/String; = "mobilePhoneVerified"

.field private static final ATTR_PASSWORD:Ljava/lang/String; = "password"

.field public static final ATTR_SESSION_TOKEN:Ljava/lang/String; = "sessionToken"

.field private static final ATTR_SMSCODE:Ljava/lang/String; = "smsCode"

.field public static final ATTR_USERNAME:Ljava/lang/String; = "username"

.field private static final AUTHDATA_ATTR_MAIN_ACCOUNT:Ljava/lang/String; = "main_account"

.field private static final AUTHDATA_ATTR_UNIONID:Ljava/lang/String; = "unionid"

.field private static final AUTHDATA_ATTR_UNIONID_PLATFORM:Ljava/lang/String; = "platform"

.field private static final AUTHDATA_PLATFORM_ANONYMOUS:Ljava/lang/String; = "anonymous"

.field private static final AUTHDATA_TAG:Ljava/lang/String; = "authData"

.field public static final CLASS_NAME:Ljava/lang/String; = "_User"

.field public static final FOLLOWEE_TAG:Ljava/lang/String; = "followee"

.field public static final FOLLOWER_TAG:Ljava/lang/String; = "follower"

.field private static final ILLEGALARGUMENT_MSG_FORMAT:Ljava/lang/String; = "illegal parameter. %s must not null/empty."

.field private static final PARAM_ATTR_FRIENDSHIP:Ljava/lang/String; = "friendship"

.field private static transient enableAutomatic:Z = false

.field private static subClazz:Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "+",
            "Lcn/leancloud/LCUser;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 0

    return-void
.end method

.method public constructor <init>()V
    .registers 2

    const-string v0, "_User"

    .line 73
    invoke-direct {p0, v0}, Lcn/leancloud/LCObject;-><init>(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$000(Lcn/leancloud/LCUser;Lcn/leancloud/json/JSONObject;)Ljava/util/Map;
    .registers 2

    .line 32
    invoke-direct {p0, p1}, Lcn/leancloud/LCUser;->parseFollowerAndFollowee(Lcn/leancloud/json/JSONObject;)Ljava/util/Map;

    move-result-object p0

    return-object p0
.end method

.method public static alwaysUseSubUserClass(Ljava/lang/Class;)V
    .registers 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "+",
            "Lcn/leancloud/LCUser;",
            ">;)V"
        }
    .end annotation

    .line 1742
    invoke-static {p0}, Lcn/leancloud/LCUser;->registerSubclass(Ljava/lang/Class;)V

    .line 1743
    sput-object p0, Lcn/leancloud/LCUser;->subClazz:Ljava/lang/Class;

    return-void
.end method

.method public static becomeWithSessionToken(Ljava/lang/String;)Lcn/leancloud/LCUser;
    .registers 2

    const/4 v0, 0x0

    .line 738
    invoke-static {p0, v0}, Lcn/leancloud/LCUser;->becomeWithSessionToken(Ljava/lang/String;Z)Lcn/leancloud/LCUser;

    move-result-object p0

    return-object p0
.end method

.method public static becomeWithSessionToken(Ljava/lang/String;Ljava/lang/Class;)Lcn/leancloud/LCUser;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Lcn/leancloud/LCUser;",
            ">(",
            "Ljava/lang/String;",
            "Ljava/lang/Class<",
            "TT;>;)TT;"
        }
    .end annotation

    const/4 v0, 0x0

    .line 790
    invoke-static {p0, v0, p1}, Lcn/leancloud/LCUser;->becomeWithSessionToken(Ljava/lang/String;ZLjava/lang/Class;)Lcn/leancloud/LCUser;

    move-result-object p0

    return-object p0
.end method

.method public static becomeWithSessionToken(Ljava/lang/String;Z)Lcn/leancloud/LCUser;
    .registers 2

    .line 751
    invoke-static {p0, p1}, Lcn/leancloud/LCUser;->becomeWithSessionTokenInBackground(Ljava/lang/String;Z)Lio/reactivex/Observable;

    move-result-object p0

    invoke-virtual {p0}, Lio/reactivex/Observable;->blockingFirst()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcn/leancloud/LCUser;

    return-object p0
.end method

.method public static becomeWithSessionToken(Ljava/lang/String;ZLjava/lang/Class;)Lcn/leancloud/LCUser;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Lcn/leancloud/LCUser;",
            ">(",
            "Ljava/lang/String;",
            "Z",
            "Ljava/lang/Class<",
            "TT;>;)TT;"
        }
    .end annotation

    .line 806
    invoke-static {p0, p1, p2}, Lcn/leancloud/LCUser;->becomeWithSessionTokenInBackground(Ljava/lang/String;ZLjava/lang/Class;)Lio/reactivex/Observable;

    move-result-object p0

    invoke-virtual {p0}, Lio/reactivex/Observable;->blockingFirst()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcn/leancloud/LCUser;

    return-object p0
.end method

.method public static becomeWithSessionTokenInBackground(Ljava/lang/String;)Lio/reactivex/Observable;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Lio/reactivex/Observable<",
            "+",
            "Lcn/leancloud/LCUser;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x0

    .line 763
    invoke-static {p0, v0}, Lcn/leancloud/LCUser;->becomeWithSessionTokenInBackground(Ljava/lang/String;Z)Lio/reactivex/Observable;

    move-result-object p0

    return-object p0
.end method

.method public static becomeWithSessionTokenInBackground(Ljava/lang/String;Ljava/lang/Class;)Lio/reactivex/Observable;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Lcn/leancloud/LCUser;",
            ">(",
            "Ljava/lang/String;",
            "Ljava/lang/Class<",
            "TT;>;)",
            "Lio/reactivex/Observable<",
            "TT;>;"
        }
    .end annotation

    const/4 v0, 0x0

    .line 820
    invoke-static {p0, v0, p1}, Lcn/leancloud/LCUser;->becomeWithSessionTokenInBackground(Ljava/lang/String;ZLjava/lang/Class;)Lio/reactivex/Observable;

    move-result-object p0

    return-object p0
.end method

.method public static becomeWithSessionTokenInBackground(Ljava/lang/String;Z)Lio/reactivex/Observable;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Z)",
            "Lio/reactivex/Observable<",
            "+",
            "Lcn/leancloud/LCUser;",
            ">;"
        }
    .end annotation

    .line 777
    invoke-static {}, Lcn/leancloud/LCUser;->internalUserClazz()Ljava/lang/Class;

    move-result-object v0

    invoke-static {p0, p1, v0}, Lcn/leancloud/LCUser;->becomeWithSessionTokenInBackground(Ljava/lang/String;ZLjava/lang/Class;)Lio/reactivex/Observable;

    move-result-object p0

    return-object p0
.end method

.method public static becomeWithSessionTokenInBackground(Ljava/lang/String;ZLjava/lang/Class;)Lio/reactivex/Observable;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Lcn/leancloud/LCUser;",
            ">(",
            "Ljava/lang/String;",
            "Z",
            "Ljava/lang/Class<",
            "TT;>;)",
            "Lio/reactivex/Observable<",
            "TT;>;"
        }
    .end annotation

    .line 836
    invoke-static {}, Lcn/leancloud/core/PaasClient;->getStorageClient()Lcn/leancloud/core/StorageClient;

    move-result-object v0

    invoke-virtual {v0, p0, p2}, Lcn/leancloud/core/StorageClient;->createUserBySession(Ljava/lang/String;Ljava/lang/Class;)Lio/reactivex/Observable;

    move-result-object p0

    new-instance p2, Lcn/leancloud/LCUser$5;

    invoke-direct {p2, p1}, Lcn/leancloud/LCUser$5;-><init>(Z)V

    invoke-virtual {p0, p2}, Lio/reactivex/Observable;->map(Lio/reactivex/functions/Function;)Lio/reactivex/Observable;

    move-result-object p0

    return-object p0
.end method

.method public static cast(Lcn/leancloud/LCUser;Ljava/lang/Class;)Lcn/leancloud/LCUser;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Lcn/leancloud/LCUser;",
            ">(",
            "Lcn/leancloud/LCUser;",
            "Ljava/lang/Class<",
            "TT;>;)TT;"
        }
    .end annotation

    .line 1760
    :try_start_0
    invoke-static {p0, p1}, Lcn/leancloud/LCObject;->cast(Lcn/leancloud/LCObject;Ljava/lang/Class;)Lcn/leancloud/LCObject;

    move-result-object p0

    check-cast p0, Lcn/leancloud/LCUser;
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_6} :catch_7

    return-object p0

    :catch_7
    const/4 p0, 0x0

    return-object p0
.end method

.method public static declared-synchronized changeCurrentUser(Lcn/leancloud/LCUser;Z)V
    .registers 5

    const-class v0, Lcn/leancloud/LCUser;

    monitor-enter v0

    .line 940
    :try_start_3
    invoke-static {}, Lcn/leancloud/core/AppConfiguration;->isIncognitoMode()Z

    move-result v1
    :try_end_7
    .catchall {:try_start_3 .. :try_end_7} :catchall_4e

    if-eqz v1, :cond_b

    .line 942
    monitor-exit v0

    return-void

    :cond_b
    if-eqz p0, :cond_12

    :try_start_d
    const-string v1, "password"

    .line 945
    invoke-virtual {p0, v1}, Lcn/leancloud/LCUser;->removeOperationForKey(Ljava/lang/String;)V

    .line 947
    :cond_12
    invoke-static {}, Lcn/leancloud/LCUser;->currentUserArchivePath()Ljava/io/File;

    move-result-object v1

    if-eqz p0, :cond_2b

    if-eqz p1, :cond_2b

    .line 949
    invoke-virtual {p0}, Lcn/leancloud/LCUser;->toJSONString()Ljava/lang/String;

    move-result-object p1

    .line 950
    sget-object v2, Lcn/leancloud/LCUser;->logger:Lcn/leancloud/LCLogger;

    invoke-virtual {v2, p1}, Lcn/leancloud/LCLogger;->d(Ljava/lang/String;)V

    .line 951
    invoke-static {}, Lcn/leancloud/cache/PersistenceUtil;->sharedInstance()Lcn/leancloud/cache/PersistenceUtil;

    move-result-object v2

    invoke-virtual {v2, p1, v1}, Lcn/leancloud/cache/PersistenceUtil;->saveContentToFile(Ljava/lang/String;Ljava/io/File;)Z

    goto :goto_45

    :cond_2b
    if-eqz p1, :cond_45

    .line 953
    invoke-static {}, Lcn/leancloud/cache/PersistenceUtil;->sharedInstance()Lcn/leancloud/cache/PersistenceUtil;

    move-result-object p1

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Lcn/leancloud/cache/PersistenceUtil;->removeLock(Ljava/lang/String;)V

    .line 954
    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    move-result p1

    if-nez p1, :cond_45

    .line 956
    sget-object p1, Lcn/leancloud/LCUser;->logger:Lcn/leancloud/LCLogger;

    const-string v1, "failed to delete currentUser cache file."

    invoke-virtual {p1, v1}, Lcn/leancloud/LCLogger;->w(Ljava/lang/String;)V

    .line 959
    :cond_45
    :goto_45
    invoke-static {}, Lcn/leancloud/core/PaasClient;->getStorageClient()Lcn/leancloud/core/StorageClient;

    move-result-object p1

    invoke-virtual {p1, p0}, Lcn/leancloud/core/StorageClient;->setCurrentUser(Lcn/leancloud/LCUser;)V
    :try_end_4c
    .catchall {:try_start_d .. :try_end_4c} :catchall_4e

    .line 960
    monitor-exit v0

    return-void

    :catchall_4e
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method private checkUserAuthentication(Lcn/leancloud/callback/LCCallback;)Z
    .registers 4

    .line 1195
    invoke-virtual {p0}, Lcn/leancloud/LCUser;->isAuthenticated()Z

    move-result v0

    if-eqz v0, :cond_13

    invoke-virtual {p0}, Lcn/leancloud/LCUser;->getObjectId()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_11

    goto :goto_13

    :cond_11
    const/4 p1, 0x1

    return p1

    :cond_13
    :goto_13
    if-eqz p1, :cond_20

    const/16 v0, 0xce

    const-string v1, "No valid session token, make sure signUp or login has been called."

    .line 1197
    invoke-static {v0, v1}, Lcn/leancloud/utils/ErrorUtils;->propagateException(ILjava/lang/String;)Lcn/leancloud/LCException;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcn/leancloud/callback/LCCallback;->internalDone(Lcn/leancloud/LCException;)V

    :cond_20
    const/4 p1, 0x0

    return p1
.end method

.method private static createUserMap(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .line 415
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 417
    invoke-static {p0}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1a

    invoke-static {p3}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_12

    goto :goto_1a

    .line 418
    :cond_12
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Blank username and blank mobile phone number"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 420
    :cond_1a
    :goto_1a
    invoke-static {p0}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_26

    const-string/jumbo v1, "username"

    .line 421
    invoke-interface {v0, v1, p0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 423
    :cond_26
    invoke-static {p1}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_31

    const-string p0, "password"

    .line 424
    invoke-interface {v0, p0, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 426
    :cond_31
    invoke-static {p2}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_3c

    const-string p0, "email"

    .line 427
    invoke-interface {v0, p0, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 429
    :cond_3c
    invoke-static {p3}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_47

    const-string p0, "mobilePhoneNumber"

    .line 430
    invoke-interface {v0, p0, p3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 432
    :cond_47
    invoke-static {p4}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_53

    const-string/jumbo p0, "smsCode"

    .line 433
    invoke-interface {v0, p0, p4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_53
    return-object v0
.end method

.method private static createUserMapAFAP(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/util/HashMap;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .line 440
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 442
    invoke-static {p0}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_11

    const-string/jumbo v1, "username"

    .line 443
    invoke-virtual {v0, v1, p0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 445
    :cond_11
    invoke-static {p1}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_1c

    const-string p0, "password"

    .line 446
    invoke-virtual {v0, p0, p1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 448
    :cond_1c
    invoke-static {p2}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_27

    const-string p0, "email"

    .line 449
    invoke-virtual {v0, p0, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 451
    :cond_27
    invoke-static {p3}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_32

    const-string p0, "mobilePhoneNumber"

    .line 452
    invoke-virtual {v0, p0, p3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 454
    :cond_32
    invoke-static {p4}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_3e

    const-string/jumbo p0, "smsCode"

    .line 455
    invoke-virtual {v0, p0, p4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_3e
    return-object v0
.end method

.method public static createWithSessionToken(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;)Lcn/leancloud/LCUser;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Lcn/leancloud/LCUser;",
            ">(",
            "Ljava/lang/Class<",
            "TT;>;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")TT;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcn/leancloud/LCException;
        }
    .end annotation

    .line 853
    invoke-static {p0, p1}, Lcn/leancloud/LCObject;->createWithoutData(Ljava/lang/Class;Ljava/lang/String;)Lcn/leancloud/LCObject;

    move-result-object p0

    check-cast p0, Lcn/leancloud/LCUser;

    if-eqz p0, :cond_f

    .line 855
    invoke-virtual {p0, p2}, Lcn/leancloud/LCUser;->internalChangeSessionToken(Ljava/lang/String;)V

    const/4 p1, 0x1

    .line 856
    invoke-static {p0, p1}, Lcn/leancloud/LCUser;->changeCurrentUser(Lcn/leancloud/LCUser;Z)V

    :cond_f
    return-object p0
.end method

.method public static createWithSessionToken(Ljava/lang/String;Ljava/lang/String;)Lcn/leancloud/LCUser;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcn/leancloud/LCException;
        }
    .end annotation

    .line 848
    const-class v0, Lcn/leancloud/LCUser;

    invoke-static {v0, p0, p1}, Lcn/leancloud/LCUser;->createWithSessionToken(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;)Lcn/leancloud/LCUser;

    move-result-object p0

    return-object p0
.end method

.method public static currentUser()Lcn/leancloud/LCUser;
    .registers 1

    .line 84
    invoke-static {}, Lcn/leancloud/LCUser;->getCurrentUser()Lcn/leancloud/LCUser;

    move-result-object v0

    return-object v0
.end method

.method private static currentUserArchivePath()Ljava/io/File;
    .registers 3

    .line 927
    new-instance v0, Ljava/io/File;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lcn/leancloud/core/AppConfiguration;->getDocumentDir()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "/currentUser"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    return-object v0
.end method

.method public static disableAutomaticUser()V
    .registers 1

    const/4 v0, 0x0

    .line 923
    sput-boolean v0, Lcn/leancloud/LCUser;->enableAutomatic:Z

    return-void
.end method

.method public static enableAutomaticUser()V
    .registers 1

    const/4 v0, 0x1

    .line 915
    sput-boolean v0, Lcn/leancloud/LCUser;->enableAutomatic:Z

    return-void
.end method

.method public static followeeQuery(Ljava/lang/String;Ljava/lang/Class;)Lcn/leancloud/LCQuery;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Lcn/leancloud/LCObject;",
            ">(",
            "Ljava/lang/String;",
            "Ljava/lang/Class<",
            "TT;>;)",
            "Lcn/leancloud/LCQuery<",
            "TT;>;"
        }
    .end annotation

    .line 1320
    invoke-static {p0}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1f

    .line 1323
    new-instance v0, Lcn/leancloud/LCQuery;

    const-string v1, "_Followee"

    invoke-direct {v0, v1, p1}, Lcn/leancloud/LCQuery;-><init>(Ljava/lang/String;Ljava/lang/Class;)V

    const-string p1, "_User"

    .line 1324
    invoke-static {p1, p0}, Lcn/leancloud/LCUser;->createWithoutData(Ljava/lang/String;Ljava/lang/String;)Lcn/leancloud/LCObject;

    move-result-object p0

    const-string/jumbo p1, "user"

    invoke-virtual {v0, p1, p0}, Lcn/leancloud/LCQuery;->whereEqualTo(Ljava/lang/String;Ljava/lang/Object;)Lcn/leancloud/LCQuery;

    const-string p0, "followee"

    .line 1325
    invoke-virtual {v0, p0}, Lcn/leancloud/LCQuery;->include(Ljava/lang/String;)Lcn/leancloud/LCQuery;

    return-object v0

    .line 1321
    :cond_1f
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Blank user objectId"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static followerQuery(Ljava/lang/String;Ljava/lang/Class;)Lcn/leancloud/LCQuery;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Lcn/leancloud/LCObject;",
            ">(",
            "Ljava/lang/String;",
            "Ljava/lang/Class<",
            "TT;>;)",
            "Lcn/leancloud/LCQuery<",
            "TT;>;"
        }
    .end annotation

    .line 1303
    invoke-static {p0}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1f

    .line 1306
    new-instance v0, Lcn/leancloud/LCQuery;

    const-string v1, "_Follower"

    invoke-direct {v0, v1, p1}, Lcn/leancloud/LCQuery;-><init>(Ljava/lang/String;Ljava/lang/Class;)V

    const-string p1, "_User"

    .line 1307
    invoke-static {p1, p0}, Lcn/leancloud/LCUser;->createWithoutData(Ljava/lang/String;Ljava/lang/String;)Lcn/leancloud/LCObject;

    move-result-object p0

    const-string/jumbo p1, "user"

    invoke-virtual {v0, p1, p0}, Lcn/leancloud/LCQuery;->whereEqualTo(Ljava/lang/String;Ljava/lang/Object;)Lcn/leancloud/LCQuery;

    const-string p0, "follower"

    .line 1308
    invoke-virtual {v0, p0}, Lcn/leancloud/LCQuery;->include(Ljava/lang/String;)Lcn/leancloud/LCQuery;

    return-object v0

    .line 1304
    :cond_1f
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Blank user objectId"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static friendshipBlockQuery(Ljava/lang/Class;)Lcn/leancloud/LCQuery;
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

    .line 1525
    new-instance v0, Lcn/leancloud/LCQuery;

    const-string v1, "_Blocklist"

    invoke-direct {v0, v1, p0}, Lcn/leancloud/LCQuery;-><init>(Ljava/lang/String;Ljava/lang/Class;)V

    const-string p0, "blockedUser"

    .line 1526
    invoke-virtual {v0, p0}, Lcn/leancloud/LCQuery;->include(Ljava/lang/String;)Lcn/leancloud/LCQuery;

    return-object v0
.end method

.method public static getCurrentUser()Lcn/leancloud/LCUser;
    .registers 1

    .line 967
    invoke-static {}, Lcn/leancloud/LCUser;->internalUserClazz()Ljava/lang/Class;

    move-result-object v0

    invoke-static {v0}, Lcn/leancloud/LCUser;->getCurrentUser(Ljava/lang/Class;)Lcn/leancloud/LCUser;

    move-result-object v0

    return-object v0
.end method

.method public static getCurrentUser(Ljava/lang/Class;)Lcn/leancloud/LCUser;
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Lcn/leancloud/LCUser;",
            ">(",
            "Ljava/lang/Class<",
            "TT;>;)TT;"
        }
    .end annotation

    .line 977
    invoke-static {}, Lcn/leancloud/core/AppConfiguration;->isIncognitoMode()Z

    move-result v0

    if-eqz v0, :cond_8

    const/4 p0, 0x0

    return-object p0

    .line 981
    :cond_8
    invoke-static {}, Lcn/leancloud/core/PaasClient;->getStorageClient()Lcn/leancloud/core/StorageClient;

    move-result-object v0

    invoke-virtual {v0}, Lcn/leancloud/core/StorageClient;->getCurrentUser()Lcn/leancloud/LCUser;

    move-result-object v0

    if-eqz v0, :cond_1d

    .line 982
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {p0, v1}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v1

    if-eqz v1, :cond_1d

    return-object v0

    .line 984
    :cond_1d
    invoke-static {}, Lcn/leancloud/LCUser;->userArchiveExist()Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_85

    .line 985
    invoke-static {}, Lcn/leancloud/LCUser;->currentUserArchivePath()Ljava/io/File;

    move-result-object v1

    .line 986
    const-class v3, Lcn/leancloud/LCUser;

    monitor-enter v3

    .line 987
    :try_start_2b
    invoke-static {}, Lcn/leancloud/cache/PersistenceUtil;->sharedInstance()Lcn/leancloud/cache/PersistenceUtil;

    move-result-object v4

    invoke-virtual {v4, v1}, Lcn/leancloud/cache/PersistenceUtil;->readContentFromFile(Ljava/io/File;)Ljava/lang/String;

    move-result-object v1

    .line 988
    invoke-static {v1}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_80

    const-string v4, "@type"

    .line 989
    invoke-virtual {v1, v4}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v4

    if-gez v4, :cond_63

    const-string v4, "_version"

    invoke-virtual {v1, v4}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v4
    :try_end_47
    .catchall {:try_start_2b .. :try_end_47} :catchall_82

    if-ltz v4, :cond_4a

    goto :goto_63

    .line 1000
    :cond_4a
    :try_start_4a
    const-class v4, Lcn/leancloud/LCObject;

    invoke-static {v1, v4}, Lcn/leancloud/json/JSON;->parseObject(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcn/leancloud/LCObject;

    .line 1001
    invoke-static {v1, p0}, Lcn/leancloud/Transformer;->transform(Lcn/leancloud/LCObject;Ljava/lang/Class;)Lcn/leancloud/LCObject;

    move-result-object v1

    check-cast v1, Lcn/leancloud/LCUser;

    .line 1003
    invoke-static {v1, v2}, Lcn/leancloud/LCUser;->changeCurrentUser(Lcn/leancloud/LCUser;Z)V
    :try_end_5b
    .catch Ljava/lang/Exception; {:try_start_4a .. :try_end_5b} :catch_5c
    .catchall {:try_start_4a .. :try_end_5b} :catchall_82

    goto :goto_70

    :catch_5c
    move-exception v1

    .line 1006
    :try_start_5d
    sget-object v4, Lcn/leancloud/LCUser;->logger:Lcn/leancloud/LCLogger;

    invoke-virtual {v4, v1}, Lcn/leancloud/LCLogger;->w(Ljava/lang/Throwable;)V
    :try_end_62
    .catchall {:try_start_5d .. :try_end_62} :catchall_82

    goto :goto_80

    .line 992
    :cond_63
    :goto_63
    :try_start_63
    invoke-static {v1}, Lcn/leancloud/LCObject;->parseLCObject(Ljava/lang/String;)Lcn/leancloud/LCObject;

    move-result-object v1

    check-cast v1, Lcn/leancloud/LCUser;
    :try_end_69
    .catch Ljava/lang/Exception; {:try_start_63 .. :try_end_69} :catch_74
    .catchall {:try_start_63 .. :try_end_69} :catchall_82

    .line 993
    :try_start_69
    invoke-static {}, Lcn/leancloud/core/PaasClient;->getStorageClient()Lcn/leancloud/core/StorageClient;

    move-result-object v0

    invoke-virtual {v0, v1}, Lcn/leancloud/core/StorageClient;->setCurrentUser(Lcn/leancloud/LCUser;)V
    :try_end_70
    .catch Ljava/lang/Exception; {:try_start_69 .. :try_end_70} :catch_72
    .catchall {:try_start_69 .. :try_end_70} :catchall_82

    :goto_70
    move-object v0, v1

    goto :goto_80

    :catch_72
    move-exception v0

    goto :goto_78

    :catch_74
    move-exception v1

    move-object v6, v1

    move-object v1, v0

    move-object v0, v6

    .line 995
    :goto_78
    :try_start_78
    sget-object v4, Lcn/leancloud/LCUser;->logger:Lcn/leancloud/LCLogger;

    const-string v5, "failed to deserialize AVUser instance."

    invoke-virtual {v4, v5, v0}, Lcn/leancloud/LCLogger;->w(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_70

    .line 1010
    :cond_80
    :goto_80
    monitor-exit v3

    goto :goto_85

    :catchall_82
    move-exception p0

    monitor-exit v3
    :try_end_84
    .catchall {:try_start_78 .. :try_end_84} :catchall_82

    throw p0

    .line 1012
    :cond_85
    :goto_85
    sget-boolean v1, Lcn/leancloud/LCUser;->enableAutomatic:Z

    if-eqz v1, :cond_a1

    if-nez v0, :cond_a1

    .line 1014
    :try_start_8b
    invoke-virtual {p0}, Ljava/lang/Class;->newInstance()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcn/leancloud/LCUser;
    :try_end_91
    .catch Ljava/lang/Exception; {:try_start_8b .. :try_end_91} :catch_97

    .line 1015
    :try_start_91
    invoke-static {v1, v2}, Lcn/leancloud/LCUser;->changeCurrentUser(Lcn/leancloud/LCUser;Z)V
    :try_end_94
    .catch Ljava/lang/Exception; {:try_start_91 .. :try_end_94} :catch_95

    goto :goto_a0

    :catch_95
    move-exception v0

    goto :goto_9b

    :catch_97
    move-exception v1

    move-object v6, v1

    move-object v1, v0

    move-object v0, v6

    .line 1017
    :goto_9b
    sget-object v2, Lcn/leancloud/LCUser;->logger:Lcn/leancloud/LCLogger;

    invoke-virtual {v2, v0}, Lcn/leancloud/LCLogger;->w(Ljava/lang/Throwable;)V

    :goto_a0
    move-object v0, v1

    .line 1020
    :cond_a1
    invoke-static {v0, p0}, Lcn/leancloud/Transformer;->transform(Lcn/leancloud/LCObject;Ljava/lang/Class;)Lcn/leancloud/LCObject;

    move-result-object p0

    check-cast p0, Lcn/leancloud/LCUser;

    return-object p0
.end method

.method public static getQuery()Lcn/leancloud/LCQuery;
    .registers 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcn/leancloud/LCQuery<",
            "Lcn/leancloud/LCUser;",
            ">;"
        }
    .end annotation

    .line 883
    const-class v0, Lcn/leancloud/LCUser;

    invoke-static {v0}, Lcn/leancloud/LCUser;->getQuery(Ljava/lang/Class;)Lcn/leancloud/LCQuery;

    move-result-object v0

    return-object v0
.end method

.method public static getUserQuery(Ljava/lang/Class;)Lcn/leancloud/LCQuery;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Lcn/leancloud/LCUser;",
            ">(",
            "Ljava/lang/Class<",
            "TT;>;)",
            "Lcn/leancloud/LCQuery<",
            "TT;>;"
        }
    .end annotation

    .line 875
    new-instance v0, Lcn/leancloud/LCQuery;

    const-string v1, "_User"

    invoke-direct {v0, v1, p0}, Lcn/leancloud/LCQuery;-><init>(Ljava/lang/String;Ljava/lang/Class;)V

    return-object v0
.end method

.method private static internalUserClazz()Ljava/lang/Class;
    .registers 1

    .line 1747
    sget-object v0, Lcn/leancloud/LCUser;->subClazz:Ljava/lang/Class;

    if-nez v0, :cond_6

    const-class v0, Lcn/leancloud/LCUser;

    :cond_6
    return-object v0
.end method

.method public static isEnableAutomatic()Z
    .registers 1

    .line 919
    sget-boolean v0, Lcn/leancloud/LCUser;->enableAutomatic:Z

    return v0
.end method

.method public static logIn(Ljava/lang/String;Ljava/lang/String;)Lio/reactivex/Observable;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Lio/reactivex/Observable<",
            "+",
            "Lcn/leancloud/LCUser;",
            ">;"
        }
    .end annotation

    .line 324
    invoke-static {}, Lcn/leancloud/LCUser;->internalUserClazz()Ljava/lang/Class;

    move-result-object v0

    invoke-static {p0, p1, v0}, Lcn/leancloud/LCUser;->logIn(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Class;)Lio/reactivex/Observable;

    move-result-object p0

    return-object p0
.end method

.method public static logIn(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Class;)Lio/reactivex/Observable;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Lcn/leancloud/LCUser;",
            ">(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/Class<",
            "TT;>;)",
            "Lio/reactivex/Observable<",
            "TT;>;"
        }
    .end annotation

    const/4 v0, 0x0

    .line 348
    invoke-static {p0, p1, v0, v0, v0}, Lcn/leancloud/LCUser;->createUserMap(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object p0

    .line 349
    invoke-static {p0}, Lcn/leancloud/json/JSONObject$Builder;->create(Ljava/util/Map;)Lcn/leancloud/json/JSONObject;

    move-result-object p0

    .line 350
    invoke-static {}, Lcn/leancloud/core/PaasClient;->getStorageClient()Lcn/leancloud/core/StorageClient;

    move-result-object p1

    invoke-virtual {p1, p0, p2}, Lcn/leancloud/core/StorageClient;->logIn(Lcn/leancloud/json/JSONObject;Ljava/lang/Class;)Lio/reactivex/Observable;

    move-result-object p0

    return-object p0
.end method

.method public static logInAnonymously()Lio/reactivex/Observable;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lio/reactivex/Observable<",
            "+",
            "Lcn/leancloud/LCUser;",
            ">;"
        }
    .end annotation

    .line 332
    invoke-static {}, Lcn/leancloud/LCInstallation;->getCurrentInstallation()Lcn/leancloud/LCInstallation;

    move-result-object v0

    invoke-virtual {v0}, Lcn/leancloud/LCInstallation;->getInstallationId()Ljava/lang/String;

    move-result-object v0

    .line 333
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    const-string v2, "id"

    .line 334
    invoke-interface {v1, v2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v0, "anonymous"

    .line 335
    invoke-static {v1, v0}, Lcn/leancloud/LCUser;->loginWithAuthData(Ljava/util/Map;Ljava/lang/String;)Lio/reactivex/Observable;

    move-result-object v0

    return-object v0
.end method

.method public static logOut()V
    .registers 2

    const/4 v0, 0x0

    const/4 v1, 0x1

    .line 865
    invoke-static {v0, v1}, Lcn/leancloud/LCUser;->changeCurrentUser(Lcn/leancloud/LCUser;Z)V

    return-void
.end method

.method public static loginByEmail(Ljava/lang/String;Ljava/lang/String;)Lio/reactivex/Observable;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Lio/reactivex/Observable<",
            "+",
            "Lcn/leancloud/LCUser;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x0

    .line 370
    invoke-static {v0, p1, p0, v0, v0}, Lcn/leancloud/LCUser;->createUserMapAFAP(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/util/HashMap;

    move-result-object p0

    .line 371
    invoke-static {}, Lcn/leancloud/core/PaasClient;->getStorageClient()Lcn/leancloud/core/StorageClient;

    move-result-object p1

    invoke-static {p0}, Lcn/leancloud/json/JSONObject$Builder;->create(Ljava/util/Map;)Lcn/leancloud/json/JSONObject;

    move-result-object p0

    invoke-static {}, Lcn/leancloud/LCUser;->internalUserClazz()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {p1, p0, v0}, Lcn/leancloud/core/StorageClient;->logIn(Lcn/leancloud/json/JSONObject;Ljava/lang/Class;)Lio/reactivex/Observable;

    move-result-object p0

    return-object p0
.end method

.method public static loginByMobilePhoneNumber(Ljava/lang/String;Ljava/lang/String;)Lio/reactivex/Observable;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Lio/reactivex/Observable<",
            "+",
            "Lcn/leancloud/LCUser;",
            ">;"
        }
    .end annotation

    .line 360
    invoke-static {}, Lcn/leancloud/LCUser;->internalUserClazz()Ljava/lang/Class;

    move-result-object v0

    invoke-static {p0, p1, v0}, Lcn/leancloud/LCUser;->loginByMobilePhoneNumber(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Class;)Lio/reactivex/Observable;

    move-result-object p0

    return-object p0
.end method

.method public static loginByMobilePhoneNumber(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Class;)Lio/reactivex/Observable;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Lcn/leancloud/LCUser;",
            ">(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/Class<",
            "TT;>;)",
            "Lio/reactivex/Observable<",
            "TT;>;"
        }
    .end annotation

    const/4 v0, 0x0

    .line 384
    invoke-static {v0, p1, v0, p0, v0}, Lcn/leancloud/LCUser;->createUserMap(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object p0

    .line 385
    invoke-static {p0}, Lcn/leancloud/json/JSONObject$Builder;->create(Ljava/util/Map;)Lcn/leancloud/json/JSONObject;

    move-result-object p0

    .line 386
    invoke-static {}, Lcn/leancloud/core/PaasClient;->getStorageClient()Lcn/leancloud/core/StorageClient;

    move-result-object p1

    invoke-virtual {p1, p0, p2}, Lcn/leancloud/core/StorageClient;->logIn(Lcn/leancloud/json/JSONObject;Ljava/lang/Class;)Lio/reactivex/Observable;

    move-result-object p0

    return-object p0
.end method

.method public static loginBySMSCode(Ljava/lang/String;Ljava/lang/String;)Lio/reactivex/Observable;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Lio/reactivex/Observable<",
            "+",
            "Lcn/leancloud/LCUser;",
            ">;"
        }
    .end annotation

    .line 396
    invoke-static {}, Lcn/leancloud/LCUser;->internalUserClazz()Ljava/lang/Class;

    move-result-object v0

    invoke-static {p0, p1, v0}, Lcn/leancloud/LCUser;->loginBySMSCode(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Class;)Lio/reactivex/Observable;

    move-result-object p0

    return-object p0
.end method

.method public static loginBySMSCode(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Class;)Lio/reactivex/Observable;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Lcn/leancloud/LCUser;",
            ">(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/Class<",
            "TT;>;)",
            "Lio/reactivex/Observable<",
            "TT;>;"
        }
    .end annotation

    const/4 v0, 0x0

    .line 408
    invoke-static {v0, v0, v0, p0, p1}, Lcn/leancloud/LCUser;->createUserMap(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object p0

    .line 409
    invoke-static {p0}, Lcn/leancloud/json/JSONObject$Builder;->create(Ljava/util/Map;)Lcn/leancloud/json/JSONObject;

    move-result-object p0

    .line 410
    invoke-static {}, Lcn/leancloud/core/PaasClient;->getStorageClient()Lcn/leancloud/core/StorageClient;

    move-result-object p1

    invoke-virtual {p1, p0, p2}, Lcn/leancloud/core/StorageClient;->logIn(Lcn/leancloud/json/JSONObject;Ljava/lang/Class;)Lio/reactivex/Observable;

    move-result-object p0

    return-object p0
.end method

.method public static loginWithAuthData(Ljava/lang/Class;Ljava/util/Map;Ljava/lang/String;)Lio/reactivex/Observable;
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Lcn/leancloud/LCUser;",
            ">(",
            "Ljava/lang/Class<",
            "TT;>;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;",
            "Ljava/lang/String;",
            ")",
            "Lio/reactivex/Observable<",
            "TT;>;"
        }
    .end annotation

    const/4 v0, 0x0

    const/4 v1, 0x1

    const-string v2, "illegal parameter. %s must not null/empty."

    if-nez p0, :cond_1a

    .line 501
    new-instance p0, Ljava/lang/IllegalArgumentException;

    new-array p1, v1, [Ljava/lang/Object;

    const-string p2, "clazz"

    aput-object p2, p1, v0

    invoke-static {v2, p1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    invoke-static {p0}, Lio/reactivex/Observable;->error(Ljava/lang/Throwable;)Lio/reactivex/Observable;

    move-result-object p0

    return-object p0

    :cond_1a
    const-string v3, "authData"

    if-eqz p1, :cond_65

    .line 503
    invoke-interface {p1}, Ljava/util/Map;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_25

    goto :goto_65

    .line 506
    :cond_25
    invoke-static {p2}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_3f

    .line 507
    new-instance p0, Ljava/lang/IllegalArgumentException;

    new-array p1, v1, [Ljava/lang/Object;

    const-string p2, "platform"

    aput-object p2, p1, v0

    invoke-static {v2, p1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    invoke-static {p0}, Lio/reactivex/Observable;->error(Ljava/lang/Throwable;)Lio/reactivex/Observable;

    move-result-object p0

    return-object p0

    .line 509
    :cond_3f
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 510
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    .line 511
    invoke-interface {v1, p2, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 512
    invoke-interface {v0, v3, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 513
    invoke-static {v0}, Lcn/leancloud/json/JSONObject$Builder;->create(Ljava/util/Map;)Lcn/leancloud/json/JSONObject;

    move-result-object p1

    .line 514
    invoke-static {}, Lcn/leancloud/core/PaasClient;->getStorageClient()Lcn/leancloud/core/StorageClient;

    move-result-object p2

    invoke-virtual {p2, p1}, Lcn/leancloud/core/StorageClient;->signUp(Lcn/leancloud/json/JSONObject;)Lio/reactivex/Observable;

    move-result-object p1

    new-instance p2, Lcn/leancloud/LCUser$2;

    invoke-direct {p2, p0}, Lcn/leancloud/LCUser$2;-><init>(Ljava/lang/Class;)V

    invoke-virtual {p1, p2}, Lio/reactivex/Observable;->map(Lio/reactivex/functions/Function;)Lio/reactivex/Observable;

    move-result-object p0

    return-object p0

    .line 504
    :cond_65
    :goto_65
    new-instance p0, Ljava/lang/IllegalArgumentException;

    new-array p1, v1, [Ljava/lang/Object;

    aput-object v3, p1, v0

    invoke-static {v2, p1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    invoke-static {p0}, Lio/reactivex/Observable;->error(Ljava/lang/Throwable;)Lio/reactivex/Observable;

    move-result-object p0

    return-object p0
.end method

.method public static loginWithAuthData(Ljava/lang/Class;Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Lio/reactivex/Observable;
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Lcn/leancloud/LCUser;",
            ">(",
            "Ljava/lang/Class<",
            "TT;>;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Z)",
            "Lio/reactivex/Observable<",
            "TT;>;"
        }
    .end annotation

    .line 538
    invoke-static {p3}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    const-string v3, "illegal parameter. %s must not null/empty."

    if-eqz v0, :cond_1f

    .line 539
    new-instance p0, Ljava/lang/IllegalArgumentException;

    new-array p1, v2, [Ljava/lang/Object;

    const-string/jumbo p2, "unionId"

    aput-object p2, p1, v1

    invoke-static {v3, p1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    invoke-static {p0}, Lio/reactivex/Observable;->error(Ljava/lang/Throwable;)Lio/reactivex/Observable;

    move-result-object p0

    return-object p0

    .line 541
    :cond_1f
    invoke-static {p4}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3a

    .line 542
    new-instance p0, Ljava/lang/IllegalArgumentException;

    new-array p1, v2, [Ljava/lang/Object;

    const-string/jumbo p2, "unionIdPlatform"

    aput-object p2, p1, v1

    invoke-static {v3, p1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    invoke-static {p0}, Lio/reactivex/Observable;->error(Ljava/lang/Throwable;)Lio/reactivex/Observable;

    move-result-object p0

    return-object p0

    :cond_3a
    if-eqz p1, :cond_5e

    .line 544
    invoke-interface {p1}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_43

    goto :goto_5e

    :cond_43
    const-string/jumbo v0, "unionid"

    .line 547
    invoke-interface {p1, v0, p3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string p3, "platform"

    .line 548
    invoke-interface {p1, p3, p4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    if-eqz p5, :cond_59

    const-string p3, "main_account"

    .line 550
    invoke-static {p5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p4

    invoke-interface {p1, p3, p4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 552
    :cond_59
    invoke-static {p0, p1, p2}, Lcn/leancloud/LCUser;->loginWithAuthData(Ljava/lang/Class;Ljava/util/Map;Ljava/lang/String;)Lio/reactivex/Observable;

    move-result-object p0

    return-object p0

    .line 545
    :cond_5e
    :goto_5e
    new-instance p0, Ljava/lang/IllegalArgumentException;

    new-array p1, v2, [Ljava/lang/Object;

    const-string p2, "authData"

    aput-object p2, p1, v1

    invoke-static {v3, p1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    invoke-static {p0}, Lio/reactivex/Observable;->error(Ljava/lang/Throwable;)Lio/reactivex/Observable;

    move-result-object p0

    return-object p0
.end method

.method public static loginWithAuthData(Ljava/util/Map;Ljava/lang/String;)Lio/reactivex/Observable;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;",
            "Ljava/lang/String;",
            ")",
            "Lio/reactivex/Observable<",
            "+",
            "Lcn/leancloud/LCUser;",
            ">;"
        }
    .end annotation

    .line 471
    invoke-static {}, Lcn/leancloud/LCUser;->internalUserClazz()Ljava/lang/Class;

    move-result-object v0

    invoke-static {v0, p0, p1}, Lcn/leancloud/LCUser;->loginWithAuthData(Ljava/lang/Class;Ljava/util/Map;Ljava/lang/String;)Lio/reactivex/Observable;

    move-result-object p0

    return-object p0
.end method

.method public static loginWithAuthData(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Lio/reactivex/Observable;
    .registers 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Z)",
            "Lio/reactivex/Observable<",
            "+",
            "Lcn/leancloud/LCUser;",
            ">;"
        }
    .end annotation

    .line 486
    invoke-static {}, Lcn/leancloud/LCUser;->internalUserClazz()Ljava/lang/Class;

    move-result-object v0

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move v5, p4

    invoke-static/range {v0 .. v5}, Lcn/leancloud/LCUser;->loginWithAuthData(Ljava/lang/Class;Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Lio/reactivex/Observable;

    move-result-object p0

    return-object p0
.end method

.method private parseFollowerAndFollowee(Lcn/leancloud/json/JSONObject;)Ljava/util/Map;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcn/leancloud/json/JSONObject;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcn/leancloud/LCUser;",
            ">;>;"
        }
    .end annotation

    .line 1666
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    if-eqz p1, :cond_49

    const-string v1, "followers"

    .line 1668
    invoke-virtual {p1, v1}, Lcn/leancloud/json/JSONObject;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    invoke-static {v1}, Lcn/leancloud/utils/LCUtils;->getObjectListFromMapList(Ljava/util/List;)Ljava/util/List;

    move-result-object v1

    if-eqz v1, :cond_28

    .line 1669
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    if-lez v2, :cond_28

    .line 1670
    new-instance v2, Ljava/util/LinkedList;

    invoke-direct {v2}, Ljava/util/LinkedList;-><init>()V

    const-string v3, "follower"

    .line 1671
    invoke-direct {p0, v1, v2, v3}, Lcn/leancloud/LCUser;->processResultList(Ljava/util/List;Ljava/util/List;Ljava/lang/String;)V

    .line 1672
    invoke-interface {v0, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_28
    const-string v1, "followees"

    .line 1674
    invoke-virtual {p1, v1}, Lcn/leancloud/json/JSONObject;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    invoke-static {p1}, Lcn/leancloud/utils/LCUtils;->getObjectListFromMapList(Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    if-eqz p1, :cond_49

    .line 1675
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    if-lez v1, :cond_49

    .line 1676
    new-instance v1, Ljava/util/LinkedList;

    invoke-direct {v1}, Ljava/util/LinkedList;-><init>()V

    const-string v2, "followee"

    .line 1677
    invoke-direct {p0, p1, v1, v2}, Lcn/leancloud/LCUser;->processResultList(Ljava/util/List;Ljava/util/List;Ljava/lang/String;)V

    .line 1678
    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_49
    return-object v0
.end method

.method private processResultList(Ljava/util/List;Ljava/util/List;Ljava/lang/String;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcn/leancloud/json/JSONObject;",
            ">;",
            "Ljava/util/List<",
            "Lcn/leancloud/LCUser;",
            ">;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 1658
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_4
    :goto_4
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_22

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcn/leancloud/json/JSONObject;

    if-eqz v0, :cond_4

    .line 1660
    invoke-virtual {v0, p3}, Lcn/leancloud/json/JSONObject;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map;

    invoke-static {v0}, Lcn/leancloud/ops/Utils;->parseObjectFromMap(Ljava/util/Map;)Lcn/leancloud/LCObject;

    move-result-object v0

    check-cast v0, Lcn/leancloud/LCUser;

    .line 1661
    invoke-interface {p2, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_4

    :cond_22
    return-void
.end method

.method public static requestEmailVerifyInBackground(Ljava/lang/String;)Lio/reactivex/Observable;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Lio/reactivex/Observable<",
            "Lcn/leancloud/types/LCNull;",
            ">;"
        }
    .end annotation

    .line 1077
    invoke-static {}, Lcn/leancloud/core/PaasClient;->getStorageClient()Lcn/leancloud/core/StorageClient;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcn/leancloud/core/StorageClient;->requestEmailVerify(Ljava/lang/String;)Lio/reactivex/Observable;

    move-result-object p0

    return-object p0
.end method

.method public static requestLoginSmsCodeInBackground(Ljava/lang/String;)Lio/reactivex/Observable;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Lio/reactivex/Observable<",
            "Lcn/leancloud/types/LCNull;",
            ">;"
        }
    .end annotation

    .line 1111
    invoke-static {p0}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_13

    invoke-static {p0}, Lcn/leancloud/sms/LCSMS;->checkMobilePhoneNumber(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_d

    goto :goto_13

    :cond_d
    const/4 v0, 0x0

    .line 1114
    invoke-static {p0, v0}, Lcn/leancloud/LCUser;->requestLoginSmsCodeInBackground(Ljava/lang/String;Ljava/lang/String;)Lio/reactivex/Observable;

    move-result-object p0

    return-object p0

    .line 1112
    :cond_13
    :goto_13
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "mobile phone number is empty or invalid"

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    invoke-static {p0}, Lio/reactivex/Observable;->error(Ljava/lang/Throwable;)Lio/reactivex/Observable;

    move-result-object p0

    return-object p0
.end method

.method public static requestLoginSmsCodeInBackground(Ljava/lang/String;Ljava/lang/String;)Lio/reactivex/Observable;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Lio/reactivex/Observable<",
            "Lcn/leancloud/types/LCNull;",
            ">;"
        }
    .end annotation

    .line 1124
    invoke-static {p0}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_16

    invoke-static {p0}, Lcn/leancloud/sms/LCSMS;->checkMobilePhoneNumber(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_d

    goto :goto_16

    .line 1127
    :cond_d
    invoke-static {}, Lcn/leancloud/core/PaasClient;->getStorageClient()Lcn/leancloud/core/StorageClient;

    move-result-object v0

    invoke-virtual {v0, p0, p1}, Lcn/leancloud/core/StorageClient;->requestLoginSmsCode(Ljava/lang/String;Ljava/lang/String;)Lio/reactivex/Observable;

    move-result-object p0

    return-object p0

    .line 1125
    :cond_16
    :goto_16
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "mobile phone number is empty or invalid"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    invoke-static {p0}, Lio/reactivex/Observable;->error(Ljava/lang/Throwable;)Lio/reactivex/Observable;

    move-result-object p0

    return-object p0
.end method

.method public static requestMobilePhoneVerifyInBackground(Ljava/lang/String;)Lio/reactivex/Observable;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Lio/reactivex/Observable<",
            "Lcn/leancloud/types/LCNull;",
            ">;"
        }
    .end annotation

    .line 1086
    invoke-static {p0}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_13

    invoke-static {p0}, Lcn/leancloud/sms/LCSMS;->checkMobilePhoneNumber(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_d

    goto :goto_13

    :cond_d
    const/4 v0, 0x0

    .line 1089
    invoke-static {p0, v0}, Lcn/leancloud/LCUser;->requestMobilePhoneVerifyInBackground(Ljava/lang/String;Ljava/lang/String;)Lio/reactivex/Observable;

    move-result-object p0

    return-object p0

    .line 1087
    :cond_13
    :goto_13
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "mobile phone number is empty or invalid"

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    invoke-static {p0}, Lio/reactivex/Observable;->error(Ljava/lang/Throwable;)Lio/reactivex/Observable;

    move-result-object p0

    return-object p0
.end method

.method public static requestMobilePhoneVerifyInBackground(Ljava/lang/String;Ljava/lang/String;)Lio/reactivex/Observable;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Lio/reactivex/Observable<",
            "Lcn/leancloud/types/LCNull;",
            ">;"
        }
    .end annotation

    .line 1099
    invoke-static {p0}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_16

    invoke-static {p0}, Lcn/leancloud/sms/LCSMS;->checkMobilePhoneNumber(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_d

    goto :goto_16

    .line 1102
    :cond_d
    invoke-static {}, Lcn/leancloud/core/PaasClient;->getStorageClient()Lcn/leancloud/core/StorageClient;

    move-result-object v0

    invoke-virtual {v0, p0, p1}, Lcn/leancloud/core/StorageClient;->requestMobilePhoneVerify(Ljava/lang/String;Ljava/lang/String;)Lio/reactivex/Observable;

    move-result-object p0

    return-object p0

    .line 1100
    :cond_16
    :goto_16
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "mobile phone number is empty or invalid"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    invoke-static {p0}, Lio/reactivex/Observable;->error(Ljava/lang/Throwable;)Lio/reactivex/Observable;

    move-result-object p0

    return-object p0
.end method

.method public static requestPasswordResetBySmsCodeInBackground(Ljava/lang/String;)Lio/reactivex/Observable;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Lio/reactivex/Observable<",
            "Lcn/leancloud/types/LCNull;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x0

    .line 1038
    invoke-static {p0, v0}, Lcn/leancloud/LCUser;->requestPasswordResetBySmsCodeInBackground(Ljava/lang/String;Ljava/lang/String;)Lio/reactivex/Observable;

    move-result-object p0

    return-object p0
.end method

.method public static requestPasswordResetBySmsCodeInBackground(Ljava/lang/String;Ljava/lang/String;)Lio/reactivex/Observable;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Lio/reactivex/Observable<",
            "Lcn/leancloud/types/LCNull;",
            ">;"
        }
    .end annotation

    .line 1048
    invoke-static {}, Lcn/leancloud/core/PaasClient;->getStorageClient()Lcn/leancloud/core/StorageClient;

    move-result-object v0

    invoke-virtual {v0, p0, p1}, Lcn/leancloud/core/StorageClient;->requestResetPasswordBySmsCode(Ljava/lang/String;Ljava/lang/String;)Lio/reactivex/Observable;

    move-result-object p0

    return-object p0
.end method

.method public static requestPasswordResetInBackground(Ljava/lang/String;)Lio/reactivex/Observable;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Lio/reactivex/Observable<",
            "Lcn/leancloud/types/LCNull;",
            ">;"
        }
    .end annotation

    .line 1029
    invoke-static {}, Lcn/leancloud/core/PaasClient;->getStorageClient()Lcn/leancloud/core/StorageClient;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcn/leancloud/core/StorageClient;->requestResetPassword(Ljava/lang/String;)Lio/reactivex/Observable;

    move-result-object p0

    return-object p0
.end method

.method public static requestSMSCodeForUpdatingPhoneNumberInBackground(Lcn/leancloud/LCUser;Ljava/lang/String;Lcn/leancloud/sms/LCSMSOption;)Lio/reactivex/Observable;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcn/leancloud/LCUser;",
            "Ljava/lang/String;",
            "Lcn/leancloud/sms/LCSMSOption;",
            ")",
            "Lio/reactivex/Observable<",
            "Lcn/leancloud/types/LCNull;",
            ">;"
        }
    .end annotation

    .line 1160
    invoke-static {p1}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_22

    invoke-static {p1}, Lcn/leancloud/sms/LCSMS;->checkMobilePhoneNumber(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_d

    goto :goto_22

    :cond_d
    if-nez p2, :cond_15

    .line 1163
    new-instance p2, Ljava/util/HashMap;

    invoke-direct {p2}, Ljava/util/HashMap;-><init>()V

    goto :goto_19

    :cond_15
    invoke-virtual {p2}, Lcn/leancloud/sms/LCSMSOption;->getOptionMap()Ljava/util/Map;

    move-result-object p2

    .line 1164
    :goto_19
    invoke-static {}, Lcn/leancloud/core/PaasClient;->getStorageClient()Lcn/leancloud/core/StorageClient;

    move-result-object v0

    invoke-virtual {v0, p0, p1, p2}, Lcn/leancloud/core/StorageClient;->requestSMSCodeForUpdatingPhoneNumber(Lcn/leancloud/LCUser;Ljava/lang/String;Ljava/util/Map;)Lio/reactivex/Observable;

    move-result-object p0

    return-object p0

    .line 1161
    :cond_22
    :goto_22
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "mobile phone number is empty or invalid"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    invoke-static {p0}, Lio/reactivex/Observable;->error(Ljava/lang/Throwable;)Lio/reactivex/Observable;

    move-result-object p0

    return-object p0
.end method

.method public static requestSMSCodeForUpdatingPhoneNumberInBackground(Ljava/lang/String;Lcn/leancloud/sms/LCSMSOption;)Lio/reactivex/Observable;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lcn/leancloud/sms/LCSMSOption;",
            ")",
            "Lio/reactivex/Observable<",
            "Lcn/leancloud/types/LCNull;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x0

    .line 1146
    invoke-static {v0, p0, p1}, Lcn/leancloud/LCUser;->requestSMSCodeForUpdatingPhoneNumberInBackground(Lcn/leancloud/LCUser;Ljava/lang/String;Lcn/leancloud/sms/LCSMSOption;)Lio/reactivex/Observable;

    move-result-object p0

    return-object p0
.end method

.method public static resetPasswordBySmsCodeInBackground(Ljava/lang/String;Ljava/lang/String;)Lio/reactivex/Observable;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Lio/reactivex/Observable<",
            "Lcn/leancloud/types/LCNull;",
            ">;"
        }
    .end annotation

    .line 1058
    invoke-static {}, Lcn/leancloud/core/PaasClient;->getStorageClient()Lcn/leancloud/core/StorageClient;

    move-result-object v0

    invoke-virtual {v0, p0, p1}, Lcn/leancloud/core/StorageClient;->resetPasswordBySmsCode(Ljava/lang/String;Ljava/lang/String;)Lio/reactivex/Observable;

    move-result-object p0

    return-object p0
.end method

.method public static retrieveShortTokenInBackground(Ljava/lang/String;)Lio/reactivex/Observable;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Lio/reactivex/Observable<",
            "Lcn/leancloud/json/JSONObject;",
            ">;"
        }
    .end annotation

    .line 727
    invoke-static {}, Lcn/leancloud/core/PaasClient;->getStorageClient()Lcn/leancloud/core/StorageClient;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcn/leancloud/core/StorageClient;->retrieveShortToken(Ljava/lang/String;)Lio/reactivex/Observable;

    move-result-object p0

    return-object p0
.end method

.method public static signUpOrLoginByMobilePhone(Ljava/lang/String;Ljava/lang/String;)Lcn/leancloud/LCUser;
    .registers 3

    .line 266
    invoke-static {}, Lcn/leancloud/LCUser;->internalUserClazz()Ljava/lang/Class;

    move-result-object v0

    invoke-static {p0, p1, v0}, Lcn/leancloud/LCUser;->signUpOrLoginByMobilePhone(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Class;)Lcn/leancloud/LCUser;

    move-result-object p0

    return-object p0
.end method

.method public static signUpOrLoginByMobilePhone(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Class;)Lcn/leancloud/LCUser;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Lcn/leancloud/LCUser;",
            ">(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/Class<",
            "TT;>;)TT;"
        }
    .end annotation

    .line 278
    invoke-static {p0, p1, p2}, Lcn/leancloud/LCUser;->signUpOrLoginByMobilePhoneInBackground(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Class;)Lio/reactivex/Observable;

    move-result-object p0

    invoke-virtual {p0}, Lio/reactivex/Observable;->blockingSingle()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcn/leancloud/LCUser;

    return-object p0
.end method

.method public static signUpOrLoginByMobilePhoneInBackground(Ljava/lang/String;Ljava/lang/String;)Lio/reactivex/Observable;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Lio/reactivex/Observable<",
            "+",
            "Lcn/leancloud/LCUser;",
            ">;"
        }
    .end annotation

    .line 288
    invoke-static {}, Lcn/leancloud/LCUser;->internalUserClazz()Ljava/lang/Class;

    move-result-object v0

    invoke-static {p0, p1, v0}, Lcn/leancloud/LCUser;->signUpOrLoginByMobilePhoneInBackground(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Class;)Lio/reactivex/Observable;

    move-result-object p0

    return-object p0
.end method

.method public static signUpOrLoginByMobilePhoneInBackground(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Class;)Lio/reactivex/Observable;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Lcn/leancloud/LCUser;",
            ">(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/Class<",
            "TT;>;)",
            "Lio/reactivex/Observable<",
            "TT;>;"
        }
    .end annotation

    .line 302
    invoke-static {p0}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    const-string v3, "illegal parameter. %s must not null/empty."

    if-eqz v0, :cond_1e

    .line 303
    new-instance p0, Ljava/lang/IllegalArgumentException;

    new-array p1, v2, [Ljava/lang/Object;

    const-string p2, "mobilePhoneNumber"

    aput-object p2, p1, v1

    invoke-static {v3, p1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    invoke-static {p0}, Lio/reactivex/Observable;->error(Ljava/lang/Throwable;)Lio/reactivex/Observable;

    move-result-object p0

    return-object p0

    .line 305
    :cond_1e
    invoke-static {p1}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_39

    .line 306
    new-instance p0, Ljava/lang/IllegalArgumentException;

    new-array p1, v2, [Ljava/lang/Object;

    const-string/jumbo p2, "smsCode"

    aput-object p2, p1, v1

    invoke-static {v3, p1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    invoke-static {p0}, Lio/reactivex/Observable;->error(Ljava/lang/Throwable;)Lio/reactivex/Observable;

    move-result-object p0

    return-object p0

    :cond_39
    if-nez p2, :cond_4f

    .line 309
    new-instance p0, Ljava/lang/IllegalArgumentException;

    new-array p1, v2, [Ljava/lang/Object;

    const-string p2, "clazz"

    aput-object p2, p1, v1

    invoke-static {v3, p1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    invoke-static {p0}, Lio/reactivex/Observable;->error(Ljava/lang/Throwable;)Lio/reactivex/Observable;

    move-result-object p0

    return-object p0

    :cond_4f
    const/4 v0, 0x0

    .line 311
    invoke-static {v0, v0, v0, p0, p1}, Lcn/leancloud/LCUser;->createUserMap(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object p0

    .line 312
    invoke-static {p0}, Lcn/leancloud/json/JSONObject$Builder;->create(Ljava/util/Map;)Lcn/leancloud/json/JSONObject;

    move-result-object p0

    .line 313
    invoke-static {}, Lcn/leancloud/core/PaasClient;->getStorageClient()Lcn/leancloud/core/StorageClient;

    move-result-object p1

    invoke-virtual {p1, p0, p2}, Lcn/leancloud/core/StorageClient;->signUpOrLoginByMobilephone(Lcn/leancloud/json/JSONObject;Ljava/lang/Class;)Lio/reactivex/Observable;

    move-result-object p0

    return-object p0
.end method

.method public static strictlyFind(Lcn/leancloud/query/QueryConditions;)Lio/reactivex/Observable;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcn/leancloud/query/QueryConditions;",
            ")",
            "Lio/reactivex/Observable<",
            "Ljava/util/List<",
            "Lcn/leancloud/LCUser;",
            ">;>;"
        }
    .end annotation

    .line 892
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    if-eqz p0, :cond_e

    .line 894
    invoke-virtual {p0}, Lcn/leancloud/query/QueryConditions;->assembleParameters()Ljava/util/Map;

    move-result-object p0

    invoke-interface {v0, p0}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 896
    :cond_e
    invoke-static {}, Lcn/leancloud/core/PaasClient;->getStorageClient()Lcn/leancloud/core/StorageClient;

    move-result-object p0

    invoke-static {}, Lcn/leancloud/LCUser;->getCurrentUser()Lcn/leancloud/LCUser;

    move-result-object v1

    invoke-virtual {p0, v1, v0}, Lcn/leancloud/core/StorageClient;->strictlyQueryUsers(Lcn/leancloud/LCUser;Ljava/util/Map;)Lio/reactivex/Observable;

    move-result-object p0

    return-object p0
.end method

.method private updateCurrentUserCache()V
    .registers 4

    .line 195
    invoke-virtual {p0}, Lcn/leancloud/LCUser;->getSessionToken()Ljava/lang/String;

    move-result-object v0

    .line 196
    invoke-static {}, Lcn/leancloud/LCUser;->currentUser()Lcn/leancloud/LCUser;

    move-result-object v1

    if-eqz v1, :cond_2c

    .line 197
    invoke-virtual {v1}, Lcn/leancloud/LCUser;->getObjectId()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_2c

    .line 198
    invoke-virtual {v1}, Lcn/leancloud/LCUser;->getObjectId()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Lcn/leancloud/LCUser;->getObjectId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2c

    invoke-static {v0}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_2c

    const/4 v0, 0x1

    .line 199
    invoke-static {p0, v0}, Lcn/leancloud/LCUser;->changeCurrentUser(Lcn/leancloud/LCUser;Z)V

    :cond_2c
    return-void
.end method

.method private static userArchiveExist()Z
    .registers 1

    .line 931
    invoke-static {}, Lcn/leancloud/LCUser;->currentUserArchivePath()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    return v0
.end method

.method public static verifyMobilePhoneInBackground(Ljava/lang/String;)Lio/reactivex/Observable;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Lio/reactivex/Observable<",
            "Lcn/leancloud/types/LCNull;",
            ">;"
        }
    .end annotation

    .line 1136
    invoke-static {}, Lcn/leancloud/core/PaasClient;->getStorageClient()Lcn/leancloud/core/StorageClient;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcn/leancloud/core/StorageClient;->verifyMobilePhone(Ljava/lang/String;)Lio/reactivex/Observable;

    move-result-object p0

    return-object p0
.end method

.method public static verifySMSCodeForUpdatingPhoneNumberInBackground(Lcn/leancloud/LCUser;Ljava/lang/String;Ljava/lang/String;)Lio/reactivex/Observable;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcn/leancloud/LCUser;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Lio/reactivex/Observable<",
            "Lcn/leancloud/types/LCNull;",
            ">;"
        }
    .end annotation

    .line 1188
    invoke-static {p1}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_16

    invoke-static {p2}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_d

    goto :goto_16

    .line 1191
    :cond_d
    invoke-static {}, Lcn/leancloud/core/PaasClient;->getStorageClient()Lcn/leancloud/core/StorageClient;

    move-result-object v0

    invoke-virtual {v0, p0, p1, p2}, Lcn/leancloud/core/StorageClient;->verifySMSCodeForUpdatingPhoneNumber(Lcn/leancloud/LCUser;Ljava/lang/String;Ljava/lang/String;)Lio/reactivex/Observable;

    move-result-object p0

    return-object p0

    .line 1189
    :cond_16
    :goto_16
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "code or mobilePhone is empty"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    invoke-static {p0}, Lio/reactivex/Observable;->error(Ljava/lang/Throwable;)Lio/reactivex/Observable;

    move-result-object p0

    return-object p0
.end method

.method public static verifySMSCodeForUpdatingPhoneNumberInBackground(Ljava/lang/String;Ljava/lang/String;)Lio/reactivex/Observable;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Lio/reactivex/Observable<",
            "Lcn/leancloud/types/LCNull;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x0

    .line 1174
    invoke-static {v0, p0, p1}, Lcn/leancloud/LCUser;->verifySMSCodeForUpdatingPhoneNumberInBackground(Lcn/leancloud/LCUser;Ljava/lang/String;Ljava/lang/String;)Lio/reactivex/Observable;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public acceptFriendshipRequest(Lcn/leancloud/LCFriendshipRequest;Ljava/util/Map;)Lio/reactivex/Observable;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcn/leancloud/LCFriendshipRequest;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)",
            "Lio/reactivex/Observable<",
            "Lcn/leancloud/LCFriendshipRequest;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x0

    .line 1540
    invoke-virtual {p0, v0, p1, p2}, Lcn/leancloud/LCUser;->acceptFriendshipRequest(Lcn/leancloud/LCUser;Lcn/leancloud/LCFriendshipRequest;Ljava/util/Map;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1
.end method

.method public acceptFriendshipRequest(Lcn/leancloud/LCUser;Lcn/leancloud/LCFriendshipRequest;Ljava/util/Map;)Lio/reactivex/Observable;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcn/leancloud/LCUser;",
            "Lcn/leancloud/LCFriendshipRequest;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)",
            "Lio/reactivex/Observable<",
            "Lcn/leancloud/LCFriendshipRequest;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x0

    .line 1556
    invoke-direct {p0, v0}, Lcn/leancloud/LCUser;->checkUserAuthentication(Lcn/leancloud/callback/LCCallback;)Z

    move-result v0

    if-nez v0, :cond_1b

    .line 1557
    sget-object p1, Lcn/leancloud/LCUser;->logger:Lcn/leancloud/LCLogger;

    const-string p2, "current user isn\'t authenticated."

    invoke-virtual {p1, p2}, Lcn/leancloud/LCLogger;->d(Ljava/lang/String;)V

    const/16 p1, 0xce

    const-string p2, "No valid session token, make sure signUp or login has been called."

    .line 1558
    invoke-static {p1, p2}, Lcn/leancloud/utils/ErrorUtils;->propagateException(ILjava/lang/String;)Lcn/leancloud/LCException;

    move-result-object p1

    invoke-static {p1}, Lio/reactivex/Observable;->error(Ljava/lang/Throwable;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1

    :cond_1b
    if-eqz p2, :cond_47

    .line 1561
    invoke-virtual {p2}, Lcn/leancloud/LCFriendshipRequest;->getObjectId()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_28

    goto :goto_47

    .line 1566
    :cond_28
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    if-eqz p3, :cond_3a

    .line 1567
    invoke-interface {p3}, Ljava/util/Map;->size()I

    move-result v1

    if-lez v1, :cond_3a

    const-string v1, "friendship"

    .line 1568
    invoke-virtual {v0, v1, p3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1570
    :cond_3a
    invoke-static {v0}, Lcn/leancloud/json/JSONObject$Builder;->create(Ljava/util/Map;)Lcn/leancloud/json/JSONObject;

    move-result-object p3

    .line 1571
    invoke-static {}, Lcn/leancloud/core/PaasClient;->getStorageClient()Lcn/leancloud/core/StorageClient;

    move-result-object v0

    invoke-virtual {v0, p1, p2, p3}, Lcn/leancloud/core/StorageClient;->acceptFriendshipRequest(Lcn/leancloud/LCUser;Lcn/leancloud/LCFriendshipRequest;Lcn/leancloud/json/JSONObject;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1

    :cond_47
    :goto_47
    const/16 p1, 0x2458

    const-string p2, "friendship request(objectId) is invalid."

    .line 1562
    invoke-static {p1, p2}, Lcn/leancloud/utils/ErrorUtils;->propagateException(ILjava/lang/String;)Lcn/leancloud/LCException;

    move-result-object p1

    invoke-static {p1}, Lio/reactivex/Observable;->error(Ljava/lang/Throwable;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1
.end method

.method public applyFriendshipInBackground(Lcn/leancloud/LCUser;Lcn/leancloud/LCUser;Ljava/util/Map;)Lio/reactivex/Observable;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcn/leancloud/LCUser;",
            "Lcn/leancloud/LCUser;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)",
            "Lio/reactivex/Observable<",
            "Lcn/leancloud/LCFriendshipRequest;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x0

    .line 1410
    invoke-direct {p0, v0}, Lcn/leancloud/LCUser;->checkUserAuthentication(Lcn/leancloud/callback/LCCallback;)Z

    move-result v0

    if-nez v0, :cond_1b

    .line 1411
    sget-object p1, Lcn/leancloud/LCUser;->logger:Lcn/leancloud/LCLogger;

    const-string p2, "current user isn\'t authenticated."

    invoke-virtual {p1, p2}, Lcn/leancloud/LCLogger;->d(Ljava/lang/String;)V

    const/16 p1, 0xce

    const-string p2, "No valid session token, make sure signUp or login has been called."

    .line 1412
    invoke-static {p1, p2}, Lcn/leancloud/utils/ErrorUtils;->propagateException(ILjava/lang/String;)Lcn/leancloud/LCException;

    move-result-object p1

    invoke-static {p1}, Lio/reactivex/Observable;->error(Ljava/lang/Throwable;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1

    :cond_1b
    if-eqz p2, :cond_5a

    .line 1415
    invoke-virtual {p2}, Lcn/leancloud/LCUser;->getObjectId()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_28

    goto :goto_5a

    .line 1419
    :cond_28
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    const-string/jumbo v1, "user"

    .line 1420
    invoke-static {p0}, Lcn/leancloud/ops/Utils;->getParsedObject(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "friend"

    .line 1421
    invoke-static {p2}, Lcn/leancloud/ops/Utils;->getParsedObject(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    invoke-interface {v0, v1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    if-eqz p3, :cond_4d

    .line 1422
    invoke-interface {p3}, Ljava/util/Map;->size()I

    move-result p2

    if-lez p2, :cond_4d

    const-string p2, "friendship"

    .line 1423
    invoke-interface {v0, p2, p3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1425
    :cond_4d
    invoke-static {v0}, Lcn/leancloud/json/JSONObject$Builder;->create(Ljava/util/Map;)Lcn/leancloud/json/JSONObject;

    move-result-object p2

    .line 1426
    invoke-static {}, Lcn/leancloud/core/PaasClient;->getStorageClient()Lcn/leancloud/core/StorageClient;

    move-result-object p3

    invoke-virtual {p3, p1, p2}, Lcn/leancloud/core/StorageClient;->applyFriendshipRequest(Lcn/leancloud/LCUser;Lcn/leancloud/json/JSONObject;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1

    :cond_5a
    :goto_5a
    const/16 p1, 0x2458

    const-string p2, "friend user is invalid."

    .line 1416
    invoke-static {p1, p2}, Lcn/leancloud/utils/ErrorUtils;->propagateException(ILjava/lang/String;)Lcn/leancloud/LCException;

    move-result-object p1

    invoke-static {p1}, Lio/reactivex/Observable;->error(Ljava/lang/Throwable;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1
.end method

.method public applyFriendshipInBackground(Lcn/leancloud/LCUser;Ljava/util/Map;)Lio/reactivex/Observable;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcn/leancloud/LCUser;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)",
            "Lio/reactivex/Observable<",
            "Lcn/leancloud/LCFriendshipRequest;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x0

    .line 1396
    invoke-virtual {p0, v0, p1, p2}, Lcn/leancloud/LCUser;->applyFriendshipInBackground(Lcn/leancloud/LCUser;Lcn/leancloud/LCUser;Ljava/util/Map;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1
.end method

.method public associateWithAuthData(Ljava/util/Map;Ljava/lang/String;)Lio/reactivex/Observable;
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;",
            "Ljava/lang/String;",
            ")",
            "Lio/reactivex/Observable<",
            "Lcn/leancloud/LCUser;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x0

    const-string v1, "illegal parameter. %s must not null/empty."

    const-string v2, "authData"

    const/4 v3, 0x1

    if-eqz p1, :cond_4f

    .line 623
    invoke-interface {p1}, Ljava/util/Map;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_f

    goto :goto_4f

    .line 626
    :cond_f
    invoke-static {p2}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_29

    .line 627
    new-instance p1, Ljava/lang/IllegalArgumentException;

    new-array p2, v3, [Ljava/lang/Object;

    const-string v2, "platform"

    aput-object v2, p2, v0

    invoke-static {v1, p2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Lio/reactivex/Observable;->error(Ljava/lang/Throwable;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1

    .line 629
    :cond_29
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 630
    invoke-virtual {p0, v2}, Lcn/leancloud/LCUser;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    .line 631
    instance-of v4, v1, Ljava/util/Map;

    if-eqz v4, :cond_3b

    .line 632
    check-cast v1, Ljava/util/Map;

    invoke-interface {v0, v1}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 634
    :cond_3b
    invoke-interface {v0, p2, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 635
    invoke-virtual {p0, v2, v0}, Lcn/leancloud/LCUser;->put(Ljava/lang/String;Ljava/lang/Object;)V

    .line 636
    new-instance p1, Lcn/leancloud/LCSaveOption;

    invoke-direct {p1}, Lcn/leancloud/LCSaveOption;-><init>()V

    invoke-virtual {p1, v3}, Lcn/leancloud/LCSaveOption;->setFetchWhenSave(Z)Lcn/leancloud/LCSaveOption;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcn/leancloud/LCUser;->saveInBackground(Lcn/leancloud/LCSaveOption;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1

    .line 624
    :cond_4f
    :goto_4f
    new-instance p1, Ljava/lang/IllegalArgumentException;

    new-array p2, v3, [Ljava/lang/Object;

    aput-object v2, p2, v0

    invoke-static {v1, p2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Lio/reactivex/Observable;->error(Ljava/lang/Throwable;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1
.end method

.method public associateWithAuthData(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Lio/reactivex/Observable;
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Z)",
            "Lio/reactivex/Observable<",
            "Lcn/leancloud/LCUser;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x0

    const-string v1, "illegal parameter. %s must not null/empty."

    const/4 v2, 0x1

    if-eqz p1, :cond_5e

    .line 650
    invoke-interface {p1}, Ljava/util/Map;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_d

    goto :goto_5e

    .line 653
    :cond_d
    invoke-static {p3}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_28

    .line 654
    new-instance p1, Ljava/lang/IllegalArgumentException;

    new-array p2, v2, [Ljava/lang/Object;

    const-string/jumbo p3, "unionId"

    aput-object p3, p2, v0

    invoke-static {v1, p2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Lio/reactivex/Observable;->error(Ljava/lang/Throwable;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1

    .line 656
    :cond_28
    invoke-static {p4}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_43

    .line 657
    new-instance p1, Ljava/lang/IllegalArgumentException;

    new-array p2, v2, [Ljava/lang/Object;

    const-string/jumbo p3, "unionIdPlatform"

    aput-object p3, p2, v0

    invoke-static {v1, p2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Lio/reactivex/Observable;->error(Ljava/lang/Throwable;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1

    :cond_43
    const-string/jumbo v0, "unionid"

    .line 659
    invoke-interface {p1, v0, p3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string p3, "platform"

    .line 660
    invoke-interface {p1, p3, p4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    if-eqz p5, :cond_59

    const-string p3, "main_account"

    .line 662
    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p4

    invoke-interface {p1, p3, p4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 664
    :cond_59
    invoke-virtual {p0, p1, p2}, Lcn/leancloud/LCUser;->associateWithAuthData(Ljava/util/Map;Ljava/lang/String;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1

    .line 651
    :cond_5e
    :goto_5e
    new-instance p1, Ljava/lang/IllegalArgumentException;

    new-array p2, v2, [Ljava/lang/Object;

    const-string p3, "authData"

    aput-object p3, p2, v0

    invoke-static {v1, p2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Lio/reactivex/Observable;->error(Ljava/lang/Throwable;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1
.end method

.method public blockFriendInBackground(Ljava/lang/String;)Lio/reactivex/Observable;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Lio/reactivex/Observable<",
            "Lcn/leancloud/json/JSONObject;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x0

    .line 1478
    invoke-direct {p0, v0}, Lcn/leancloud/LCUser;->checkUserAuthentication(Lcn/leancloud/callback/LCCallback;)Z

    move-result v0

    if-nez v0, :cond_14

    const/16 p1, 0xce

    const-string v0, "No valid session token, make sure signUp or login has been called."

    .line 1479
    invoke-static {p1, v0}, Lcn/leancloud/utils/ErrorUtils;->propagateException(ILjava/lang/String;)Lcn/leancloud/LCException;

    move-result-object p1

    invoke-static {p1}, Lio/reactivex/Observable;->error(Ljava/lang/Throwable;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1

    .line 1482
    :cond_14
    invoke-static {p1}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_27

    const/16 p1, 0x2458

    const-string v0, "objectId is invalid."

    .line 1483
    invoke-static {p1, v0}, Lcn/leancloud/utils/ErrorUtils;->propagateException(ILjava/lang/String;)Lcn/leancloud/LCException;

    move-result-object p1

    invoke-static {p1}, Lio/reactivex/Observable;->error(Ljava/lang/Throwable;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1

    .line 1487
    :cond_27
    invoke-static {}, Lcn/leancloud/core/PaasClient;->getStorageClient()Lcn/leancloud/core/StorageClient;

    move-result-object v0

    invoke-virtual {v0, p0, p1}, Lcn/leancloud/core/StorageClient;->blockFriend(Lcn/leancloud/LCUser;Ljava/lang/String;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1
.end method

.method public checkAuthenticatedInBackground()Lio/reactivex/Observable;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lio/reactivex/Observable<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation

    .line 704
    invoke-virtual {p0}, Lcn/leancloud/LCUser;->getSessionToken()Ljava/lang/String;

    move-result-object v0

    .line 705
    invoke-static {v0}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1b

    .line 706
    sget-object v0, Lcn/leancloud/LCUser;->logger:Lcn/leancloud/LCLogger;

    const-string v1, "sessionToken is not existed."

    invoke-virtual {v0, v1}, Lcn/leancloud/LCLogger;->d(Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 707
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-static {v0}, Lio/reactivex/Observable;->just(Ljava/lang/Object;)Lio/reactivex/Observable;

    move-result-object v0

    return-object v0

    .line 709
    :cond_1b
    invoke-static {}, Lcn/leancloud/core/PaasClient;->getStorageClient()Lcn/leancloud/core/StorageClient;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcn/leancloud/core/StorageClient;->checkAuthenticated(Ljava/lang/String;)Lio/reactivex/Observable;

    move-result-object v0

    return-object v0
.end method

.method public declineFriendshipRequest(Lcn/leancloud/LCFriendshipRequest;)Lio/reactivex/Observable;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcn/leancloud/LCFriendshipRequest;",
            ")",
            "Lio/reactivex/Observable<",
            "Lcn/leancloud/LCFriendshipRequest;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x0

    .line 1580
    invoke-virtual {p0, v0, p1}, Lcn/leancloud/LCUser;->declineFriendshipRequest(Lcn/leancloud/LCUser;Lcn/leancloud/LCFriendshipRequest;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1
.end method

.method public declineFriendshipRequest(Lcn/leancloud/LCUser;Lcn/leancloud/LCFriendshipRequest;)Lio/reactivex/Observable;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcn/leancloud/LCUser;",
            "Lcn/leancloud/LCFriendshipRequest;",
            ")",
            "Lio/reactivex/Observable<",
            "Lcn/leancloud/LCFriendshipRequest;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x0

    .line 1592
    invoke-direct {p0, v0}, Lcn/leancloud/LCUser;->checkUserAuthentication(Lcn/leancloud/callback/LCCallback;)Z

    move-result v0

    if-nez v0, :cond_1b

    .line 1593
    sget-object p1, Lcn/leancloud/LCUser;->logger:Lcn/leancloud/LCLogger;

    const-string p2, "current user isn\'t authenticated."

    invoke-virtual {p1, p2}, Lcn/leancloud/LCLogger;->d(Ljava/lang/String;)V

    const/16 p1, 0xce

    const-string p2, "No valid session token, make sure signUp or login has been called."

    .line 1594
    invoke-static {p1, p2}, Lcn/leancloud/utils/ErrorUtils;->propagateException(ILjava/lang/String;)Lcn/leancloud/LCException;

    move-result-object p1

    invoke-static {p1}, Lio/reactivex/Observable;->error(Ljava/lang/Throwable;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1

    :cond_1b
    if-eqz p2, :cond_31

    .line 1597
    invoke-virtual {p2}, Lcn/leancloud/LCFriendshipRequest;->getObjectId()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_28

    goto :goto_31

    .line 1602
    :cond_28
    invoke-static {}, Lcn/leancloud/core/PaasClient;->getStorageClient()Lcn/leancloud/core/StorageClient;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lcn/leancloud/core/StorageClient;->declineFriendshipRequest(Lcn/leancloud/LCUser;Lcn/leancloud/LCFriendshipRequest;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1

    :cond_31
    :goto_31
    const/16 p1, 0x2458

    const-string p2, "friendship request(objectId) is invalid."

    .line 1598
    invoke-static {p1, p2}, Lcn/leancloud/utils/ErrorUtils;->propagateException(ILjava/lang/String;)Lcn/leancloud/LCException;

    move-result-object p1

    invoke-static {p1}, Lio/reactivex/Observable;->error(Ljava/lang/Throwable;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1
.end method

.method public dissociateWithAuthData(Ljava/lang/String;)Lio/reactivex/Observable;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Lio/reactivex/Observable<",
            "Lcn/leancloud/LCUser;",
            ">;"
        }
    .end annotation

    .line 673
    invoke-static {p1}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1e

    .line 674
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    const-string v2, "platform"

    aput-object v2, v0, v1

    const-string v1, "illegal parameter. %s must not null/empty."

    invoke-static {v1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Lio/reactivex/Observable;->error(Ljava/lang/Throwable;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1

    .line 677
    :cond_1e
    invoke-virtual {p0}, Lcn/leancloud/LCUser;->getObjectId()Ljava/lang/String;

    move-result-object v0

    .line 678
    invoke-static {v0}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_4f

    invoke-virtual {p0}, Lcn/leancloud/LCUser;->isAuthenticated()Z

    move-result v0

    if-nez v0, :cond_2f

    goto :goto_4f

    .line 682
    :cond_2f
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "authData."

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcn/leancloud/LCUser;->remove(Ljava/lang/String;)V

    .line 683
    invoke-virtual {p0}, Lcn/leancloud/LCUser;->saveInBackground()Lio/reactivex/Observable;

    move-result-object v0

    new-instance v1, Lcn/leancloud/LCUser$4;

    invoke-direct {v1, p0, p1}, Lcn/leancloud/LCUser$4;-><init>(Lcn/leancloud/LCUser;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->map(Lio/reactivex/functions/Function;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1

    .line 679
    :cond_4f
    :goto_4f
    new-instance p1, Lcn/leancloud/LCException;

    const/16 v0, 0xce

    const-string/jumbo v1, "the user object missing a valid session"

    invoke-direct {p1, v0, v1}, Lcn/leancloud/LCException;-><init>(ILjava/lang/String;)V

    invoke-static {p1}, Lio/reactivex/Observable;->error(Ljava/lang/Throwable;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1
.end method

.method public followInBackground(Lcn/leancloud/LCUser;Ljava/lang/String;)Lio/reactivex/Observable;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcn/leancloud/LCUser;",
            "Ljava/lang/String;",
            ")",
            "Lio/reactivex/Observable<",
            "Lcn/leancloud/json/JSONObject;",
            ">;"
        }
    .end annotation

    .line 1223
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    invoke-virtual {p0, p1, p2, v0}, Lcn/leancloud/LCUser;->followInBackground(Lcn/leancloud/LCUser;Ljava/lang/String;Ljava/util/Map;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1
.end method

.method public followInBackground(Lcn/leancloud/LCUser;Ljava/lang/String;Ljava/util/Map;)Lio/reactivex/Observable;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcn/leancloud/LCUser;",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)",
            "Lio/reactivex/Observable<",
            "Lcn/leancloud/json/JSONObject;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x0

    .line 1246
    invoke-direct {p0, v0}, Lcn/leancloud/LCUser;->checkUserAuthentication(Lcn/leancloud/callback/LCCallback;)Z

    move-result v0

    if-nez v0, :cond_14

    const/16 p1, 0xce

    const-string p2, "No valid session token, make sure signUp or login has been called."

    .line 1247
    invoke-static {p1, p2}, Lcn/leancloud/utils/ErrorUtils;->propagateException(ILjava/lang/String;)Lcn/leancloud/LCException;

    move-result-object p1

    invoke-static {p1}, Lio/reactivex/Observable;->error(Ljava/lang/Throwable;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1

    .line 1250
    :cond_14
    invoke-static {}, Lcn/leancloud/core/PaasClient;->getStorageClient()Lcn/leancloud/core/StorageClient;

    move-result-object v0

    invoke-virtual {p0}, Lcn/leancloud/LCUser;->getObjectId()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, p1, v1, p2, p3}, Lcn/leancloud/core/StorageClient;->followUser(Lcn/leancloud/LCUser;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1
.end method

.method public followInBackground(Ljava/lang/String;)Lio/reactivex/Observable;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Lio/reactivex/Observable<",
            "Lcn/leancloud/json/JSONObject;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x0

    .line 1211
    invoke-virtual {p0, v0, p1}, Lcn/leancloud/LCUser;->followInBackground(Lcn/leancloud/LCUser;Ljava/lang/String;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1
.end method

.method public followInBackground(Ljava/lang/String;Ljava/util/Map;)Lio/reactivex/Observable;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)",
            "Lio/reactivex/Observable<",
            "Lcn/leancloud/json/JSONObject;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x0

    .line 1233
    invoke-virtual {p0, v0, p1, p2}, Lcn/leancloud/LCUser;->followInBackground(Lcn/leancloud/LCUser;Ljava/lang/String;Ljava/util/Map;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1
.end method

.method public followeeQuery()Lcn/leancloud/LCQuery;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcn/leancloud/LCQuery<",
            "Lcn/leancloud/LCObject;",
            ">;"
        }
    .end annotation

    .line 1291
    invoke-virtual {p0}, Lcn/leancloud/LCUser;->getObjectId()Ljava/lang/String;

    move-result-object v0

    const-class v1, Lcn/leancloud/LCObject;

    invoke-static {v0, v1}, Lcn/leancloud/LCUser;->followeeQuery(Ljava/lang/String;Ljava/lang/Class;)Lcn/leancloud/LCQuery;

    move-result-object v0

    return-object v0
.end method

.method public followerQuery()Lcn/leancloud/LCQuery;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcn/leancloud/LCQuery<",
            "Lcn/leancloud/LCObject;",
            ">;"
        }
    .end annotation

    .line 1283
    invoke-virtual {p0}, Lcn/leancloud/LCUser;->getObjectId()Ljava/lang/String;

    move-result-object v0

    const-class v1, Lcn/leancloud/LCObject;

    invoke-static {v0, v1}, Lcn/leancloud/LCUser;->followerQuery(Ljava/lang/String;Ljava/lang/Class;)Lcn/leancloud/LCQuery;

    move-result-object v0

    return-object v0
.end method

.method public friendshipBlockQuery()Lcn/leancloud/LCQuery;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcn/leancloud/LCQuery<",
            "Lcn/leancloud/LCObject;",
            ">;"
        }
    .end annotation

    .line 1515
    const-class v0, Lcn/leancloud/LCObject;

    invoke-static {v0}, Lcn/leancloud/LCUser;->friendshipBlockQuery(Ljava/lang/Class;)Lcn/leancloud/LCQuery;

    move-result-object v0

    return-object v0
.end method

.method public friendshipQuery(Z)Lcn/leancloud/LCQuery;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z)",
            "Lcn/leancloud/LCQuery<",
            "Lcn/leancloud/LCFriendship;",
            ">;"
        }
    .end annotation

    .line 1338
    invoke-virtual {p0}, Lcn/leancloud/LCUser;->getObjectId()Ljava/lang/String;

    move-result-object v0

    .line 1339
    invoke-static {v0}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_14

    .line 1340
    sget-object p1, Lcn/leancloud/LCUser;->logger:Lcn/leancloud/LCLogger;

    const-string/jumbo v0, "user object id is empty."

    invoke-virtual {p1, v0}, Lcn/leancloud/LCLogger;->d(Ljava/lang/String;)V

    const/4 p1, 0x0

    return-object p1

    .line 1343
    :cond_14
    new-instance v1, Lcn/leancloud/LCQuery;

    const-string v2, "_Followee"

    invoke-direct {v1, v2}, Lcn/leancloud/LCQuery;-><init>(Ljava/lang/String;)V

    const-string v2, "followee"

    const-string v3, "_User"

    const-string/jumbo v4, "user"

    if-eqz p1, :cond_2f

    .line 1345
    invoke-static {v3, v0}, Lcn/leancloud/LCUser;->createWithoutData(Ljava/lang/String;Ljava/lang/String;)Lcn/leancloud/LCObject;

    move-result-object p1

    invoke-virtual {v1, v2, p1}, Lcn/leancloud/LCQuery;->whereEqualTo(Ljava/lang/String;Ljava/lang/Object;)Lcn/leancloud/LCQuery;

    .line 1346
    invoke-virtual {v1, v4}, Lcn/leancloud/LCQuery;->include(Ljava/lang/String;)Lcn/leancloud/LCQuery;

    goto :goto_3f

    .line 1348
    :cond_2f
    invoke-static {v3, v0}, Lcn/leancloud/LCUser;->createWithoutData(Ljava/lang/String;Ljava/lang/String;)Lcn/leancloud/LCObject;

    move-result-object p1

    invoke-virtual {v1, v4, p1}, Lcn/leancloud/LCQuery;->whereEqualTo(Ljava/lang/String;Ljava/lang/Object;)Lcn/leancloud/LCQuery;

    .line 1349
    invoke-virtual {v1, v2}, Lcn/leancloud/LCQuery;->include(Ljava/lang/String;)Lcn/leancloud/LCQuery;

    const-string/jumbo p1, "users/self/friends"

    .line 1351
    invoke-virtual {v1, p1}, Lcn/leancloud/LCQuery;->setEndPoint(Ljava/lang/String;)V

    :goto_3f
    const/4 p1, 0x1

    .line 1353
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    const-string v0, "friendStatus"

    invoke-virtual {v1, v0, p1}, Lcn/leancloud/LCQuery;->whereEqualTo(Ljava/lang/String;Ljava/lang/Object;)Lcn/leancloud/LCQuery;

    return-object v1
.end method

.method public friendshipRequestQuery(IZZ)Lcn/leancloud/LCQuery;
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(IZZ)",
            "Lcn/leancloud/LCQuery<",
            "Lcn/leancloud/LCFriendshipRequest;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x0

    .line 1621
    invoke-direct {p0, v0}, Lcn/leancloud/LCUser;->checkUserAuthentication(Lcn/leancloud/callback/LCCallback;)Z

    move-result v1

    if-nez v1, :cond_f

    .line 1622
    sget-object p1, Lcn/leancloud/LCUser;->logger:Lcn/leancloud/LCLogger;

    const-string p2, "current user isn\'t authenticated."

    invoke-virtual {p1, p2}, Lcn/leancloud/LCLogger;->d(Ljava/lang/String;)V

    return-object v0

    .line 1625
    :cond_f
    new-instance v1, Ljava/util/ArrayList;

    const/4 v2, 0x1

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    and-int/lit8 v3, p1, 0x1

    if-ne v3, v2, :cond_26

    .line 1627
    sget-object v3, Lcn/leancloud/LCFriendshipRequest$RequestStatus;->Pending:Lcn/leancloud/LCFriendshipRequest$RequestStatus;

    invoke-virtual {v3}, Lcn/leancloud/LCFriendshipRequest$RequestStatus;->name()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_26
    and-int/lit8 v3, p1, 0x2

    const/4 v4, 0x2

    if-ne v3, v4, :cond_38

    .line 1630
    sget-object v3, Lcn/leancloud/LCFriendshipRequest$RequestStatus;->Accepted:Lcn/leancloud/LCFriendshipRequest$RequestStatus;

    invoke-virtual {v3}, Lcn/leancloud/LCFriendshipRequest$RequestStatus;->name()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_38
    const/4 v3, 0x4

    and-int/2addr p1, v3

    if-ne p1, v3, :cond_49

    .line 1633
    sget-object p1, Lcn/leancloud/LCFriendshipRequest$RequestStatus;->Declined:Lcn/leancloud/LCFriendshipRequest$RequestStatus;

    invoke-virtual {p1}, Lcn/leancloud/LCFriendshipRequest$RequestStatus;->name()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v1, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1635
    :cond_49
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result p1

    if-ge p1, v2, :cond_58

    .line 1636
    sget-object p1, Lcn/leancloud/LCUser;->logger:Lcn/leancloud/LCLogger;

    const-string/jumbo p2, "status parameter is invalid."

    invoke-virtual {p1, p2}, Lcn/leancloud/LCLogger;->d(Ljava/lang/String;)V

    return-object v0

    .line 1640
    :cond_58
    new-instance p1, Lcn/leancloud/LCQuery;

    const-string v0, "_FriendshipRequest"

    invoke-direct {p1, v0}, Lcn/leancloud/LCQuery;-><init>(Ljava/lang/String;)V

    const-string/jumbo v0, "status"

    .line 1641
    invoke-virtual {p1, v0, v1}, Lcn/leancloud/LCQuery;->whereContainedIn(Ljava/lang/String;Ljava/util/Collection;)Lcn/leancloud/LCQuery;

    const-string v0, "friend"

    const-string/jumbo v1, "user"

    if-eqz p3, :cond_75

    .line 1643
    invoke-virtual {p1, v0, p0}, Lcn/leancloud/LCQuery;->whereEqualTo(Ljava/lang/String;Ljava/lang/Object;)Lcn/leancloud/LCQuery;

    if-eqz p2, :cond_7d

    .line 1645
    invoke-virtual {p1, v1}, Lcn/leancloud/LCQuery;->include(Ljava/lang/String;)Lcn/leancloud/LCQuery;

    goto :goto_7d

    .line 1648
    :cond_75
    invoke-virtual {p1, v1, p0}, Lcn/leancloud/LCQuery;->whereEqualTo(Ljava/lang/String;Ljava/lang/Object;)Lcn/leancloud/LCQuery;

    if-eqz p2, :cond_7d

    .line 1650
    invoke-virtual {p1, v0}, Lcn/leancloud/LCQuery;->include(Ljava/lang/String;)Lcn/leancloud/LCQuery;

    :cond_7d
    :goto_7d
    const-string/jumbo p2, "updatedAt"

    .line 1653
    invoke-virtual {p1, p2}, Lcn/leancloud/LCQuery;->addDescendingOrder(Ljava/lang/String;)Lcn/leancloud/LCQuery;

    return-object p1
.end method

.method public getEmail()Ljava/lang/String;
    .registers 2

    const-string v0, "email"

    .line 92
    invoke-virtual {p0, v0}, Lcn/leancloud/LCUser;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method

.method public getFollowersAndFolloweesInBackground(Lcn/leancloud/LCUser;Lcn/leancloud/callback/FollowersAndFolloweesCallback;)V
    .registers 5

    if-nez p2, :cond_3

    return-void

    .line 1706
    :cond_3
    invoke-direct {p0, p2}, Lcn/leancloud/LCUser;->checkUserAuthentication(Lcn/leancloud/callback/LCCallback;)Z

    move-result v0

    if-nez v0, :cond_a

    return-void

    .line 1709
    :cond_a
    invoke-static {}, Lcn/leancloud/core/PaasClient;->getStorageClient()Lcn/leancloud/core/StorageClient;

    move-result-object v0

    invoke-virtual {p0}, Lcn/leancloud/LCUser;->getObjectId()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, p1, v1}, Lcn/leancloud/core/StorageClient;->getFollowersAndFollowees(Lcn/leancloud/LCUser;Ljava/lang/String;)Lio/reactivex/Observable;

    move-result-object p1

    new-instance v0, Lcn/leancloud/LCUser$6;

    invoke-direct {v0, p0, p2}, Lcn/leancloud/LCUser$6;-><init>(Lcn/leancloud/LCUser;Lcn/leancloud/callback/FollowersAndFolloweesCallback;)V

    .line 1710
    invoke-virtual {p1, v0}, Lio/reactivex/Observable;->subscribe(Lio/reactivex/Observer;)V

    return-void
.end method

.method public getFollowersAndFolloweesInBackground(Lcn/leancloud/callback/FollowersAndFolloweesCallback;)V
    .registers 3

    const/4 v0, 0x0

    .line 1691
    invoke-virtual {p0, v0, p1}, Lcn/leancloud/LCUser;->getFollowersAndFolloweesInBackground(Lcn/leancloud/LCUser;Lcn/leancloud/callback/FollowersAndFolloweesCallback;)V

    return-void
.end method

.method public getMobilePhoneNumber()Ljava/lang/String;
    .registers 2

    const-string v0, "mobilePhoneNumber"

    .line 145
    invoke-virtual {p0, v0}, Lcn/leancloud/LCUser;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method

.method public getPassword()Ljava/lang/String;
    .registers 2

    const-string v0, "password"

    .line 127
    invoke-virtual {p0, v0}, Lcn/leancloud/LCUser;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method

.method public getRolesInBackground()Lio/reactivex/Observable;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lio/reactivex/Observable<",
            "Ljava/util/List<",
            "Lcn/leancloud/LCRole;",
            ">;>;"
        }
    .end annotation

    .line 904
    new-instance v0, Lcn/leancloud/LCQuery;

    const-string v1, "_Role"

    invoke-direct {v0, v1}, Lcn/leancloud/LCQuery;-><init>(Ljava/lang/String;)V

    const-string/jumbo v1, "users"

    .line 905
    invoke-virtual {v0, v1, p0}, Lcn/leancloud/LCQuery;->whereEqualTo(Ljava/lang/String;Ljava/lang/Object;)Lcn/leancloud/LCQuery;

    .line 906
    invoke-virtual {v0}, Lcn/leancloud/LCQuery;->findInBackground()Lio/reactivex/Observable;

    move-result-object v0

    return-object v0
.end method

.method public getSessionToken()Ljava/lang/String;
    .registers 2

    const-string v0, "sessionToken"

    .line 173
    invoke-virtual {p0, v0}, Lcn/leancloud/LCUser;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method

.method public getUsername()Ljava/lang/String;
    .registers 2

    const-string/jumbo v0, "username"

    .line 110
    invoke-virtual {p0, v0}, Lcn/leancloud/LCUser;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method

.method public internalChangeSessionToken(Ljava/lang/String;)V
    .registers 4

    .line 181
    invoke-virtual {p0}, Lcn/leancloud/LCUser;->getServerData()Ljava/util/concurrent/ConcurrentMap;

    move-result-object v0

    const-string v1, "sessionToken"

    invoke-interface {v0, v1, p1}, Ljava/util/concurrent/ConcurrentMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public isAnonymous()Z
    .registers 4

    const-string v0, "authData"

    .line 225
    invoke-virtual {p0, v0}, Lcn/leancloud/LCUser;->getJSONObject(Ljava/lang/String;)Lcn/leancloud/json/JSONObject;

    move-result-object v0

    if-eqz v0, :cond_18

    .line 227
    invoke-virtual {v0}, Lcn/leancloud/json/JSONObject;->size()I

    move-result v1

    const/4 v2, 0x1

    if-ne v1, v2, :cond_18

    const-string v1, "anonymous"

    invoke-virtual {v0, v1}, Lcn/leancloud/json/JSONObject;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_18

    return v2

    :cond_18
    const/4 v0, 0x0

    return v0
.end method

.method public isAuthenticated()Z
    .registers 2

    .line 190
    invoke-virtual {p0}, Lcn/leancloud/LCUser;->getSessionToken()Ljava/lang/String;

    move-result-object v0

    .line 191
    invoke-static {v0}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method

.method public isMobilePhoneVerified()Z
    .registers 2

    const-string v0, "mobilePhoneVerified"

    .line 163
    invoke-virtual {p0, v0}, Lcn/leancloud/LCUser;->getBoolean(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method public loginWithAuthData(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZ)Lio/reactivex/Observable;
    .registers 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "ZZ)",
            "Lio/reactivex/Observable<",
            "Lcn/leancloud/LCUser;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x0

    const/4 v1, 0x1

    const-string v2, "illegal parameter. %s must not null/empty."

    if-eqz p1, :cond_5e

    .line 599
    invoke-interface {p1}, Ljava/util/Map;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_d

    goto :goto_5e

    .line 602
    :cond_d
    invoke-static {p3}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_28

    .line 603
    new-instance p1, Ljava/lang/IllegalArgumentException;

    new-array p2, v1, [Ljava/lang/Object;

    const-string/jumbo p3, "unionId"

    aput-object p3, p2, v0

    invoke-static {v2, p2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Lio/reactivex/Observable;->error(Ljava/lang/Throwable;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1

    .line 605
    :cond_28
    invoke-static {p4}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_43

    .line 606
    new-instance p1, Ljava/lang/IllegalArgumentException;

    new-array p2, v1, [Ljava/lang/Object;

    const-string/jumbo p3, "unionIdPlatform"

    aput-object p3, p2, v0

    invoke-static {v2, p2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Lio/reactivex/Observable;->error(Ljava/lang/Throwable;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1

    :cond_43
    const-string/jumbo v0, "unionid"

    .line 608
    invoke-interface {p1, v0, p3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string p3, "platform"

    .line 609
    invoke-interface {p1, p3, p4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    if-eqz p5, :cond_59

    const-string p3, "main_account"

    .line 611
    invoke-static {p5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p4

    invoke-interface {p1, p3, p4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 613
    :cond_59
    invoke-virtual {p0, p1, p2, p6}, Lcn/leancloud/LCUser;->loginWithAuthData(Ljava/util/Map;Ljava/lang/String;Z)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1

    .line 600
    :cond_5e
    :goto_5e
    new-instance p1, Ljava/lang/IllegalArgumentException;

    new-array p2, v1, [Ljava/lang/Object;

    const-string p3, "authData"

    aput-object p3, p2, v0

    invoke-static {v2, p2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Lio/reactivex/Observable;->error(Ljava/lang/Throwable;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1
.end method

.method public loginWithAuthData(Ljava/util/Map;Ljava/lang/String;Z)Lio/reactivex/Observable;
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;",
            "Ljava/lang/String;",
            "Z)",
            "Lio/reactivex/Observable<",
            "Lcn/leancloud/LCUser;",
            ">;"
        }
    .end annotation

    const-string v0, "authData"

    const/4 v1, 0x0

    const/4 v2, 0x1

    const-string v3, "illegal parameter. %s must not null/empty."

    if-eqz p1, :cond_5b

    .line 564
    invoke-interface {p1}, Ljava/util/Map;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_f

    goto :goto_5b

    .line 567
    :cond_f
    invoke-static {p2}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_29

    .line 568
    new-instance p1, Ljava/lang/IllegalArgumentException;

    new-array p2, v2, [Ljava/lang/Object;

    const-string p3, "platform"

    aput-object p3, p2, v1

    invoke-static {v3, p2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Lio/reactivex/Observable;->error(Ljava/lang/Throwable;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1

    .line 571
    :cond_29
    invoke-virtual {p0}, Lcn/leancloud/LCUser;->getUsername()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Lcn/leancloud/LCUser;->getEmail()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0}, Lcn/leancloud/LCUser;->getMobilePhoneNumber()Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    invoke-static {v1, v4, v2, v3, v4}, Lcn/leancloud/LCUser;->createUserMapAFAP(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/util/HashMap;

    move-result-object v1

    .line 572
    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    .line 573
    invoke-interface {v2, p2, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 574
    invoke-virtual {v1, v0, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 575
    invoke-static {v1}, Lcn/leancloud/json/JSONObject$Builder;->create(Ljava/util/Map;)Lcn/leancloud/json/JSONObject;

    move-result-object p1

    .line 576
    invoke-static {}, Lcn/leancloud/core/PaasClient;->getStorageClient()Lcn/leancloud/core/StorageClient;

    move-result-object p2

    invoke-virtual {p2, p1, p3}, Lcn/leancloud/core/StorageClient;->signUpWithFlag(Lcn/leancloud/json/JSONObject;Z)Lio/reactivex/Observable;

    move-result-object p1

    new-instance p2, Lcn/leancloud/LCUser$3;

    invoke-direct {p2, p0}, Lcn/leancloud/LCUser$3;-><init>(Lcn/leancloud/LCUser;)V

    invoke-virtual {p1, p2}, Lio/reactivex/Observable;->map(Lio/reactivex/functions/Function;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1

    .line 565
    :cond_5b
    :goto_5b
    new-instance p1, Ljava/lang/IllegalArgumentException;

    new-array p2, v2, [Ljava/lang/Object;

    aput-object v0, p2, v1

    invoke-static {v3, p2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Lio/reactivex/Observable;->error(Ljava/lang/Throwable;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1
.end method

.method protected onDataSynchronized()V
    .registers 1

    .line 216
    invoke-super {p0}, Lcn/leancloud/LCObject;->onDataSynchronized()V

    .line 217
    invoke-direct {p0}, Lcn/leancloud/LCUser;->updateCurrentUserCache()V

    return-void
.end method

.method protected onSaveFailure()V
    .registers 1

    .line 211
    invoke-super {p0}, Lcn/leancloud/LCObject;->onSaveFailure()V

    return-void
.end method

.method protected onSaveSuccess()V
    .registers 1

    .line 205
    invoke-super {p0}, Lcn/leancloud/LCObject;->onSaveSuccess()V

    .line 206
    invoke-direct {p0}, Lcn/leancloud/LCUser;->updateCurrentUserCache()V

    return-void
.end method

.method public queryFriendship()Lio/reactivex/Observable;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lio/reactivex/Observable<",
            "Ljava/util/List<",
            "Lcn/leancloud/LCFriendship;",
            ">;>;"
        }
    .end annotation

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 1362
    invoke-virtual {p0, v0, v0, v1}, Lcn/leancloud/LCUser;->queryFriendship(IILjava/lang/String;)Lio/reactivex/Observable;

    move-result-object v0

    return-object v0
.end method

.method public queryFriendship(IILjava/lang/String;)Lio/reactivex/Observable;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II",
            "Ljava/lang/String;",
            ")",
            "Lio/reactivex/Observable<",
            "Ljava/util/List<",
            "Lcn/leancloud/LCFriendship;",
            ">;>;"
        }
    .end annotation

    .line 1373
    new-instance v0, Lcn/leancloud/query/QueryConditions;

    invoke-direct {v0}, Lcn/leancloud/query/QueryConditions;-><init>()V

    const/4 v1, 0x1

    .line 1374
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    const-string v2, "friendStatus"

    invoke-virtual {v0, v2, v1}, Lcn/leancloud/query/QueryConditions;->whereEqualTo(Ljava/lang/String;Ljava/lang/Object;)V

    if-lez p1, :cond_14

    .line 1376
    invoke-virtual {v0, p1}, Lcn/leancloud/query/QueryConditions;->setSkip(I)V

    :cond_14
    if-lez p2, :cond_19

    .line 1379
    invoke-virtual {v0, p2}, Lcn/leancloud/query/QueryConditions;->setLimit(I)V

    .line 1381
    :cond_19
    invoke-static {p3}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_22

    .line 1382
    invoke-virtual {v0, p3}, Lcn/leancloud/query/QueryConditions;->setOrder(Ljava/lang/String;)V

    :cond_22
    const-string p1, "followee"

    .line 1384
    invoke-virtual {v0, p1}, Lcn/leancloud/query/QueryConditions;->include(Ljava/lang/String;)V

    .line 1385
    invoke-static {}, Lcn/leancloud/core/PaasClient;->getStorageClient()Lcn/leancloud/core/StorageClient;

    move-result-object p1

    invoke-virtual {v0}, Lcn/leancloud/query/QueryConditions;->assembleParameters()Ljava/util/Map;

    move-result-object p2

    invoke-virtual {p1, p0, p2}, Lcn/leancloud/core/StorageClient;->queryFriendship(Lcn/leancloud/LCUser;Ljava/util/Map;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1
.end method

.method public refreshSessionTokenInBackground()Lio/reactivex/Observable;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lio/reactivex/Observable<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation

    .line 717
    invoke-static {}, Lcn/leancloud/core/PaasClient;->getStorageClient()Lcn/leancloud/core/StorageClient;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcn/leancloud/core/StorageClient;->refreshSessionToken(Lcn/leancloud/LCUser;)Lio/reactivex/Observable;

    move-result-object v0

    return-object v0
.end method

.method public setEmail(Ljava/lang/String;)V
    .registers 3

    const-string v0, "email"

    .line 101
    invoke-virtual {p0, v0, p1}, Lcn/leancloud/LCUser;->put(Ljava/lang/String;Ljava/lang/Object;)V

    return-void
.end method

.method public setMobilePhoneNumber(Ljava/lang/String;)V
    .registers 3

    const-string v0, "mobilePhoneNumber"

    .line 154
    invoke-virtual {p0, v0, p1}, Lcn/leancloud/LCUser;->put(Ljava/lang/String;Ljava/lang/Object;)V

    return-void
.end method

.method public setPassword(Ljava/lang/String;)V
    .registers 3

    const-string v0, "password"

    .line 136
    invoke-virtual {p0, v0, p1}, Lcn/leancloud/LCUser;->put(Ljava/lang/String;Ljava/lang/Object;)V

    return-void
.end method

.method public setUsername(Ljava/lang/String;)V
    .registers 3

    const-string/jumbo v0, "username"

    .line 119
    invoke-virtual {p0, v0, p1}, Lcn/leancloud/LCUser;->put(Ljava/lang/String;Ljava/lang/Object;)V

    return-void
.end method

.method public signUp()V
    .registers 2

    .line 238
    invoke-virtual {p0}, Lcn/leancloud/LCUser;->signUpInBackground()Lio/reactivex/Observable;

    move-result-object v0

    invoke-virtual {v0}, Lio/reactivex/Observable;->blockingSubscribe()V

    return-void
.end method

.method public signUpInBackground()Lio/reactivex/Observable;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lio/reactivex/Observable<",
            "Lcn/leancloud/LCUser;",
            ">;"
        }
    .end annotation

    .line 246
    invoke-virtual {p0}, Lcn/leancloud/LCUser;->generateChangedParam()Lcn/leancloud/json/JSONObject;

    move-result-object v0

    .line 247
    sget-object v1, Lcn/leancloud/LCUser;->logger:Lcn/leancloud/LCLogger;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "signup param: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Lcn/leancloud/json/JSONObject;->toJSONString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcn/leancloud/LCLogger;->d(Ljava/lang/String;)V

    .line 248
    invoke-static {}, Lcn/leancloud/core/PaasClient;->getStorageClient()Lcn/leancloud/core/StorageClient;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcn/leancloud/core/StorageClient;->signUp(Lcn/leancloud/json/JSONObject;)Lio/reactivex/Observable;

    move-result-object v0

    new-instance v1, Lcn/leancloud/LCUser$1;

    invoke-direct {v1, p0}, Lcn/leancloud/LCUser$1;-><init>(Lcn/leancloud/LCUser;)V

    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->map(Lio/reactivex/functions/Function;)Lio/reactivex/Observable;

    move-result-object v0

    return-object v0
.end method

.method public unblockFriendInBackground(Ljava/lang/String;)Lio/reactivex/Observable;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Lio/reactivex/Observable<",
            "Lcn/leancloud/json/JSONObject;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x0

    .line 1497
    invoke-direct {p0, v0}, Lcn/leancloud/LCUser;->checkUserAuthentication(Lcn/leancloud/callback/LCCallback;)Z

    move-result v0

    if-nez v0, :cond_14

    const/16 p1, 0xce

    const-string v0, "No valid session token, make sure signUp or login has been called."

    .line 1498
    invoke-static {p1, v0}, Lcn/leancloud/utils/ErrorUtils;->propagateException(ILjava/lang/String;)Lcn/leancloud/LCException;

    move-result-object p1

    invoke-static {p1}, Lio/reactivex/Observable;->error(Ljava/lang/Throwable;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1

    .line 1501
    :cond_14
    invoke-static {p1}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_27

    const/16 p1, 0x2458

    const-string v0, "objectId is invalid."

    .line 1502
    invoke-static {p1, v0}, Lcn/leancloud/utils/ErrorUtils;->propagateException(ILjava/lang/String;)Lcn/leancloud/LCException;

    move-result-object p1

    invoke-static {p1}, Lio/reactivex/Observable;->error(Ljava/lang/Throwable;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1

    .line 1506
    :cond_27
    invoke-static {}, Lcn/leancloud/core/PaasClient;->getStorageClient()Lcn/leancloud/core/StorageClient;

    move-result-object v0

    invoke-virtual {v0, p0, p1}, Lcn/leancloud/core/StorageClient;->unblockFriend(Lcn/leancloud/LCUser;Ljava/lang/String;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1
.end method

.method public unfollowInBackground(Lcn/leancloud/LCUser;Ljava/lang/String;)Lio/reactivex/Observable;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcn/leancloud/LCUser;",
            "Ljava/lang/String;",
            ")",
            "Lio/reactivex/Observable<",
            "Lcn/leancloud/json/JSONObject;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x0

    .line 1271
    invoke-direct {p0, v0}, Lcn/leancloud/LCUser;->checkUserAuthentication(Lcn/leancloud/callback/LCCallback;)Z

    move-result v0

    if-nez v0, :cond_14

    const/16 p1, 0xce

    const-string p2, "No valid session token, make sure signUp or login has been called."

    .line 1272
    invoke-static {p1, p2}, Lcn/leancloud/utils/ErrorUtils;->propagateException(ILjava/lang/String;)Lcn/leancloud/LCException;

    move-result-object p1

    invoke-static {p1}, Lio/reactivex/Observable;->error(Ljava/lang/Throwable;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1

    .line 1275
    :cond_14
    invoke-static {}, Lcn/leancloud/core/PaasClient;->getStorageClient()Lcn/leancloud/core/StorageClient;

    move-result-object v0

    invoke-virtual {p0}, Lcn/leancloud/LCUser;->getObjectId()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, p1, v1, p2}, Lcn/leancloud/core/StorageClient;->unfollowUser(Lcn/leancloud/LCUser;Ljava/lang/String;Ljava/lang/String;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1
.end method

.method public unfollowInBackground(Ljava/lang/String;)Lio/reactivex/Observable;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Lio/reactivex/Observable<",
            "Lcn/leancloud/json/JSONObject;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x0

    .line 1259
    invoke-virtual {p0, v0, p1}, Lcn/leancloud/LCUser;->unfollowInBackground(Lcn/leancloud/LCUser;Ljava/lang/String;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1
.end method

.method public updateFriendship(Lcn/leancloud/LCFriendship;)Lio/reactivex/Observable;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcn/leancloud/LCFriendship;",
            ")",
            "Lio/reactivex/Observable<",
            "Lcn/leancloud/LCFriendship;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x0

    .line 1436
    invoke-virtual {p0, v0, p1}, Lcn/leancloud/LCUser;->updateFriendship(Lcn/leancloud/LCUser;Lcn/leancloud/LCFriendship;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1
.end method

.method public updateFriendship(Lcn/leancloud/LCUser;Lcn/leancloud/LCFriendship;)Lio/reactivex/Observable;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcn/leancloud/LCUser;",
            "Lcn/leancloud/LCFriendship;",
            ")",
            "Lio/reactivex/Observable<",
            "Lcn/leancloud/LCFriendship;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x0

    .line 1448
    invoke-direct {p0, v0}, Lcn/leancloud/LCUser;->checkUserAuthentication(Lcn/leancloud/callback/LCCallback;)Z

    move-result v0

    if-nez v0, :cond_1b

    .line 1449
    sget-object p1, Lcn/leancloud/LCUser;->logger:Lcn/leancloud/LCLogger;

    const-string p2, "current user isn\'t authenticated."

    invoke-virtual {p1, p2}, Lcn/leancloud/LCLogger;->d(Ljava/lang/String;)V

    const/16 p1, 0xce

    const-string p2, "No valid session token, make sure signUp or login has been called."

    .line 1450
    invoke-static {p1, p2}, Lcn/leancloud/utils/ErrorUtils;->propagateException(ILjava/lang/String;)Lcn/leancloud/LCException;

    move-result-object p1

    invoke-static {p1}, Lio/reactivex/Observable;->error(Ljava/lang/Throwable;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1

    :cond_1b
    const/16 v0, 0x2458

    if-eqz p2, :cond_83

    .line 1453
    invoke-virtual {p2}, Lcn/leancloud/LCFriendship;->getObjectId()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2a

    goto :goto_83

    .line 1457
    :cond_2a
    invoke-virtual {p2}, Lcn/leancloud/LCFriendship;->getFollowee()Lcn/leancloud/LCUser;

    move-result-object v1

    if-eqz v1, :cond_78

    invoke-virtual {p2}, Lcn/leancloud/LCFriendship;->getFollowee()Lcn/leancloud/LCUser;

    move-result-object v1

    invoke-virtual {v1}, Lcn/leancloud/LCUser;->getObjectId()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_3f

    goto :goto_78

    .line 1461
    :cond_3f
    invoke-virtual {p2}, Lcn/leancloud/LCFriendship;->generateChangedParam()Lcn/leancloud/json/JSONObject;

    move-result-object v0

    if-eqz v0, :cond_6c

    .line 1462
    invoke-virtual {v0}, Lcn/leancloud/json/JSONObject;->size()I

    move-result v1

    const/4 v2, 0x1

    if-ge v1, v2, :cond_4d

    goto :goto_6c

    .line 1466
    :cond_4d
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    const-string v2, "friendship"

    .line 1467
    invoke-virtual {v1, v2, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1468
    invoke-static {}, Lcn/leancloud/core/PaasClient;->getStorageClient()Lcn/leancloud/core/StorageClient;

    move-result-object v0

    .line 1469
    invoke-virtual {p0}, Lcn/leancloud/LCUser;->getObjectId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p2}, Lcn/leancloud/LCFriendship;->getFollowee()Lcn/leancloud/LCUser;

    move-result-object p2

    invoke-virtual {p2}, Lcn/leancloud/LCUser;->getObjectId()Ljava/lang/String;

    move-result-object p2

    .line 1468
    invoke-virtual {v0, p1, v2, p2, v1}, Lcn/leancloud/core/StorageClient;->updateFriendship(Lcn/leancloud/LCUser;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1

    .line 1463
    :cond_6c
    :goto_6c
    sget-object p1, Lcn/leancloud/LCUser;->logger:Lcn/leancloud/LCLogger;

    const-string v0, "nothing is changed within friendship."

    invoke-virtual {p1, v0}, Lcn/leancloud/LCLogger;->d(Ljava/lang/String;)V

    .line 1464
    invoke-static {p2}, Lio/reactivex/Observable;->just(Ljava/lang/Object;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1

    :cond_78
    :goto_78
    const-string p1, "friendship request(followee) is invalid."

    .line 1458
    invoke-static {v0, p1}, Lcn/leancloud/utils/ErrorUtils;->propagateException(ILjava/lang/String;)Lcn/leancloud/LCException;

    move-result-object p1

    invoke-static {p1}, Lio/reactivex/Observable;->error(Ljava/lang/Throwable;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1

    :cond_83
    :goto_83
    const-string p1, "friendship request(objectId) is invalid."

    .line 1454
    invoke-static {v0, p1}, Lcn/leancloud/utils/ErrorUtils;->propagateException(ILjava/lang/String;)Lcn/leancloud/LCException;

    move-result-object p1

    invoke-static {p1}, Lio/reactivex/Observable;->error(Ljava/lang/Throwable;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1
.end method

.method public updatePasswordInBackground(Ljava/lang/String;Ljava/lang/String;)Lio/reactivex/Observable;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Lio/reactivex/Observable<",
            "Lcn/leancloud/types/LCNull;",
            ">;"
        }
    .end annotation

    .line 1068
    invoke-static {}, Lcn/leancloud/core/PaasClient;->getStorageClient()Lcn/leancloud/core/StorageClient;

    move-result-object v0

    invoke-virtual {v0, p0, p1, p2}, Lcn/leancloud/core/StorageClient;->updatePassword(Lcn/leancloud/LCUser;Ljava/lang/String;Ljava/lang/String;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1
.end method

###### Class cn.leancloud.LCUser.AnonymousClass1 (cn.leancloud.LCUser$1)
.class Lcn/leancloud/LCUser$1;
.super Ljava/lang/Object;
.source "LCUser.java"

# interfaces
.implements Lio/reactivex/functions/Function;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/leancloud/LCUser;->signUpInBackground()Lio/reactivex/Observable;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lio/reactivex/functions/Function<",
        "Lcn/leancloud/LCUser;",
        "Lcn/leancloud/LCUser;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcn/leancloud/LCUser;


# direct methods
.method constructor <init>(Lcn/leancloud/LCUser;)V
    .registers 2

    .line 248
    iput-object p1, p0, Lcn/leancloud/LCUser$1;->this$0:Lcn/leancloud/LCUser;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public apply(Lcn/leancloud/LCUser;)Lcn/leancloud/LCUser;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 251
    iget-object v0, p0, Lcn/leancloud/LCUser$1;->this$0:Lcn/leancloud/LCUser;

    const/4 v1, 0x1

    invoke-virtual {v0, p1, v1}, Lcn/leancloud/LCUser;->mergeRawData(Lcn/leancloud/LCObject;Z)V

    .line 252
    iget-object p1, p0, Lcn/leancloud/LCUser$1;->this$0:Lcn/leancloud/LCUser;

    invoke-virtual {p1}, Lcn/leancloud/LCUser;->onSaveSuccess()V

    .line 253
    iget-object p1, p0, Lcn/leancloud/LCUser$1;->this$0:Lcn/leancloud/LCUser;

    return-object p1
.end method

.method public bridge synthetic apply(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 248
    check-cast p1, Lcn/leancloud/LCUser;

    invoke-virtual {p0, p1}, Lcn/leancloud/LCUser$1;->apply(Lcn/leancloud/LCUser;)Lcn/leancloud/LCUser;

    move-result-object p1

    return-object p1
.end method

###### Class cn.leancloud.LCUser.AnonymousClass2 (cn.leancloud.LCUser$2)
.class final Lcn/leancloud/LCUser$2;
.super Ljava/lang/Object;
.source "LCUser.java"

# interfaces
.implements Lio/reactivex/functions/Function;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/leancloud/LCUser;->loginWithAuthData(Ljava/lang/Class;Ljava/util/Map;Ljava/lang/String;)Lio/reactivex/Observable;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lio/reactivex/functions/Function<",
        "Lcn/leancloud/LCUser;",
        "TT;>;"
    }
.end annotation


# instance fields
.field final synthetic val$clazz:Ljava/lang/Class;


# direct methods
.method constructor <init>(Ljava/lang/Class;)V
    .registers 2

    .line 514
    iput-object p1, p0, Lcn/leancloud/LCUser$2;->val$clazz:Ljava/lang/Class;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public apply(Lcn/leancloud/LCUser;)Lcn/leancloud/LCUser;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcn/leancloud/LCUser;",
            ")TT;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 517
    iget-object v0, p0, Lcn/leancloud/LCUser$2;->val$clazz:Ljava/lang/Class;

    invoke-static {p1, v0}, Lcn/leancloud/Transformer;->transform(Lcn/leancloud/LCObject;Ljava/lang/Class;)Lcn/leancloud/LCObject;

    move-result-object p1

    check-cast p1, Lcn/leancloud/LCUser;

    const/4 v0, 0x1

    .line 518
    invoke-static {p1, v0}, Lcn/leancloud/LCUser;->changeCurrentUser(Lcn/leancloud/LCUser;Z)V

    return-object p1
.end method

.method public bridge synthetic apply(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 514
    check-cast p1, Lcn/leancloud/LCUser;

    invoke-virtual {p0, p1}, Lcn/leancloud/LCUser$2;->apply(Lcn/leancloud/LCUser;)Lcn/leancloud/LCUser;

    move-result-object p1

    return-object p1
.end method

###### Class cn.leancloud.LCUser.AnonymousClass3 (cn.leancloud.LCUser$3)
.class Lcn/leancloud/LCUser$3;
.super Ljava/lang/Object;
.source "LCUser.java"

# interfaces
.implements Lio/reactivex/functions/Function;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/leancloud/LCUser;->loginWithAuthData(Ljava/util/Map;Ljava/lang/String;Z)Lio/reactivex/Observable;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lio/reactivex/functions/Function<",
        "Lcn/leancloud/LCUser;",
        "Lcn/leancloud/LCUser;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcn/leancloud/LCUser;


# direct methods
.method constructor <init>(Lcn/leancloud/LCUser;)V
    .registers 2

    .line 576
    iput-object p1, p0, Lcn/leancloud/LCUser$3;->this$0:Lcn/leancloud/LCUser;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public apply(Lcn/leancloud/LCUser;)Lcn/leancloud/LCUser;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 579
    iget-object v0, p0, Lcn/leancloud/LCUser$3;->this$0:Lcn/leancloud/LCUser;

    invoke-virtual {v0, p1}, Lcn/leancloud/LCUser;->resetByRawData(Lcn/leancloud/LCObject;)V

    .line 580
    iget-object p1, p0, Lcn/leancloud/LCUser$3;->this$0:Lcn/leancloud/LCUser;

    const/4 v0, 0x1

    invoke-static {p1, v0}, Lcn/leancloud/LCUser;->changeCurrentUser(Lcn/leancloud/LCUser;Z)V

    .line 581
    iget-object p1, p0, Lcn/leancloud/LCUser$3;->this$0:Lcn/leancloud/LCUser;

    return-object p1
.end method

.method public bridge synthetic apply(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 576
    check-cast p1, Lcn/leancloud/LCUser;

    invoke-virtual {p0, p1}, Lcn/leancloud/LCUser$3;->apply(Lcn/leancloud/LCUser;)Lcn/leancloud/LCUser;

    move-result-object p1

    return-object p1
.end method

###### Class cn.leancloud.LCUser.AnonymousClass4 (cn.leancloud.LCUser$4)
.class Lcn/leancloud/LCUser$4;
.super Ljava/lang/Object;
.source "LCUser.java"

# interfaces
.implements Lio/reactivex/functions/Function;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/leancloud/LCUser;->dissociateWithAuthData(Ljava/lang/String;)Lio/reactivex/Observable;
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
        "Lcn/leancloud/LCUser;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcn/leancloud/LCUser;

.field final synthetic val$platform:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcn/leancloud/LCUser;Ljava/lang/String;)V
    .registers 3

    .line 683
    iput-object p1, p0, Lcn/leancloud/LCUser$4;->this$0:Lcn/leancloud/LCUser;

    iput-object p2, p0, Lcn/leancloud/LCUser$4;->val$platform:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public apply(Lcn/leancloud/LCObject;)Lcn/leancloud/LCUser;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 685
    iget-object p1, p0, Lcn/leancloud/LCUser$4;->this$0:Lcn/leancloud/LCUser;

    const-string v0, "authData"

    invoke-virtual {p1, v0}, Lcn/leancloud/LCUser;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Map;

    if-eqz p1, :cond_11

    .line 687
    iget-object v0, p0, Lcn/leancloud/LCUser$4;->val$platform:Ljava/lang/String;

    invoke-interface {p1, v0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 689
    :cond_11
    iget-object p1, p0, Lcn/leancloud/LCUser$4;->this$0:Lcn/leancloud/LCUser;

    return-object p1
.end method

.method public bridge synthetic apply(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 683
    check-cast p1, Lcn/leancloud/LCObject;

    invoke-virtual {p0, p1}, Lcn/leancloud/LCUser$4;->apply(Lcn/leancloud/LCObject;)Lcn/leancloud/LCUser;

    move-result-object p1

    return-object p1
.end method

###### Class cn.leancloud.LCUser.AnonymousClass5 (cn.leancloud.LCUser$5)
.class final Lcn/leancloud/LCUser$5;
.super Ljava/lang/Object;
.source "LCUser.java"

# interfaces
.implements Lio/reactivex/functions/Function;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/leancloud/LCUser;->becomeWithSessionTokenInBackground(Ljava/lang/String;ZLjava/lang/Class;)Lio/reactivex/Observable;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lio/reactivex/functions/Function<",
        "TT;TT;>;"
    }
.end annotation


# instance fields
.field final synthetic val$saveToCurrentUser:Z


# direct methods
.method constructor <init>(Z)V
    .registers 2

    .line 836
    iput-boolean p1, p0, Lcn/leancloud/LCUser$5;->val$saveToCurrentUser:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public apply(Lcn/leancloud/LCUser;)Lcn/leancloud/LCUser;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)TT;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 839
    iget-boolean v0, p0, Lcn/leancloud/LCUser$5;->val$saveToCurrentUser:Z

    if-eqz v0, :cond_8

    const/4 v0, 0x1

    .line 840
    invoke-static {p1, v0}, Lcn/leancloud/LCUser;->changeCurrentUser(Lcn/leancloud/LCUser;Z)V

    :cond_8
    return-object p1
.end method

.method public bridge synthetic apply(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 836
    check-cast p1, Lcn/leancloud/LCUser;

    invoke-virtual {p0, p1}, Lcn/leancloud/LCUser$5;->apply(Lcn/leancloud/LCUser;)Lcn/leancloud/LCUser;

    move-result-object p1

    return-object p1
.end method

###### Class cn.leancloud.LCUser.AnonymousClass6 (cn.leancloud.LCUser$6)
.class Lcn/leancloud/LCUser$6;
.super Ljava/lang/Object;
.source "LCUser.java"

# interfaces
.implements Lio/reactivex/Observer;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/leancloud/LCUser;->getFollowersAndFolloweesInBackground(Lcn/leancloud/LCUser;Lcn/leancloud/callback/FollowersAndFolloweesCallback;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lio/reactivex/Observer<",
        "Lcn/leancloud/json/JSONObject;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcn/leancloud/LCUser;

.field final synthetic val$callback:Lcn/leancloud/callback/FollowersAndFolloweesCallback;


# direct methods
.method constructor <init>(Lcn/leancloud/LCUser;Lcn/leancloud/callback/FollowersAndFolloweesCallback;)V
    .registers 3

    .line 1710
    iput-object p1, p0, Lcn/leancloud/LCUser$6;->this$0:Lcn/leancloud/LCUser;

    iput-object p2, p0, Lcn/leancloud/LCUser$6;->val$callback:Lcn/leancloud/callback/FollowersAndFolloweesCallback;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onComplete()V
    .registers 1

    return-void
.end method

.method public onError(Ljava/lang/Throwable;)V
    .registers 4

    .line 1728
    iget-object v0, p0, Lcn/leancloud/LCUser$6;->val$callback:Lcn/leancloud/callback/FollowersAndFolloweesCallback;

    new-instance v1, Lcn/leancloud/LCException;

    invoke-direct {v1, p1}, Lcn/leancloud/LCException;-><init>(Ljava/lang/Throwable;)V

    const/4 p1, 0x0

    invoke-virtual {v0, p1, v1}, Lcn/leancloud/callback/FollowersAndFolloweesCallback;->done(Ljava/util/Map;Lcn/leancloud/LCException;)V

    return-void
.end method

.method public onNext(Lcn/leancloud/json/JSONObject;)V
    .registers 4

    const/4 v0, 0x0

    if-nez p1, :cond_9

    .line 1719
    iget-object p1, p0, Lcn/leancloud/LCUser$6;->val$callback:Lcn/leancloud/callback/FollowersAndFolloweesCallback;

    invoke-virtual {p1, v0, v0}, Lcn/leancloud/callback/FollowersAndFolloweesCallback;->done(Ljava/util/Map;Lcn/leancloud/LCException;)V

    goto :goto_14

    .line 1721
    :cond_9
    iget-object v1, p0, Lcn/leancloud/LCUser$6;->this$0:Lcn/leancloud/LCUser;

    invoke-static {v1, p1}, Lcn/leancloud/LCUser;->access$000(Lcn/leancloud/LCUser;Lcn/leancloud/json/JSONObject;)Ljava/util/Map;

    move-result-object p1

    .line 1722
    iget-object v1, p0, Lcn/leancloud/LCUser$6;->val$callback:Lcn/leancloud/callback/FollowersAndFolloweesCallback;

    invoke-virtual {v1, p1, v0}, Lcn/leancloud/callback/FollowersAndFolloweesCallback;->done(Ljava/util/Map;Lcn/leancloud/LCException;)V

    :goto_14
    return-void
.end method

.method public bridge synthetic onNext(Ljava/lang/Object;)V
    .registers 2

    .line 1710
    check-cast p1, Lcn/leancloud/json/JSONObject;

    invoke-virtual {p0, p1}, Lcn/leancloud/LCUser$6;->onNext(Lcn/leancloud/json/JSONObject;)V

    return-void
.end method

.method public onSubscribe(Lio/reactivex/disposables/Disposable;)V
    .registers 2

    return-void
.end method

###### Class cn.leancloud.LCUser.SNS_PLATFORM (cn.leancloud.LCUser$SNS_PLATFORM)
.class public final enum Lcn/leancloud/LCUser$SNS_PLATFORM;
.super Ljava/lang/Enum;
.source "LCUser.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcn/leancloud/LCUser;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "SNS_PLATFORM"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcn/leancloud/LCUser$SNS_PLATFORM;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcn/leancloud/LCUser$SNS_PLATFORM;

.field public static final enum FACEBOOK:Lcn/leancloud/LCUser$SNS_PLATFORM;

.field public static final enum QQ:Lcn/leancloud/LCUser$SNS_PLATFORM;

.field public static final enum TWITTER:Lcn/leancloud/LCUser$SNS_PLATFORM;

.field public static final enum WECHAT:Lcn/leancloud/LCUser$SNS_PLATFORM;

.field public static final enum WEIBO:Lcn/leancloud/LCUser$SNS_PLATFORM;


# instance fields
.field private name:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 12

    .line 59
    new-instance v0, Lcn/leancloud/LCUser$SNS_PLATFORM;

    const-string v1, "facebook"

    const-string v2, "FACEBOOK"

    const/4 v3, 0x0

    invoke-direct {v0, v2, v3, v1}, Lcn/leancloud/LCUser$SNS_PLATFORM;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcn/leancloud/LCUser$SNS_PLATFORM;->FACEBOOK:Lcn/leancloud/LCUser$SNS_PLATFORM;

    new-instance v1, Lcn/leancloud/LCUser$SNS_PLATFORM;

    const-string/jumbo v2, "twitter"

    const-string v4, "TWITTER"

    const/4 v5, 0x1

    invoke-direct {v1, v4, v5, v2}, Lcn/leancloud/LCUser$SNS_PLATFORM;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v1, Lcn/leancloud/LCUser$SNS_PLATFORM;->TWITTER:Lcn/leancloud/LCUser$SNS_PLATFORM;

    new-instance v2, Lcn/leancloud/LCUser$SNS_PLATFORM;

    const-string v4, "qq"

    const-string v6, "QQ"

    const/4 v7, 0x2

    invoke-direct {v2, v6, v7, v4}, Lcn/leancloud/LCUser$SNS_PLATFORM;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v2, Lcn/leancloud/LCUser$SNS_PLATFORM;->QQ:Lcn/leancloud/LCUser$SNS_PLATFORM;

    new-instance v4, Lcn/leancloud/LCUser$SNS_PLATFORM;

    const-string/jumbo v6, "weibo"

    const-string v8, "WEIBO"

    const/4 v9, 0x3

    invoke-direct {v4, v8, v9, v6}, Lcn/leancloud/LCUser$SNS_PLATFORM;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v4, Lcn/leancloud/LCUser$SNS_PLATFORM;->WEIBO:Lcn/leancloud/LCUser$SNS_PLATFORM;

    new-instance v6, Lcn/leancloud/LCUser$SNS_PLATFORM;

    const-string/jumbo v8, "weixin"

    const-string v10, "WECHAT"

    const/4 v11, 0x4

    invoke-direct {v6, v10, v11, v8}, Lcn/leancloud/LCUser$SNS_PLATFORM;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v6, Lcn/leancloud/LCUser$SNS_PLATFORM;->WECHAT:Lcn/leancloud/LCUser$SNS_PLATFORM;

    const/4 v8, 0x5

    new-array v8, v8, [Lcn/leancloud/LCUser$SNS_PLATFORM;

    aput-object v0, v8, v3

    aput-object v1, v8, v5

    aput-object v2, v8, v7

    aput-object v4, v8, v9

    aput-object v6, v8, v11

    .line 58
    sput-object v8, Lcn/leancloud/LCUser$SNS_PLATFORM;->$VALUES:[Lcn/leancloud/LCUser$SNS_PLATFORM;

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

    .line 60
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 61
    iput-object p3, p0, Lcn/leancloud/LCUser$SNS_PLATFORM;->name:Ljava/lang/String;

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcn/leancloud/LCUser$SNS_PLATFORM;
    .registers 2

    .line 58
    const-class v0, Lcn/leancloud/LCUser$SNS_PLATFORM;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcn/leancloud/LCUser$SNS_PLATFORM;

    return-object p0
.end method

.method public static values()[Lcn/leancloud/LCUser$SNS_PLATFORM;
    .registers 1

    .line 58
    sget-object v0, Lcn/leancloud/LCUser$SNS_PLATFORM;->$VALUES:[Lcn/leancloud/LCUser$SNS_PLATFORM;

    invoke-virtual {v0}, [Lcn/leancloud/LCUser$SNS_PLATFORM;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcn/leancloud/LCUser$SNS_PLATFORM;

    return-object v0
.end method


# virtual methods
.method public getName()Ljava/lang/String;
    .registers 2

    .line 65
    iget-object v0, p0, Lcn/leancloud/LCUser$SNS_PLATFORM;->name:Ljava/lang/String;

    return-object v0
.end method
