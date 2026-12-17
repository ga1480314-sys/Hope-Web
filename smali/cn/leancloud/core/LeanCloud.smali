###### Class cn.leancloud.core.LeanCloud (cn.leancloud.core.LeanCloud)
.class public Lcn/leancloud/core/LeanCloud;
.super Ljava/lang/Object;
.source "LeanCloud.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcn/leancloud/core/LeanCloud$REGION;
    }
.end annotation


# static fields
.field private static applicationId:Ljava/lang/String;

.field private static applicationKey:Ljava/lang/String;

.field private static defaultRegion:Lcn/leancloud/core/LeanCloud$REGION;

.field private static enableCircularReferenceDetect:Z

.field private static hookKey:Ljava/lang/String;

.field private static volatile logLevel:Lcn/leancloud/LCLogger$Level;

.field static printAllHeaders:Z


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 178
    sget-object v0, Lcn/leancloud/core/LeanCloud$REGION;->NorthChina:Lcn/leancloud/core/LeanCloud$REGION;

    sput-object v0, Lcn/leancloud/core/LeanCloud;->defaultRegion:Lcn/leancloud/core/LeanCloud$REGION;

    const-string v0, ""

    .line 179
    sput-object v0, Lcn/leancloud/core/LeanCloud;->applicationId:Ljava/lang/String;

    .line 180
    sput-object v0, Lcn/leancloud/core/LeanCloud;->applicationKey:Ljava/lang/String;

    .line 181
    sput-object v0, Lcn/leancloud/core/LeanCloud;->hookKey:Ljava/lang/String;

    .line 182
    sget-object v0, Lcn/leancloud/LCLogger$Level;->INFO:Lcn/leancloud/LCLogger$Level;

    sput-object v0, Lcn/leancloud/core/LeanCloud;->logLevel:Lcn/leancloud/LCLogger$Level;

    const/4 v0, 0x0

    .line 183
    sput-boolean v0, Lcn/leancloud/core/LeanCloud;->printAllHeaders:Z

    .line 184
    sput-boolean v0, Lcn/leancloud/core/LeanCloud;->enableCircularReferenceDetect:Z

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static clearServerURLs()V
    .registers 1

    .line 109
    invoke-static {}, Lcn/leancloud/core/AppRouter;->getInstance()Lcn/leancloud/core/AppRouter;

    move-result-object v0

    .line 110
    invoke-virtual {v0}, Lcn/leancloud/core/AppRouter;->clearEndpoints()V

    return-void
.end method

.method public static enablePrintAllHeaders4Debug(Z)V
    .registers 2

    .line 29
    sput-boolean p0, Lcn/leancloud/core/LeanCloud;->printAllHeaders:Z

    if-eqz p0, :cond_12

    .line 31
    sget-object p0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v0, "======= WARNING: you are going to dump all details for a REST request, it is very risky for security!!! please ONLY USE IN absolutely trusted environment!!!"

    invoke-virtual {p0, v0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 34
    sget-object p0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v0, "( \u2022\u0300\u1d17\u2022\u0301 )\u0648( \u2022\u0300\u1d17\u2022\u0301 )\u0648( \u2022\u0300\u1d17\u2022\u0301 )\u0648( \u2022\u0300\u1d17\u2022\u0301 )\u0648( \u2022\u0300\u1d17\u2022\u0301 )\u0648( \u2022\u0300\u1d17\u2022\u0301 )\u0648( \u2022\u0300\u1d17\u2022\u0301 )\u0648( \u2022\u0300\u1d17\u2022\u0301 )\u0648( \u2022\u0300\u1d17\u2022\u0301 )\u0648( \u2022\u0300\u1d17\u2022\u0301 )\u0648"

    invoke-virtual {p0, v0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    :cond_12
    return-void
.end method

.method public static getApplicationId()Ljava/lang/String;
    .registers 1

    .line 159
    sget-object v0, Lcn/leancloud/core/LeanCloud;->applicationId:Ljava/lang/String;

    return-object v0
.end method

.method public static getApplicationKey()Ljava/lang/String;
    .registers 1

    .line 169
    sget-object v0, Lcn/leancloud/core/LeanCloud;->applicationKey:Ljava/lang/String;

    return-object v0
.end method

.method public static getHookKey()Ljava/lang/String;
    .registers 1

    .line 173
    sget-object v0, Lcn/leancloud/core/LeanCloud;->hookKey:Ljava/lang/String;

    return-object v0
.end method

.method public static getLogLevel()Lcn/leancloud/LCLogger$Level;
    .registers 1

    .line 41
    sget-object v0, Lcn/leancloud/core/LeanCloud;->logLevel:Lcn/leancloud/LCLogger$Level;

    return-object v0
.end method

.method public static getNetworkTimeout()I
    .registers 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 138
    invoke-static {}, Lcn/leancloud/core/AppConfiguration;->getNetworkTimeout()I

    move-result v0

    return v0
.end method

.method public static getRegion()Lcn/leancloud/core/LeanCloud$REGION;
    .registers 1

    .line 25
    sget-object v0, Lcn/leancloud/core/LeanCloud;->defaultRegion:Lcn/leancloud/core/LeanCloud$REGION;

    return-object v0
.end method

.method public static getServerDateInBackground()Lio/reactivex/Observable;
    .registers 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lio/reactivex/Observable<",
            "Lcn/leancloud/types/LCDate;",
            ">;"
        }
    .end annotation

    .line 79
    invoke-static {}, Lcn/leancloud/core/PaasClient;->getStorageClient()Lcn/leancloud/core/StorageClient;

    move-result-object v0

    invoke-virtual {v0}, Lcn/leancloud/core/StorageClient;->getServerTime()Lio/reactivex/Observable;

    move-result-object v0

    return-object v0
.end method

.method public static getSimplifiedAppId()Ljava/lang/String;
    .registers 3

    .line 162
    sget-object v0, Lcn/leancloud/core/LeanCloud;->applicationId:Ljava/lang/String;

    invoke-static {v0}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_b

    const-string v0, ""

    return-object v0

    .line 165
    :cond_b
    sget-object v0, Lcn/leancloud/core/LeanCloud;->applicationId:Ljava/lang/String;

    const/4 v1, 0x0

    const/16 v2, 0x8

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static initialize(Ljava/lang/String;Ljava/lang/String;)V
    .registers 3

    .line 56
    const-class v0, Lcn/leancloud/LCStatus;

    invoke-static {v0}, Lcn/leancloud/LCObject;->registerSubclass(Ljava/lang/Class;)V

    .line 57
    const-class v0, Lcn/leancloud/LCUser;

    invoke-static {v0}, Lcn/leancloud/LCObject;->registerSubclass(Ljava/lang/Class;)V

    .line 58
    const-class v0, Lcn/leancloud/LCFile;

    invoke-static {v0}, Lcn/leancloud/LCObject;->registerSubclass(Ljava/lang/Class;)V

    .line 59
    const-class v0, Lcn/leancloud/LCInstallation;

    invoke-static {v0}, Lcn/leancloud/LCObject;->registerSubclass(Ljava/lang/Class;)V

    .line 60
    const-class v0, Lcn/leancloud/LCFriendshipRequest;

    invoke-static {v0}, Lcn/leancloud/LCObject;->registerSubclass(Ljava/lang/Class;)V

    .line 61
    const-class v0, Lcn/leancloud/LCFriendship;

    invoke-static {v0}, Lcn/leancloud/LCObject;->registerSubclass(Ljava/lang/Class;)V

    .line 63
    sput-object p0, Lcn/leancloud/core/LeanCloud;->applicationId:Ljava/lang/String;

    .line 64
    sput-object p1, Lcn/leancloud/core/LeanCloud;->applicationKey:Ljava/lang/String;

    .line 65
    invoke-static {}, Lcn/leancloud/core/PaasClient;->initializeGlobalClient()V

    return-void
.end method

.method public static initialize(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 3

    .line 69
    invoke-static {p2}, Lcn/leancloud/core/LeanCloud;->setServerURLs(Ljava/lang/String;)V

    .line 70
    invoke-static {p0, p1}, Lcn/leancloud/core/LeanCloud;->initialize(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static isDebugEnable()Z
    .registers 2

    .line 44
    sget-object v0, Lcn/leancloud/core/LeanCloud;->logLevel:Lcn/leancloud/LCLogger$Level;

    invoke-virtual {v0}, Lcn/leancloud/LCLogger$Level;->intLevel()I

    move-result v0

    sget-object v1, Lcn/leancloud/LCLogger$Level;->DEBUG:Lcn/leancloud/LCLogger$Level;

    invoke-virtual {v1}, Lcn/leancloud/LCLogger$Level;->intLevel()I

    move-result v1

    if-lt v0, v1, :cond_10

    const/4 v0, 0x1

    goto :goto_11

    :cond_10
    const/4 v0, 0x0

    :goto_11
    return v0
.end method

.method public static isEnableCircularReferenceDetect()Z
    .registers 1

    .line 52
    sget-boolean v0, Lcn/leancloud/core/LeanCloud;->enableCircularReferenceDetect:Z

    return v0
.end method

.method public static isLastModifyEnabled()Z
    .registers 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 128
    invoke-static {}, Lcn/leancloud/core/AppConfiguration;->isLastModifyEnabled()Z

    move-result v0

    return v0
.end method

.method static setAlwaysFetchWhenSave(Z)V
    .registers 1

    return-void
.end method

.method public static setAutoMergeOperationDataWhenSave(Z)V
    .registers 1

    .line 147
    invoke-static {p0}, Lcn/leancloud/core/AppConfiguration;->setAutoMergeOperationDataWhenSave(Z)V

    return-void
.end method

.method public static setCircularReferenceDetectEnable(Z)V
    .registers 1

    .line 48
    sput-boolean p0, Lcn/leancloud/core/LeanCloud;->enableCircularReferenceDetect:Z

    return-void
.end method

.method public static setHookKey(Ljava/lang/String;)V
    .registers 1

    .line 176
    sput-object p0, Lcn/leancloud/core/LeanCloud;->hookKey:Ljava/lang/String;

    return-void
.end method

.method public static setLastModifyEnabled(Z)V
    .registers 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 123
    invoke-static {p0}, Lcn/leancloud/core/AppConfiguration;->setLastModifyEnabled(Z)V

    return-void
.end method

.method public static setLogLevel(Lcn/leancloud/LCLogger$Level;)V
    .registers 1

    .line 38
    sput-object p0, Lcn/leancloud/core/LeanCloud;->logLevel:Lcn/leancloud/LCLogger$Level;

    return-void
.end method

.method public static setMasterKey(Ljava/lang/String;)V
    .registers 1

    .line 88
    invoke-static {p0}, Lcn/leancloud/core/GeneralRequestSignature;->setMasterKey(Ljava/lang/String;)V

    return-void
.end method

.method public static setNetworkTimeout(I)V
    .registers 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 133
    invoke-static {p0}, Lcn/leancloud/core/AppConfiguration;->setNetworkTimeout(I)V

    return-void
.end method

.method public static setRegion(Lcn/leancloud/core/LeanCloud$REGION;)V
    .registers 1

    .line 21
    sput-object p0, Lcn/leancloud/core/LeanCloud;->defaultRegion:Lcn/leancloud/core/LeanCloud$REGION;

    return-void
.end method

.method public static setServer(Lcn/leancloud/core/LeanService;Ljava/lang/String;)V
    .registers 4

    .line 97
    invoke-static {p1}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 100
    :cond_7
    invoke-virtual {p1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    const-string v1, "http"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_22

    .line 102
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "https://"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 104
    :cond_22
    invoke-static {}, Lcn/leancloud/core/AppRouter;->getInstance()Lcn/leancloud/core/AppRouter;

    move-result-object v0

    .line 105
    invoke-virtual {v0, p0, p1}, Lcn/leancloud/core/AppRouter;->freezeEndpoint(Lcn/leancloud/core/LeanService;Ljava/lang/String;)V

    return-void
.end method

.method protected static setServerURLs(Ljava/lang/String;)V
    .registers 2

    .line 114
    sget-object v0, Lcn/leancloud/core/LeanService;->API:Lcn/leancloud/core/LeanService;

    invoke-static {v0, p0}, Lcn/leancloud/core/LeanCloud;->setServer(Lcn/leancloud/core/LeanService;Ljava/lang/String;)V

    .line 115
    sget-object v0, Lcn/leancloud/core/LeanService;->RTM:Lcn/leancloud/core/LeanService;

    invoke-static {v0, p0}, Lcn/leancloud/core/LeanCloud;->setServer(Lcn/leancloud/core/LeanService;Ljava/lang/String;)V

    .line 116
    sget-object v0, Lcn/leancloud/core/LeanService;->ENGINE:Lcn/leancloud/core/LeanService;

    invoke-static {v0, p0}, Lcn/leancloud/core/LeanCloud;->setServer(Lcn/leancloud/core/LeanService;Ljava/lang/String;)V

    .line 117
    sget-object v0, Lcn/leancloud/core/LeanService;->PUSH:Lcn/leancloud/core/LeanService;

    invoke-static {v0, p0}, Lcn/leancloud/core/LeanCloud;->setServer(Lcn/leancloud/core/LeanService;Ljava/lang/String;)V

    .line 118
    sget-object v0, Lcn/leancloud/core/LeanService;->STATS:Lcn/leancloud/core/LeanService;

    invoke-static {v0, p0}, Lcn/leancloud/core/LeanCloud;->setServer(Lcn/leancloud/core/LeanService;Ljava/lang/String;)V

    return-void
.end method

###### Class cn.leancloud.core.LeanCloud.REGION (cn.leancloud.core.LeanCloud$REGION)
.class public final enum Lcn/leancloud/core/LeanCloud$REGION;
.super Ljava/lang/Enum;
.source "LeanCloud.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcn/leancloud/core/LeanCloud;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "REGION"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcn/leancloud/core/LeanCloud$REGION;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcn/leancloud/core/LeanCloud$REGION;

.field public static final enum EastChina:Lcn/leancloud/core/LeanCloud$REGION;

.field public static final enum NorthAmerica:Lcn/leancloud/core/LeanCloud$REGION;

.field public static final enum NorthChina:Lcn/leancloud/core/LeanCloud$REGION;


# direct methods
.method static constructor <clinit>()V
    .registers 7

    .line 17
    new-instance v0, Lcn/leancloud/core/LeanCloud$REGION;

    const-string v1, "EastChina"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcn/leancloud/core/LeanCloud$REGION;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcn/leancloud/core/LeanCloud$REGION;->EastChina:Lcn/leancloud/core/LeanCloud$REGION;

    new-instance v1, Lcn/leancloud/core/LeanCloud$REGION;

    const-string v3, "NorthChina"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Lcn/leancloud/core/LeanCloud$REGION;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lcn/leancloud/core/LeanCloud$REGION;->NorthChina:Lcn/leancloud/core/LeanCloud$REGION;

    new-instance v3, Lcn/leancloud/core/LeanCloud$REGION;

    const-string v5, "NorthAmerica"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Lcn/leancloud/core/LeanCloud$REGION;-><init>(Ljava/lang/String;I)V

    sput-object v3, Lcn/leancloud/core/LeanCloud$REGION;->NorthAmerica:Lcn/leancloud/core/LeanCloud$REGION;

    const/4 v5, 0x3

    new-array v5, v5, [Lcn/leancloud/core/LeanCloud$REGION;

    aput-object v0, v5, v2

    aput-object v1, v5, v4

    aput-object v3, v5, v6

    .line 16
    sput-object v5, Lcn/leancloud/core/LeanCloud$REGION;->$VALUES:[Lcn/leancloud/core/LeanCloud$REGION;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 16
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcn/leancloud/core/LeanCloud$REGION;
    .registers 2

    .line 16
    const-class v0, Lcn/leancloud/core/LeanCloud$REGION;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcn/leancloud/core/LeanCloud$REGION;

    return-object p0
.end method

.method public static values()[Lcn/leancloud/core/LeanCloud$REGION;
    .registers 1

    .line 16
    sget-object v0, Lcn/leancloud/core/LeanCloud$REGION;->$VALUES:[Lcn/leancloud/core/LeanCloud$REGION;

    invoke-virtual {v0}, [Lcn/leancloud/core/LeanCloud$REGION;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcn/leancloud/core/LeanCloud$REGION;

    return-object v0
.end method
