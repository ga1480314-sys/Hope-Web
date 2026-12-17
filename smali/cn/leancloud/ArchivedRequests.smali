###### Class cn.leancloud.ArchivedRequests (cn.leancloud.ArchivedRequests)
.class public Lcn/leancloud/ArchivedRequests;
.super Ljava/lang/Object;
.source "ArchivedRequests.java"


# static fields
.field private static final ATTR_INTERNAL_ID:Ljava/lang/String; = "internalId"

.field private static final ATTR_METHOD:Ljava/lang/String; = "method"

.field private static final ATTR_OBJECT:Ljava/lang/String; = "objectJson"

.field private static final ATTR_OPERATION:Ljava/lang/String; = "opertions"

.field private static final METHOD_DELETE:Ljava/lang/String; = "Delete"

.field private static final METHOD_SAVE:Ljava/lang/String; = "Save"

.field private static instance:Lcn/leancloud/ArchivedRequests;

.field private static final logger:Lcn/leancloud/LCLogger;


# instance fields
.field private deleteObjects:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcn/leancloud/LCObject;",
            ">;"
        }
    .end annotation
.end field

.field private saveObjects:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcn/leancloud/LCObject;",
            ">;"
        }
    .end annotation
.end field

.field private timer:Ljava/util/Timer;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 21
    const-class v0, Lcn/leancloud/ArchivedRequests;

    invoke-static {v0}, Lcn/leancloud/utils/LogUtil;->getLogger(Ljava/lang/Class;)Lcn/leancloud/LCLogger;

    move-result-object v0

    sput-object v0, Lcn/leancloud/ArchivedRequests;->logger:Lcn/leancloud/LCLogger;

    const/4 v0, 0x0

    .line 29
    sput-object v0, Lcn/leancloud/ArchivedRequests;->instance:Lcn/leancloud/ArchivedRequests;

    return-void
.end method

.method private constructor <init>()V
    .registers 9

    .line 40
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 36
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcn/leancloud/ArchivedRequests;->saveObjects:Ljava/util/Map;

    .line 37
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcn/leancloud/ArchivedRequests;->deleteObjects:Ljava/util/Map;

    const/4 v0, 0x0

    .line 38
    iput-object v0, p0, Lcn/leancloud/ArchivedRequests;->timer:Ljava/util/Timer;

    .line 41
    invoke-static {}, Lcn/leancloud/core/AppConfiguration;->getCommandCacheDir()Ljava/lang/String;

    move-result-object v0

    .line 42
    invoke-static {}, Lcn/leancloud/cache/PersistenceUtil;->sharedInstance()Lcn/leancloud/cache/PersistenceUtil;

    invoke-static {v0}, Lcn/leancloud/cache/PersistenceUtil;->listFiles(Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    .line 43
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_23
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_33

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/io/File;

    .line 44
    invoke-direct {p0, v1}, Lcn/leancloud/ArchivedRequests;->parseArchiveFile(Ljava/io/File;)V

    goto :goto_23

    .line 47
    :cond_33
    new-instance v0, Ljava/util/Timer;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Ljava/util/Timer;-><init>(Z)V

    iput-object v0, p0, Lcn/leancloud/ArchivedRequests;->timer:Ljava/util/Timer;

    .line 48
    new-instance v3, Lcn/leancloud/ArchivedRequests$1;

    invoke-direct {v3, p0}, Lcn/leancloud/ArchivedRequests$1;-><init>(Lcn/leancloud/ArchivedRequests;)V

    .line 69
    iget-object v2, p0, Lcn/leancloud/ArchivedRequests;->timer:Ljava/util/Timer;

    const-wide/16 v4, 0x2710

    const-wide/16 v6, 0x3a98

    invoke-virtual/range {v2 .. v7}, Ljava/util/Timer;->schedule(Ljava/util/TimerTask;JJ)V

    return-void
.end method

.method static synthetic access$000()Lcn/leancloud/LCLogger;
    .registers 1

    .line 20
    sget-object v0, Lcn/leancloud/ArchivedRequests;->logger:Lcn/leancloud/LCLogger;

    return-object v0
.end method

.method static synthetic access$100(Lcn/leancloud/ArchivedRequests;)Ljava/util/Map;
    .registers 1

    .line 20
    iget-object p0, p0, Lcn/leancloud/ArchivedRequests;->saveObjects:Ljava/util/Map;

    return-object p0
.end method

.method static synthetic access$200(Lcn/leancloud/ArchivedRequests;)Ljava/util/Map;
    .registers 1

    .line 20
    iget-object p0, p0, Lcn/leancloud/ArchivedRequests;->deleteObjects:Ljava/util/Map;

    return-object p0
.end method

.method static synthetic access$300(Lcn/leancloud/ArchivedRequests;Ljava/util/Map;Z)V
    .registers 3

    .line 20
    invoke-direct {p0, p1, p2}, Lcn/leancloud/ArchivedRequests;->sendArchivedRequest(Ljava/util/Map;Z)V

    return-void
.end method

.method static synthetic access$400(Lcn/leancloud/ArchivedRequests;Lcn/leancloud/LCObject;Z)Ljava/io/File;
    .registers 3

    .line 20
    invoke-direct {p0, p1, p2}, Lcn/leancloud/ArchivedRequests;->getArchivedFile(Lcn/leancloud/LCObject;Z)Ljava/io/File;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$500(Lcn/leancloud/ArchivedRequests;Ljava/lang/String;Z)Ljava/io/File;
    .registers 3

    .line 20
    invoke-direct {p0, p1, p2}, Lcn/leancloud/ArchivedRequests;->getArchivedFile(Ljava/lang/String;Z)Ljava/io/File;

    move-result-object p0

    return-object p0
.end method

.method public static getArchiveContent(Lcn/leancloud/LCObject;Z)Ljava/lang/String;
    .registers 4

    .line 173
    new-instance v0, Ljava/util/HashMap;

    const/4 v1, 0x3

    invoke-direct {v0, v1}, Ljava/util/HashMap;-><init>(I)V

    if-eqz p1, :cond_b

    const-string p1, "Delete"

    goto :goto_d

    :cond_b
    const-string p1, "Save"

    :goto_d
    const-string v1, "method"

    .line 174
    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string p1, "internalId"

    .line 175
    invoke-virtual {p0}, Lcn/leancloud/LCObject;->internalId()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, p1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string p1, "objectJson"

    .line 176
    invoke-virtual {p0}, Lcn/leancloud/LCObject;->toJSONString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, p1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 177
    iget-object p0, p0, Lcn/leancloud/LCObject;->operations:Ljava/util/concurrent/ConcurrentMap;

    invoke-interface {p0}, Ljava/util/concurrent/ConcurrentMap;->values()Ljava/util/Collection;

    move-result-object p0

    invoke-static {p0}, Lcn/leancloud/json/JSON;->toJSONString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    const-string p1, "opertions"

    invoke-interface {v0, p1, p0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 179
    invoke-static {v0}, Lcn/leancloud/json/JSON;->toJSONString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static getArchiveRequestFileName(Lcn/leancloud/LCObject;)Ljava/lang/String;
    .registers 2

    .line 235
    invoke-virtual {p0}, Lcn/leancloud/LCObject;->getObjectId()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_f

    .line 236
    invoke-virtual {p0}, Lcn/leancloud/LCObject;->getObjectId()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 237
    :cond_f
    invoke-virtual {p0}, Lcn/leancloud/LCObject;->getUuid()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1e

    .line 238
    invoke-virtual {p0}, Lcn/leancloud/LCObject;->getUuid()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 240
    :cond_1e
    invoke-virtual {p0}, Lcn/leancloud/LCObject;->getRequestRawEndpoint()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcn/leancloud/codec/MDFive;->computeMD5(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private getArchivedFile(Lcn/leancloud/LCObject;Z)Ljava/io/File;
    .registers 4

    .line 159
    invoke-static {p1}, Lcn/leancloud/ArchivedRequests;->getArchiveRequestFileName(Lcn/leancloud/LCObject;)Ljava/lang/String;

    move-result-object p1

    .line 160
    new-instance p2, Ljava/io/File;

    invoke-static {}, Lcn/leancloud/core/AppConfiguration;->getCommandCacheDir()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p2, v0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    return-object p2
.end method

.method private getArchivedFile(Ljava/lang/String;Z)Ljava/io/File;
    .registers 4

    .line 163
    new-instance p2, Ljava/io/File;

    invoke-static {}, Lcn/leancloud/core/AppConfiguration;->getCommandCacheDir()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p2, v0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    return-object p2
.end method

.method public static declared-synchronized getInstance()Lcn/leancloud/ArchivedRequests;
    .registers 2

    const-class v0, Lcn/leancloud/ArchivedRequests;

    monitor-enter v0

    .line 31
    :try_start_3
    sget-object v1, Lcn/leancloud/ArchivedRequests;->instance:Lcn/leancloud/ArchivedRequests;

    if-nez v1, :cond_e

    .line 32
    new-instance v1, Lcn/leancloud/ArchivedRequests;

    invoke-direct {v1}, Lcn/leancloud/ArchivedRequests;-><init>()V

    sput-object v1, Lcn/leancloud/ArchivedRequests;->instance:Lcn/leancloud/ArchivedRequests;

    .line 34
    :cond_e
    sget-object v1, Lcn/leancloud/ArchivedRequests;->instance:Lcn/leancloud/ArchivedRequests;
    :try_end_10
    .catchall {:try_start_3 .. :try_end_10} :catchall_12

    monitor-exit v0

    return-object v1

    :catchall_12
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method protected static parseAVObject(Ljava/lang/String;)Lcn/leancloud/LCObject;
    .registers 2

    .line 212
    const-class v0, Ljava/util/Map;

    invoke-static {p0, v0}, Lcn/leancloud/json/JSON;->parseObject(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/Map;

    .line 213
    invoke-static {p0}, Lcn/leancloud/ArchivedRequests;->parseAVObject(Ljava/util/Map;)Lcn/leancloud/LCObject;

    move-result-object p0

    return-object p0
.end method

.method private static parseAVObject(Ljava/util/Map;)Lcn/leancloud/LCObject;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)",
            "Lcn/leancloud/LCObject;"
        }
    .end annotation

    const-string v0, "internalId"

    .line 217
    invoke-interface {p0, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    const-string v1, "objectJson"

    .line 218
    invoke-interface {p0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    const-string v2, "opertions"

    .line 219
    invoke-interface {p0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    .line 221
    invoke-static {v1}, Lcn/leancloud/LCObject;->parseLCObject(Ljava/lang/String;)Lcn/leancloud/LCObject;

    move-result-object v1

    .line 222
    invoke-static {v0}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_2f

    invoke-virtual {v1}, Lcn/leancloud/LCObject;->getObjectId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_2f

    .line 223
    invoke-virtual {v1, v0}, Lcn/leancloud/LCObject;->setUuid(Ljava/lang/String;)V

    .line 225
    :cond_2f
    invoke-static {p0}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_4f

    .line 226
    const-class v0, Lcn/leancloud/ops/BaseOperation;

    invoke-static {p0, v0}, Lcn/leancloud/json/JSON;->parseArray(Ljava/lang/String;Ljava/lang/Class;)Ljava/util/List;

    move-result-object p0

    .line 227
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_3f
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_4f

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcn/leancloud/ops/BaseOperation;

    .line 228
    invoke-virtual {v1, v0}, Lcn/leancloud/LCObject;->addNewOperation(Lcn/leancloud/ops/ObjectFieldOperation;)V

    goto :goto_3f

    :cond_4f
    return-object v1
.end method

.method private parseArchiveFile(Ljava/io/File;)V
    .registers 6

    const-string v0, "get archived request. method="

    if-nez p1, :cond_5

    return-void

    .line 186
    :cond_5
    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcn/leancloud/LCObject;->verifyInternalId(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_28

    .line 187
    sget-object v0, Lcn/leancloud/ArchivedRequests;->logger:Lcn/leancloud/LCLogger;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "ignore invalid file. "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcn/leancloud/LCLogger;->d(Ljava/lang/String;)V

    return-void

    .line 191
    :cond_28
    invoke-static {}, Lcn/leancloud/cache/PersistenceUtil;->sharedInstance()Lcn/leancloud/cache/PersistenceUtil;

    move-result-object v1

    invoke-virtual {v1, p1}, Lcn/leancloud/cache/PersistenceUtil;->readContentFromFile(Ljava/io/File;)Ljava/lang/String;

    move-result-object p1

    .line 192
    invoke-static {p1}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_37

    return-void

    .line 196
    :cond_37
    :try_start_37
    const-class v1, Ljava/util/Map;

    invoke-static {p1, v1}, Lcn/leancloud/json/JSON;->parseObject(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Map;

    const-string v1, "method"

    .line 197
    invoke-interface {p1, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 198
    invoke-static {p1}, Lcn/leancloud/ArchivedRequests;->parseAVObject(Ljava/util/Map;)Lcn/leancloud/LCObject;

    move-result-object p1

    .line 199
    sget-object v2, Lcn/leancloud/ArchivedRequests;->logger:Lcn/leancloud/LCLogger;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, ", object="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p1}, Lcn/leancloud/LCObject;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Lcn/leancloud/LCLogger;->d(Ljava/lang/String;)V

    const-string v0, "Save"

    .line 200
    invoke-virtual {v0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_7d

    .line 201
    iget-object v0, p0, Lcn/leancloud/ArchivedRequests;->saveObjects:Ljava/util/Map;

    invoke-virtual {p1}, Lcn/leancloud/LCObject;->internalId()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_8f

    .line 203
    :cond_7d
    iget-object v0, p0, Lcn/leancloud/ArchivedRequests;->deleteObjects:Ljava/util/Map;

    invoke-virtual {p1}, Lcn/leancloud/LCObject;->internalId()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_86
    .catch Ljava/lang/Exception; {:try_start_37 .. :try_end_86} :catch_87

    goto :goto_8f

    :catch_87
    move-exception p1

    .line 206
    sget-object v0, Lcn/leancloud/ArchivedRequests;->logger:Lcn/leancloud/LCLogger;

    const-string v1, "encounter exception whiling parse archived file."

    invoke-virtual {v0, v1, p1}, Lcn/leancloud/LCLogger;->w(Ljava/lang/String;Ljava/lang/Throwable;)V

    :goto_8f
    return-void
.end method

.method private saveArchivedRequest(Lcn/leancloud/LCObject;Z)V
    .registers 4

    .line 167
    invoke-static {p1, p2}, Lcn/leancloud/ArchivedRequests;->getArchiveContent(Lcn/leancloud/LCObject;Z)Ljava/lang/String;

    move-result-object v0

    .line 168
    invoke-direct {p0, p1, p2}, Lcn/leancloud/ArchivedRequests;->getArchivedFile(Lcn/leancloud/LCObject;Z)Ljava/io/File;

    move-result-object p1

    .line 169
    invoke-static {}, Lcn/leancloud/cache/PersistenceUtil;->sharedInstance()Lcn/leancloud/cache/PersistenceUtil;

    move-result-object p2

    invoke-virtual {p2, v0, p1}, Lcn/leancloud/cache/PersistenceUtil;->saveContentToFile(Ljava/lang/String;Ljava/io/File;)Z

    return-void
.end method

.method private sendArchivedRequest(Ljava/util/Map;Z)V
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcn/leancloud/LCObject;",
            ">;Z)V"
        }
    .end annotation

    if-eqz p1, :cond_67

    .line 73
    invoke-interface {p1}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_9

    goto :goto_67

    .line 76
    :cond_9
    invoke-interface {p1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    .line 78
    invoke-interface {v0}, Ljava/util/Collection;->size()I

    move-result v1

    const/4 v2, 0x5

    if-le v1, v2, :cond_15

    goto :goto_19

    :cond_15
    invoke-interface {v0}, Ljava/util/Collection;->size()I

    move-result v2

    .line 79
    :goto_19
    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .line 80
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    const/4 v3, 0x0

    :goto_23
    if-ge v3, v2, :cond_37

    .line 81
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_37

    .line 82
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcn/leancloud/LCObject;

    add-int/lit8 v3, v3, 0x1

    .line 84
    invoke-interface {v1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_23

    .line 86
    :cond_37
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_3b
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_67

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcn/leancloud/LCObject;

    if-eqz p2, :cond_56

    .line 88
    invoke-virtual {v1}, Lcn/leancloud/LCObject;->deleteInBackground()Lio/reactivex/Observable;

    move-result-object v2

    new-instance v3, Lcn/leancloud/ArchivedRequests$2;

    invoke-direct {v3, p0, p1, v1, p2}, Lcn/leancloud/ArchivedRequests$2;-><init>(Lcn/leancloud/ArchivedRequests;Ljava/util/Map;Lcn/leancloud/LCObject;Z)V

    invoke-virtual {v2, v3}, Lio/reactivex/Observable;->subscribe(Lio/reactivex/Observer;)V

    goto :goto_3b

    .line 113
    :cond_56
    invoke-virtual {v1}, Lcn/leancloud/LCObject;->internalId()Ljava/lang/String;

    move-result-object v2

    .line 114
    invoke-virtual {v1}, Lcn/leancloud/LCObject;->saveInBackground()Lio/reactivex/Observable;

    move-result-object v1

    new-instance v3, Lcn/leancloud/ArchivedRequests$3;

    invoke-direct {v3, p0, p1, v2, p2}, Lcn/leancloud/ArchivedRequests$3;-><init>(Lcn/leancloud/ArchivedRequests;Ljava/util/Map;Ljava/lang/String;Z)V

    invoke-virtual {v1, v3}, Lio/reactivex/Observable;->subscribe(Lio/reactivex/Observer;)V

    goto :goto_3b

    :cond_67
    :goto_67
    return-void
.end method


# virtual methods
.method public deleteEventually(Lcn/leancloud/LCObject;)V
    .registers 4

    if-nez p1, :cond_3

    return-void

    :cond_3
    const/4 v0, 0x1

    .line 154
    invoke-direct {p0, p1, v0}, Lcn/leancloud/ArchivedRequests;->saveArchivedRequest(Lcn/leancloud/LCObject;Z)V

    .line 155
    iget-object v0, p0, Lcn/leancloud/ArchivedRequests;->deleteObjects:Ljava/util/Map;

    invoke-virtual {p1}, Lcn/leancloud/LCObject;->internalId()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public saveEventually(Lcn/leancloud/LCObject;)V
    .registers 4

    if-nez p1, :cond_3

    return-void

    :cond_3
    const/4 v0, 0x0

    .line 146
    invoke-direct {p0, p1, v0}, Lcn/leancloud/ArchivedRequests;->saveArchivedRequest(Lcn/leancloud/LCObject;Z)V

    .line 147
    iget-object v0, p0, Lcn/leancloud/ArchivedRequests;->saveObjects:Ljava/util/Map;

    invoke-virtual {p1}, Lcn/leancloud/LCObject;->internalId()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

###### Class cn.leancloud.ArchivedRequests.AnonymousClass1 (cn.leancloud.ArchivedRequests$1)
.class Lcn/leancloud/ArchivedRequests$1;
.super Ljava/util/TimerTask;
.source "ArchivedRequests.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/leancloud/ArchivedRequests;-><init>()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/leancloud/ArchivedRequests;


# direct methods
.method constructor <init>(Lcn/leancloud/ArchivedRequests;)V
    .registers 2

    .line 48
    iput-object p1, p0, Lcn/leancloud/ArchivedRequests$1;->this$0:Lcn/leancloud/ArchivedRequests;

    invoke-direct {p0}, Ljava/util/TimerTask;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 50
    invoke-static {}, Lcn/leancloud/ArchivedRequests;->access$000()Lcn/leancloud/LCLogger;

    move-result-object v0

    const-string v1, "begin to run timer task for archived request."

    invoke-virtual {v0, v1}, Lcn/leancloud/LCLogger;->i(Ljava/lang/String;)V

    .line 51
    invoke-static {}, Lcn/leancloud/core/AppConfiguration;->getGlobalNetworkingDetector()Lcn/leancloud/network/NetworkingDetector;

    move-result-object v0

    if-eqz v0, :cond_6e

    .line 52
    invoke-interface {v0}, Lcn/leancloud/network/NetworkingDetector;->isConnected()Z

    move-result v0

    if-nez v0, :cond_16

    goto :goto_6e

    .line 56
    :cond_16
    iget-object v0, p0, Lcn/leancloud/ArchivedRequests$1;->this$0:Lcn/leancloud/ArchivedRequests;

    invoke-static {v0}, Lcn/leancloud/ArchivedRequests;->access$100(Lcn/leancloud/ArchivedRequests;)Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_38

    iget-object v0, p0, Lcn/leancloud/ArchivedRequests$1;->this$0:Lcn/leancloud/ArchivedRequests;

    invoke-static {v0}, Lcn/leancloud/ArchivedRequests;->access$200(Lcn/leancloud/ArchivedRequests;)Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_38

    .line 57
    invoke-static {}, Lcn/leancloud/ArchivedRequests;->access$000()Lcn/leancloud/LCLogger;

    move-result-object v0

    const-string v1, "ignore timer task bcz request queue is empty."

    invoke-virtual {v0, v1}, Lcn/leancloud/LCLogger;->i(Ljava/lang/String;)V

    return-void

    .line 60
    :cond_38
    iget-object v0, p0, Lcn/leancloud/ArchivedRequests$1;->this$0:Lcn/leancloud/ArchivedRequests;

    invoke-static {v0}, Lcn/leancloud/ArchivedRequests;->access$100(Lcn/leancloud/ArchivedRequests;)Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Map;->size()I

    move-result v0

    if-lez v0, :cond_4e

    .line 61
    iget-object v0, p0, Lcn/leancloud/ArchivedRequests$1;->this$0:Lcn/leancloud/ArchivedRequests;

    invoke-static {v0}, Lcn/leancloud/ArchivedRequests;->access$100(Lcn/leancloud/ArchivedRequests;)Ljava/util/Map;

    move-result-object v1

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Lcn/leancloud/ArchivedRequests;->access$300(Lcn/leancloud/ArchivedRequests;Ljava/util/Map;Z)V

    .line 63
    :cond_4e
    iget-object v0, p0, Lcn/leancloud/ArchivedRequests$1;->this$0:Lcn/leancloud/ArchivedRequests;

    invoke-static {v0}, Lcn/leancloud/ArchivedRequests;->access$200(Lcn/leancloud/ArchivedRequests;)Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Map;->size()I

    move-result v0

    if-lez v0, :cond_64

    .line 64
    iget-object v0, p0, Lcn/leancloud/ArchivedRequests$1;->this$0:Lcn/leancloud/ArchivedRequests;

    invoke-static {v0}, Lcn/leancloud/ArchivedRequests;->access$200(Lcn/leancloud/ArchivedRequests;)Ljava/util/Map;

    move-result-object v1

    const/4 v2, 0x1

    invoke-static {v0, v1, v2}, Lcn/leancloud/ArchivedRequests;->access$300(Lcn/leancloud/ArchivedRequests;Ljava/util/Map;Z)V

    .line 66
    :cond_64
    invoke-static {}, Lcn/leancloud/ArchivedRequests;->access$000()Lcn/leancloud/LCLogger;

    move-result-object v0

    const-string v1, "end to run timer task for archived request."

    invoke-virtual {v0, v1}, Lcn/leancloud/LCLogger;->i(Ljava/lang/String;)V

    return-void

    .line 53
    :cond_6e
    :goto_6e
    invoke-static {}, Lcn/leancloud/ArchivedRequests;->access$000()Lcn/leancloud/LCLogger;

    move-result-object v0

    const-string v1, "ignore timer task bcz networking is unavailable."

    invoke-virtual {v0, v1}, Lcn/leancloud/LCLogger;->i(Ljava/lang/String;)V

    return-void
.end method

###### Class cn.leancloud.ArchivedRequests.AnonymousClass2 (cn.leancloud.ArchivedRequests$2)
.class Lcn/leancloud/ArchivedRequests$2;
.super Ljava/lang/Object;
.source "ArchivedRequests.java"

# interfaces
.implements Lio/reactivex/Observer;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/leancloud/ArchivedRequests;->sendArchivedRequest(Ljava/util/Map;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lio/reactivex/Observer<",
        "Lcn/leancloud/types/LCNull;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcn/leancloud/ArchivedRequests;

.field final synthetic val$collection:Ljava/util/Map;

.field final synthetic val$isDelete:Z

.field final synthetic val$obj:Lcn/leancloud/LCObject;


# direct methods
.method constructor <init>(Lcn/leancloud/ArchivedRequests;Ljava/util/Map;Lcn/leancloud/LCObject;Z)V
    .registers 5

    .line 88
    iput-object p1, p0, Lcn/leancloud/ArchivedRequests$2;->this$0:Lcn/leancloud/ArchivedRequests;

    iput-object p2, p0, Lcn/leancloud/ArchivedRequests$2;->val$collection:Ljava/util/Map;

    iput-object p3, p0, Lcn/leancloud/ArchivedRequests$2;->val$obj:Lcn/leancloud/LCObject;

    iput-boolean p4, p0, Lcn/leancloud/ArchivedRequests$2;->val$isDelete:Z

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

    .line 106
    invoke-static {}, Lcn/leancloud/ArchivedRequests;->access$000()Lcn/leancloud/LCLogger;

    move-result-object v0

    const-string v1, "failed to delete archived request. cause: "

    invoke-virtual {v0, v1, p1}, Lcn/leancloud/LCLogger;->w(Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method public onNext(Lcn/leancloud/types/LCNull;)V
    .registers 6

    .line 94
    iget-object p1, p0, Lcn/leancloud/ArchivedRequests$2;->val$collection:Ljava/util/Map;

    iget-object v0, p0, Lcn/leancloud/ArchivedRequests$2;->val$obj:Lcn/leancloud/LCObject;

    invoke-virtual {v0}, Lcn/leancloud/LCObject;->internalId()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 95
    iget-object p1, p0, Lcn/leancloud/ArchivedRequests$2;->this$0:Lcn/leancloud/ArchivedRequests;

    iget-object v0, p0, Lcn/leancloud/ArchivedRequests$2;->val$obj:Lcn/leancloud/LCObject;

    iget-boolean v1, p0, Lcn/leancloud/ArchivedRequests$2;->val$isDelete:Z

    invoke-static {p1, v0, v1}, Lcn/leancloud/ArchivedRequests;->access$400(Lcn/leancloud/ArchivedRequests;Lcn/leancloud/LCObject;Z)Ljava/io/File;

    move-result-object p1

    .line 96
    invoke-static {}, Lcn/leancloud/cache/PersistenceUtil;->sharedInstance()Lcn/leancloud/cache/PersistenceUtil;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcn/leancloud/cache/PersistenceUtil;->forceDeleteFile(Ljava/io/File;)Z

    move-result v0

    const-string v1, " for objectInternalId: "

    if-nez v0, :cond_4a

    .line 98
    invoke-static {}, Lcn/leancloud/ArchivedRequests;->access$000()Lcn/leancloud/LCLogger;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "failed to delete file:"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object v1, p0, Lcn/leancloud/ArchivedRequests$2;->val$obj:Lcn/leancloud/LCObject;

    invoke-virtual {v1}, Lcn/leancloud/LCObject;->internalId()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcn/leancloud/LCLogger;->w(Ljava/lang/String;)V

    goto :goto_73

    .line 100
    :cond_4a
    invoke-static {}, Lcn/leancloud/ArchivedRequests;->access$000()Lcn/leancloud/LCLogger;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string/jumbo v3, "succeed to delete file:"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object v1, p0, Lcn/leancloud/ArchivedRequests$2;->val$obj:Lcn/leancloud/LCObject;

    invoke-virtual {v1}, Lcn/leancloud/LCObject;->internalId()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcn/leancloud/LCLogger;->d(Ljava/lang/String;)V

    :goto_73
    return-void
.end method

.method public bridge synthetic onNext(Ljava/lang/Object;)V
    .registers 2

    .line 88
    check-cast p1, Lcn/leancloud/types/LCNull;

    invoke-virtual {p0, p1}, Lcn/leancloud/ArchivedRequests$2;->onNext(Lcn/leancloud/types/LCNull;)V

    return-void
.end method

.method public onSubscribe(Lio/reactivex/disposables/Disposable;)V
    .registers 2

    return-void
.end method

###### Class cn.leancloud.ArchivedRequests.AnonymousClass3 (cn.leancloud.ArchivedRequests$3)
.class Lcn/leancloud/ArchivedRequests$3;
.super Ljava/lang/Object;
.source "ArchivedRequests.java"

# interfaces
.implements Lio/reactivex/Observer;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/leancloud/ArchivedRequests;->sendArchivedRequest(Ljava/util/Map;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lio/reactivex/Observer<",
        "Lcn/leancloud/LCObject;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcn/leancloud/ArchivedRequests;

.field final synthetic val$collection:Ljava/util/Map;

.field final synthetic val$isDelete:Z

.field final synthetic val$objectInternalId:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcn/leancloud/ArchivedRequests;Ljava/util/Map;Ljava/lang/String;Z)V
    .registers 5

    .line 114
    iput-object p1, p0, Lcn/leancloud/ArchivedRequests$3;->this$0:Lcn/leancloud/ArchivedRequests;

    iput-object p2, p0, Lcn/leancloud/ArchivedRequests$3;->val$collection:Ljava/util/Map;

    iput-object p3, p0, Lcn/leancloud/ArchivedRequests$3;->val$objectInternalId:Ljava/lang/String;

    iput-boolean p4, p0, Lcn/leancloud/ArchivedRequests$3;->val$isDelete:Z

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

    .line 132
    invoke-static {}, Lcn/leancloud/ArchivedRequests;->access$000()Lcn/leancloud/LCLogger;

    move-result-object v0

    const-string v1, "failed to save archived request. cause: "

    invoke-virtual {v0, v1, p1}, Lcn/leancloud/LCLogger;->w(Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method public onNext(Lcn/leancloud/LCObject;)V
    .registers 6

    .line 120
    iget-object p1, p0, Lcn/leancloud/ArchivedRequests$3;->val$collection:Ljava/util/Map;

    iget-object v0, p0, Lcn/leancloud/ArchivedRequests$3;->val$objectInternalId:Ljava/lang/String;

    invoke-interface {p1, v0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 121
    iget-object p1, p0, Lcn/leancloud/ArchivedRequests$3;->this$0:Lcn/leancloud/ArchivedRequests;

    iget-object v0, p0, Lcn/leancloud/ArchivedRequests$3;->val$objectInternalId:Ljava/lang/String;

    iget-boolean v1, p0, Lcn/leancloud/ArchivedRequests$3;->val$isDelete:Z

    invoke-static {p1, v0, v1}, Lcn/leancloud/ArchivedRequests;->access$500(Lcn/leancloud/ArchivedRequests;Ljava/lang/String;Z)Ljava/io/File;

    move-result-object p1

    .line 122
    invoke-static {}, Lcn/leancloud/cache/PersistenceUtil;->sharedInstance()Lcn/leancloud/cache/PersistenceUtil;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcn/leancloud/cache/PersistenceUtil;->forceDeleteFile(Ljava/io/File;)Z

    move-result v0

    const-string v1, " for objectInternalId: "

    if-nez v0, :cond_42

    .line 124
    invoke-static {}, Lcn/leancloud/ArchivedRequests;->access$000()Lcn/leancloud/LCLogger;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "failed to delete file:"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object v1, p0, Lcn/leancloud/ArchivedRequests$3;->val$objectInternalId:Ljava/lang/String;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcn/leancloud/LCLogger;->w(Ljava/lang/String;)V

    goto :goto_67

    .line 126
    :cond_42
    invoke-static {}, Lcn/leancloud/ArchivedRequests;->access$000()Lcn/leancloud/LCLogger;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string/jumbo v3, "succeed to delete file:"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object v1, p0, Lcn/leancloud/ArchivedRequests$3;->val$objectInternalId:Ljava/lang/String;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcn/leancloud/LCLogger;->d(Ljava/lang/String;)V

    :goto_67
    return-void
.end method

.method public bridge synthetic onNext(Ljava/lang/Object;)V
    .registers 2

    .line 114
    check-cast p1, Lcn/leancloud/LCObject;

    invoke-virtual {p0, p1}, Lcn/leancloud/ArchivedRequests$3;->onNext(Lcn/leancloud/LCObject;)V

    return-void
.end method

.method public onSubscribe(Lio/reactivex/disposables/Disposable;)V
    .registers 2

    return-void
.end method
