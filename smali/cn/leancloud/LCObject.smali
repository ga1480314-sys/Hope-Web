###### Class cn.leancloud.LCObject (cn.leancloud.LCObject)
.class public Lcn/leancloud/LCObject;
.super Ljava/lang/Object;
.source "LCObject.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcn/leancloud/LCObject$Hook;
    }
.end annotation


# static fields
.field private static final INTERNAL_PATTERN:Ljava/lang/String; = "^[\\da-z][\\d-a-z]*$"

.field public static final KEY_ACL:Ljava/lang/String; = "ACL"

.field public static final KEY_CLASSNAME:Ljava/lang/String; = "className"

.field public static final KEY_CREATED_AT:Ljava/lang/String; = "createdAt"

.field public static final KEY_IGNORE_HOOKS:Ljava/lang/String; = "__ignore_hooks"

.field public static final KEY_OBJECT_ID:Ljava/lang/String; = "objectId"

.field public static final KEY_UPDATED_AT:Ljava/lang/String; = "updatedAt"

.field private static final RESERVED_ATTRS:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field protected static final UUID_LEN:I

.field protected static final logger:Lcn/leancloud/LCLogger;


# instance fields
.field protected transient acl:Lcn/leancloud/LCACL;

.field protected className:Ljava/lang/String;

.field protected transient endpointClassName:Ljava/lang/String;

.field private volatile fetchWhenSave:Z

.field private transient ignoreHooks:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lcn/leancloud/LCObject$Hook;",
            ">;"
        }
    .end annotation
.end field

.field protected transient objectId:Ljava/lang/String;

.field protected transient operations:Ljava/util/concurrent/ConcurrentMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentMap<",
            "Ljava/lang/String;",
            "Lcn/leancloud/ops/ObjectFieldOperation;",
            ">;"
        }
    .end annotation
.end field

.field protected serverData:Ljava/util/concurrent/ConcurrentMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field protected volatile totallyOverwrite:Z

.field private transient uuid:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 6

    .line 40
    new-instance v0, Ljava/util/HashSet;

    const-string v1, "ACL"

    const-string v2, "className"

    const-string v3, "createdAt"

    const-string/jumbo v4, "updatedAt"

    const-string v5, "objectId"

    filled-new-array {v3, v4, v5, v1, v2}, [Ljava/lang/String;

    move-result-object v1

    .line 41
    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    sput-object v0, Lcn/leancloud/LCObject;->RESERVED_ATTRS:Ljava/util/Set;

    .line 43
    const-class v0, Lcn/leancloud/LCObject;

    invoke-static {v0}, Lcn/leancloud/utils/LogUtil;->getLogger(Ljava/lang/Class;)Lcn/leancloud/LCLogger;

    move-result-object v0

    sput-object v0, Lcn/leancloud/LCObject;->logger:Lcn/leancloud/LCLogger;

    .line 44
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    sput v0, Lcn/leancloud/LCObject;->UUID_LEN:I

    return-void
.end method

.method public constructor <init>()V
    .registers 3

    .line 67
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 47
    iput-object v0, p0, Lcn/leancloud/LCObject;->endpointClassName:Ljava/lang/String;

    const-string v1, ""

    .line 49
    iput-object v1, p0, Lcn/leancloud/LCObject;->objectId:Ljava/lang/String;

    .line 50
    new-instance v1, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v1}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v1, p0, Lcn/leancloud/LCObject;->serverData:Ljava/util/concurrent/ConcurrentMap;

    .line 51
    new-instance v1, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v1}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v1, p0, Lcn/leancloud/LCObject;->operations:Ljava/util/concurrent/ConcurrentMap;

    .line 52
    iput-object v0, p0, Lcn/leancloud/LCObject;->acl:Lcn/leancloud/LCACL;

    .line 53
    iput-object v0, p0, Lcn/leancloud/LCObject;->uuid:Ljava/lang/String;

    const/4 v0, 0x0

    .line 55
    iput-boolean v0, p0, Lcn/leancloud/LCObject;->fetchWhenSave:Z

    .line 56
    iput-boolean v0, p0, Lcn/leancloud/LCObject;->totallyOverwrite:Z

    .line 62
    new-instance v0, Ljava/util/TreeSet;

    invoke-direct {v0}, Ljava/util/TreeSet;-><init>()V

    iput-object v0, p0, Lcn/leancloud/LCObject;->ignoreHooks:Ljava/util/Set;

    .line 68
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-static {v0}, Lcn/leancloud/Transformer;->getSubClassName(Ljava/lang/Class;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcn/leancloud/LCObject;->className:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Lcn/leancloud/LCObject;)V
    .registers 4

    .line 84
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 47
    iput-object v0, p0, Lcn/leancloud/LCObject;->endpointClassName:Ljava/lang/String;

    const-string v1, ""

    .line 49
    iput-object v1, p0, Lcn/leancloud/LCObject;->objectId:Ljava/lang/String;

    .line 50
    new-instance v1, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v1}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v1, p0, Lcn/leancloud/LCObject;->serverData:Ljava/util/concurrent/ConcurrentMap;

    .line 51
    new-instance v1, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v1}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v1, p0, Lcn/leancloud/LCObject;->operations:Ljava/util/concurrent/ConcurrentMap;

    .line 52
    iput-object v0, p0, Lcn/leancloud/LCObject;->acl:Lcn/leancloud/LCACL;

    .line 53
    iput-object v0, p0, Lcn/leancloud/LCObject;->uuid:Ljava/lang/String;

    const/4 v0, 0x0

    .line 55
    iput-boolean v0, p0, Lcn/leancloud/LCObject;->fetchWhenSave:Z

    .line 56
    iput-boolean v0, p0, Lcn/leancloud/LCObject;->totallyOverwrite:Z

    .line 62
    new-instance v0, Ljava/util/TreeSet;

    invoke-direct {v0}, Ljava/util/TreeSet;-><init>()V

    iput-object v0, p0, Lcn/leancloud/LCObject;->ignoreHooks:Ljava/util/Set;

    .line 85
    iget-object v0, p1, Lcn/leancloud/LCObject;->className:Ljava/lang/String;

    iput-object v0, p0, Lcn/leancloud/LCObject;->className:Ljava/lang/String;

    .line 86
    iget-object v0, p1, Lcn/leancloud/LCObject;->objectId:Ljava/lang/String;

    iput-object v0, p0, Lcn/leancloud/LCObject;->objectId:Ljava/lang/String;

    .line 87
    iget-object v0, p0, Lcn/leancloud/LCObject;->serverData:Ljava/util/concurrent/ConcurrentMap;

    iget-object v1, p1, Lcn/leancloud/LCObject;->serverData:Ljava/util/concurrent/ConcurrentMap;

    invoke-interface {v0, v1}, Ljava/util/concurrent/ConcurrentMap;->putAll(Ljava/util/Map;)V

    .line 88
    iget-object v0, p0, Lcn/leancloud/LCObject;->operations:Ljava/util/concurrent/ConcurrentMap;

    iget-object v1, p1, Lcn/leancloud/LCObject;->operations:Ljava/util/concurrent/ConcurrentMap;

    invoke-interface {v0, v1}, Ljava/util/concurrent/ConcurrentMap;->putAll(Ljava/util/Map;)V

    .line 89
    iget-object v0, p1, Lcn/leancloud/LCObject;->acl:Lcn/leancloud/LCACL;

    iput-object v0, p0, Lcn/leancloud/LCObject;->acl:Lcn/leancloud/LCACL;

    .line 90
    iget-object p1, p1, Lcn/leancloud/LCObject;->endpointClassName:Ljava/lang/String;

    iput-object p1, p0, Lcn/leancloud/LCObject;->endpointClassName:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .registers 4

    .line 75
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 47
    iput-object v0, p0, Lcn/leancloud/LCObject;->endpointClassName:Ljava/lang/String;

    const-string v1, ""

    .line 49
    iput-object v1, p0, Lcn/leancloud/LCObject;->objectId:Ljava/lang/String;

    .line 50
    new-instance v1, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v1}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v1, p0, Lcn/leancloud/LCObject;->serverData:Ljava/util/concurrent/ConcurrentMap;

    .line 51
    new-instance v1, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v1}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v1, p0, Lcn/leancloud/LCObject;->operations:Ljava/util/concurrent/ConcurrentMap;

    .line 52
    iput-object v0, p0, Lcn/leancloud/LCObject;->acl:Lcn/leancloud/LCACL;

    .line 53
    iput-object v0, p0, Lcn/leancloud/LCObject;->uuid:Ljava/lang/String;

    const/4 v0, 0x0

    .line 55
    iput-boolean v0, p0, Lcn/leancloud/LCObject;->fetchWhenSave:Z

    .line 56
    iput-boolean v0, p0, Lcn/leancloud/LCObject;->totallyOverwrite:Z

    .line 62
    new-instance v0, Ljava/util/TreeSet;

    invoke-direct {v0}, Ljava/util/TreeSet;-><init>()V

    iput-object v0, p0, Lcn/leancloud/LCObject;->ignoreHooks:Ljava/util/Set;

    .line 76
    invoke-static {p1}, Lcn/leancloud/Transformer;->checkClassName(Ljava/lang/String;)V

    .line 77
    iput-object p1, p0, Lcn/leancloud/LCObject;->className:Ljava/lang/String;

    return-void
.end method

.method static synthetic access$000(Lcn/leancloud/LCObject;Lcn/leancloud/LCUser;Lcn/leancloud/LCSaveOption;)Lio/reactivex/Observable;
    .registers 3

    .line 29
    invoke-direct {p0, p1, p2}, Lcn/leancloud/LCObject;->saveSelfOperations(Lcn/leancloud/LCUser;Lcn/leancloud/LCSaveOption;)Lio/reactivex/Observable;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$100(Lcn/leancloud/LCObject;Z)V
    .registers 2

    .line 29
    invoke-direct {p0, p1}, Lcn/leancloud/LCObject;->add2ArchivedRequest(Z)V

    return-void
.end method

.method private add2ArchivedRequest(Z)V
    .registers 3

    .line 1203
    invoke-static {}, Lcn/leancloud/ArchivedRequests;->getInstance()Lcn/leancloud/ArchivedRequests;

    move-result-object v0

    if-eqz p1, :cond_a

    .line 1205
    invoke-virtual {v0, p0}, Lcn/leancloud/ArchivedRequests;->deleteEventually(Lcn/leancloud/LCObject;)V

    goto :goto_d

    .line 1207
    :cond_a
    invoke-virtual {v0, p0}, Lcn/leancloud/ArchivedRequests;->saveEventually(Lcn/leancloud/LCObject;)V

    :goto_d
    return-void
.end method

.method protected static cast(Lcn/leancloud/LCObject;Ljava/lang/Class;)Lcn/leancloud/LCObject;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Lcn/leancloud/LCObject;",
            ">(",
            "Lcn/leancloud/LCObject;",
            "Ljava/lang/Class<",
            "TT;>;)TT;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 1804
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v0

    if-eqz v0, :cond_f

    return-object p0

    .line 1807
    :cond_f
    invoke-virtual {p1}, Ljava/lang/Class;->newInstance()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcn/leancloud/LCObject;

    .line 1808
    iget-object v0, p0, Lcn/leancloud/LCObject;->className:Ljava/lang/String;

    iput-object v0, p1, Lcn/leancloud/LCObject;->className:Ljava/lang/String;

    .line 1809
    iget-object v0, p0, Lcn/leancloud/LCObject;->objectId:Ljava/lang/String;

    iput-object v0, p1, Lcn/leancloud/LCObject;->objectId:Ljava/lang/String;

    .line 1810
    iget-object v0, p1, Lcn/leancloud/LCObject;->serverData:Ljava/util/concurrent/ConcurrentMap;

    iget-object v1, p0, Lcn/leancloud/LCObject;->serverData:Ljava/util/concurrent/ConcurrentMap;

    invoke-interface {v0, v1}, Ljava/util/concurrent/ConcurrentMap;->putAll(Ljava/util/Map;)V

    .line 1811
    iget-object v0, p1, Lcn/leancloud/LCObject;->operations:Ljava/util/concurrent/ConcurrentMap;

    iget-object v1, p0, Lcn/leancloud/LCObject;->operations:Ljava/util/concurrent/ConcurrentMap;

    invoke-interface {v0, v1}, Ljava/util/concurrent/ConcurrentMap;->putAll(Ljava/util/Map;)V

    .line 1812
    iget-object v0, p0, Lcn/leancloud/LCObject;->acl:Lcn/leancloud/LCACL;

    iput-object v0, p1, Lcn/leancloud/LCObject;->acl:Lcn/leancloud/LCACL;

    .line 1813
    iget-object p0, p0, Lcn/leancloud/LCObject;->endpointClassName:Ljava/lang/String;

    iput-object p0, p1, Lcn/leancloud/LCObject;->endpointClassName:Ljava/lang/String;

    return-object p1
.end method

.method public static createWithoutData(Ljava/lang/Class;Ljava/lang/String;)Lcn/leancloud/LCObject;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Lcn/leancloud/LCObject;",
            ">(",
            "Ljava/lang/Class<",
            "TT;>;",
            "Ljava/lang/String;",
            ")TT;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcn/leancloud/LCException;
        }
    .end annotation

    .line 1772
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Class;->newInstance()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcn/leancloud/LCObject;

    .line 1773
    invoke-static {p0}, Lcn/leancloud/Transformer;->getSubClassName(Ljava/lang/Class;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcn/leancloud/LCObject;->setClassName(Ljava/lang/String;)V

    .line 1774
    invoke-virtual {v0, p1}, Lcn/leancloud/LCObject;->setObjectId(Ljava/lang/String;)V
    :try_end_10
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_10} :catch_11

    return-object v0

    :catch_11
    move-exception p0

    .line 1777
    new-instance p1, Lcn/leancloud/LCException;

    invoke-direct {p1, p0}, Lcn/leancloud/LCException;-><init>(Ljava/lang/Throwable;)V

    throw p1
.end method

.method public static createWithoutData(Ljava/lang/String;Ljava/lang/String;)Lcn/leancloud/LCObject;
    .registers 3

    .line 1757
    new-instance v0, Lcn/leancloud/LCObject;

    invoke-direct {v0, p0}, Lcn/leancloud/LCObject;-><init>(Ljava/lang/String;)V

    .line 1758
    invoke-virtual {v0, p1}, Lcn/leancloud/LCObject;->setObjectId(Ljava/lang/String;)V

    return-object v0
.end method

.method public static deleteAll(Lcn/leancloud/LCUser;Ljava/util/Collection;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcn/leancloud/LCUser;",
            "Ljava/util/Collection<",
            "+",
            "Lcn/leancloud/LCObject;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcn/leancloud/LCException;
        }
    .end annotation

    .line 1325
    invoke-static {p0, p1}, Lcn/leancloud/LCObject;->deleteAllInBackground(Lcn/leancloud/LCUser;Ljava/util/Collection;)Lio/reactivex/Observable;

    move-result-object p0

    invoke-virtual {p0}, Lio/reactivex/Observable;->blockingSubscribe()V

    return-void
.end method

.method public static deleteAll(Ljava/util/Collection;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "+",
            "Lcn/leancloud/LCObject;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcn/leancloud/LCException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 1313
    invoke-static {v0, p0}, Lcn/leancloud/LCObject;->deleteAll(Lcn/leancloud/LCUser;Ljava/util/Collection;)V

    return-void
.end method

.method public static deleteAllInBackground(Lcn/leancloud/LCUser;Ljava/util/Collection;)Lio/reactivex/Observable;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcn/leancloud/LCUser;",
            "Ljava/util/Collection<",
            "+",
            "Lcn/leancloud/LCObject;",
            ">;)",
            "Lio/reactivex/Observable<",
            "Lcn/leancloud/types/LCNull;",
            ">;"
        }
    .end annotation

    if-eqz p1, :cond_85

    .line 1347
    invoke-interface {p1}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_a

    goto/16 :goto_85

    .line 1351
    :cond_a
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 1352
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 1353
    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p1

    const/4 v2, 0x0

    :goto_19
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_78

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcn/leancloud/LCObject;

    .line 1354
    invoke-virtual {v3}, Lcn/leancloud/LCObject;->getObjectId()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_6c

    invoke-virtual {v3}, Lcn/leancloud/LCObject;->getClassName()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_3a

    goto :goto_6c

    :cond_3a
    if-nez v2, :cond_48

    .line 1358
    invoke-virtual {v3}, Lcn/leancloud/LCObject;->getClassName()Ljava/lang/String;

    move-result-object v2

    .line 1359
    invoke-virtual {v3}, Lcn/leancloud/LCObject;->getObjectId()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_19

    .line 1360
    :cond_48
    invoke-virtual {v3}, Lcn/leancloud/LCObject;->getClassName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_60

    const-string v4, ","

    .line 1361
    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v3}, Lcn/leancloud/LCObject;->getObjectId()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_19

    .line 1363
    :cond_60
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "The objects class name must be the same."

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    invoke-static {p0}, Lio/reactivex/Observable;->error(Ljava/lang/Throwable;)Lio/reactivex/Observable;

    move-result-object p0

    return-object p0

    .line 1355
    :cond_6c
    :goto_6c
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Invalid AVObject, the class name or objectId is blank."

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    invoke-static {p0}, Lio/reactivex/Observable;->error(Ljava/lang/Throwable;)Lio/reactivex/Observable;

    move-result-object p0

    return-object p0

    .line 1366
    :cond_78
    invoke-static {}, Lcn/leancloud/core/PaasClient;->getStorageClient()Lcn/leancloud/core/StorageClient;

    move-result-object p1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, p0, v2, v1, v0}, Lcn/leancloud/core/StorageClient;->deleteObject(Lcn/leancloud/LCUser;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)Lio/reactivex/Observable;

    move-result-object p0

    return-object p0

    .line 1348
    :cond_85
    :goto_85
    invoke-static {}, Lcn/leancloud/types/LCNull;->getINSTANCE()Lcn/leancloud/types/LCNull;

    move-result-object p0

    invoke-static {p0}, Lio/reactivex/Observable;->just(Ljava/lang/Object;)Lio/reactivex/Observable;

    move-result-object p0

    return-object p0
.end method

.method public static deleteAllInBackground(Ljava/util/Collection;)Lio/reactivex/Observable;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "+",
            "Lcn/leancloud/LCObject;",
            ">;)",
            "Lio/reactivex/Observable<",
            "Lcn/leancloud/types/LCNull;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x0

    .line 1334
    invoke-static {v0, p0}, Lcn/leancloud/LCObject;->deleteAllInBackground(Lcn/leancloud/LCUser;Ljava/util/Collection;)Lio/reactivex/Observable;

    move-result-object p0

    return-object p0
.end method

.method private static extractSaveAheadFiles(Ljava/util/Collection;)Lio/reactivex/Observable;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "+",
            "Lcn/leancloud/LCObject;",
            ">;)",
            "Lio/reactivex/Observable<",
            "Ljava/util/List<",
            "Lcn/leancloud/LCFile;",
            ">;>;"
        }
    .end annotation

    .line 1059
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1060
    invoke-interface {p0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_9
    :goto_9
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_25

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcn/leancloud/LCObject;

    .line 1061
    invoke-virtual {v1}, Lcn/leancloud/LCObject;->getUnsavedFiles()Ljava/util/List;

    move-result-object v1

    if-eqz v1, :cond_9

    .line 1062
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_9

    .line 1063
    invoke-interface {v0, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    goto :goto_9

    .line 1066
    :cond_25
    invoke-static {v0}, Lio/reactivex/Observable;->just(Ljava/lang/Object;)Lio/reactivex/Observable;

    move-result-object p0

    invoke-static {}, Lio/reactivex/schedulers/Schedulers;->io()Lio/reactivex/Scheduler;

    move-result-object v0

    invoke-virtual {p0, v0}, Lio/reactivex/Observable;->subscribeOn(Lio/reactivex/Scheduler;)Lio/reactivex/Observable;

    move-result-object p0

    return-object p0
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

    .line 1700
    new-instance v0, Lcn/leancloud/LCQuery;

    invoke-static {p0}, Lcn/leancloud/Transformer;->getSubClassName(Ljava/lang/Class;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1, p0}, Lcn/leancloud/LCQuery;-><init>(Ljava/lang/String;Ljava/lang/Class;)V

    return-object v0
.end method

.method private needBatchMode()Z
    .registers 3

    .line 706
    iget-object v0, p0, Lcn/leancloud/LCObject;->operations:Ljava/util/concurrent/ConcurrentMap;

    invoke-interface {v0}, Ljava/util/concurrent/ConcurrentMap;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1c

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcn/leancloud/ops/ObjectFieldOperation;

    .line 707
    instance-of v1, v1, Lcn/leancloud/ops/CompoundOperation;

    if-eqz v1, :cond_a

    const/4 v0, 0x1

    return v0

    :cond_1c
    const/4 v0, 0x0

    return v0
.end method

.method public static parseLCObject(Ljava/lang/String;)Lcn/leancloud/LCObject;
    .registers 3

    .line 1729
    invoke-static {p0}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_8

    const/4 p0, 0x0

    return-object p0

    :cond_8
    const-string v0, "^\\{\\s*\"@type\":\\s*\"[A-Za-z\\.]+\","

    const-string/jumbo v1, "{"

    .line 1733
    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "\"@type\":\\s*\"com.avos.avoscloud.AVObject\","

    const-string v1, "\"@type\":\"cn.leancloud.LCObject\","

    .line 1737
    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "\"@type\":\\s*\"com.avos.avoscloud.AVInstallation\","

    const-string v1, "\"@type\":\"cn.leancloud.LCInstallation\","

    .line 1738
    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "\"@type\":\\s*\"com.avos.avoscloud.AVUser\","

    const-string v1, "\"@type\":\"cn.leancloud.LCUser\","

    .line 1739
    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "\"@type\":\\s*\"com.avos.avoscloud.AVStatus\","

    const-string v1, "\"@type\":\"cn.leancloud.LCStatus\","

    .line 1740
    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "\"@type\":\\s*\"com.avos.avoscloud.AVRole\","

    const-string v1, "\"@type\":\"cn.leancloud.LCRole\","

    .line 1741
    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "\"@type\":\\s*\"com.avos.avoscloud.AVFile\","

    const-string v1, "\"@type\":\"cn.leancloud.LCFile\","

    .line 1742
    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "\"@type\":\\s*\"com.avos.avoscloud.ops.[A-Za-z]+Op\","

    const-string v1, ""

    .line 1744
    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 1746
    invoke-static {p0}, Lcn/leancloud/utils/StringUtil;->replaceFastjsonDateForm(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 1747
    const-class v0, Lcn/leancloud/LCObject;

    invoke-static {p0, v0}, Lcn/leancloud/json/JSON;->parseObject(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcn/leancloud/LCObject;

    return-object p0
.end method

.method public static registerSubclass(Ljava/lang/Class;)V
    .registers 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Lcn/leancloud/LCObject;",
            ">(",
            "Ljava/lang/Class<",
            "TT;>;)V"
        }
    .end annotation

    .line 1657
    invoke-static {p0}, Lcn/leancloud/Transformer;->registerClass(Ljava/lang/Class;)V

    return-void
.end method

.method public static saveAll(Lcn/leancloud/LCUser;Ljava/util/Collection;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcn/leancloud/LCUser;",
            "Ljava/util/Collection<",
            "+",
            "Lcn/leancloud/LCObject;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcn/leancloud/LCException;
        }
    .end annotation

    .line 1055
    invoke-static {p0, p1}, Lcn/leancloud/LCObject;->saveAllInBackground(Lcn/leancloud/LCUser;Ljava/util/Collection;)Lio/reactivex/Observable;

    move-result-object p0

    invoke-virtual {p0}, Lio/reactivex/Observable;->blockingSubscribe()V

    return-void
.end method

.method public static saveAll(Ljava/util/Collection;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "+",
            "Lcn/leancloud/LCObject;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcn/leancloud/LCException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 1043
    invoke-static {v0, p0}, Lcn/leancloud/LCObject;->saveAll(Lcn/leancloud/LCUser;Ljava/util/Collection;)V

    return-void
.end method

.method public static saveAllInBackground(Lcn/leancloud/LCUser;Ljava/util/Collection;)Lio/reactivex/Observable;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcn/leancloud/LCUser;",
            "Ljava/util/Collection<",
            "+",
            "Lcn/leancloud/LCObject;",
            ">;)",
            "Lio/reactivex/Observable<",
            "Lcn/leancloud/json/JSONArray;",
            ">;"
        }
    .end annotation

    if-eqz p1, :cond_41

    .line 1088
    invoke-interface {p1}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_9

    goto :goto_41

    .line 1092
    :cond_9
    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_d
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_33

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcn/leancloud/LCObject;

    .line 1093
    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    .line 1094
    invoke-virtual {v1, v2}, Lcn/leancloud/LCObject;->hasCircleReference(Ljava/util/Map;)Z

    move-result v1

    if-eqz v1, :cond_d

    .line 1095
    new-instance p0, Lcn/leancloud/LCException;

    const p1, 0x186a1

    const-string v0, "Found a circular dependency when saving."

    invoke-direct {p0, p1, v0}, Lcn/leancloud/LCException;-><init>(ILjava/lang/String;)V

    invoke-static {p0}, Lio/reactivex/Observable;->error(Ljava/lang/Throwable;)Lio/reactivex/Observable;

    move-result-object p0

    return-object p0

    .line 1098
    :cond_33
    invoke-static {p1}, Lcn/leancloud/LCObject;->extractSaveAheadFiles(Ljava/util/Collection;)Lio/reactivex/Observable;

    move-result-object v0

    .line 1099
    new-instance v1, Lcn/leancloud/LCObject$7;

    invoke-direct {v1, p0, p1}, Lcn/leancloud/LCObject$7;-><init>(Lcn/leancloud/LCUser;Ljava/util/Collection;)V

    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->flatMap(Lio/reactivex/functions/Function;)Lio/reactivex/Observable;

    move-result-object p0

    return-object p0

    :cond_41
    :goto_41
    const/4 p0, 0x0

    .line 1089
    invoke-static {p0}, Lcn/leancloud/json/JSONArray$Builder;->create(Ljava/util/List;)Lcn/leancloud/json/JSONArray;

    move-result-object p0

    .line 1090
    invoke-static {p0}, Lio/reactivex/Observable;->just(Ljava/lang/Object;)Lio/reactivex/Observable;

    move-result-object p0

    return-object p0
.end method

.method public static saveAllInBackground(Ljava/util/Collection;)Lio/reactivex/Observable;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "+",
            "Lcn/leancloud/LCObject;",
            ">;)",
            "Lio/reactivex/Observable<",
            "Lcn/leancloud/json/JSONArray;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x0

    .line 1075
    invoke-static {v0, p0}, Lcn/leancloud/LCObject;->saveAllInBackground(Lcn/leancloud/LCUser;Ljava/util/Collection;)Lio/reactivex/Observable;

    move-result-object p0

    return-object p0
.end method

.method private saveSelfOperations(Lcn/leancloud/LCUser;Lcn/leancloud/LCSaveOption;)Lio/reactivex/Observable;
    .registers 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcn/leancloud/LCUser;",
            "Lcn/leancloud/LCSaveOption;",
            ")",
            "Lio/reactivex/Observable<",
            "+",
            "Lcn/leancloud/LCObject;",
            ">;"
        }
    .end annotation

    if-eqz p2, :cond_5

    .line 847
    iget-boolean v0, p2, Lcn/leancloud/LCSaveOption;->fetchWhenSave:Z

    goto :goto_9

    :cond_5
    invoke-virtual {p0}, Lcn/leancloud/LCObject;->isFetchWhenSave()Z

    move-result v0

    :goto_9
    if-eqz p2, :cond_32

    .line 849
    iget-object v1, p2, Lcn/leancloud/LCSaveOption;->matchQuery:Lcn/leancloud/LCQuery;

    if-eqz v1, :cond_32

    .line 850
    invoke-virtual {p0}, Lcn/leancloud/LCObject;->getClassName()Ljava/lang/String;

    move-result-object v1

    .line 851
    invoke-static {v1}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_32

    iget-object v2, p2, Lcn/leancloud/LCSaveOption;->matchQuery:Lcn/leancloud/LCQuery;

    invoke-virtual {v2}, Lcn/leancloud/LCQuery;->getClassName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_32

    .line 852
    new-instance p1, Lcn/leancloud/LCException;

    const/4 p2, 0x0

    const-string v0, "AVObject class inconsistant with AVQuery in AVSaveOption"

    invoke-direct {p1, p2, v0}, Lcn/leancloud/LCException;-><init>(ILjava/lang/String;)V

    invoke-static {p1}, Lio/reactivex/Observable;->error(Ljava/lang/Throwable;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1

    .line 856
    :cond_32
    invoke-virtual {p0}, Lcn/leancloud/LCObject;->generateChangedParam()Lcn/leancloud/json/JSONObject;

    move-result-object v6

    .line 857
    sget-object v1, Lcn/leancloud/LCObject;->logger:Lcn/leancloud/LCLogger;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "saveObject param: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6}, Lcn/leancloud/json/JSONObject;->toJSONString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcn/leancloud/LCLogger;->d(Ljava/lang/String;)V

    .line 859
    invoke-virtual {p0}, Lcn/leancloud/LCObject;->getObjectId()Ljava/lang/String;

    move-result-object v5

    .line 861
    invoke-direct {p0}, Lcn/leancloud/LCObject;->needBatchMode()Z

    move-result v2

    if-eqz v2, :cond_9d

    const-string p2, "Caution: batch mode will ignore fetchWhenSave flag and matchQuery."

    .line 862
    invoke-virtual {v1, p2}, Lcn/leancloud/LCLogger;->w(Ljava/lang/String;)V

    .line 863
    invoke-static {v5}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_8b

    .line 864
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "request payload: "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6}, Lcn/leancloud/json/JSONObject;->toJSONString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v1, p2}, Lcn/leancloud/LCLogger;->d(Ljava/lang/String;)V

    .line 865
    invoke-static {}, Lcn/leancloud/core/PaasClient;->getStorageClient()Lcn/leancloud/core/StorageClient;

    move-result-object p2

    invoke-virtual {p2, p1, v6}, Lcn/leancloud/core/StorageClient;->batchSave(Lcn/leancloud/LCUser;Lcn/leancloud/json/JSONObject;)Lio/reactivex/Observable;

    move-result-object p1

    new-instance p2, Lcn/leancloud/LCObject$1;

    invoke-direct {p2, p0}, Lcn/leancloud/LCObject$1;-><init>(Lcn/leancloud/LCObject;)V

    invoke-virtual {p1, p2}, Lio/reactivex/Observable;->map(Lio/reactivex/functions/Function;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1

    .line 880
    :cond_8b
    invoke-static {}, Lcn/leancloud/core/PaasClient;->getStorageClient()Lcn/leancloud/core/StorageClient;

    move-result-object p2

    invoke-virtual {p2, p1, v6}, Lcn/leancloud/core/StorageClient;->batchUpdate(Lcn/leancloud/LCUser;Lcn/leancloud/json/JSONObject;)Lio/reactivex/Observable;

    move-result-object p1

    new-instance p2, Lcn/leancloud/LCObject$2;

    invoke-direct {p2, p0, v5}, Lcn/leancloud/LCObject$2;-><init>(Lcn/leancloud/LCObject;Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Lio/reactivex/Observable;->map(Lio/reactivex/functions/Function;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1

    :cond_9d
    if-eqz p2, :cond_b0

    .line 896
    iget-object v1, p2, Lcn/leancloud/LCSaveOption;->matchQuery:Lcn/leancloud/LCQuery;

    if-eqz v1, :cond_b0

    .line 897
    iget-object p2, p2, Lcn/leancloud/LCSaveOption;->matchQuery:Lcn/leancloud/LCQuery;

    iget-object p2, p2, Lcn/leancloud/LCQuery;->conditions:Lcn/leancloud/query/QueryConditions;

    invoke-virtual {p2}, Lcn/leancloud/query/QueryConditions;->compileWhereOperationMap()Ljava/util/Map;

    move-result-object p2

    .line 898
    invoke-static {p2}, Lcn/leancloud/json/JSONObject$Builder;->create(Ljava/util/Map;)Lcn/leancloud/json/JSONObject;

    move-result-object p2

    goto :goto_b1

    :cond_b0
    const/4 p2, 0x0

    .line 900
    :goto_b1
    iget-boolean v1, p0, Lcn/leancloud/LCObject;->totallyOverwrite:Z

    if-eqz v1, :cond_d0

    .line 901
    invoke-static {}, Lcn/leancloud/core/PaasClient;->getStorageClient()Lcn/leancloud/core/StorageClient;

    move-result-object v1

    .line 902
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    iget-object v4, p0, Lcn/leancloud/LCObject;->endpointClassName:Ljava/lang/String;

    move-object v2, p1

    move v7, v0

    move-object v8, p2

    .line 901
    invoke-virtual/range {v1 .. v8}, Lcn/leancloud/core/StorageClient;->saveWholeObject(Lcn/leancloud/LCUser;Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;Lcn/leancloud/json/JSONObject;ZLcn/leancloud/json/JSONObject;)Lio/reactivex/Observable;

    move-result-object p1

    new-instance p2, Lcn/leancloud/LCObject$3;

    invoke-direct {p2, p0, v0}, Lcn/leancloud/LCObject$3;-><init>(Lcn/leancloud/LCObject;Z)V

    .line 904
    invoke-virtual {p1, p2}, Lio/reactivex/Observable;->map(Lio/reactivex/functions/Function;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1

    .line 912
    :cond_d0
    invoke-static {v5}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_ee

    .line 913
    invoke-static {}, Lcn/leancloud/core/PaasClient;->getStorageClient()Lcn/leancloud/core/StorageClient;

    move-result-object v1

    iget-object v3, p0, Lcn/leancloud/LCObject;->className:Ljava/lang/String;

    move-object v2, p1

    move-object v4, v6

    move v5, v0

    move-object v6, p2

    invoke-virtual/range {v1 .. v6}, Lcn/leancloud/core/StorageClient;->createObject(Lcn/leancloud/LCUser;Ljava/lang/String;Lcn/leancloud/json/JSONObject;ZLcn/leancloud/json/JSONObject;)Lio/reactivex/Observable;

    move-result-object p1

    new-instance p2, Lcn/leancloud/LCObject$4;

    invoke-direct {p2, p0, v0}, Lcn/leancloud/LCObject$4;-><init>(Lcn/leancloud/LCObject;Z)V

    .line 915
    invoke-virtual {p1, p2}, Lio/reactivex/Observable;->map(Lio/reactivex/functions/Function;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1

    .line 924
    :cond_ee
    invoke-static {}, Lcn/leancloud/core/PaasClient;->getStorageClient()Lcn/leancloud/core/StorageClient;

    move-result-object v1

    iget-object v3, p0, Lcn/leancloud/LCObject;->className:Ljava/lang/String;

    .line 925
    invoke-virtual {p0}, Lcn/leancloud/LCObject;->getObjectId()Ljava/lang/String;

    move-result-object v4

    move-object v2, p1

    move-object v5, v6

    move v6, v0

    move-object v7, p2

    .line 924
    invoke-virtual/range {v1 .. v7}, Lcn/leancloud/core/StorageClient;->saveObject(Lcn/leancloud/LCUser;Ljava/lang/String;Ljava/lang/String;Lcn/leancloud/json/JSONObject;ZLcn/leancloud/json/JSONObject;)Lio/reactivex/Observable;

    move-result-object p1

    new-instance p2, Lcn/leancloud/LCObject$5;

    invoke-direct {p2, p0, v0}, Lcn/leancloud/LCObject$5;-><init>(Lcn/leancloud/LCObject;Z)V

    .line 926
    invoke-virtual {p1, p2}, Lio/reactivex/Observable;->map(Lio/reactivex/functions/Function;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1
.end method

.method protected static verifyInternalId(Ljava/lang/String;)Z
    .registers 2

    const-string v0, "^[\\da-z][\\d-a-z]*$"

    .line 208
    invoke-static {v0, p0}, Ljava/util/regex/Pattern;->matches(Ljava/lang/String;Ljava/lang/CharSequence;)Z

    move-result p0

    return p0
.end method


# virtual methods
.method public abortOperations()V
    .registers 3

    .line 670
    iget-boolean v0, p0, Lcn/leancloud/LCObject;->totallyOverwrite:Z

    if-eqz v0, :cond_b

    .line 671
    sget-object v0, Lcn/leancloud/LCObject;->logger:Lcn/leancloud/LCLogger;

    const-string v1, "Can\'t abort modify operations under TotalOverWrite mode."

    invoke-virtual {v0, v1}, Lcn/leancloud/LCLogger;->w(Ljava/lang/String;)V

    .line 673
    :cond_b
    iget-object v0, p0, Lcn/leancloud/LCObject;->operations:Ljava/util/concurrent/ConcurrentMap;

    invoke-interface {v0}, Ljava/util/concurrent/ConcurrentMap;->clear()V

    return-void
.end method

.method public add(Ljava/lang/String;Ljava/lang/Object;)V
    .registers 5

    .line 517
    invoke-virtual {p0, p1}, Lcn/leancloud/LCObject;->validFieldName(Ljava/lang/String;)V

    .line 518
    sget-object v0, Lcn/leancloud/ops/OperationBuilder;->gBuilder:Lcn/leancloud/ops/OperationBuilder;

    sget-object v1, Lcn/leancloud/ops/OperationBuilder$OperationType;->Add:Lcn/leancloud/ops/OperationBuilder$OperationType;

    invoke-virtual {v0, v1, p1, p2}, Lcn/leancloud/ops/OperationBuilder;->create(Lcn/leancloud/ops/OperationBuilder$OperationType;Ljava/lang/String;Ljava/lang/Object;)Lcn/leancloud/ops/BaseOperation;

    move-result-object p1

    .line 519
    invoke-virtual {p0, p1}, Lcn/leancloud/LCObject;->addNewOperation(Lcn/leancloud/ops/ObjectFieldOperation;)V

    return-void
.end method

.method public addAll(Ljava/lang/String;Ljava/util/Collection;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Collection<",
            "*>;)V"
        }
    .end annotation

    .line 528
    invoke-virtual {p0, p1}, Lcn/leancloud/LCObject;->validFieldName(Ljava/lang/String;)V

    .line 529
    sget-object v0, Lcn/leancloud/ops/OperationBuilder;->gBuilder:Lcn/leancloud/ops/OperationBuilder;

    sget-object v1, Lcn/leancloud/ops/OperationBuilder$OperationType;->Add:Lcn/leancloud/ops/OperationBuilder$OperationType;

    invoke-virtual {v0, v1, p1, p2}, Lcn/leancloud/ops/OperationBuilder;->create(Lcn/leancloud/ops/OperationBuilder$OperationType;Ljava/lang/String;Ljava/lang/Object;)Lcn/leancloud/ops/BaseOperation;

    move-result-object p1

    .line 530
    invoke-virtual {p0, p1}, Lcn/leancloud/LCObject;->addNewOperation(Lcn/leancloud/ops/ObjectFieldOperation;)V

    return-void
.end method

.method public addAllUnique(Ljava/lang/String;Ljava/util/Collection;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Collection<",
            "*>;)V"
        }
    .end annotation

    .line 550
    invoke-virtual {p0, p1}, Lcn/leancloud/LCObject;->validFieldName(Ljava/lang/String;)V

    .line 551
    sget-object v0, Lcn/leancloud/ops/OperationBuilder;->gBuilder:Lcn/leancloud/ops/OperationBuilder;

    sget-object v1, Lcn/leancloud/ops/OperationBuilder$OperationType;->AddUnique:Lcn/leancloud/ops/OperationBuilder$OperationType;

    invoke-virtual {v0, v1, p1, p2}, Lcn/leancloud/ops/OperationBuilder;->create(Lcn/leancloud/ops/OperationBuilder$OperationType;Ljava/lang/String;Ljava/lang/Object;)Lcn/leancloud/ops/BaseOperation;

    move-result-object p1

    .line 552
    invoke-virtual {p0, p1}, Lcn/leancloud/LCObject;->addNewOperation(Lcn/leancloud/ops/ObjectFieldOperation;)V

    return-void
.end method

.method protected addNewOperation(Lcn/leancloud/ops/ObjectFieldOperation;)V
    .registers 5

    if-nez p1, :cond_3

    return-void

    .line 684
    :cond_3
    iget-boolean v0, p0, Lcn/leancloud/LCObject;->totallyOverwrite:Z

    if-eqz v0, :cond_41

    const-string v0, "Delete"

    .line 685
    invoke-interface {p1}, Lcn/leancloud/ops/ObjectFieldOperation;->getOperation()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1d

    .line 686
    iget-object v0, p0, Lcn/leancloud/LCObject;->serverData:Ljava/util/concurrent/ConcurrentMap;

    invoke-interface {p1}, Lcn/leancloud/ops/ObjectFieldOperation;->getField()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/concurrent/ConcurrentMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_68

    .line 688
    :cond_1d
    iget-object v0, p0, Lcn/leancloud/LCObject;->serverData:Ljava/util/concurrent/ConcurrentMap;

    invoke-interface {p1}, Lcn/leancloud/ops/ObjectFieldOperation;->getField()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/concurrent/ConcurrentMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 689
    invoke-interface {p1, v0}, Lcn/leancloud/ops/ObjectFieldOperation;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_37

    .line 691
    iget-object v0, p0, Lcn/leancloud/LCObject;->serverData:Ljava/util/concurrent/ConcurrentMap;

    invoke-interface {p1}, Lcn/leancloud/ops/ObjectFieldOperation;->getField()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/concurrent/ConcurrentMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_68

    .line 693
    :cond_37
    iget-object v1, p0, Lcn/leancloud/LCObject;->serverData:Ljava/util/concurrent/ConcurrentMap;

    invoke-interface {p1}, Lcn/leancloud/ops/ObjectFieldOperation;->getField()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v1, p1, v0}, Ljava/util/concurrent/ConcurrentMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_68

    .line 698
    :cond_41
    iget-object v0, p0, Lcn/leancloud/LCObject;->operations:Ljava/util/concurrent/ConcurrentMap;

    invoke-interface {p1}, Lcn/leancloud/ops/ObjectFieldOperation;->getField()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/concurrent/ConcurrentMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5a

    .line 699
    iget-object v0, p0, Lcn/leancloud/LCObject;->operations:Ljava/util/concurrent/ConcurrentMap;

    invoke-interface {p1}, Lcn/leancloud/ops/ObjectFieldOperation;->getField()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/concurrent/ConcurrentMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcn/leancloud/ops/ObjectFieldOperation;

    goto :goto_5b

    :cond_5a
    const/4 v0, 0x0

    .line 701
    :goto_5b
    iget-object v1, p0, Lcn/leancloud/LCObject;->operations:Ljava/util/concurrent/ConcurrentMap;

    invoke-interface {p1}, Lcn/leancloud/ops/ObjectFieldOperation;->getField()Ljava/lang/String;

    move-result-object v2

    invoke-interface {p1, v0}, Lcn/leancloud/ops/ObjectFieldOperation;->merge(Lcn/leancloud/ops/ObjectFieldOperation;)Lcn/leancloud/ops/ObjectFieldOperation;

    move-result-object p1

    invoke-interface {v1, v2, p1}, Ljava/util/concurrent/ConcurrentMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :goto_68
    return-void
.end method

.method addRelation(Lcn/leancloud/LCObject;Ljava/lang/String;)V
    .registers 5

    .line 463
    invoke-virtual {p0, p2}, Lcn/leancloud/LCObject;->validFieldName(Ljava/lang/String;)V

    .line 464
    sget-object v0, Lcn/leancloud/ops/OperationBuilder;->gBuilder:Lcn/leancloud/ops/OperationBuilder;

    sget-object v1, Lcn/leancloud/ops/OperationBuilder$OperationType;->AddRelation:Lcn/leancloud/ops/OperationBuilder$OperationType;

    invoke-virtual {v0, v1, p2, p1}, Lcn/leancloud/ops/OperationBuilder;->create(Lcn/leancloud/ops/OperationBuilder$OperationType;Ljava/lang/String;Ljava/lang/Object;)Lcn/leancloud/ops/BaseOperation;

    move-result-object p1

    .line 465
    invoke-virtual {p0, p1}, Lcn/leancloud/LCObject;->addNewOperation(Lcn/leancloud/ops/ObjectFieldOperation;)V

    return-void
.end method

.method public addUnique(Ljava/lang/String;Ljava/lang/Object;)V
    .registers 5

    .line 539
    invoke-virtual {p0, p1}, Lcn/leancloud/LCObject;->validFieldName(Ljava/lang/String;)V

    .line 540
    sget-object v0, Lcn/leancloud/ops/OperationBuilder;->gBuilder:Lcn/leancloud/ops/OperationBuilder;

    sget-object v1, Lcn/leancloud/ops/OperationBuilder$OperationType;->AddUnique:Lcn/leancloud/ops/OperationBuilder$OperationType;

    invoke-virtual {v0, v1, p1, p2}, Lcn/leancloud/ops/OperationBuilder;->create(Lcn/leancloud/ops/OperationBuilder$OperationType;Ljava/lang/String;Ljava/lang/Object;)Lcn/leancloud/ops/BaseOperation;

    move-result-object p1

    .line 541
    invoke-virtual {p0, p1}, Lcn/leancloud/LCObject;->addNewOperation(Lcn/leancloud/ops/ObjectFieldOperation;)V

    return-void
.end method

.method public bitAnd(Ljava/lang/String;J)V
    .registers 6

    .line 638
    invoke-virtual {p0, p1}, Lcn/leancloud/LCObject;->validFieldName(Ljava/lang/String;)V

    .line 639
    sget-object v0, Lcn/leancloud/ops/OperationBuilder;->gBuilder:Lcn/leancloud/ops/OperationBuilder;

    sget-object v1, Lcn/leancloud/ops/OperationBuilder$OperationType;->BitAnd:Lcn/leancloud/ops/OperationBuilder$OperationType;

    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    invoke-virtual {v0, v1, p1, p2}, Lcn/leancloud/ops/OperationBuilder;->create(Lcn/leancloud/ops/OperationBuilder$OperationType;Ljava/lang/String;Ljava/lang/Object;)Lcn/leancloud/ops/BaseOperation;

    move-result-object p1

    .line 640
    invoke-virtual {p0, p1}, Lcn/leancloud/LCObject;->addNewOperation(Lcn/leancloud/ops/ObjectFieldOperation;)V

    return-void
.end method

.method public bitOr(Ljava/lang/String;J)V
    .registers 6

    .line 649
    invoke-virtual {p0, p1}, Lcn/leancloud/LCObject;->validFieldName(Ljava/lang/String;)V

    .line 650
    sget-object v0, Lcn/leancloud/ops/OperationBuilder;->gBuilder:Lcn/leancloud/ops/OperationBuilder;

    sget-object v1, Lcn/leancloud/ops/OperationBuilder$OperationType;->BitOr:Lcn/leancloud/ops/OperationBuilder$OperationType;

    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    invoke-virtual {v0, v1, p1, p2}, Lcn/leancloud/ops/OperationBuilder;->create(Lcn/leancloud/ops/OperationBuilder$OperationType;Ljava/lang/String;Ljava/lang/Object;)Lcn/leancloud/ops/BaseOperation;

    move-result-object p1

    .line 651
    invoke-virtual {p0, p1}, Lcn/leancloud/LCObject;->addNewOperation(Lcn/leancloud/ops/ObjectFieldOperation;)V

    return-void
.end method

.method public bitXor(Ljava/lang/String;J)V
    .registers 6

    .line 660
    invoke-virtual {p0, p1}, Lcn/leancloud/LCObject;->validFieldName(Ljava/lang/String;)V

    .line 661
    sget-object v0, Lcn/leancloud/ops/OperationBuilder;->gBuilder:Lcn/leancloud/ops/OperationBuilder;

    sget-object v1, Lcn/leancloud/ops/OperationBuilder$OperationType;->BitXor:Lcn/leancloud/ops/OperationBuilder$OperationType;

    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    invoke-virtual {v0, v1, p1, p2}, Lcn/leancloud/ops/OperationBuilder;->create(Lcn/leancloud/ops/OperationBuilder$OperationType;Ljava/lang/String;Ljava/lang/Object;)Lcn/leancloud/ops/BaseOperation;

    move-result-object p1

    .line 662
    invoke-virtual {p0, p1}, Lcn/leancloud/LCObject;->addNewOperation(Lcn/leancloud/ops/ObjectFieldOperation;)V

    return-void
.end method

.method public containsKey(Ljava/lang/String;)Z
    .registers 3

    .line 221
    iget-object v0, p0, Lcn/leancloud/LCObject;->serverData:Ljava/util/concurrent/ConcurrentMap;

    invoke-interface {v0, p1}, Ljava/util/concurrent/ConcurrentMap;->containsKey(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public decrement(Ljava/lang/String;)V
    .registers 3

    const/4 v0, 0x1

    .line 618
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lcn/leancloud/LCObject;->decrement(Ljava/lang/String;Ljava/lang/Number;)V

    return-void
.end method

.method public decrement(Ljava/lang/String;Ljava/lang/Number;)V
    .registers 5

    .line 627
    invoke-virtual {p0, p1}, Lcn/leancloud/LCObject;->validFieldName(Ljava/lang/String;)V

    .line 628
    sget-object v0, Lcn/leancloud/ops/OperationBuilder;->gBuilder:Lcn/leancloud/ops/OperationBuilder;

    sget-object v1, Lcn/leancloud/ops/OperationBuilder$OperationType;->Decrement:Lcn/leancloud/ops/OperationBuilder$OperationType;

    invoke-virtual {v0, v1, p1, p2}, Lcn/leancloud/ops/OperationBuilder;->create(Lcn/leancloud/ops/OperationBuilder$OperationType;Ljava/lang/String;Ljava/lang/Object;)Lcn/leancloud/ops/BaseOperation;

    move-result-object p1

    .line 629
    invoke-virtual {p0, p1}, Lcn/leancloud/LCObject;->addNewOperation(Lcn/leancloud/ops/ObjectFieldOperation;)V

    return-void
.end method

.method public delete()V
    .registers 2

    const/4 v0, 0x0

    .line 1294
    invoke-virtual {p0, v0}, Lcn/leancloud/LCObject;->delete(Lcn/leancloud/LCUser;)V

    return-void
.end method

.method public delete(Lcn/leancloud/LCUser;)V
    .registers 2

    .line 1304
    invoke-virtual {p0, p1}, Lcn/leancloud/LCObject;->deleteInBackground(Lcn/leancloud/LCUser;)Lio/reactivex/Observable;

    move-result-object p1

    invoke-virtual {p1}, Lio/reactivex/Observable;->blockingSubscribe()V

    return-void
.end method

.method public deleteEventually()V
    .registers 2

    const/4 v0, 0x0

    .line 1215
    invoke-virtual {p0, v0}, Lcn/leancloud/LCObject;->deleteEventually(Lcn/leancloud/LCUser;)V

    return-void
.end method

.method public deleteEventually(Lcn/leancloud/LCUser;)V
    .registers 3

    .line 1225
    invoke-virtual {p0}, Lcn/leancloud/LCObject;->getObjectId()Ljava/lang/String;

    move-result-object v0

    .line 1226
    invoke-static {v0}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_12

    .line 1227
    sget-object p1, Lcn/leancloud/LCObject;->logger:Lcn/leancloud/LCLogger;

    const-string v0, "objectId is empty, you couldn\'t delete a persistent object."

    invoke-virtual {p1, v0}, Lcn/leancloud/LCLogger;->w(Ljava/lang/String;)V

    return-void

    .line 1230
    :cond_12
    invoke-static {}, Lcn/leancloud/core/AppConfiguration;->getGlobalNetworkingDetector()Lcn/leancloud/network/NetworkingDetector;

    move-result-object v0

    if-eqz v0, :cond_2b

    .line 1231
    invoke-interface {v0}, Lcn/leancloud/network/NetworkingDetector;->isConnected()Z

    move-result v0

    if-eqz v0, :cond_2b

    .line 1232
    invoke-virtual {p0, p1}, Lcn/leancloud/LCObject;->deleteInBackground(Lcn/leancloud/LCUser;)Lio/reactivex/Observable;

    move-result-object p1

    new-instance v0, Lcn/leancloud/LCObject$9;

    invoke-direct {v0, p0}, Lcn/leancloud/LCObject$9;-><init>(Lcn/leancloud/LCObject;)V

    invoke-virtual {p1, v0}, Lio/reactivex/Observable;->subscribe(Lio/reactivex/Observer;)V

    goto :goto_2f

    :cond_2b
    const/4 p1, 0x1

    .line 1259
    invoke-direct {p0, p1}, Lcn/leancloud/LCObject;->add2ArchivedRequest(Z)V

    :goto_2f
    return-void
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

    const/4 v0, 0x0

    .line 1268
    invoke-virtual {p0, v0}, Lcn/leancloud/LCObject;->deleteInBackground(Lcn/leancloud/LCUser;)Lio/reactivex/Observable;

    move-result-object v0

    return-object v0
.end method

.method public deleteInBackground(Lcn/leancloud/LCUser;)Lio/reactivex/Observable;
    .registers 6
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

    .line 1279
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 1280
    iget-object v1, p0, Lcn/leancloud/LCObject;->ignoreHooks:Ljava/util/Set;

    invoke-interface {v1}, Ljava/util/Set;->size()I

    move-result v1

    if-lez v1, :cond_14

    const-string v1, "__ignore_hooks"

    .line 1281
    iget-object v2, p0, Lcn/leancloud/LCObject;->ignoreHooks:Ljava/util/Set;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1283
    :cond_14
    iget-boolean v1, p0, Lcn/leancloud/LCObject;->totallyOverwrite:Z

    if-eqz v1, :cond_27

    .line 1284
    invoke-static {}, Lcn/leancloud/core/PaasClient;->getStorageClient()Lcn/leancloud/core/StorageClient;

    move-result-object v1

    iget-object v2, p0, Lcn/leancloud/LCObject;->endpointClassName:Ljava/lang/String;

    .line 1285
    invoke-virtual {p0}, Lcn/leancloud/LCObject;->getObjectId()Ljava/lang/String;

    move-result-object v3

    .line 1284
    invoke-virtual {v1, p1, v2, v3, v0}, Lcn/leancloud/core/StorageClient;->deleteWholeObject(Lcn/leancloud/LCUser;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1

    .line 1287
    :cond_27
    invoke-static {}, Lcn/leancloud/core/PaasClient;->getStorageClient()Lcn/leancloud/core/StorageClient;

    move-result-object v1

    iget-object v2, p0, Lcn/leancloud/LCObject;->className:Ljava/lang/String;

    invoke-virtual {p0}, Lcn/leancloud/LCObject;->getObjectId()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, p1, v2, v3, v0}, Lcn/leancloud/core/StorageClient;->deleteObject(Lcn/leancloud/LCUser;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1
.end method

.method public disableAfterHook()V
    .registers 5

    .line 1792
    iget-object v0, p0, Lcn/leancloud/LCObject;->ignoreHooks:Ljava/util/Set;

    const/4 v1, 0x3

    new-array v1, v1, [Lcn/leancloud/LCObject$Hook;

    const/4 v2, 0x0

    sget-object v3, Lcn/leancloud/LCObject$Hook;->afterSave:Lcn/leancloud/LCObject$Hook;

    aput-object v3, v1, v2

    const/4 v2, 0x1

    sget-object v3, Lcn/leancloud/LCObject$Hook;->afterUpdate:Lcn/leancloud/LCObject$Hook;

    aput-object v3, v1, v2

    const/4 v2, 0x2

    sget-object v3, Lcn/leancloud/LCObject$Hook;->afterDelete:Lcn/leancloud/LCObject$Hook;

    aput-object v3, v1, v2

    invoke-static {v0, v1}, Ljava/util/Collections;->addAll(Ljava/util/Collection;[Ljava/lang/Object;)Z

    return-void
.end method

.method public disableBeforeHook()V
    .registers 5

    .line 1785
    iget-object v0, p0, Lcn/leancloud/LCObject;->ignoreHooks:Ljava/util/Set;

    const/4 v1, 0x3

    new-array v1, v1, [Lcn/leancloud/LCObject$Hook;

    const/4 v2, 0x0

    sget-object v3, Lcn/leancloud/LCObject$Hook;->beforeSave:Lcn/leancloud/LCObject$Hook;

    aput-object v3, v1, v2

    const/4 v2, 0x1

    sget-object v3, Lcn/leancloud/LCObject$Hook;->beforeUpdate:Lcn/leancloud/LCObject$Hook;

    aput-object v3, v1, v2

    const/4 v2, 0x2

    sget-object v3, Lcn/leancloud/LCObject$Hook;->beforeDelete:Lcn/leancloud/LCObject$Hook;

    aput-object v3, v1, v2

    invoke-static {v0, v1}, Ljava/util/Collections;->addAll(Ljava/util/Collection;[Ljava/lang/Object;)Z

    return-void
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    .line 1826
    :cond_4
    instance-of v1, p1, Lcn/leancloud/LCObject;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    .line 1827
    :cond_a
    check-cast p1, Lcn/leancloud/LCObject;

    .line 1828
    invoke-virtual {p0}, Lcn/leancloud/LCObject;->isFetchWhenSave()Z

    move-result v1

    invoke-virtual {p1}, Lcn/leancloud/LCObject;->isFetchWhenSave()Z

    move-result v3

    if-ne v1, v3, :cond_47

    .line 1829
    invoke-virtual {p0}, Lcn/leancloud/LCObject;->getClassName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1}, Lcn/leancloud/LCObject;->getClassName()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_47

    .line 1830
    invoke-virtual {p0}, Lcn/leancloud/LCObject;->getServerData()Ljava/util/concurrent/ConcurrentMap;

    move-result-object v1

    invoke-virtual {p1}, Lcn/leancloud/LCObject;->getServerData()Ljava/util/concurrent/ConcurrentMap;

    move-result-object v3

    invoke-static {v1, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_47

    iget-object v1, p0, Lcn/leancloud/LCObject;->operations:Ljava/util/concurrent/ConcurrentMap;

    iget-object v3, p1, Lcn/leancloud/LCObject;->operations:Ljava/util/concurrent/ConcurrentMap;

    .line 1831
    invoke-static {v1, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_47

    iget-object v1, p0, Lcn/leancloud/LCObject;->acl:Lcn/leancloud/LCACL;

    iget-object p1, p1, Lcn/leancloud/LCObject;->acl:Lcn/leancloud/LCACL;

    .line 1832
    invoke-static {v1, p1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_47

    goto :goto_48

    :cond_47
    move v0, v2

    :goto_48
    return v0
.end method

.method protected extractCascadingObjects(Ljava/lang/Object;)Ljava/util/List;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            ")",
            "Ljava/util/List<",
            "Lcn/leancloud/LCObject;",
            ">;"
        }
    .end annotation

    .line 785
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 786
    instance-of v1, p1, Lcn/leancloud/LCObject;

    if-eqz v1, :cond_1a

    move-object v1, p1

    check-cast v1, Lcn/leancloud/LCObject;

    invoke-virtual {v1}, Lcn/leancloud/LCObject;->getObjectId()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1a

    .line 787
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_3c

    .line 788
    :cond_1a
    instance-of v1, p1, Ljava/util/Collection;

    if-eqz v1, :cond_3c

    .line 789
    check-cast p1, Ljava/util/Collection;

    invoke-interface {p1}, Ljava/util/Collection;->toArray()[Ljava/lang/Object;

    move-result-object p1

    array-length v1, p1

    const/4 v2, 0x0

    :goto_26
    if-ge v2, v1, :cond_3c

    aget-object v3, p1, v2

    .line 790
    invoke-virtual {p0, v3}, Lcn/leancloud/LCObject;->extractCascadingObjects(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v3

    if-eqz v3, :cond_39

    .line 791
    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_39

    .line 792
    invoke-interface {v0, v3}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    :cond_39
    add-int/lit8 v2, v2, 0x1

    goto :goto_26

    :cond_3c
    :goto_3c
    return-object v0
.end method

.method protected extractUnsavedFiles(Ljava/lang/Object;)Ljava/util/List;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            ")",
            "Ljava/util/List<",
            "Lcn/leancloud/LCFile;",
            ">;"
        }
    .end annotation

    .line 811
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 812
    instance-of v1, p1, Lcn/leancloud/LCFile;

    if-eqz v1, :cond_1a

    move-object v1, p1

    check-cast v1, Lcn/leancloud/LCFile;

    invoke-virtual {v1}, Lcn/leancloud/LCFile;->getObjectId()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1a

    .line 813
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_3c

    .line 814
    :cond_1a
    instance-of v1, p1, Ljava/util/Collection;

    if-eqz v1, :cond_3c

    .line 815
    check-cast p1, Ljava/util/Collection;

    invoke-interface {p1}, Ljava/util/Collection;->toArray()[Ljava/lang/Object;

    move-result-object p1

    array-length v1, p1

    const/4 v2, 0x0

    :goto_26
    if-ge v2, v1, :cond_3c

    aget-object v3, p1, v2

    .line 816
    invoke-virtual {p0, v3}, Lcn/leancloud/LCObject;->extractUnsavedFiles(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v3

    if-eqz v3, :cond_39

    .line 817
    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_39

    .line 818
    invoke-interface {v0, v3}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    :cond_39
    add-int/lit8 v2, v2, 0x1

    goto :goto_26

    :cond_3c
    :goto_3c
    return-object v0
.end method

.method public fetch()Lcn/leancloud/LCObject;
    .registers 2

    const/4 v0, 0x0

    .line 1483
    invoke-virtual {p0, v0}, Lcn/leancloud/LCObject;->fetch(Ljava/lang/String;)Lcn/leancloud/LCObject;

    move-result-object v0

    return-object v0
.end method

.method public fetch(Lcn/leancloud/LCUser;Ljava/lang/String;)Lcn/leancloud/LCObject;
    .registers 3

    .line 1504
    invoke-virtual {p0, p1, p2}, Lcn/leancloud/LCObject;->refresh(Lcn/leancloud/LCUser;Ljava/lang/String;)V

    return-object p0
.end method

.method public fetch(Ljava/lang/String;)Lcn/leancloud/LCObject;
    .registers 3

    const/4 v0, 0x0

    .line 1492
    invoke-virtual {p0, v0, p1}, Lcn/leancloud/LCObject;->fetch(Lcn/leancloud/LCUser;Ljava/lang/String;)Lcn/leancloud/LCObject;

    move-result-object p1

    return-object p1
.end method

.method public fetchIfNeeded()Lcn/leancloud/LCObject;
    .registers 2

    .line 1579
    invoke-virtual {p0}, Lcn/leancloud/LCObject;->fetchIfNeededInBackground()Lio/reactivex/Observable;

    move-result-object v0

    invoke-virtual {v0}, Lio/reactivex/Observable;->blockingSubscribe()V

    return-object p0
.end method

.method public fetchIfNeededInBackground()Lio/reactivex/Observable;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lio/reactivex/Observable<",
            "Lcn/leancloud/LCObject;",
            ">;"
        }
    .end annotation

    .line 1542
    invoke-virtual {p0}, Lcn/leancloud/LCObject;->getObjectId()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_18

    iget-object v0, p0, Lcn/leancloud/LCObject;->serverData:Ljava/util/concurrent/ConcurrentMap;

    invoke-interface {v0}, Ljava/util/concurrent/ConcurrentMap;->size()I

    move-result v0

    const/4 v1, 0x1

    if-le v0, v1, :cond_18

    .line 1543
    invoke-static {p0}, Lio/reactivex/Observable;->just(Ljava/lang/Object;)Lio/reactivex/Observable;

    move-result-object v0

    return-object v0

    .line 1545
    :cond_18
    invoke-virtual {p0}, Lcn/leancloud/LCObject;->refreshInBackground()Lio/reactivex/Observable;

    move-result-object v0

    return-object v0
.end method

.method public fetchIfNeededInBackground(Lcn/leancloud/LCUser;Ljava/lang/String;)Lio/reactivex/Observable;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcn/leancloud/LCUser;",
            "Ljava/lang/String;",
            ")",
            "Lio/reactivex/Observable<",
            "Lcn/leancloud/LCObject;",
            ">;"
        }
    .end annotation

    .line 1567
    invoke-virtual {p0}, Lcn/leancloud/LCObject;->getObjectId()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_18

    iget-object v0, p0, Lcn/leancloud/LCObject;->serverData:Ljava/util/concurrent/ConcurrentMap;

    invoke-interface {v0}, Ljava/util/concurrent/ConcurrentMap;->size()I

    move-result v0

    const/4 v1, 0x1

    if-le v0, v1, :cond_18

    .line 1568
    invoke-static {p0}, Lio/reactivex/Observable;->just(Ljava/lang/Object;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1

    .line 1570
    :cond_18
    invoke-virtual {p0, p1, p2}, Lcn/leancloud/LCObject;->refreshInBackground(Lcn/leancloud/LCUser;Ljava/lang/String;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1
.end method

.method public fetchIfNeededInBackground(Ljava/lang/String;)Lio/reactivex/Observable;
    .registers 3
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

    const/4 v0, 0x0

    .line 1555
    invoke-virtual {p0, v0, p1}, Lcn/leancloud/LCObject;->fetchIfNeededInBackground(Lcn/leancloud/LCUser;Ljava/lang/String;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1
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

    .line 1513
    invoke-virtual {p0}, Lcn/leancloud/LCObject;->refreshInBackground()Lio/reactivex/Observable;

    move-result-object v0

    return-object v0
.end method

.method public fetchInBackground(Lcn/leancloud/LCUser;Ljava/lang/String;)Lio/reactivex/Observable;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcn/leancloud/LCUser;",
            "Ljava/lang/String;",
            ")",
            "Lio/reactivex/Observable<",
            "Lcn/leancloud/LCObject;",
            ">;"
        }
    .end annotation

    .line 1534
    invoke-virtual {p0, p1, p2}, Lcn/leancloud/LCObject;->refreshInBackground(Lcn/leancloud/LCUser;Ljava/lang/String;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1
.end method

.method public fetchInBackground(Ljava/lang/String;)Lio/reactivex/Observable;
    .registers 3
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

    const/4 v0, 0x0

    .line 1522
    invoke-virtual {p0, v0, p1}, Lcn/leancloud/LCObject;->fetchInBackground(Lcn/leancloud/LCUser;Ljava/lang/String;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1
.end method

.method protected generateACLFromServerData()Lcn/leancloud/LCACL;
    .registers 3

    .line 1680
    iget-object v0, p0, Lcn/leancloud/LCObject;->serverData:Ljava/util/concurrent/ConcurrentMap;

    const-string v1, "ACL"

    invoke-interface {v0, v1}, Ljava/util/concurrent/ConcurrentMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_10

    .line 1681
    new-instance v0, Lcn/leancloud/LCACL;

    invoke-direct {v0}, Lcn/leancloud/LCACL;-><init>()V

    return-object v0

    .line 1683
    :cond_10
    iget-object v0, p0, Lcn/leancloud/LCObject;->serverData:Ljava/util/concurrent/ConcurrentMap;

    invoke-interface {v0, v1}, Ljava/util/concurrent/ConcurrentMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 1684
    instance-of v1, v0, Ljava/util/HashMap;

    if-eqz v1, :cond_22

    .line 1685
    new-instance v1, Lcn/leancloud/LCACL;

    check-cast v0, Ljava/util/HashMap;

    invoke-direct {v1, v0}, Lcn/leancloud/LCACL;-><init>(Ljava/util/HashMap;)V

    return-object v1

    .line 1687
    :cond_22
    new-instance v0, Lcn/leancloud/LCACL;

    invoke-direct {v0}, Lcn/leancloud/LCACL;-><init>()V

    return-object v0
.end method

.method protected generateCascadingSaveObjects()Lio/reactivex/Observable;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lio/reactivex/Observable<",
            "Ljava/util/List<",
            "Lcn/leancloud/LCObject;",
            ">;>;"
        }
    .end annotation

    .line 800
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 801
    iget-object v1, p0, Lcn/leancloud/LCObject;->operations:Ljava/util/concurrent/ConcurrentMap;

    invoke-interface {v1}, Ljava/util/concurrent/ConcurrentMap;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_f
    :goto_f
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2f

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcn/leancloud/ops/ObjectFieldOperation;

    .line 802
    invoke-interface {v2}, Lcn/leancloud/ops/ObjectFieldOperation;->getValue()Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcn/leancloud/LCObject;->extractCascadingObjects(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    if-eqz v2, :cond_f

    .line 803
    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_f

    .line 804
    invoke-interface {v0, v2}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    goto :goto_f

    .line 807
    :cond_2f
    invoke-static {v0}, Lio/reactivex/Observable;->just(Ljava/lang/Object;)Lio/reactivex/Observable;

    move-result-object v0

    invoke-static {}, Lio/reactivex/schedulers/Schedulers;->io()Lio/reactivex/Scheduler;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->subscribeOn(Lio/reactivex/Scheduler;)Lio/reactivex/Observable;

    move-result-object v0

    return-object v0
.end method

.method protected generateChangedParam()Lcn/leancloud/json/JSONObject;
    .registers 7

    .line 719
    iget-boolean v0, p0, Lcn/leancloud/LCObject;->totallyOverwrite:Z

    const-string v1, "__ignore_hooks"

    if-eqz v0, :cond_55

    .line 720
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 721
    iget-object v2, p0, Lcn/leancloud/LCObject;->serverData:Ljava/util/concurrent/ConcurrentMap;

    invoke-interface {v2}, Ljava/util/concurrent/ConcurrentMap;->entrySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_15
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_33

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map$Entry;

    .line 722
    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 723
    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    .line 724
    invoke-static {v3}, Lcn/leancloud/ops/BaseOperation;->encodeObject(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v0, v4, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_15

    :cond_33
    const-string v2, "createdAt"

    .line 728
    invoke-virtual {v0, v2}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    const-string/jumbo v2, "updatedAt"

    .line 729
    invoke-virtual {v0, v2}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    const-string v2, "objectId"

    .line 730
    invoke-virtual {v0, v2}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 732
    iget-object v2, p0, Lcn/leancloud/LCObject;->ignoreHooks:Ljava/util/Set;

    invoke-interface {v2}, Ljava/util/Set;->size()I

    move-result v2

    if-lez v2, :cond_50

    .line 733
    iget-object v2, p0, Lcn/leancloud/LCObject;->ignoreHooks:Ljava/util/Set;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 736
    :cond_50
    invoke-static {v0}, Lcn/leancloud/json/JSONObject$Builder;->create(Ljava/util/Map;)Lcn/leancloud/json/JSONObject;

    move-result-object v0

    return-object v0

    .line 739
    :cond_55
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 740
    iget-object v2, p0, Lcn/leancloud/LCObject;->operations:Ljava/util/concurrent/ConcurrentMap;

    invoke-interface {v2}, Ljava/util/concurrent/ConcurrentMap;->entrySet()Ljava/util/Set;

    move-result-object v2

    .line 741
    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_64
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_7e

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map$Entry;

    .line 743
    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcn/leancloud/ops/ObjectFieldOperation;

    invoke-interface {v3}, Lcn/leancloud/ops/ObjectFieldOperation;->encode()Ljava/util/Map;

    move-result-object v3

    .line 744
    invoke-interface {v0, v3}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    goto :goto_64

    .line 747
    :cond_7e
    iget-object v2, p0, Lcn/leancloud/LCObject;->acl:Lcn/leancloud/LCACL;

    if-eqz v2, :cond_a1

    .line 748
    invoke-virtual {p0}, Lcn/leancloud/LCObject;->generateACLFromServerData()Lcn/leancloud/LCACL;

    move-result-object v2

    .line 749
    iget-object v3, p0, Lcn/leancloud/LCObject;->acl:Lcn/leancloud/LCACL;

    invoke-virtual {v3, v2}, Lcn/leancloud/LCACL;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_a1

    .line 751
    sget-object v2, Lcn/leancloud/ops/OperationBuilder;->gBuilder:Lcn/leancloud/ops/OperationBuilder;

    sget-object v3, Lcn/leancloud/ops/OperationBuilder$OperationType;->Set:Lcn/leancloud/ops/OperationBuilder$OperationType;

    const-string v4, "ACL"

    iget-object v5, p0, Lcn/leancloud/LCObject;->acl:Lcn/leancloud/LCACL;

    invoke-virtual {v2, v3, v4, v5}, Lcn/leancloud/ops/OperationBuilder;->create(Lcn/leancloud/ops/OperationBuilder$OperationType;Ljava/lang/String;Ljava/lang/Object;)Lcn/leancloud/ops/BaseOperation;

    move-result-object v2

    .line 752
    invoke-interface {v2}, Lcn/leancloud/ops/ObjectFieldOperation;->encode()Ljava/util/Map;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 756
    :cond_a1
    iget-object v2, p0, Lcn/leancloud/LCObject;->ignoreHooks:Ljava/util/Set;

    invoke-interface {v2}, Ljava/util/Set;->size()I

    move-result v2

    if-lez v2, :cond_ae

    .line 757
    iget-object v2, p0, Lcn/leancloud/LCObject;->ignoreHooks:Ljava/util/Set;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 760
    :cond_ae
    invoke-direct {p0}, Lcn/leancloud/LCObject;->needBatchMode()Z

    move-result v1

    if-nez v1, :cond_b9

    .line 761
    invoke-static {v0}, Lcn/leancloud/json/JSONObject$Builder;->create(Ljava/util/Map;)Lcn/leancloud/json/JSONObject;

    move-result-object v0

    return-object v0

    .line 764
    :cond_b9
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 765
    invoke-virtual {p0}, Lcn/leancloud/LCObject;->getObjectId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0}, Lcn/leancloud/LCObject;->getRequestRawEndpoint()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0}, Lcn/leancloud/LCObject;->getRequestMethod()Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v3, v4, v0}, Lcn/leancloud/ops/Utils;->makeCompletedRequest(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)Ljava/util/Map;

    move-result-object v0

    if-eqz v0, :cond_d3

    .line 767
    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 770
    :cond_d3
    iget-object v0, p0, Lcn/leancloud/LCObject;->operations:Ljava/util/concurrent/ConcurrentMap;

    invoke-interface {v0}, Ljava/util/concurrent/ConcurrentMap;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_dd
    :goto_dd
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_ff

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcn/leancloud/ops/ObjectFieldOperation;

    .line 771
    instance-of v3, v2, Lcn/leancloud/ops/CompoundOperation;

    if-eqz v3, :cond_dd

    .line 772
    check-cast v2, Lcn/leancloud/ops/CompoundOperation;

    invoke-virtual {v2, p0}, Lcn/leancloud/ops/CompoundOperation;->encodeRestOp(Lcn/leancloud/LCObject;)Ljava/util/List;

    move-result-object v2

    if-eqz v2, :cond_dd

    .line 773
    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_dd

    .line 774
    invoke-interface {v1, v2}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    goto :goto_dd

    .line 778
    :cond_ff
    new-instance v0, Ljava/util/HashMap;

    const/4 v2, 0x1

    invoke-direct {v0, v2}, Ljava/util/HashMap;-><init>(I)V

    const-string v2, "requests"

    .line 779
    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 781
    invoke-static {v0}, Lcn/leancloud/json/JSONObject$Builder;->create(Ljava/util/Map;)Lcn/leancloud/json/JSONObject;

    move-result-object v0

    return-object v0
.end method

.method public get(Ljava/lang/String;)Ljava/lang/Object;
    .registers 2

    .line 239
    invoke-virtual {p0, p1}, Lcn/leancloud/LCObject;->internalGet(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public declared-synchronized getACL()Lcn/leancloud/LCACL;
    .registers 2

    monitor-enter p0

    .line 1665
    :try_start_1
    iget-object v0, p0, Lcn/leancloud/LCObject;->acl:Lcn/leancloud/LCACL;

    if-nez v0, :cond_b

    .line 1666
    invoke-virtual {p0}, Lcn/leancloud/LCObject;->generateACLFromServerData()Lcn/leancloud/LCACL;

    move-result-object v0

    iput-object v0, p0, Lcn/leancloud/LCObject;->acl:Lcn/leancloud/LCACL;

    .line 1668
    :cond_b
    iget-object v0, p0, Lcn/leancloud/LCObject;->acl:Lcn/leancloud/LCACL;
    :try_end_d
    .catchall {:try_start_1 .. :try_end_d} :catchall_f

    monitor-exit p0

    return-object v0

    :catchall_f
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public getBoolean(Ljava/lang/String;)Z
    .registers 2

    .line 257
    invoke-virtual {p0, p1}, Lcn/leancloud/LCObject;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Boolean;

    if-nez p1, :cond_a

    const/4 p1, 0x0

    goto :goto_e

    .line 258
    :cond_a
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    :goto_e
    return p1
.end method

.method public getBytes(Ljava/lang/String;)[B
    .registers 2

    .line 267
    invoke-virtual {p0, p1}, Lcn/leancloud/LCObject;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [B

    check-cast p1, [B

    return-object p1
.end method

.method public getClassName()Ljava/lang/String;
    .registers 2

    .line 98
    iget-object v0, p0, Lcn/leancloud/LCObject;->className:Ljava/lang/String;

    return-object v0
.end method

.method public getCreatedAt()Ljava/util/Date;
    .registers 2

    .line 123
    invoke-virtual {p0}, Lcn/leancloud/LCObject;->getCreatedAtString()Ljava/lang/String;

    move-result-object v0

    .line 124
    invoke-static {v0}, Lcn/leancloud/utils/StringUtil;->dateFromString(Ljava/lang/String;)Ljava/util/Date;

    move-result-object v0

    return-object v0
.end method

.method public getCreatedAtString()Ljava/lang/String;
    .registers 3

    .line 132
    iget-object v0, p0, Lcn/leancloud/LCObject;->serverData:Ljava/util/concurrent/ConcurrentMap;

    const-string v1, "createdAt"

    invoke-interface {v0, v1}, Ljava/util/concurrent/ConcurrentMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method

.method public getDate(Ljava/lang/String;)Ljava/util/Date;
    .registers 5

    .line 276
    invoke-virtual {p0, p1}, Lcn/leancloud/LCObject;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    .line 277
    instance-of v0, p1, Ljava/util/Date;

    if-eqz v0, :cond_b

    .line 278
    check-cast p1, Ljava/util/Date;

    return-object p1

    .line 280
    :cond_b
    instance-of v0, p1, Ljava/lang/Long;

    if-eqz v0, :cond_1b

    .line 281
    new-instance v0, Ljava/util/Date;

    check-cast p1, Ljava/lang/Long;

    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    invoke-direct {v0, v1, v2}, Ljava/util/Date;-><init>(J)V

    return-object v0

    .line 283
    :cond_1b
    instance-of v0, p1, Ljava/lang/String;

    if-eqz v0, :cond_26

    .line 284
    check-cast p1, Ljava/lang/String;

    invoke-static {p1}, Lcn/leancloud/utils/StringUtil;->dateFromString(Ljava/lang/String;)Ljava/util/Date;

    move-result-object p1

    return-object p1

    .line 286
    :cond_26
    instance-of v0, p1, Lcn/leancloud/json/JSONObject;

    if-eqz v0, :cond_36

    .line 287
    new-instance v0, Lcn/leancloud/types/LCDate;

    check-cast p1, Lcn/leancloud/json/JSONObject;

    invoke-direct {v0, p1}, Lcn/leancloud/types/LCDate;-><init>(Lcn/leancloud/json/JSONObject;)V

    invoke-virtual {v0}, Lcn/leancloud/types/LCDate;->getDate()Ljava/util/Date;

    move-result-object p1

    return-object p1

    .line 289
    :cond_36
    instance-of v0, p1, Ljava/util/Map;

    if-eqz v0, :cond_4a

    .line 290
    check-cast p1, Ljava/util/Map;

    invoke-static {p1}, Lcn/leancloud/json/JSONObject$Builder;->create(Ljava/util/Map;)Lcn/leancloud/json/JSONObject;

    move-result-object p1

    .line 291
    new-instance v0, Lcn/leancloud/types/LCDate;

    invoke-direct {v0, p1}, Lcn/leancloud/types/LCDate;-><init>(Lcn/leancloud/json/JSONObject;)V

    invoke-virtual {v0}, Lcn/leancloud/types/LCDate;->getDate()Ljava/util/Date;

    move-result-object p1

    return-object p1

    :cond_4a
    const/4 p1, 0x0

    return-object p1
.end method

.method public getDouble(Ljava/lang/String;)D
    .registers 4

    .line 337
    invoke-virtual {p0, p1}, Lcn/leancloud/LCObject;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Number;

    if-eqz p1, :cond_d

    .line 338
    invoke-virtual {p1}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v0

    return-wide v0

    :cond_d
    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method public getInt(Ljava/lang/String;)I
    .registers 2

    .line 315
    invoke-virtual {p0, p1}, Lcn/leancloud/LCObject;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Number;

    if-eqz p1, :cond_d

    .line 316
    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    return p1

    :cond_d
    const/4 p1, 0x0

    return p1
.end method

.method public getJSONArray(Ljava/lang/String;)Lcn/leancloud/json/JSONArray;
    .registers 6

    .line 366
    invoke-virtual {p0, p1}, Lcn/leancloud/LCObject;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    const/4 v0, 0x0

    if-nez p1, :cond_8

    return-object v0

    .line 370
    :cond_8
    instance-of v1, p1, Lcn/leancloud/json/JSONArray;

    if-eqz v1, :cond_f

    .line 371
    check-cast p1, Lcn/leancloud/json/JSONArray;

    return-object p1

    .line 373
    :cond_f
    instance-of v1, p1, Ljava/util/List;

    if-eqz v1, :cond_1a

    .line 374
    check-cast p1, Ljava/util/List;

    invoke-static {p1}, Lcn/leancloud/json/JSONArray$Builder;->create(Ljava/util/List;)Lcn/leancloud/json/JSONArray;

    move-result-object p1

    return-object p1

    .line 376
    :cond_1a
    instance-of v1, p1, [Ljava/lang/Object;

    if-eqz v1, :cond_32

    .line 377
    invoke-static {v0}, Lcn/leancloud/json/JSONArray$Builder;->create(Ljava/util/List;)Lcn/leancloud/json/JSONArray;

    move-result-object v0

    .line 378
    check-cast p1, [Ljava/lang/Object;

    check-cast p1, [Ljava/lang/Object;

    array-length v1, p1

    const/4 v2, 0x0

    :goto_28
    if-ge v2, v1, :cond_32

    aget-object v3, p1, v2

    .line 379
    invoke-virtual {v0, v3}, Lcn/leancloud/json/JSONArray;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_28

    :cond_32
    return-object v0
.end method

.method public getJSONObject(Ljava/lang/String;)Lcn/leancloud/json/JSONObject;
    .registers 4

    .line 392
    invoke-virtual {p0, p1}, Lcn/leancloud/LCObject;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    .line 393
    instance-of v0, p1, Lcn/leancloud/json/JSONObject;

    if-eqz v0, :cond_b

    .line 394
    check-cast p1, Lcn/leancloud/json/JSONObject;

    return-object p1

    .line 396
    :cond_b
    invoke-static {p1}, Lcn/leancloud/json/JSON;->toJSONString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 399
    :try_start_f
    invoke-static {p1}, Lcn/leancloud/json/JSON;->parseObject(Ljava/lang/String;)Lcn/leancloud/json/JSONObject;

    move-result-object p1
    :try_end_13
    .catch Ljava/lang/Exception; {:try_start_f .. :try_end_13} :catch_14

    return-object p1

    :catch_14
    move-exception p1

    .line 401
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Invalid json string"

    invoke-direct {v0, v1, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0
.end method

.method public getLCFile(Ljava/lang/String;)Lcn/leancloud/LCFile;
    .registers 2

    .line 421
    invoke-virtual {p0, p1}, Lcn/leancloud/LCObject;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcn/leancloud/LCFile;

    return-object p1
.end method

.method public getLCGeoPoint(Ljava/lang/String;)Lcn/leancloud/types/LCGeoPoint;
    .registers 2

    .line 412
    invoke-virtual {p0, p1}, Lcn/leancloud/LCObject;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcn/leancloud/types/LCGeoPoint;

    return-object p1
.end method

.method public getLCObject(Ljava/lang/String;)Lcn/leancloud/LCObject;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Lcn/leancloud/LCObject;",
            ">(",
            "Ljava/lang/String;",
            ")TT;"
        }
    .end annotation

    .line 432
    :try_start_0
    invoke-virtual {p0, p1}, Lcn/leancloud/LCObject;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcn/leancloud/LCObject;
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_6} :catch_7

    return-object p1

    :catch_7
    move-exception p1

    .line 434
    sget-object v0, Lcn/leancloud/LCObject;->logger:Lcn/leancloud/LCLogger;

    const-string v1, "failed to convert Object."

    invoke-virtual {v0, v1, p1}, Lcn/leancloud/LCLogger;->w(Ljava/lang/String;Ljava/lang/Throwable;)V

    const/4 p1, 0x0

    return-object p1
.end method

.method public getList(Ljava/lang/String;)Ljava/util/List;
    .registers 2

    .line 357
    invoke-virtual {p0, p1}, Lcn/leancloud/LCObject;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    return-object p1
.end method

.method public getLong(Ljava/lang/String;)J
    .registers 4

    .line 326
    invoke-virtual {p0, p1}, Lcn/leancloud/LCObject;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Number;

    if-eqz p1, :cond_d

    .line 327
    invoke-virtual {p1}, Ljava/lang/Number;->longValue()J

    move-result-wide v0

    return-wide v0

    :cond_d
    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method public getNumber(Ljava/lang/String;)Ljava/lang/Number;
    .registers 2

    .line 348
    invoke-virtual {p0, p1}, Lcn/leancloud/LCObject;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Number;

    return-object p1
.end method

.method public getObjectId()Ljava/lang/String;
    .registers 3

    .line 157
    iget-object v0, p0, Lcn/leancloud/LCObject;->serverData:Ljava/util/concurrent/ConcurrentMap;

    const-string v1, "objectId"

    invoke-interface {v0, v1}, Ljava/util/concurrent/ConcurrentMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_13

    .line 158
    iget-object v0, p0, Lcn/leancloud/LCObject;->serverData:Ljava/util/concurrent/ConcurrentMap;

    invoke-interface {v0, v1}, Ljava/util/concurrent/ConcurrentMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0

    .line 160
    :cond_13
    iget-object v0, p0, Lcn/leancloud/LCObject;->objectId:Ljava/lang/String;

    return-object v0
.end method

.method public getRelation(Ljava/lang/String;)Lcn/leancloud/LCRelation;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Lcn/leancloud/LCObject;",
            ">(",
            "Ljava/lang/String;",
            ")",
            "Lcn/leancloud/LCRelation<",
            "TT;>;"
        }
    .end annotation

    .line 446
    invoke-virtual {p0, p1}, Lcn/leancloud/LCObject;->validFieldName(Ljava/lang/String;)V

    .line 447
    invoke-virtual {p0, p1}, Lcn/leancloud/LCObject;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 448
    instance-of v1, v0, Lcn/leancloud/LCRelation;

    if-eqz v1, :cond_14

    .line 449
    check-cast v0, Lcn/leancloud/LCRelation;

    invoke-virtual {v0, p0}, Lcn/leancloud/LCRelation;->setParent(Lcn/leancloud/LCObject;)V

    .line 450
    invoke-virtual {v0, p1}, Lcn/leancloud/LCRelation;->setKey(Ljava/lang/String;)V

    return-object v0

    .line 453
    :cond_14
    new-instance v0, Lcn/leancloud/LCRelation;

    invoke-direct {v0, p0, p1}, Lcn/leancloud/LCRelation;-><init>(Lcn/leancloud/LCObject;Ljava/lang/String;)V

    return-object v0
.end method

.method public getRequestMethod()Ljava/lang/String;
    .registers 2

    .line 1642
    invoke-virtual {p0}, Lcn/leancloud/LCObject;->getObjectId()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_d

    const-string v0, "POST"

    return-object v0

    :cond_d
    const-string v0, "PUT"

    return-object v0
.end method

.method public getRequestRawEndpoint()Ljava/lang/String;
    .registers 3

    .line 1630
    invoke-virtual {p0}, Lcn/leancloud/LCObject;->getObjectId()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    const-string v1, "/1.1/classes/"

    if-eqz v0, :cond_1e

    .line 1631
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcn/leancloud/LCObject;->getClassName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 1633
    :cond_1e
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcn/leancloud/LCObject;->getClassName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lcn/leancloud/LCObject;->getObjectId()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getServerData()Ljava/util/concurrent/ConcurrentMap;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/concurrent/ConcurrentMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .line 484
    iget-object v0, p0, Lcn/leancloud/LCObject;->serverData:Ljava/util/concurrent/ConcurrentMap;

    return-object v0
.end method

.method public getString(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 302
    invoke-virtual {p0, p1}, Lcn/leancloud/LCObject;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    .line 303
    instance-of v0, p1, Ljava/lang/String;

    if-eqz v0, :cond_b

    .line 304
    check-cast p1, Ljava/lang/String;

    return-object p1

    :cond_b
    const/4 p1, 0x0

    return-object p1
.end method

.method protected getUnsavedFiles()Ljava/util/List;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcn/leancloud/LCFile;",
            ">;"
        }
    .end annotation

    .line 826
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 827
    iget-object v1, p0, Lcn/leancloud/LCObject;->operations:Ljava/util/concurrent/ConcurrentMap;

    invoke-interface {v1}, Ljava/util/concurrent/ConcurrentMap;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_f
    :goto_f
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2f

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcn/leancloud/ops/ObjectFieldOperation;

    .line 828
    invoke-interface {v2}, Lcn/leancloud/ops/ObjectFieldOperation;->getValue()Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcn/leancloud/LCObject;->extractUnsavedFiles(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    if-eqz v2, :cond_f

    .line 829
    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_f

    .line 830
    invoke-interface {v0, v2}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    goto :goto_f

    :cond_2f
    return-object v0
.end method

.method public getUpdatedAt()Ljava/util/Date;
    .registers 2

    .line 140
    invoke-virtual {p0}, Lcn/leancloud/LCObject;->getUpdatedAtString()Ljava/lang/String;

    move-result-object v0

    .line 141
    invoke-static {v0}, Lcn/leancloud/utils/StringUtil;->dateFromString(Ljava/lang/String;)Ljava/util/Date;

    move-result-object v0

    return-object v0
.end method

.method public getUpdatedAtString()Ljava/lang/String;
    .registers 3

    .line 149
    iget-object v0, p0, Lcn/leancloud/LCObject;->serverData:Ljava/util/concurrent/ConcurrentMap;

    const-string/jumbo v1, "updatedAt"

    invoke-interface {v0, v1}, Ljava/util/concurrent/ConcurrentMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method

.method public getUuid()Ljava/lang/String;
    .registers 2

    .line 197
    iget-object v0, p0, Lcn/leancloud/LCObject;->uuid:Ljava/lang/String;

    invoke-static {v0}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_16

    .line 198
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcn/leancloud/LCObject;->uuid:Ljava/lang/String;

    .line 200
    :cond_16
    iget-object v0, p0, Lcn/leancloud/LCObject;->uuid:Ljava/lang/String;

    return-object v0
.end method

.method public has(Ljava/lang/String;)Z
    .registers 2

    .line 230
    invoke-virtual {p0, p1}, Lcn/leancloud/LCObject;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    if-eqz p1, :cond_8

    const/4 p1, 0x1

    goto :goto_9

    :cond_8
    const/4 p1, 0x0

    :goto_9
    return p1
.end method

.method public hasCircleReference(Ljava/util/Map;)Z
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Lcn/leancloud/LCObject;",
            "Ljava/lang/Boolean;",
            ">;)Z"
        }
    .end annotation

    const/4 v0, 0x0

    if-nez p1, :cond_4

    return v0

    :cond_4
    const/4 v1, 0x1

    .line 1012
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    invoke-interface {p1, p0, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1014
    iget-object v2, p0, Lcn/leancloud/LCObject;->operations:Ljava/util/concurrent/ConcurrentMap;

    invoke-interface {v2}, Ljava/util/concurrent/ConcurrentMap;->values()Ljava/util/Collection;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_16
    move v3, v0

    :goto_17
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_2d

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcn/leancloud/ops/ObjectFieldOperation;

    if-nez v3, :cond_2b

    .line 1015
    invoke-interface {v4, p1}, Lcn/leancloud/ops/ObjectFieldOperation;->checkCircleReference(Ljava/util/Map;)Z

    move-result v3

    if-eqz v3, :cond_16

    :cond_2b
    move v3, v1

    goto :goto_17

    :cond_2d
    return v3
.end method

.method public hashCode()I
    .registers 4

    const/4 v0, 0x5

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    .line 1837
    invoke-virtual {p0}, Lcn/leancloud/LCObject;->getClassName()Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v1

    const/4 v1, 0x1

    invoke-virtual {p0}, Lcn/leancloud/LCObject;->getServerData()Ljava/util/concurrent/ConcurrentMap;

    move-result-object v2

    aput-object v2, v0, v1

    const/4 v1, 0x2

    iget-object v2, p0, Lcn/leancloud/LCObject;->operations:Ljava/util/concurrent/ConcurrentMap;

    aput-object v2, v0, v1

    const/4 v1, 0x3

    iget-object v2, p0, Lcn/leancloud/LCObject;->acl:Lcn/leancloud/LCACL;

    aput-object v2, v0, v1

    invoke-virtual {p0}, Lcn/leancloud/LCObject;->isFetchWhenSave()Z

    move-result v1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    const/4 v2, 0x4

    aput-object v1, v0, v2

    invoke-static {v0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result v0

    return v0
.end method

.method public ignoreHook(Lcn/leancloud/LCObject$Hook;)V
    .registers 3

    .line 1800
    iget-object v0, p0, Lcn/leancloud/LCObject;->ignoreHooks:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public increment(Ljava/lang/String;)V
    .registers 3

    const/4 v0, 0x1

    .line 599
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lcn/leancloud/LCObject;->increment(Ljava/lang/String;Ljava/lang/Number;)V

    return-void
.end method

.method public increment(Ljava/lang/String;Ljava/lang/Number;)V
    .registers 5

    .line 608
    invoke-virtual {p0, p1}, Lcn/leancloud/LCObject;->validFieldName(Ljava/lang/String;)V

    .line 609
    sget-object v0, Lcn/leancloud/ops/OperationBuilder;->gBuilder:Lcn/leancloud/ops/OperationBuilder;

    sget-object v1, Lcn/leancloud/ops/OperationBuilder$OperationType;->Increment:Lcn/leancloud/ops/OperationBuilder$OperationType;

    invoke-virtual {v0, v1, p1, p2}, Lcn/leancloud/ops/OperationBuilder;->create(Lcn/leancloud/ops/OperationBuilder$OperationType;Ljava/lang/String;Ljava/lang/Object;)Lcn/leancloud/ops/BaseOperation;

    move-result-object p1

    .line 610
    invoke-virtual {p0, p1}, Lcn/leancloud/LCObject;->addNewOperation(Lcn/leancloud/ops/ObjectFieldOperation;)V

    return-void
.end method

.method public internalClassName()Ljava/lang/String;
    .registers 2

    .line 106
    invoke-virtual {p0}, Lcn/leancloud/LCObject;->getClassName()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method protected internalGet(Ljava/lang/String;)Ljava/lang/Object;
    .registers 4

    .line 243
    iget-object v0, p0, Lcn/leancloud/LCObject;->serverData:Ljava/util/concurrent/ConcurrentMap;

    invoke-interface {v0, p1}, Ljava/util/concurrent/ConcurrentMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 244
    iget-object v1, p0, Lcn/leancloud/LCObject;->operations:Ljava/util/concurrent/ConcurrentMap;

    invoke-interface {v1, p1}, Ljava/util/concurrent/ConcurrentMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcn/leancloud/ops/ObjectFieldOperation;

    if-eqz p1, :cond_14

    .line 246
    invoke-interface {p1, v0}, Lcn/leancloud/ops/ObjectFieldOperation;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    :cond_14
    return-object v0
.end method

.method protected internalId()Ljava/lang/String;
    .registers 2

    .line 212
    invoke-virtual {p0}, Lcn/leancloud/LCObject;->getObjectId()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_f

    invoke-virtual {p0}, Lcn/leancloud/LCObject;->getUuid()Ljava/lang/String;

    move-result-object v0

    goto :goto_13

    :cond_f
    invoke-virtual {p0}, Lcn/leancloud/LCObject;->getObjectId()Ljava/lang/String;

    move-result-object v0

    :goto_13
    return-object v0
.end method

.method protected internalPut(Ljava/lang/String;Ljava/lang/Object;)V
    .registers 5

    .line 569
    sget-object v0, Lcn/leancloud/ops/OperationBuilder;->gBuilder:Lcn/leancloud/ops/OperationBuilder;

    sget-object v1, Lcn/leancloud/ops/OperationBuilder$OperationType;->Set:Lcn/leancloud/ops/OperationBuilder$OperationType;

    invoke-virtual {v0, v1, p1, p2}, Lcn/leancloud/ops/OperationBuilder;->create(Lcn/leancloud/ops/OperationBuilder$OperationType;Ljava/lang/String;Ljava/lang/Object;)Lcn/leancloud/ops/BaseOperation;

    move-result-object p1

    .line 570
    invoke-virtual {p0, p1}, Lcn/leancloud/LCObject;->addNewOperation(Lcn/leancloud/ops/ObjectFieldOperation;)V

    return-void
.end method

.method public isDataAvailable()Z
    .registers 2

    .line 504
    iget-object v0, p0, Lcn/leancloud/LCObject;->objectId:Ljava/lang/String;

    invoke-static {v0}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_12

    iget-object v0, p0, Lcn/leancloud/LCObject;->serverData:Ljava/util/concurrent/ConcurrentMap;

    invoke-interface {v0}, Ljava/util/concurrent/ConcurrentMap;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_12

    const/4 v0, 0x1

    goto :goto_13

    :cond_12
    const/4 v0, 0x0

    :goto_13
    return v0
.end method

.method public isFetchWhenSave()Z
    .registers 2

    .line 180
    iget-boolean v0, p0, Lcn/leancloud/LCObject;->fetchWhenSave:Z

    return v0
.end method

.method mergeRawData(Lcn/leancloud/LCObject;Z)V
    .registers 5

    if-eqz p1, :cond_9

    .line 1600
    iget-object v0, p0, Lcn/leancloud/LCObject;->serverData:Ljava/util/concurrent/ConcurrentMap;

    iget-object p1, p1, Lcn/leancloud/LCObject;->serverData:Ljava/util/concurrent/ConcurrentMap;

    invoke-interface {v0, p1}, Ljava/util/concurrent/ConcurrentMap;->putAll(Ljava/util/Map;)V

    :cond_9
    if-nez p2, :cond_3f

    .line 1602
    invoke-static {}, Lcn/leancloud/core/AppConfiguration;->isAutoMergeOperationDataWhenSave()Z

    move-result p1

    if-eqz p1, :cond_3f

    .line 1603
    iget-object p1, p0, Lcn/leancloud/LCObject;->operations:Ljava/util/concurrent/ConcurrentMap;

    invoke-interface {p1}, Ljava/util/concurrent/ConcurrentMap;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_1b
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_3f

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/util/Map$Entry;

    .line 1604
    invoke-interface {p2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    .line 1605
    invoke-virtual {p0, p2}, Lcn/leancloud/LCObject;->internalGet(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_39

    .line 1607
    iget-object v0, p0, Lcn/leancloud/LCObject;->serverData:Ljava/util/concurrent/ConcurrentMap;

    invoke-interface {v0, p2}, Ljava/util/concurrent/ConcurrentMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1b

    .line 1609
    :cond_39
    iget-object v1, p0, Lcn/leancloud/LCObject;->serverData:Ljava/util/concurrent/ConcurrentMap;

    invoke-interface {v1, p2, v0}, Ljava/util/concurrent/ConcurrentMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1b

    :cond_3f
    return-void
.end method

.method protected onDataSynchronized()V
    .registers 1

    return-void
.end method

.method protected onSaveFailure()V
    .registers 1

    return-void
.end method

.method protected onSaveSuccess()V
    .registers 2

    .line 837
    iget-object v0, p0, Lcn/leancloud/LCObject;->operations:Ljava/util/concurrent/ConcurrentMap;

    invoke-interface {v0}, Ljava/util/concurrent/ConcurrentMap;->clear()V

    return-void
.end method

.method public put(Ljava/lang/String;Ljava/lang/Object;)V
    .registers 3

    .line 561
    invoke-virtual {p0, p1}, Lcn/leancloud/LCObject;->validFieldName(Ljava/lang/String;)V

    if-nez p2, :cond_6

    return-void

    .line 565
    :cond_6
    invoke-virtual {p0, p1, p2}, Lcn/leancloud/LCObject;->internalPut(Ljava/lang/String;Ljava/lang/Object;)V

    return-void
.end method

.method public refresh()V
    .registers 2

    const/4 v0, 0x0

    .line 1373
    invoke-virtual {p0, v0}, Lcn/leancloud/LCObject;->refresh(Ljava/lang/String;)V

    return-void
.end method

.method public refresh(Lcn/leancloud/LCUser;Ljava/lang/String;)V
    .registers 3

    .line 1392
    invoke-virtual {p0, p1, p2}, Lcn/leancloud/LCObject;->refreshInBackground(Lcn/leancloud/LCUser;Ljava/lang/String;)Lio/reactivex/Observable;

    move-result-object p1

    invoke-virtual {p1}, Lio/reactivex/Observable;->blockingSubscribe()V

    return-void
.end method

.method public refresh(Ljava/lang/String;)V
    .registers 2

    .line 1381
    invoke-virtual {p0, p1}, Lcn/leancloud/LCObject;->refreshInBackground(Ljava/lang/String;)Lio/reactivex/Observable;

    move-result-object p1

    invoke-virtual {p1}, Lio/reactivex/Observable;->blockingSubscribe()V

    return-void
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

    const/4 v0, 0x0

    .line 1400
    invoke-virtual {p0, v0, v0}, Lcn/leancloud/LCObject;->refreshInBackground(Lcn/leancloud/LCUser;Ljava/lang/String;)Lio/reactivex/Observable;

    move-result-object v0

    return-object v0
.end method

.method public refreshInBackground(Lcn/leancloud/LCUser;)Lio/reactivex/Observable;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcn/leancloud/LCUser;",
            ")",
            "Lio/reactivex/Observable<",
            "Lcn/leancloud/LCObject;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x0

    .line 1411
    invoke-virtual {p0, p1, v0}, Lcn/leancloud/LCObject;->refreshInBackground(Lcn/leancloud/LCUser;Ljava/lang/String;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1
.end method

.method public refreshInBackground(Lcn/leancloud/LCUser;Ljava/lang/String;)Lio/reactivex/Observable;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcn/leancloud/LCUser;",
            "Ljava/lang/String;",
            ")",
            "Lio/reactivex/Observable<",
            "Lcn/leancloud/LCObject;",
            ">;"
        }
    .end annotation

    .line 1432
    iget-boolean v0, p0, Lcn/leancloud/LCObject;->totallyOverwrite:Z

    if-eqz v0, :cond_1c

    .line 1433
    invoke-static {}, Lcn/leancloud/core/PaasClient;->getStorageClient()Lcn/leancloud/core/StorageClient;

    move-result-object v0

    iget-object v1, p0, Lcn/leancloud/LCObject;->endpointClassName:Ljava/lang/String;

    invoke-virtual {p0}, Lcn/leancloud/LCObject;->getObjectId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, p1, v1, v2, p2}, Lcn/leancloud/core/StorageClient;->getWholeObject(Lcn/leancloud/LCUser;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lio/reactivex/Observable;

    move-result-object p1

    new-instance p2, Lcn/leancloud/LCObject$10;

    invoke-direct {p2, p0}, Lcn/leancloud/LCObject$10;-><init>(Lcn/leancloud/LCObject;)V

    .line 1434
    invoke-virtual {p1, p2}, Lio/reactivex/Observable;->map(Lio/reactivex/functions/Function;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1

    .line 1444
    :cond_1c
    invoke-static {}, Lcn/leancloud/core/PaasClient;->getStorageClient()Lcn/leancloud/core/StorageClient;

    move-result-object v0

    iget-object v1, p0, Lcn/leancloud/LCObject;->className:Ljava/lang/String;

    invoke-virtual {p0}, Lcn/leancloud/LCObject;->getObjectId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, p1, v1, v2, p2}, Lcn/leancloud/core/StorageClient;->fetchObject(Lcn/leancloud/LCUser;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lio/reactivex/Observable;

    move-result-object p1

    new-instance v0, Lcn/leancloud/LCObject$11;

    invoke-direct {v0, p0, p2}, Lcn/leancloud/LCObject$11;-><init>(Lcn/leancloud/LCObject;Ljava/lang/String;)V

    .line 1445
    invoke-virtual {p1, v0}, Lio/reactivex/Observable;->map(Lio/reactivex/functions/Function;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1
.end method

.method public refreshInBackground(Ljava/lang/String;)Lio/reactivex/Observable;
    .registers 3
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

    const/4 v0, 0x0

    .line 1420
    invoke-virtual {p0, v0, p1}, Lcn/leancloud/LCObject;->refreshInBackground(Lcn/leancloud/LCUser;Ljava/lang/String;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1
.end method

.method public remove(Ljava/lang/String;)V
    .registers 5

    .line 578
    invoke-virtual {p0, p1}, Lcn/leancloud/LCObject;->validFieldName(Ljava/lang/String;)V

    .line 579
    sget-object v0, Lcn/leancloud/ops/OperationBuilder;->gBuilder:Lcn/leancloud/ops/OperationBuilder;

    sget-object v1, Lcn/leancloud/ops/OperationBuilder$OperationType;->Delete:Lcn/leancloud/ops/OperationBuilder$OperationType;

    const/4 v2, 0x0

    invoke-virtual {v0, v1, p1, v2}, Lcn/leancloud/ops/OperationBuilder;->create(Lcn/leancloud/ops/OperationBuilder$OperationType;Ljava/lang/String;Ljava/lang/Object;)Lcn/leancloud/ops/BaseOperation;

    move-result-object p1

    .line 580
    invoke-virtual {p0, p1}, Lcn/leancloud/LCObject;->addNewOperation(Lcn/leancloud/ops/ObjectFieldOperation;)V

    return-void
.end method

.method public removeAll(Ljava/lang/String;Ljava/util/Collection;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Collection<",
            "*>;)V"
        }
    .end annotation

    .line 589
    invoke-virtual {p0, p1}, Lcn/leancloud/LCObject;->validFieldName(Ljava/lang/String;)V

    .line 590
    sget-object v0, Lcn/leancloud/ops/OperationBuilder;->gBuilder:Lcn/leancloud/ops/OperationBuilder;

    sget-object v1, Lcn/leancloud/ops/OperationBuilder$OperationType;->Remove:Lcn/leancloud/ops/OperationBuilder$OperationType;

    invoke-virtual {v0, v1, p1, p2}, Lcn/leancloud/ops/OperationBuilder;->create(Lcn/leancloud/ops/OperationBuilder$OperationType;Ljava/lang/String;Ljava/lang/Object;)Lcn/leancloud/ops/BaseOperation;

    move-result-object p1

    .line 591
    invoke-virtual {p0, p1}, Lcn/leancloud/LCObject;->addNewOperation(Lcn/leancloud/ops/ObjectFieldOperation;)V

    return-void
.end method

.method protected removeOperationForKey(Ljava/lang/String;)V
    .registers 3

    .line 677
    iget-object v0, p0, Lcn/leancloud/LCObject;->operations:Ljava/util/concurrent/ConcurrentMap;

    invoke-interface {v0, p1}, Ljava/util/concurrent/ConcurrentMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method removeRelation(Lcn/leancloud/LCObject;Ljava/lang/String;)V
    .registers 5

    .line 474
    invoke-virtual {p0, p2}, Lcn/leancloud/LCObject;->validFieldName(Ljava/lang/String;)V

    .line 475
    sget-object v0, Lcn/leancloud/ops/OperationBuilder;->gBuilder:Lcn/leancloud/ops/OperationBuilder;

    sget-object v1, Lcn/leancloud/ops/OperationBuilder$OperationType;->RemoveRelation:Lcn/leancloud/ops/OperationBuilder$OperationType;

    invoke-virtual {v0, v1, p2, p1}, Lcn/leancloud/ops/OperationBuilder;->create(Lcn/leancloud/ops/OperationBuilder$OperationType;Ljava/lang/String;Ljava/lang/Object;)Lcn/leancloud/ops/BaseOperation;

    move-result-object p1

    .line 476
    invoke-virtual {p0, p1}, Lcn/leancloud/LCObject;->addNewOperation(Lcn/leancloud/ops/ObjectFieldOperation;)V

    return-void
.end method

.method protected resetAll()V
    .registers 2

    const-string v0, ""

    .line 1584
    iput-object v0, p0, Lcn/leancloud/LCObject;->objectId:Ljava/lang/String;

    const/4 v0, 0x0

    .line 1585
    iput-object v0, p0, Lcn/leancloud/LCObject;->acl:Lcn/leancloud/LCACL;

    .line 1586
    iget-object v0, p0, Lcn/leancloud/LCObject;->serverData:Ljava/util/concurrent/ConcurrentMap;

    invoke-interface {v0}, Ljava/util/concurrent/ConcurrentMap;->clear()V

    .line 1587
    iget-object v0, p0, Lcn/leancloud/LCObject;->operations:Ljava/util/concurrent/ConcurrentMap;

    invoke-interface {v0}, Ljava/util/concurrent/ConcurrentMap;->clear()V

    return-void
.end method

.method protected resetByRawData(Lcn/leancloud/LCObject;)V
    .registers 4

    .line 1591
    invoke-virtual {p0}, Lcn/leancloud/LCObject;->resetAll()V

    if-eqz p1, :cond_13

    .line 1593
    iget-object v0, p0, Lcn/leancloud/LCObject;->serverData:Ljava/util/concurrent/ConcurrentMap;

    iget-object v1, p1, Lcn/leancloud/LCObject;->serverData:Ljava/util/concurrent/ConcurrentMap;

    invoke-interface {v0, v1}, Ljava/util/concurrent/ConcurrentMap;->putAll(Ljava/util/Map;)V

    .line 1594
    iget-object v0, p0, Lcn/leancloud/LCObject;->operations:Ljava/util/concurrent/ConcurrentMap;

    iget-object p1, p1, Lcn/leancloud/LCObject;->operations:Ljava/util/concurrent/ConcurrentMap;

    invoke-interface {v0, p1}, Ljava/util/concurrent/ConcurrentMap;->putAll(Ljava/util/Map;)V

    :cond_13
    return-void
.end method

.method public resetServerData(Ljava/util/Map;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    .line 1620
    iget-object v0, p0, Lcn/leancloud/LCObject;->serverData:Ljava/util/concurrent/ConcurrentMap;

    invoke-interface {v0}, Ljava/util/concurrent/ConcurrentMap;->clear()V

    .line 1621
    iget-object v0, p0, Lcn/leancloud/LCObject;->serverData:Ljava/util/concurrent/ConcurrentMap;

    invoke-static {v0, p1}, Lcn/leancloud/utils/LCUtils;->mergeConcurrentMap(Ljava/util/concurrent/ConcurrentMap;Ljava/util/Map;)V

    .line 1622
    iget-object p1, p0, Lcn/leancloud/LCObject;->operations:Ljava/util/concurrent/ConcurrentMap;

    invoke-interface {p1}, Ljava/util/concurrent/ConcurrentMap;->clear()V

    return-void
.end method

.method public save()V
    .registers 2

    const/4 v0, 0x0

    .line 1024
    invoke-virtual {p0, v0}, Lcn/leancloud/LCObject;->save(Lcn/leancloud/LCUser;)V

    return-void
.end method

.method public save(Lcn/leancloud/LCUser;)V
    .registers 2

    .line 1034
    invoke-virtual {p0, p1}, Lcn/leancloud/LCObject;->saveInBackground(Lcn/leancloud/LCUser;)Lio/reactivex/Observable;

    move-result-object p1

    invoke-virtual {p1}, Lio/reactivex/Observable;->blockingSubscribe()V

    return-void
.end method

.method public saveEventually()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcn/leancloud/LCException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 1152
    invoke-virtual {p0, v0}, Lcn/leancloud/LCObject;->saveEventually(Lcn/leancloud/LCUser;)V

    return-void
.end method

.method public saveEventually(Lcn/leancloud/LCUser;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcn/leancloud/LCException;
        }
    .end annotation

    .line 1163
    iget-object v0, p0, Lcn/leancloud/LCObject;->operations:Ljava/util/concurrent/ConcurrentMap;

    invoke-interface {v0}, Ljava/util/concurrent/ConcurrentMap;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_9

    return-void

    .line 1166
    :cond_9
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 1167
    invoke-virtual {p0, v0}, Lcn/leancloud/LCObject;->hasCircleReference(Ljava/util/Map;)Z

    move-result v0

    if-nez v0, :cond_32

    .line 1171
    invoke-static {}, Lcn/leancloud/core/AppConfiguration;->getGlobalNetworkingDetector()Lcn/leancloud/network/NetworkingDetector;

    move-result-object v0

    if-eqz v0, :cond_2d

    .line 1172
    invoke-interface {v0}, Lcn/leancloud/network/NetworkingDetector;->isConnected()Z

    move-result v0

    if-eqz v0, :cond_2d

    .line 1174
    invoke-virtual {p0, p1}, Lcn/leancloud/LCObject;->saveInBackground(Lcn/leancloud/LCUser;)Lio/reactivex/Observable;

    move-result-object p1

    new-instance v0, Lcn/leancloud/LCObject$8;

    invoke-direct {v0, p0}, Lcn/leancloud/LCObject$8;-><init>(Lcn/leancloud/LCObject;)V

    invoke-virtual {p1, v0}, Lio/reactivex/Observable;->subscribe(Lio/reactivex/Observer;)V

    goto :goto_31

    :cond_2d
    const/4 p1, 0x0

    .line 1198
    invoke-direct {p0, p1}, Lcn/leancloud/LCObject;->add2ArchivedRequest(Z)V

    :goto_31
    return-void

    .line 1168
    :cond_32
    new-instance p1, Lcn/leancloud/LCException;

    const v0, 0x186a1

    const-string v1, "Found a circular dependency when saving."

    invoke-direct {p1, v0, v1}, Lcn/leancloud/LCException;-><init>(ILjava/lang/String;)V

    throw p1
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

    const/4 v0, 0x0

    .line 944
    invoke-virtual {p0, v0}, Lcn/leancloud/LCObject;->saveInBackground(Lcn/leancloud/LCUser;)Lio/reactivex/Observable;

    move-result-object v0

    return-object v0
.end method

.method public saveInBackground(Lcn/leancloud/LCSaveOption;)Lio/reactivex/Observable;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcn/leancloud/LCSaveOption;",
            ")",
            "Lio/reactivex/Observable<",
            "+",
            "Lcn/leancloud/LCObject;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x0

    .line 969
    invoke-virtual {p0, v0, p1}, Lcn/leancloud/LCObject;->saveInBackground(Lcn/leancloud/LCUser;Lcn/leancloud/LCSaveOption;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1
.end method

.method public saveInBackground(Lcn/leancloud/LCUser;)Lio/reactivex/Observable;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcn/leancloud/LCUser;",
            ")",
            "Lio/reactivex/Observable<",
            "+",
            "Lcn/leancloud/LCObject;",
            ">;"
        }
    .end annotation

    .line 956
    iget-boolean v0, p0, Lcn/leancloud/LCObject;->totallyOverwrite:Z

    if-eqz v0, :cond_e

    .line 957
    new-instance v0, Lcn/leancloud/LCSaveOption;

    invoke-direct {v0}, Lcn/leancloud/LCSaveOption;-><init>()V

    const/4 v1, 0x1

    .line 958
    invoke-virtual {v0, v1}, Lcn/leancloud/LCSaveOption;->setFetchWhenSave(Z)Lcn/leancloud/LCSaveOption;

    goto :goto_f

    :cond_e
    const/4 v0, 0x0

    .line 960
    :goto_f
    invoke-virtual {p0, p1, v0}, Lcn/leancloud/LCObject;->saveInBackground(Lcn/leancloud/LCUser;Lcn/leancloud/LCSaveOption;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1
.end method

.method public saveInBackground(Lcn/leancloud/LCUser;Lcn/leancloud/LCSaveOption;)Lio/reactivex/Observable;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcn/leancloud/LCUser;",
            "Lcn/leancloud/LCSaveOption;",
            ")",
            "Lio/reactivex/Observable<",
            "+",
            "Lcn/leancloud/LCObject;",
            ">;"
        }
    .end annotation

    .line 981
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 982
    invoke-virtual {p0, v0}, Lcn/leancloud/LCObject;->hasCircleReference(Ljava/util/Map;)Z

    move-result v0

    if-eqz v0, :cond_1a

    .line 983
    new-instance p1, Lcn/leancloud/LCException;

    const p2, 0x186a1

    const-string v0, "Found a circular dependency when saving."

    invoke-direct {p1, p2, v0}, Lcn/leancloud/LCException;-><init>(ILjava/lang/String;)V

    invoke-static {p1}, Lio/reactivex/Observable;->error(Ljava/lang/Throwable;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1

    .line 986
    :cond_1a
    invoke-virtual {p0}, Lcn/leancloud/LCObject;->generateCascadingSaveObjects()Lio/reactivex/Observable;

    move-result-object v0

    .line 987
    new-instance v1, Lcn/leancloud/LCObject$6;

    invoke-direct {v1, p0, p1, p2}, Lcn/leancloud/LCObject$6;-><init>(Lcn/leancloud/LCObject;Lcn/leancloud/LCUser;Lcn/leancloud/LCSaveOption;)V

    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->flatMap(Lio/reactivex/functions/Function;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1
.end method

.method public declared-synchronized setACL(Lcn/leancloud/LCACL;)V
    .registers 2

    monitor-enter p0

    .line 1676
    :try_start_1
    iput-object p1, p0, Lcn/leancloud/LCObject;->acl:Lcn/leancloud/LCACL;
    :try_end_3
    .catchall {:try_start_1 .. :try_end_3} :catchall_5

    .line 1677
    monitor-exit p0

    return-void

    :catchall_5
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public setClassName(Ljava/lang/String;)V
    .registers 2

    .line 114
    invoke-static {p1}, Lcn/leancloud/Transformer;->checkClassName(Ljava/lang/String;)V

    .line 115
    iput-object p1, p0, Lcn/leancloud/LCObject;->className:Ljava/lang/String;

    return-void
.end method

.method public setFetchWhenSave(Z)V
    .registers 2

    .line 188
    iput-boolean p1, p0, Lcn/leancloud/LCObject;->fetchWhenSave:Z

    return-void
.end method

.method public setObjectId(Ljava/lang/String;)V
    .registers 4

    .line 169
    iput-object p1, p0, Lcn/leancloud/LCObject;->objectId:Ljava/lang/String;

    .line 170
    iget-object v0, p0, Lcn/leancloud/LCObject;->serverData:Ljava/util/concurrent/ConcurrentMap;

    if-eqz v0, :cond_13

    invoke-static {p1}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_13

    .line 171
    iget-object v0, p0, Lcn/leancloud/LCObject;->serverData:Ljava/util/concurrent/ConcurrentMap;

    const-string v1, "objectId"

    invoke-interface {v0, v1, p1}, Ljava/util/concurrent/ConcurrentMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_13
    return-void
.end method

.method setUuid(Ljava/lang/String;)V
    .registers 2

    .line 204
    iput-object p1, p0, Lcn/leancloud/LCObject;->uuid:Ljava/lang/String;

    return-void
.end method

.method public toJSONObject()Lcn/leancloud/json/JSONObject;
    .registers 2

    .line 1711
    iget-object v0, p0, Lcn/leancloud/LCObject;->serverData:Ljava/util/concurrent/ConcurrentMap;

    invoke-static {v0}, Lcn/leancloud/json/JSONObject$Builder;->create(Ljava/util/Map;)Lcn/leancloud/json/JSONObject;

    move-result-object v0

    return-object v0
.end method

.method public toJSONString()Ljava/lang/String;
    .registers 2

    .line 1719
    invoke-static {p0}, Lcn/leancloud/json/JSON;->toJSONString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .registers 2

    .line 1820
    invoke-virtual {p0}, Lcn/leancloud/LCObject;->toJSONString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method protected validFieldName(Ljava/lang/String;)V
    .registers 5

    .line 488
    invoke-static {p1}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_3a

    const-string v0, "_"

    .line 491
    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_32

    .line 494
    sget-object v0, Lcn/leancloud/LCObject;->RESERVED_ATTRS:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_17

    return-void

    .line 495
    :cond_17
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "key("

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, ") is reserved by LeanCloud"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 492
    :cond_32
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "key should not start with \'_\'"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 489
    :cond_3a
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Blank key"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

###### Class cn.leancloud.LCObject.AnonymousClass1 (cn.leancloud.LCObject$1)
.class Lcn/leancloud/LCObject$1;
.super Ljava/lang/Object;
.source "LCObject.java"

# interfaces
.implements Lio/reactivex/functions/Function;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/leancloud/LCObject;->saveSelfOperations(Lcn/leancloud/LCUser;Lcn/leancloud/LCSaveOption;)Lio/reactivex/Observable;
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
        "Ljava/util/Map<",
        "Ljava/lang/String;",
        "Ljava/lang/Object;",
        ">;>;",
        "Lcn/leancloud/LCObject;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcn/leancloud/LCObject;


# direct methods
.method constructor <init>(Lcn/leancloud/LCObject;)V
    .registers 2

    .line 865
    iput-object p1, p0, Lcn/leancloud/LCObject$1;->this$0:Lcn/leancloud/LCObject;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public apply(Ljava/util/List;)Lcn/leancloud/LCObject;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;>;)",
            "Lcn/leancloud/LCObject;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    if-eqz p1, :cond_3a

    .line 867
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_3a

    .line 868
    sget-object v0, Lcn/leancloud/LCObject;->logger:Lcn/leancloud/LCLogger;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "batchSave result: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcn/leancloud/LCLogger;->d(Ljava/lang/String;)V

    .line 870
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Map;

    if-eqz p1, :cond_3a

    .line 872
    iget-object v0, p0, Lcn/leancloud/LCObject$1;->this$0:Lcn/leancloud/LCObject;

    iget-object v0, v0, Lcn/leancloud/LCObject;->serverData:Ljava/util/concurrent/ConcurrentMap;

    invoke-static {v0, p1}, Lcn/leancloud/utils/LCUtils;->mergeConcurrentMap(Ljava/util/concurrent/ConcurrentMap;Ljava/util/Map;)V

    .line 873
    iget-object p1, p0, Lcn/leancloud/LCObject$1;->this$0:Lcn/leancloud/LCObject;

    invoke-virtual {p1}, Lcn/leancloud/LCObject;->onSaveSuccess()V

    .line 876
    :cond_3a
    iget-object p1, p0, Lcn/leancloud/LCObject$1;->this$0:Lcn/leancloud/LCObject;

    return-object p1
.end method

.method public bridge synthetic apply(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 865
    check-cast p1, Ljava/util/List;

    invoke-virtual {p0, p1}, Lcn/leancloud/LCObject$1;->apply(Ljava/util/List;)Lcn/leancloud/LCObject;

    move-result-object p1

    return-object p1
.end method

###### Class cn.leancloud.LCObject.AnonymousClass10 (cn.leancloud.LCObject$10)
.class Lcn/leancloud/LCObject$10;
.super Ljava/lang/Object;
.source "LCObject.java"

# interfaces
.implements Lio/reactivex/functions/Function;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/leancloud/LCObject;->refreshInBackground(Lcn/leancloud/LCUser;Ljava/lang/String;)Lio/reactivex/Observable;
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
        "Lcn/leancloud/LCObject;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcn/leancloud/LCObject;


# direct methods
.method constructor <init>(Lcn/leancloud/LCObject;)V
    .registers 2

    .line 1434
    iput-object p1, p0, Lcn/leancloud/LCObject$10;->this$0:Lcn/leancloud/LCObject;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public apply(Lcn/leancloud/LCObject;)Lcn/leancloud/LCObject;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 1437
    iget-object v0, p0, Lcn/leancloud/LCObject$10;->this$0:Lcn/leancloud/LCObject;

    iget-object v0, v0, Lcn/leancloud/LCObject;->serverData:Ljava/util/concurrent/ConcurrentMap;

    invoke-interface {v0}, Ljava/util/concurrent/ConcurrentMap;->clear()V

    .line 1438
    iget-object v0, p0, Lcn/leancloud/LCObject$10;->this$0:Lcn/leancloud/LCObject;

    iget-object v0, v0, Lcn/leancloud/LCObject;->serverData:Ljava/util/concurrent/ConcurrentMap;

    iget-object p1, p1, Lcn/leancloud/LCObject;->serverData:Ljava/util/concurrent/ConcurrentMap;

    invoke-interface {v0, p1}, Ljava/util/concurrent/ConcurrentMap;->putAll(Ljava/util/Map;)V

    .line 1439
    iget-object p1, p0, Lcn/leancloud/LCObject$10;->this$0:Lcn/leancloud/LCObject;

    invoke-virtual {p1}, Lcn/leancloud/LCObject;->onDataSynchronized()V

    .line 1440
    iget-object p1, p0, Lcn/leancloud/LCObject$10;->this$0:Lcn/leancloud/LCObject;

    return-object p1
.end method

.method public bridge synthetic apply(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 1434
    check-cast p1, Lcn/leancloud/LCObject;

    invoke-virtual {p0, p1}, Lcn/leancloud/LCObject$10;->apply(Lcn/leancloud/LCObject;)Lcn/leancloud/LCObject;

    move-result-object p1

    return-object p1
.end method

###### Class cn.leancloud.LCObject.AnonymousClass11 (cn.leancloud.LCObject$11)
.class Lcn/leancloud/LCObject$11;
.super Ljava/lang/Object;
.source "LCObject.java"

# interfaces
.implements Lio/reactivex/functions/Function;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/leancloud/LCObject;->refreshInBackground(Lcn/leancloud/LCUser;Ljava/lang/String;)Lio/reactivex/Observable;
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
        "Lcn/leancloud/LCObject;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcn/leancloud/LCObject;

.field final synthetic val$includeKeys:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcn/leancloud/LCObject;Ljava/lang/String;)V
    .registers 3

    .line 1445
    iput-object p1, p0, Lcn/leancloud/LCObject$11;->this$0:Lcn/leancloud/LCObject;

    iput-object p2, p0, Lcn/leancloud/LCObject$11;->val$includeKeys:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public apply(Lcn/leancloud/LCObject;)Lcn/leancloud/LCObject;
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 1447
    iget-object v0, p0, Lcn/leancloud/LCObject$11;->val$includeKeys:Ljava/lang/String;

    invoke-static {v0}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3c

    .line 1448
    iget-object v0, p0, Lcn/leancloud/LCObject$11;->this$0:Lcn/leancloud/LCObject;

    iget-object v0, v0, Lcn/leancloud/LCObject;->className:Ljava/lang/String;

    const-string v1, "_User"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_21

    iget-object v0, p0, Lcn/leancloud/LCObject$11;->this$0:Lcn/leancloud/LCObject;

    instance-of v1, v0, Lcn/leancloud/LCUser;

    if-eqz v1, :cond_1b

    goto :goto_21

    .line 1455
    :cond_1b
    iget-object v0, v0, Lcn/leancloud/LCObject;->serverData:Ljava/util/concurrent/ConcurrentMap;

    invoke-interface {v0}, Ljava/util/concurrent/ConcurrentMap;->clear()V

    goto :goto_74

    .line 1449
    :cond_21
    :goto_21
    iget-object v0, p0, Lcn/leancloud/LCObject$11;->this$0:Lcn/leancloud/LCObject;

    iget-object v0, v0, Lcn/leancloud/LCObject;->serverData:Ljava/util/concurrent/ConcurrentMap;

    const-string v1, "sessionToken"

    invoke-interface {v0, v1}, Ljava/util/concurrent/ConcurrentMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 1450
    iget-object v2, p0, Lcn/leancloud/LCObject$11;->this$0:Lcn/leancloud/LCObject;

    iget-object v2, v2, Lcn/leancloud/LCObject;->serverData:Ljava/util/concurrent/ConcurrentMap;

    invoke-interface {v2}, Ljava/util/concurrent/ConcurrentMap;->clear()V

    if-eqz v0, :cond_74

    .line 1452
    iget-object v2, p0, Lcn/leancloud/LCObject$11;->this$0:Lcn/leancloud/LCObject;

    iget-object v2, v2, Lcn/leancloud/LCObject;->serverData:Ljava/util/concurrent/ConcurrentMap;

    invoke-interface {v2, v1, v0}, Ljava/util/concurrent/ConcurrentMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_74

    .line 1459
    :cond_3c
    iget-object v0, p0, Lcn/leancloud/LCObject$11;->val$includeKeys:Ljava/lang/String;

    const-string v1, ","

    invoke-virtual {v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 1460
    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_47
    if-ge v3, v1, :cond_74

    aget-object v4, v0, v3

    .line 1461
    invoke-static {v4}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_52

    goto :goto_71

    :cond_52
    const-string v5, "."

    .line 1463
    invoke-virtual {v4, v5}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v6

    if-lez v6, :cond_6a

    .line 1464
    invoke-virtual {v4, v5}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v5

    invoke-virtual {v4, v2, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    .line 1465
    iget-object v5, p0, Lcn/leancloud/LCObject$11;->this$0:Lcn/leancloud/LCObject;

    iget-object v5, v5, Lcn/leancloud/LCObject;->serverData:Ljava/util/concurrent/ConcurrentMap;

    invoke-interface {v5, v4}, Ljava/util/concurrent/ConcurrentMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_71

    .line 1467
    :cond_6a
    iget-object v5, p0, Lcn/leancloud/LCObject$11;->this$0:Lcn/leancloud/LCObject;

    iget-object v5, v5, Lcn/leancloud/LCObject;->serverData:Ljava/util/concurrent/ConcurrentMap;

    invoke-interface {v5, v4}, Ljava/util/concurrent/ConcurrentMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    :goto_71
    add-int/lit8 v3, v3, 0x1

    goto :goto_47

    .line 1471
    :cond_74
    :goto_74
    iget-object v0, p0, Lcn/leancloud/LCObject$11;->this$0:Lcn/leancloud/LCObject;

    iget-object v0, v0, Lcn/leancloud/LCObject;->serverData:Ljava/util/concurrent/ConcurrentMap;

    iget-object p1, p1, Lcn/leancloud/LCObject;->serverData:Ljava/util/concurrent/ConcurrentMap;

    invoke-interface {v0, p1}, Ljava/util/concurrent/ConcurrentMap;->putAll(Ljava/util/Map;)V

    .line 1472
    iget-object p1, p0, Lcn/leancloud/LCObject$11;->this$0:Lcn/leancloud/LCObject;

    invoke-virtual {p1}, Lcn/leancloud/LCObject;->onDataSynchronized()V

    .line 1473
    iget-object p1, p0, Lcn/leancloud/LCObject$11;->this$0:Lcn/leancloud/LCObject;

    return-object p1
.end method

.method public bridge synthetic apply(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 1445
    check-cast p1, Lcn/leancloud/LCObject;

    invoke-virtual {p0, p1}, Lcn/leancloud/LCObject$11;->apply(Lcn/leancloud/LCObject;)Lcn/leancloud/LCObject;

    move-result-object p1

    return-object p1
.end method

###### Class cn.leancloud.LCObject.AnonymousClass2 (cn.leancloud.LCObject$2)
.class Lcn/leancloud/LCObject$2;
.super Ljava/lang/Object;
.source "LCObject.java"

# interfaces
.implements Lio/reactivex/functions/Function;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/leancloud/LCObject;->saveSelfOperations(Lcn/leancloud/LCUser;Lcn/leancloud/LCSaveOption;)Lio/reactivex/Observable;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lio/reactivex/functions/Function<",
        "Lcn/leancloud/json/JSONObject;",
        "Lcn/leancloud/LCObject;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcn/leancloud/LCObject;

.field final synthetic val$currentObjectId:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcn/leancloud/LCObject;Ljava/lang/String;)V
    .registers 3

    .line 880
    iput-object p1, p0, Lcn/leancloud/LCObject$2;->this$0:Lcn/leancloud/LCObject;

    iput-object p2, p0, Lcn/leancloud/LCObject$2;->val$currentObjectId:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public apply(Lcn/leancloud/json/JSONObject;)Lcn/leancloud/LCObject;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    if-eqz p1, :cond_32

    .line 883
    sget-object v0, Lcn/leancloud/LCObject;->logger:Lcn/leancloud/LCLogger;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "batchUpdate result: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcn/leancloud/json/JSONObject;->toJSONString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcn/leancloud/LCLogger;->d(Ljava/lang/String;)V

    .line 884
    iget-object v0, p0, Lcn/leancloud/LCObject$2;->val$currentObjectId:Ljava/lang/String;

    const-class v1, Ljava/util/Map;

    invoke-virtual {p1, v0, v1}, Lcn/leancloud/json/JSONObject;->getObject(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Map;

    if-eqz p1, :cond_32

    .line 886
    iget-object v0, p0, Lcn/leancloud/LCObject$2;->this$0:Lcn/leancloud/LCObject;

    iget-object v0, v0, Lcn/leancloud/LCObject;->serverData:Ljava/util/concurrent/ConcurrentMap;

    invoke-static {v0, p1}, Lcn/leancloud/utils/LCUtils;->mergeConcurrentMap(Ljava/util/concurrent/ConcurrentMap;Ljava/util/Map;)V

    .line 887
    iget-object p1, p0, Lcn/leancloud/LCObject$2;->this$0:Lcn/leancloud/LCObject;

    invoke-virtual {p1}, Lcn/leancloud/LCObject;->onSaveSuccess()V

    .line 890
    :cond_32
    iget-object p1, p0, Lcn/leancloud/LCObject$2;->this$0:Lcn/leancloud/LCObject;

    return-object p1
.end method

.method public bridge synthetic apply(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 880
    check-cast p1, Lcn/leancloud/json/JSONObject;

    invoke-virtual {p0, p1}, Lcn/leancloud/LCObject$2;->apply(Lcn/leancloud/json/JSONObject;)Lcn/leancloud/LCObject;

    move-result-object p1

    return-object p1
.end method

###### Class cn.leancloud.LCObject.AnonymousClass3 (cn.leancloud.LCObject$3)
.class Lcn/leancloud/LCObject$3;
.super Ljava/lang/Object;
.source "LCObject.java"

# interfaces
.implements Lio/reactivex/functions/Function;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/leancloud/LCObject;->saveSelfOperations(Lcn/leancloud/LCUser;Lcn/leancloud/LCSaveOption;)Lio/reactivex/Observable;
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
        "Lcn/leancloud/LCObject;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcn/leancloud/LCObject;

.field final synthetic val$needFetch:Z


# direct methods
.method constructor <init>(Lcn/leancloud/LCObject;Z)V
    .registers 3

    .line 904
    iput-object p1, p0, Lcn/leancloud/LCObject$3;->this$0:Lcn/leancloud/LCObject;

    iput-boolean p2, p0, Lcn/leancloud/LCObject$3;->val$needFetch:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public apply(Lcn/leancloud/LCObject;)Lcn/leancloud/LCObject;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 907
    iget-object v0, p0, Lcn/leancloud/LCObject$3;->this$0:Lcn/leancloud/LCObject;

    iget-boolean v1, p0, Lcn/leancloud/LCObject$3;->val$needFetch:Z

    invoke-virtual {v0, p1, v1}, Lcn/leancloud/LCObject;->mergeRawData(Lcn/leancloud/LCObject;Z)V

    .line 908
    iget-object p1, p0, Lcn/leancloud/LCObject$3;->this$0:Lcn/leancloud/LCObject;

    invoke-virtual {p1}, Lcn/leancloud/LCObject;->onSaveSuccess()V

    .line 909
    iget-object p1, p0, Lcn/leancloud/LCObject$3;->this$0:Lcn/leancloud/LCObject;

    return-object p1
.end method

.method public bridge synthetic apply(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 904
    check-cast p1, Lcn/leancloud/LCObject;

    invoke-virtual {p0, p1}, Lcn/leancloud/LCObject$3;->apply(Lcn/leancloud/LCObject;)Lcn/leancloud/LCObject;

    move-result-object p1

    return-object p1
.end method

###### Class cn.leancloud.LCObject.AnonymousClass4 (cn.leancloud.LCObject$4)
.class Lcn/leancloud/LCObject$4;
.super Ljava/lang/Object;
.source "LCObject.java"

# interfaces
.implements Lio/reactivex/functions/Function;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/leancloud/LCObject;->saveSelfOperations(Lcn/leancloud/LCUser;Lcn/leancloud/LCSaveOption;)Lio/reactivex/Observable;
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
        "Lcn/leancloud/LCObject;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcn/leancloud/LCObject;

.field final synthetic val$needFetch:Z


# direct methods
.method constructor <init>(Lcn/leancloud/LCObject;Z)V
    .registers 3

    .line 915
    iput-object p1, p0, Lcn/leancloud/LCObject$4;->this$0:Lcn/leancloud/LCObject;

    iput-boolean p2, p0, Lcn/leancloud/LCObject$4;->val$needFetch:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public apply(Lcn/leancloud/LCObject;)Lcn/leancloud/LCObject;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 918
    iget-object v0, p0, Lcn/leancloud/LCObject$4;->this$0:Lcn/leancloud/LCObject;

    iget-boolean v1, p0, Lcn/leancloud/LCObject$4;->val$needFetch:Z

    invoke-virtual {v0, p1, v1}, Lcn/leancloud/LCObject;->mergeRawData(Lcn/leancloud/LCObject;Z)V

    .line 919
    iget-object p1, p0, Lcn/leancloud/LCObject$4;->this$0:Lcn/leancloud/LCObject;

    invoke-virtual {p1}, Lcn/leancloud/LCObject;->onSaveSuccess()V

    .line 920
    iget-object p1, p0, Lcn/leancloud/LCObject$4;->this$0:Lcn/leancloud/LCObject;

    return-object p1
.end method

.method public bridge synthetic apply(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 915
    check-cast p1, Lcn/leancloud/LCObject;

    invoke-virtual {p0, p1}, Lcn/leancloud/LCObject$4;->apply(Lcn/leancloud/LCObject;)Lcn/leancloud/LCObject;

    move-result-object p1

    return-object p1
.end method

###### Class cn.leancloud.LCObject.AnonymousClass5 (cn.leancloud.LCObject$5)
.class Lcn/leancloud/LCObject$5;
.super Ljava/lang/Object;
.source "LCObject.java"

# interfaces
.implements Lio/reactivex/functions/Function;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/leancloud/LCObject;->saveSelfOperations(Lcn/leancloud/LCUser;Lcn/leancloud/LCSaveOption;)Lio/reactivex/Observable;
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
        "Lcn/leancloud/LCObject;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcn/leancloud/LCObject;

.field final synthetic val$needFetch:Z


# direct methods
.method constructor <init>(Lcn/leancloud/LCObject;Z)V
    .registers 3

    .line 926
    iput-object p1, p0, Lcn/leancloud/LCObject$5;->this$0:Lcn/leancloud/LCObject;

    iput-boolean p2, p0, Lcn/leancloud/LCObject$5;->val$needFetch:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public apply(Lcn/leancloud/LCObject;)Lcn/leancloud/LCObject;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 929
    iget-object v0, p0, Lcn/leancloud/LCObject$5;->this$0:Lcn/leancloud/LCObject;

    iget-boolean v1, p0, Lcn/leancloud/LCObject$5;->val$needFetch:Z

    invoke-virtual {v0, p1, v1}, Lcn/leancloud/LCObject;->mergeRawData(Lcn/leancloud/LCObject;Z)V

    .line 930
    iget-object p1, p0, Lcn/leancloud/LCObject$5;->this$0:Lcn/leancloud/LCObject;

    invoke-virtual {p1}, Lcn/leancloud/LCObject;->onSaveSuccess()V

    .line 931
    iget-object p1, p0, Lcn/leancloud/LCObject$5;->this$0:Lcn/leancloud/LCObject;

    return-object p1
.end method

.method public bridge synthetic apply(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 926
    check-cast p1, Lcn/leancloud/LCObject;

    invoke-virtual {p0, p1}, Lcn/leancloud/LCObject$5;->apply(Lcn/leancloud/LCObject;)Lcn/leancloud/LCObject;

    move-result-object p1

    return-object p1
.end method

###### Class cn.leancloud.LCObject.AnonymousClass6 (cn.leancloud.LCObject$6)
.class Lcn/leancloud/LCObject$6;
.super Ljava/lang/Object;
.source "LCObject.java"

# interfaces
.implements Lio/reactivex/functions/Function;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/leancloud/LCObject;->saveInBackground(Lcn/leancloud/LCUser;Lcn/leancloud/LCSaveOption;)Lio/reactivex/Observable;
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
        "Lio/reactivex/Observable<",
        "+",
        "Lcn/leancloud/LCObject;",
        ">;>;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcn/leancloud/LCObject;

.field final synthetic val$asAuthenticatedUser:Lcn/leancloud/LCUser;

.field final synthetic val$option:Lcn/leancloud/LCSaveOption;


# direct methods
.method constructor <init>(Lcn/leancloud/LCObject;Lcn/leancloud/LCUser;Lcn/leancloud/LCSaveOption;)V
    .registers 4

    .line 987
    iput-object p1, p0, Lcn/leancloud/LCObject$6;->this$0:Lcn/leancloud/LCObject;

    iput-object p2, p0, Lcn/leancloud/LCObject$6;->val$asAuthenticatedUser:Lcn/leancloud/LCUser;

    iput-object p3, p0, Lcn/leancloud/LCObject$6;->val$option:Lcn/leancloud/LCSaveOption;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public apply(Ljava/util/List;)Lio/reactivex/Observable;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcn/leancloud/LCObject;",
            ">;)",
            "Lio/reactivex/Observable<",
            "+",
            "Lcn/leancloud/LCObject;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 990
    sget-object v0, Lcn/leancloud/LCObject;->logger:Lcn/leancloud/LCLogger;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "First, try to execute save operations in thread: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcn/leancloud/LCLogger;->d(Ljava/lang/String;)V

    .line 991
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_1c
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2e

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcn/leancloud/LCObject;

    .line 992
    iget-object v1, p0, Lcn/leancloud/LCObject$6;->val$asAuthenticatedUser:Lcn/leancloud/LCUser;

    invoke-virtual {v0, v1}, Lcn/leancloud/LCObject;->save(Lcn/leancloud/LCUser;)V

    goto :goto_1c

    .line 994
    :cond_2e
    sget-object p1, Lcn/leancloud/LCObject;->logger:Lcn/leancloud/LCLogger;

    const-string v0, "Second, save object itself..."

    invoke-virtual {p1, v0}, Lcn/leancloud/LCLogger;->d(Ljava/lang/String;)V

    .line 995
    iget-object p1, p0, Lcn/leancloud/LCObject$6;->this$0:Lcn/leancloud/LCObject;

    iget-object v0, p0, Lcn/leancloud/LCObject$6;->val$asAuthenticatedUser:Lcn/leancloud/LCUser;

    iget-object v1, p0, Lcn/leancloud/LCObject$6;->val$option:Lcn/leancloud/LCSaveOption;

    invoke-static {p1, v0, v1}, Lcn/leancloud/LCObject;->access$000(Lcn/leancloud/LCObject;Lcn/leancloud/LCUser;Lcn/leancloud/LCSaveOption;)Lio/reactivex/Observable;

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

    .line 987
    check-cast p1, Ljava/util/List;

    invoke-virtual {p0, p1}, Lcn/leancloud/LCObject$6;->apply(Ljava/util/List;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1
.end method

###### Class cn.leancloud.LCObject.AnonymousClass7 (cn.leancloud.LCObject$7)
.class final Lcn/leancloud/LCObject$7;
.super Ljava/lang/Object;
.source "LCObject.java"

# interfaces
.implements Lio/reactivex/functions/Function;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/leancloud/LCObject;->saveAllInBackground(Lcn/leancloud/LCUser;Ljava/util/Collection;)Lio/reactivex/Observable;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lio/reactivex/functions/Function<",
        "Ljava/util/List<",
        "Lcn/leancloud/LCFile;",
        ">;",
        "Lio/reactivex/ObservableSource<",
        "Lcn/leancloud/json/JSONArray;",
        ">;>;"
    }
.end annotation


# instance fields
.field final synthetic val$asAuthenticatedUser:Lcn/leancloud/LCUser;

.field final synthetic val$objects:Ljava/util/Collection;


# direct methods
.method constructor <init>(Lcn/leancloud/LCUser;Ljava/util/Collection;)V
    .registers 3

    .line 1099
    iput-object p1, p0, Lcn/leancloud/LCObject$7;->val$asAuthenticatedUser:Lcn/leancloud/LCUser;

    iput-object p2, p0, Lcn/leancloud/LCObject$7;->val$objects:Ljava/util/Collection;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public apply(Ljava/util/List;)Lio/reactivex/ObservableSource;
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcn/leancloud/LCFile;",
            ">;)",
            "Lio/reactivex/ObservableSource<",
            "Lcn/leancloud/json/JSONArray;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 1102
    sget-object v0, Lcn/leancloud/LCObject;->logger:Lcn/leancloud/LCLogger;

    const-string v1, "begin to save objects with batch mode..."

    invoke-virtual {v0, v1}, Lcn/leancloud/LCLogger;->d(Ljava/lang/String;)V

    if-eqz p1, :cond_25

    .line 1103
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_25

    .line 1104
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_13
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_25

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcn/leancloud/LCFile;

    .line 1105
    iget-object v1, p0, Lcn/leancloud/LCObject$7;->val$asAuthenticatedUser:Lcn/leancloud/LCUser;

    invoke-virtual {v0, v1}, Lcn/leancloud/LCFile;->save(Lcn/leancloud/LCUser;)V

    goto :goto_13

    :cond_25
    const/4 p1, 0x0

    .line 1108
    invoke-static {p1}, Lcn/leancloud/json/JSONArray$Builder;->create(Ljava/util/List;)Lcn/leancloud/json/JSONArray;

    move-result-object v0

    .line 1109
    iget-object v1, p0, Lcn/leancloud/LCObject$7;->val$objects:Ljava/util/Collection;

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_30
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_5f

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcn/leancloud/LCObject;

    .line 1110
    invoke-virtual {v2}, Lcn/leancloud/LCObject;->generateChangedParam()Lcn/leancloud/json/JSONObject;

    move-result-object v3

    .line 1111
    invoke-static {p1}, Lcn/leancloud/json/JSONObject$Builder;->create(Ljava/util/Map;)Lcn/leancloud/json/JSONObject;

    move-result-object v4

    const-string v5, "method"

    .line 1112
    invoke-virtual {v2}, Lcn/leancloud/LCObject;->getRequestMethod()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v5, v6}, Lcn/leancloud/json/JSONObject;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v5, "path"

    .line 1113
    invoke-virtual {v2}, Lcn/leancloud/LCObject;->getRequestRawEndpoint()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v4, v5, v2}, Lcn/leancloud/json/JSONObject;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v2, "body"

    .line 1114
    invoke-virtual {v4, v2, v3}, Lcn/leancloud/json/JSONObject;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1115
    invoke-virtual {v0, v4}, Lcn/leancloud/json/JSONArray;->add(Ljava/lang/Object;)Z

    goto :goto_30

    .line 1118
    :cond_5f
    invoke-static {p1}, Lcn/leancloud/json/JSONObject$Builder;->create(Ljava/util/Map;)Lcn/leancloud/json/JSONObject;

    move-result-object p1

    const-string v1, "requests"

    .line 1119
    invoke-virtual {p1, v1, v0}, Lcn/leancloud/json/JSONObject;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1120
    invoke-static {}, Lcn/leancloud/core/PaasClient;->getStorageClient()Lcn/leancloud/core/StorageClient;

    move-result-object v0

    iget-object v1, p0, Lcn/leancloud/LCObject$7;->val$asAuthenticatedUser:Lcn/leancloud/LCUser;

    invoke-virtual {v0, v1, p1}, Lcn/leancloud/core/StorageClient;->batchSave(Lcn/leancloud/LCUser;Lcn/leancloud/json/JSONObject;)Lio/reactivex/Observable;

    move-result-object p1

    new-instance v0, Lcn/leancloud/LCObject$7$1;

    invoke-direct {v0, p0}, Lcn/leancloud/LCObject$7$1;-><init>(Lcn/leancloud/LCObject$7;)V

    invoke-virtual {p1, v0}, Lio/reactivex/Observable;->map(Lio/reactivex/functions/Function;)Lio/reactivex/Observable;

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

    .line 1099
    check-cast p1, Ljava/util/List;

    invoke-virtual {p0, p1}, Lcn/leancloud/LCObject$7;->apply(Ljava/util/List;)Lio/reactivex/ObservableSource;

    move-result-object p1

    return-object p1
.end method

###### Class cn.leancloud.LCObject.AnonymousClass7.AnonymousClass1 (cn.leancloud.LCObject$7$1)
.class Lcn/leancloud/LCObject$7$1;
.super Ljava/lang/Object;
.source "LCObject.java"

# interfaces
.implements Lio/reactivex/functions/Function;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/leancloud/LCObject$7;->apply(Ljava/util/List;)Lio/reactivex/ObservableSource;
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
        "Ljava/util/Map<",
        "Ljava/lang/String;",
        "Ljava/lang/Object;",
        ">;>;",
        "Lcn/leancloud/json/JSONArray;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcn/leancloud/LCObject$7;


# direct methods
.method constructor <init>(Lcn/leancloud/LCObject$7;)V
    .registers 2

    .line 1120
    iput-object p1, p0, Lcn/leancloud/LCObject$7$1;->this$0:Lcn/leancloud/LCObject$7;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public apply(Ljava/util/List;)Lcn/leancloud/json/JSONArray;
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;>;)",
            "Lcn/leancloud/json/JSONArray;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const/4 v0, 0x0

    .line 1123
    invoke-static {v0}, Lcn/leancloud/json/JSONArray$Builder;->create(Ljava/util/List;)Lcn/leancloud/json/JSONArray;

    move-result-object v0

    if-eqz p1, :cond_7d

    .line 1124
    iget-object v1, p0, Lcn/leancloud/LCObject$7$1;->this$0:Lcn/leancloud/LCObject$7;

    iget-object v1, v1, Lcn/leancloud/LCObject$7;->val$objects:Ljava/util/Collection;

    invoke-interface {v1}, Ljava/util/Collection;->size()I

    move-result v1

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v2

    if-ne v1, v2, :cond_7d

    .line 1125
    sget-object v1, Lcn/leancloud/LCObject;->logger:Lcn/leancloud/LCLogger;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "batchSave result: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcn/leancloud/LCLogger;->d(Ljava/lang/String;)V

    .line 1126
    iget-object v1, p0, Lcn/leancloud/LCObject$7$1;->this$0:Lcn/leancloud/LCObject$7;

    iget-object v1, v1, Lcn/leancloud/LCObject$7;->val$objects:Ljava/util/Collection;

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    const/4 v2, 0x0

    .line 1128
    :goto_36
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_7d

    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_7d

    .line 1129
    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map;

    invoke-static {v3}, Lcn/leancloud/json/JSONObject$Builder;->create(Ljava/util/Map;)Lcn/leancloud/json/JSONObject;

    move-result-object v3

    .line 1130
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcn/leancloud/LCObject;

    const-string/jumbo v5, "success"

    .line 1131
    invoke-virtual {v3, v5}, Lcn/leancloud/json/JSONObject;->containsKey(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_6c

    .line 1132
    iget-object v6, v4, Lcn/leancloud/LCObject;->serverData:Ljava/util/concurrent/ConcurrentMap;

    invoke-virtual {v3, v5}, Lcn/leancloud/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lcn/leancloud/json/JSONObject;

    move-result-object v5

    invoke-virtual {v5}, Lcn/leancloud/json/JSONObject;->getInnerMap()Ljava/util/Map;

    move-result-object v5

    invoke-static {v6, v5}, Lcn/leancloud/utils/LCUtils;->mergeConcurrentMap(Ljava/util/concurrent/ConcurrentMap;Ljava/util/Map;)V

    .line 1133
    invoke-virtual {v4}, Lcn/leancloud/LCObject;->onSaveSuccess()V

    goto :goto_77

    :cond_6c
    const-string v5, "error"

    .line 1134
    invoke-virtual {v3, v5}, Lcn/leancloud/json/JSONObject;->containsKey(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_77

    .line 1135
    invoke-virtual {v4}, Lcn/leancloud/LCObject;->onSaveFailure()V

    .line 1137
    :cond_77
    :goto_77
    invoke-virtual {v0, v3}, Lcn/leancloud/json/JSONArray;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_36

    :cond_7d
    return-object v0
.end method

.method public bridge synthetic apply(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 1120
    check-cast p1, Ljava/util/List;

    invoke-virtual {p0, p1}, Lcn/leancloud/LCObject$7$1;->apply(Ljava/util/List;)Lcn/leancloud/json/JSONArray;

    move-result-object p1

    return-object p1
.end method

###### Class cn.leancloud.LCObject.AnonymousClass8 (cn.leancloud.LCObject$8)
.class Lcn/leancloud/LCObject$8;
.super Ljava/lang/Object;
.source "LCObject.java"

# interfaces
.implements Lio/reactivex/Observer;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/leancloud/LCObject;->saveEventually(Lcn/leancloud/LCUser;)V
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
.field final synthetic this$0:Lcn/leancloud/LCObject;


# direct methods
.method constructor <init>(Lcn/leancloud/LCObject;)V
    .registers 2

    .line 1174
    iput-object p1, p0, Lcn/leancloud/LCObject$8;->this$0:Lcn/leancloud/LCObject;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onComplete()V
    .registers 1

    return-void
.end method

.method public onError(Ljava/lang/Throwable;)V
    .registers 3

    .line 1188
    iget-object p1, p0, Lcn/leancloud/LCObject$8;->this$0:Lcn/leancloud/LCObject;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcn/leancloud/LCObject;->access$100(Lcn/leancloud/LCObject;Z)V

    return-void
.end method

.method public onNext(Lcn/leancloud/LCObject;)V
    .registers 3

    .line 1182
    sget-object p1, Lcn/leancloud/LCObject;->logger:Lcn/leancloud/LCLogger;

    const-string/jumbo v0, "succeed to save directly"

    invoke-virtual {p1, v0}, Lcn/leancloud/LCLogger;->d(Ljava/lang/String;)V

    return-void
.end method

.method public bridge synthetic onNext(Ljava/lang/Object;)V
    .registers 2

    .line 1174
    check-cast p1, Lcn/leancloud/LCObject;

    invoke-virtual {p0, p1}, Lcn/leancloud/LCObject$8;->onNext(Lcn/leancloud/LCObject;)V

    return-void
.end method

.method public onSubscribe(Lio/reactivex/disposables/Disposable;)V
    .registers 2

    return-void
.end method

###### Class cn.leancloud.LCObject.AnonymousClass9 (cn.leancloud.LCObject$9)
.class Lcn/leancloud/LCObject$9;
.super Ljava/lang/Object;
.source "LCObject.java"

# interfaces
.implements Lio/reactivex/Observer;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/leancloud/LCObject;->deleteEventually(Lcn/leancloud/LCUser;)V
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
.field final synthetic this$0:Lcn/leancloud/LCObject;


# direct methods
.method constructor <init>(Lcn/leancloud/LCObject;)V
    .registers 2

    .line 1232
    iput-object p1, p0, Lcn/leancloud/LCObject$9;->this$0:Lcn/leancloud/LCObject;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onComplete()V
    .registers 1

    return-void
.end method

.method public onError(Ljava/lang/Throwable;)V
    .registers 3

    .line 1245
    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    const-string v0, "not find object by id"

    invoke-virtual {p1, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result p1

    const/4 v0, 0x1

    if-lez p1, :cond_f

    move p1, v0

    goto :goto_10

    :cond_f
    const/4 p1, 0x0

    :goto_10
    if-eqz p1, :cond_1a

    .line 1247
    sget-object p1, Lcn/leancloud/LCObject;->logger:Lcn/leancloud/LCLogger;

    const-string v0, "not found object, equals that operation succeed."

    invoke-virtual {p1, v0}, Lcn/leancloud/LCLogger;->d(Ljava/lang/String;)V

    goto :goto_1f

    .line 1249
    :cond_1a
    iget-object p1, p0, Lcn/leancloud/LCObject$9;->this$0:Lcn/leancloud/LCObject;

    invoke-static {p1, v0}, Lcn/leancloud/LCObject;->access$100(Lcn/leancloud/LCObject;Z)V

    :goto_1f
    return-void
.end method

.method public onNext(Lcn/leancloud/types/LCNull;)V
    .registers 3

    .line 1240
    sget-object p1, Lcn/leancloud/LCObject;->logger:Lcn/leancloud/LCLogger;

    const-string/jumbo v0, "succeed to delete directly."

    invoke-virtual {p1, v0}, Lcn/leancloud/LCLogger;->d(Ljava/lang/String;)V

    return-void
.end method

.method public bridge synthetic onNext(Ljava/lang/Object;)V
    .registers 2

    .line 1232
    check-cast p1, Lcn/leancloud/types/LCNull;

    invoke-virtual {p0, p1}, Lcn/leancloud/LCObject$9;->onNext(Lcn/leancloud/types/LCNull;)V

    return-void
.end method

.method public onSubscribe(Lio/reactivex/disposables/Disposable;)V
    .registers 2

    return-void
.end method

###### Class cn.leancloud.LCObject.Hook (cn.leancloud.LCObject$Hook)
.class public final enum Lcn/leancloud/LCObject$Hook;
.super Ljava/lang/Enum;
.source "LCObject.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcn/leancloud/LCObject;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "Hook"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcn/leancloud/LCObject$Hook;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcn/leancloud/LCObject$Hook;

.field public static final enum afterDelete:Lcn/leancloud/LCObject$Hook;

.field public static final enum afterSave:Lcn/leancloud/LCObject$Hook;

.field public static final enum afterUpdate:Lcn/leancloud/LCObject$Hook;

.field public static final enum beforeDelete:Lcn/leancloud/LCObject$Hook;

.field public static final enum beforeSave:Lcn/leancloud/LCObject$Hook;

.field public static final enum beforeUpdate:Lcn/leancloud/LCObject$Hook;


# direct methods
.method static constructor <clinit>()V
    .registers 13

    .line 59
    new-instance v0, Lcn/leancloud/LCObject$Hook;

    const-string v1, "beforeSave"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcn/leancloud/LCObject$Hook;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcn/leancloud/LCObject$Hook;->beforeSave:Lcn/leancloud/LCObject$Hook;

    new-instance v1, Lcn/leancloud/LCObject$Hook;

    const-string v3, "afterSave"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Lcn/leancloud/LCObject$Hook;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lcn/leancloud/LCObject$Hook;->afterSave:Lcn/leancloud/LCObject$Hook;

    new-instance v3, Lcn/leancloud/LCObject$Hook;

    const-string v5, "beforeUpdate"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Lcn/leancloud/LCObject$Hook;-><init>(Ljava/lang/String;I)V

    sput-object v3, Lcn/leancloud/LCObject$Hook;->beforeUpdate:Lcn/leancloud/LCObject$Hook;

    new-instance v5, Lcn/leancloud/LCObject$Hook;

    const-string v7, "afterUpdate"

    const/4 v8, 0x3

    invoke-direct {v5, v7, v8}, Lcn/leancloud/LCObject$Hook;-><init>(Ljava/lang/String;I)V

    sput-object v5, Lcn/leancloud/LCObject$Hook;->afterUpdate:Lcn/leancloud/LCObject$Hook;

    new-instance v7, Lcn/leancloud/LCObject$Hook;

    const-string v9, "beforeDelete"

    const/4 v10, 0x4

    invoke-direct {v7, v9, v10}, Lcn/leancloud/LCObject$Hook;-><init>(Ljava/lang/String;I)V

    sput-object v7, Lcn/leancloud/LCObject$Hook;->beforeDelete:Lcn/leancloud/LCObject$Hook;

    new-instance v9, Lcn/leancloud/LCObject$Hook;

    const-string v11, "afterDelete"

    const/4 v12, 0x5

    invoke-direct {v9, v11, v12}, Lcn/leancloud/LCObject$Hook;-><init>(Ljava/lang/String;I)V

    sput-object v9, Lcn/leancloud/LCObject$Hook;->afterDelete:Lcn/leancloud/LCObject$Hook;

    const/4 v11, 0x6

    new-array v11, v11, [Lcn/leancloud/LCObject$Hook;

    aput-object v0, v11, v2

    aput-object v1, v11, v4

    aput-object v3, v11, v6

    aput-object v5, v11, v8

    aput-object v7, v11, v10

    aput-object v9, v11, v12

    .line 58
    sput-object v11, Lcn/leancloud/LCObject$Hook;->$VALUES:[Lcn/leancloud/LCObject$Hook;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 58
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcn/leancloud/LCObject$Hook;
    .registers 2

    .line 58
    const-class v0, Lcn/leancloud/LCObject$Hook;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcn/leancloud/LCObject$Hook;

    return-object p0
.end method

.method public static values()[Lcn/leancloud/LCObject$Hook;
    .registers 1

    .line 58
    sget-object v0, Lcn/leancloud/LCObject$Hook;->$VALUES:[Lcn/leancloud/LCObject$Hook;

    invoke-virtual {v0}, [Lcn/leancloud/LCObject$Hook;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcn/leancloud/LCObject$Hook;

    return-object v0
.end method
