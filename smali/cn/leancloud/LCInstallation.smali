###### Class cn.leancloud.LCInstallation (cn.leancloud.LCInstallation)
.class public final Lcn/leancloud/LCInstallation;
.super Lcn/leancloud/LCObject;
.source "LCInstallation.java"


# annotations
.annotation runtime Lcn/leancloud/annotation/LCClassName;
    value = "_Installation"
.end annotation


# static fields
.field private static final CHANNELSTAG:Ljava/lang/String; = "channel"

.field public static final CLASS_NAME:Ljava/lang/String; = "_Installation"

.field private static DEFAULT_DEVICETYPE:Ljava/lang/String; = null

.field private static final DEVICETYPETAG:Ljava/lang/String; = "deviceType"

.field static final INSTALLATION:Ljava/lang/String; = "installation"

.field private static final INSTALLATIONIDTAG:Ljava/lang/String; = "installationId"

.field private static final LOGGER:Lcn/leancloud/LCLogger;

.field public static final REGISTRATION_ID:Ljava/lang/String; = "registrationId"

.field private static final TIMEZONE:Ljava/lang/String; = "timeZone"

.field public static final VENDOR:Ljava/lang/String; = "vendor"

.field private static volatile currentInstallation:Lcn/leancloud/LCInstallation;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 19
    const-class v0, Lcn/leancloud/LCInstallation;

    invoke-static {v0}, Lcn/leancloud/utils/LogUtil;->getLogger(Ljava/lang/Class;)Lcn/leancloud/LCLogger;

    move-result-object v0

    sput-object v0, Lcn/leancloud/LCInstallation;->LOGGER:Lcn/leancloud/LCLogger;

    const-string v0, "android"

    .line 27
    sput-object v0, Lcn/leancloud/LCInstallation;->DEFAULT_DEVICETYPE:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .registers 2

    const-string v0, "_Installation"

    .line 31
    invoke-direct {p0, v0}, Lcn/leancloud/LCObject;-><init>(Ljava/lang/String;)V

    const/4 v0, 0x1

    .line 32
    iput-boolean v0, p0, Lcn/leancloud/LCInstallation;->totallyOverwrite:Z

    .line 33
    invoke-direct {p0}, Lcn/leancloud/LCInstallation;->initialize()V

    const-string v0, "installations"

    .line 34
    iput-object v0, p0, Lcn/leancloud/LCInstallation;->endpointClassName:Ljava/lang/String;

    return-void
.end method

.method protected constructor <init>(Lcn/leancloud/LCObject;)V
    .registers 3

    .line 37
    invoke-direct {p0}, Lcn/leancloud/LCObject;-><init>()V

    .line 38
    invoke-virtual {p1}, Lcn/leancloud/LCObject;->getObjectId()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcn/leancloud/LCInstallation;->objectId:Ljava/lang/String;

    .line 39
    invoke-virtual {p1}, Lcn/leancloud/LCObject;->getACL()Lcn/leancloud/LCACL;

    move-result-object v0

    iput-object v0, p0, Lcn/leancloud/LCInstallation;->acl:Lcn/leancloud/LCACL;

    .line 40
    invoke-virtual {p1}, Lcn/leancloud/LCObject;->getServerData()Ljava/util/concurrent/ConcurrentMap;

    move-result-object p1

    iput-object p1, p0, Lcn/leancloud/LCInstallation;->serverData:Ljava/util/concurrent/ConcurrentMap;

    const/4 p1, 0x1

    .line 41
    iput-boolean p1, p0, Lcn/leancloud/LCInstallation;->totallyOverwrite:Z

    const-string p1, "installations"

    .line 42
    iput-object p1, p0, Lcn/leancloud/LCInstallation;->endpointClassName:Ljava/lang/String;

    return-void
.end method

.method public static changeDeviceType(Ljava/lang/String;)V
    .registers 1

    .line 124
    sput-object p0, Lcn/leancloud/LCInstallation;->DEFAULT_DEVICETYPE:Ljava/lang/String;

    return-void
.end method

.method protected static createInstanceFromLocal(Ljava/lang/String;)Lcn/leancloud/LCInstallation;
    .registers 7

    .line 65
    invoke-static {}, Lcn/leancloud/LCInstallation;->getCacheFile()Ljava/io/File;

    move-result-object p0

    .line 67
    invoke-static {}, Lcn/leancloud/LCInstallation;->genInstallationId()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    if-eqz p0, :cond_87

    .line 70
    sget-object v2, Lcn/leancloud/LCInstallation;->LOGGER:Lcn/leancloud/LCLogger;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "installation cache file path: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcn/leancloud/LCLogger;->d(Ljava/lang/String;)V

    .line 71
    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v3

    if-nez v3, :cond_45

    .line 72
    invoke-static {}, Lcn/leancloud/core/AppConfiguration;->getImportantFileDir()Ljava/lang/String;

    move-result-object v3

    .line 73
    new-instance v4, Ljava/io/File;

    const-string v5, "installation"

    invoke-direct {v4, v3, v5}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 74
    invoke-virtual {v4}, Ljava/io/File;->exists()Z

    move-result v3

    if-eqz v3, :cond_45

    .line 75
    invoke-virtual {v4, p0}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v3

    if-nez v3, :cond_45

    const-string v3, "failed to rename installation cache file."

    .line 77
    invoke-virtual {v2, v3}, Lcn/leancloud/LCLogger;->w(Ljava/lang/String;)V

    .line 82
    :cond_45
    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v3

    if-eqz v3, :cond_87

    .line 83
    invoke-static {}, Lcn/leancloud/cache/PersistenceUtil;->sharedInstance()Lcn/leancloud/cache/PersistenceUtil;

    move-result-object v3

    invoke-virtual {v3, p0}, Lcn/leancloud/cache/PersistenceUtil;->readContentFromFile(Ljava/io/File;)Ljava/lang/String;

    move-result-object v3

    .line 84
    invoke-static {v3}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_82

    const-string/jumbo v2, "{"

    .line 85
    invoke-virtual {v3, v2}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v2

    if-ltz v2, :cond_78

    .line 87
    :try_start_62
    invoke-static {v3}, Lcn/leancloud/LCObject;->parseLCObject(Ljava/lang/String;)Lcn/leancloud/LCObject;

    move-result-object v2

    check-cast v2, Lcn/leancloud/LCInstallation;

    sput-object v2, Lcn/leancloud/LCInstallation;->currentInstallation:Lcn/leancloud/LCInstallation;

    .line 88
    sget-object v2, Lcn/leancloud/LCInstallation;->currentInstallation:Lcn/leancloud/LCInstallation;

    iput-boolean v1, v2, Lcn/leancloud/LCInstallation;->totallyOverwrite:Z
    :try_end_6e
    .catch Ljava/lang/Exception; {:try_start_62 .. :try_end_6e} :catch_6f

    goto :goto_87

    :catch_6f
    move-exception v2

    .line 90
    sget-object v3, Lcn/leancloud/LCInstallation;->LOGGER:Lcn/leancloud/LCLogger;

    const-string v4, "failed to parse local installation data."

    invoke-virtual {v3, v4, v2}, Lcn/leancloud/LCLogger;->w(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_87

    .line 93
    :cond_78
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v2

    sget v4, Lcn/leancloud/LCInstallation;->UUID_LEN:I

    if-ne v2, v4, :cond_87

    move-object v0, v3

    goto :goto_87

    :cond_82
    const-string v3, "installation cache file is empty, create new instance."

    .line 99
    invoke-virtual {v2, v3}, Lcn/leancloud/LCLogger;->d(Ljava/lang/String;)V

    .line 103
    :cond_87
    :goto_87
    sget-object v2, Lcn/leancloud/LCInstallation;->currentInstallation:Lcn/leancloud/LCInstallation;

    if-nez v2, :cond_da

    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v0, v2, v3

    .line 108
    invoke-static {}, Lcn/leancloud/LCInstallation;->timezone()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v2, v1

    const-string/jumbo v3, "{ \"_version\":\"5\",\"className\":\"_Installation\",\"serverData\":{\"@type\":\"java.util.concurrent.ConcurrentHashMap\",\"deviceType\":\"android\",\"installationId\":\"%s\",\"timeZone\":\"%s\"}}"

    .line 104
    invoke-static {v3, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    .line 109
    invoke-static {}, Lcn/leancloud/cache/PersistenceUtil;->sharedInstance()Lcn/leancloud/cache/PersistenceUtil;

    move-result-object v3

    invoke-virtual {v3, v2, p0}, Lcn/leancloud/cache/PersistenceUtil;->saveContentToFile(Ljava/lang/String;Ljava/io/File;)Z

    .line 110
    sget-object p0, Lcn/leancloud/LCInstallation;->LOGGER:Lcn/leancloud/LCLogger;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "create-ahead installation with json: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v3}, Lcn/leancloud/LCLogger;->d(Ljava/lang/String;)V

    .line 112
    :try_start_b9
    invoke-static {v2}, Lcn/leancloud/LCObject;->parseLCObject(Ljava/lang/String;)Lcn/leancloud/LCObject;

    move-result-object p0

    check-cast p0, Lcn/leancloud/LCInstallation;

    sput-object p0, Lcn/leancloud/LCInstallation;->currentInstallation:Lcn/leancloud/LCInstallation;

    .line 113
    sget-object p0, Lcn/leancloud/LCInstallation;->currentInstallation:Lcn/leancloud/LCInstallation;

    iput-boolean v1, p0, Lcn/leancloud/LCInstallation;->totallyOverwrite:Z
    :try_end_c5
    .catch Ljava/lang/Exception; {:try_start_b9 .. :try_end_c5} :catch_c6

    goto :goto_da

    :catch_c6
    move-exception p0

    .line 115
    sget-object v1, Lcn/leancloud/LCInstallation;->LOGGER:Lcn/leancloud/LCLogger;

    const-string v2, "failed to parse create-ahead installation string."

    invoke-virtual {v1, v2, p0}, Lcn/leancloud/LCLogger;->w(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 116
    new-instance p0, Lcn/leancloud/LCInstallation;

    invoke-direct {p0}, Lcn/leancloud/LCInstallation;-><init>()V

    sput-object p0, Lcn/leancloud/LCInstallation;->currentInstallation:Lcn/leancloud/LCInstallation;

    .line 117
    sget-object p0, Lcn/leancloud/LCInstallation;->currentInstallation:Lcn/leancloud/LCInstallation;

    invoke-virtual {p0, v0}, Lcn/leancloud/LCInstallation;->setInstallationId(Ljava/lang/String;)V

    .line 120
    :cond_da
    :goto_da
    sget-object p0, Lcn/leancloud/LCInstallation;->currentInstallation:Lcn/leancloud/LCInstallation;

    return-object p0
.end method

.method private static deviceType()Ljava/lang/String;
    .registers 1

    .line 128
    sget-object v0, Lcn/leancloud/LCInstallation;->DEFAULT_DEVICETYPE:Ljava/lang/String;

    return-object v0
.end method

.method private static genInstallationId()Ljava/lang/String;
    .registers 3

    .line 150
    invoke-static {}, Lcn/leancloud/core/AppConfiguration;->getApplicationPackageName()Ljava/lang/String;

    move-result-object v0

    .line 151
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v1

    .line 152
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcn/leancloud/codec/MDFive;->computeMD5(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static getCacheFile()Ljava/io/File;
    .registers 4

    .line 57
    invoke-static {}, Lcn/leancloud/core/AppConfiguration;->getImportantFileDir()Ljava/lang/String;

    move-result-object v0

    .line 58
    invoke-static {v0}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_c

    const/4 v0, 0x0

    return-object v0

    .line 61
    :cond_c
    new-instance v1, Ljava/io/File;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lcn/leancloud/core/LeanCloud;->getSimplifiedAppId()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "installation"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v0, v2}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    return-object v1
.end method

.method public static getCurrentInstallation()Lcn/leancloud/LCInstallation;
    .registers 2

    .line 46
    sget-object v0, Lcn/leancloud/LCInstallation;->currentInstallation:Lcn/leancloud/LCInstallation;

    if-nez v0, :cond_18

    .line 47
    const-class v0, Lcn/leancloud/LCInstallation;

    monitor-enter v0

    .line 48
    :try_start_7
    sget-object v1, Lcn/leancloud/LCInstallation;->currentInstallation:Lcn/leancloud/LCInstallation;

    if-nez v1, :cond_13

    const-string v1, "installation"

    .line 49
    invoke-static {v1}, Lcn/leancloud/LCInstallation;->createInstanceFromLocal(Ljava/lang/String;)Lcn/leancloud/LCInstallation;

    move-result-object v1

    sput-object v1, Lcn/leancloud/LCInstallation;->currentInstallation:Lcn/leancloud/LCInstallation;

    .line 51
    :cond_13
    monitor-exit v0

    goto :goto_18

    :catchall_15
    move-exception v1

    monitor-exit v0
    :try_end_17
    .catchall {:try_start_7 .. :try_end_17} :catchall_15

    throw v1

    .line 53
    :cond_18
    :goto_18
    sget-object v0, Lcn/leancloud/LCInstallation;->currentInstallation:Lcn/leancloud/LCInstallation;

    return-object v0
.end method

.method public static getQuery()Lcn/leancloud/LCQuery;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcn/leancloud/LCQuery<",
            "Lcn/leancloud/LCInstallation;",
            ">;"
        }
    .end annotation

    .line 160
    new-instance v0, Lcn/leancloud/LCQuery;

    const-string v1, "_Installation"

    invoke-direct {v0, v1}, Lcn/leancloud/LCQuery;-><init>(Ljava/lang/String;)V

    return-object v0
.end method

.method private initialize()V
    .registers 4

    .line 136
    sget-object v0, Lcn/leancloud/LCInstallation;->currentInstallation:Lcn/leancloud/LCInstallation;

    const-string v1, "installationId"

    if-eqz v0, :cond_10

    .line 137
    sget-object v0, Lcn/leancloud/LCInstallation;->currentInstallation:Lcn/leancloud/LCInstallation;

    invoke-virtual {v0}, Lcn/leancloud/LCInstallation;->getInstallationId()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v1, v0}, Lcn/leancloud/LCInstallation;->put(Ljava/lang/String;Ljava/lang/Object;)V

    goto :goto_1d

    .line 139
    :cond_10
    invoke-static {}, Lcn/leancloud/LCInstallation;->genInstallationId()Ljava/lang/String;

    move-result-object v0

    .line 140
    invoke-static {v0}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_1d

    .line 141
    invoke-virtual {p0, v1, v0}, Lcn/leancloud/LCInstallation;->put(Ljava/lang/String;Ljava/lang/Object;)V

    :cond_1d
    :goto_1d
    const-string v0, "deviceType"

    .line 144
    invoke-static {}, Lcn/leancloud/LCInstallation;->deviceType()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcn/leancloud/LCInstallation;->put(Ljava/lang/String;Ljava/lang/Object;)V

    const-string/jumbo v0, "timeZone"

    .line 145
    invoke-static {}, Lcn/leancloud/LCInstallation;->timezone()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcn/leancloud/LCInstallation;->put(Ljava/lang/String;Ljava/lang/Object;)V

    return-void
.end method

.method private static timezone()Ljava/lang/String;
    .registers 1

    .line 131
    invoke-static {}, Ljava/util/TimeZone;->getDefault()Ljava/util/TimeZone;

    move-result-object v0

    .line 132
    invoke-virtual {v0}, Ljava/util/TimeZone;->getID()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public getInstallationId()Ljava/lang/String;
    .registers 2

    const-string v0, "installationId"

    .line 156
    invoke-virtual {p0, v0}, Lcn/leancloud/LCInstallation;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method protected onDataSynchronized()V
    .registers 1

    .line 172
    invoke-super {p0}, Lcn/leancloud/LCObject;->onDataSynchronized()V

    .line 173
    invoke-virtual {p0}, Lcn/leancloud/LCInstallation;->updateCurrentInstallationCache()V

    return-void
.end method

.method protected onSaveSuccess()V
    .registers 1

    .line 166
    invoke-super {p0}, Lcn/leancloud/LCObject;->onSaveSuccess()V

    .line 167
    invoke-virtual {p0}, Lcn/leancloud/LCInstallation;->updateCurrentInstallationCache()V

    return-void
.end method

.method setInstallationId(Ljava/lang/String;)V
    .registers 3

    const-string v0, "installationId"

    .line 185
    invoke-virtual {p0, v0, p1}, Lcn/leancloud/LCInstallation;->put(Ljava/lang/String;Ljava/lang/Object;)V

    return-void
.end method

.method updateCurrentInstallationCache()V
    .registers 4

    .line 177
    sget-object v0, Lcn/leancloud/LCInstallation;->currentInstallation:Lcn/leancloud/LCInstallation;

    if-ne v0, p0, :cond_15

    .line 178
    invoke-static {}, Lcn/leancloud/LCInstallation;->getCacheFile()Ljava/io/File;

    move-result-object v0

    .line 179
    sget-object v1, Lcn/leancloud/LCInstallation;->currentInstallation:Lcn/leancloud/LCInstallation;

    invoke-virtual {v1}, Lcn/leancloud/LCInstallation;->toJSONString()Ljava/lang/String;

    move-result-object v1

    .line 180
    invoke-static {}, Lcn/leancloud/cache/PersistenceUtil;->sharedInstance()Lcn/leancloud/cache/PersistenceUtil;

    move-result-object v2

    invoke-virtual {v2, v1, v0}, Lcn/leancloud/cache/PersistenceUtil;->saveContentToFile(Ljava/lang/String;Ljava/io/File;)Z

    :cond_15
    return-void
.end method
